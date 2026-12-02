package com.lightning.player

import android.app.Activity
import android.app.NotificationManager
import android.content.ContentUris
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.MediaStore
import com.ryanheise.audioservice.AudioServiceActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

/// Actividad principal con el canal de escritura de metadatos de audio.
///
/// En Android 11+ la escritura se hace con MediaStore.createWriteRequest:
/// el usuario confirma la modificación de ese archivo concreto y la app no
/// necesita el permiso MANAGE_EXTERNAL_STORAGE (rechazado por Play Store).
class MainActivity : AudioServiceActivity() {
    companion object {
        private const val CHANNEL = "lightning_player/metadata"
        private const val LAUNCH_CHANNEL = "lightning_player/launch"
        private const val NOTIFICATION_CHANNEL = "lightning_player/notification"
        private const val REQUEST_WRITE_METADATA = 1001
        private const val NOTIFICATION_CLICK_ACTION =
            "com.ryanheise.audioservice.NOTIFICATION_CLICK"
    }

    private var pendingWriteResult: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Permite a Dart saber si la actividad se abrió tocando la notificación.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, LAUNCH_CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method == "launchSource") {
                    val source = if (intent?.action == NOTIFICATION_CLICK_ACTION)
                        "notification" else "launcher"
                    result.success(source)
                } else {
                    result.notImplemented()
                }
            }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "isWriteSupported" ->
                        result.success(Build.VERSION.SDK_INT >= Build.VERSION_CODES.R)
                    "copyToCache" -> copyToCache(call.argument<String>("id"), result)
                    "requestWriteAccess" ->
                        requestWriteAccess(call.argument<String>("id"), result)
                    "writeBack" -> writeBack(
                        call.argument<String>("id"),
                        call.argument<String>("path"),
                        result,
                    )
                    "deleteTemp" -> deleteTemp(call.argument<String>("path"), result)
                    else -> result.notImplemented()
                }
            }
        // Cierra la notificación multimedia cuando el handler detiene el audio.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, NOTIFICATION_CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method == "cancelAudioNotification") {
                    val manager =
                        getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
                    manager.cancelAll()
                    result.success(true)
                } else {
                    result.notImplemented()
                }
            }
    }

    private fun audioUri(id: String?): Uri? {
        val mediaId = id?.toLongOrNull() ?: return null
        return ContentUris.withAppendedId(
            MediaStore.Audio.Media.EXTERNAL_CONTENT_URI,
            mediaId,
        )
    }

    /// Copia el audio a un temporal de la app, donde audio_metadata_reader
    /// puede editar los tags con dart:io.
    private fun copyToCache(id: String?, result: MethodChannel.Result) {
        val uri = audioUri(id)
        if (uri == null) {
            result.error("invalid_id", "Id de audio no válido", null)
            return
        }

        try {
            val input = contentResolver.openInputStream(uri)
            if (input == null) {
                result.error("read_error", "No se pudo leer el archivo de audio", null)
                return
            }
            val temp = File(cacheDir, "metadata_${System.currentTimeMillis()}.tmp")
            input.use { stream -> temp.outputStream().use { stream.copyTo(it) } }
            result.success(temp.absolutePath)
        } catch (_: Exception) {
            result.error("read_error", "No se pudo copiar el audio", null)
        }
    }

    /// Pide al usuario, mediante el diálogo del sistema, permiso para
    /// modificar exactamente este archivo de MediaStore.
    private fun requestWriteAccess(id: String?, result: MethodChannel.Result) {
        val uri = audioUri(id)
        if (uri == null) {
            result.error("invalid_id", "Id de audio no válido", null)
            return
        }
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.R) {
            result.success(false)
            return
        }

        try {
            val request = MediaStore.createWriteRequest(contentResolver, listOf(uri))
            pendingWriteResult = result
            startIntentSenderForResult(
                request.intentSender,
                REQUEST_WRITE_METADATA,
                null,
                0,
                0,
                0,
            )
        } catch (_: Exception) {
            pendingWriteResult = null
            result.error("permission_error", "No se pudo pedir permiso", null)
        }
    }

    /// Devuelve el archivo editado al URI original de MediaStore.
    private fun writeBack(id: String?, path: String?, result: MethodChannel.Result) {
        val uri = audioUri(id)
        val source = path?.let { File(it) }
        if (uri == null || source == null || !source.exists()) {
            result.error("invalid_input", "No se encontró el archivo editado", null)
            return
        }

        try {
            val output = contentResolver.openOutputStream(uri, "wt")
            if (output == null) {
                result.error("write_error", "No se pudo abrir el archivo para escribir", null)
                return
            }
            output.use { stream -> source.inputStream().use { it.copyTo(stream) } }
            result.success(true)
        } catch (_: Exception) {
            result.error("write_error", "No se pudo guardar los metadatos", null)
        }
    }

    private fun deleteTemp(path: String?, result: MethodChannel.Result) {
        try {
            if (path != null) File(path).delete()
            result.success(true)
        } catch (_: Exception) {
            result.error("delete_error", "No se pudo limpiar el temporal", null)
        }
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode != REQUEST_WRITE_METADATA) return

        val granted = resultCode == Activity.RESULT_OK
        pendingWriteResult?.success(granted)
        pendingWriteResult = null
    }
}
