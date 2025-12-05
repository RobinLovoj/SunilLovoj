package com.lovoj.lovojpartner

import android.content.Context
import android.os.Bundle
import android.view.View
import android.widget.FrameLayout
import android.widget.TextView
import androidx.core.view.ViewCompat
import androidx.core.view.WindowInsetsCompat
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory

class FlutterNativeFactory(private val messenger: BinaryMessenger) : PlatformViewFactory(StandardMessageCodec.INSTANCE) {
    override fun create(context: Context, viewId: Int, args: Any?): PlatformView {
        val mapArgs = args as? Map<String, Any?> ?: emptyMap()
        return FlutterNativeView(context, mapArgs, messenger, viewId)
    }
}


class FlutterNativeView(
    context: Context,
    args: Map<String, Any?>,
    messenger: BinaryMessenger,
    viewId: Int
) : PlatformView {

    private val methodChannel: MethodChannel
     private val container = FrameLayout(context)
    private val textView: TextView

    // private val container = FrameLayout(context)

    init {
      val modelUrl = (args["modelUrl"] ?: "") as String


       // Create and configure TextView
        textView = TextView(context).apply {
            text = "Model URI: $modelUrl"
            textSize = 16f
            setPadding(16, 16, 16, 16)
            layoutParams = FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.WRAP_CONTENT
            )
        }
        container.addView(textView)

        methodChannel = MethodChannel(messenger, "scene_kit_view/0")

        // Send a message back to Flutter
        sendLogToFlutter("NativeView initialized with text: \"$modelUrl\"")
    }

    private fun sendLogToFlutter(message: String) {
        methodChannel.invokeMethod("logMessage", message)
    }

    private fun getSelectedModel(message: String) { 
        methodChannel.invokeMethod("selectedModel", message)
    }

    override fun getView(): View = container

    override fun dispose() {}
}
