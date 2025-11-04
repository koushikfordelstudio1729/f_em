//android/app/src/main/kotlin/com/emudhra/emSigner/PdfRendererPlugin.kt
package com.emudhra.emSigner

import android.content.Context
import android.graphics.Bitmap
import android.graphics.Color
import android.os.ParcelFileDescriptor
import android.util.Log
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream
import java.io.File
import com.shockwave.pdfium.PdfDocument
import com.shockwave.pdfium.PdfiumCore

class PdfRendererPlugin : FlutterPlugin, MethodChannel.MethodCallHandler {
    private lateinit var channel: MethodChannel
    private lateinit var context: Context
    private val TAG = "PdfRendererPlugin"

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        context = binding.applicationContext
        channel = MethodChannel(binding.binaryMessenger, "com.emudhra.emSigner/pdf_render")
        channel.setMethodCallHandler(this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "renderPdfPage" -> {
                val filePath = call.argument<String>("filePath")
                val pageNumber = call.argument<Int>("pageNumber") ?: 0
                val width = call.argument<Int>("width") ?: 0
                val height = call.argument<Int>("height") ?: 0

                if (filePath == null) {
                    result.error("INVALID_ARGUMENTS", "File path is required", null)
                    return
                }

                try {
                    val bytes = renderPdfPageWithPdfium(filePath, pageNumber, width, height)
                    result.success(bytes)
                } catch (e: Exception) {
                    Log.e(TAG, "Error rendering PDF page: ${e.message}", e)
                    result.error("PDF_RENDER_ERROR", e.message, e.stackTraceToString())
                }
            }
            "getPdfInfo" -> {
                val filePath = call.argument<String>("filePath")
                if (filePath == null) {
                    result.error("INVALID_ARGUMENTS", "File path is required", null)
                    return
                }

                try {
                    val info = getPdfInfo(filePath)
                    result.success(info)
                } catch (e: Exception) {
                    Log.e(TAG, "Error getting PDF info: ${e.message}", e)
                    result.error("PDF_INFO_ERROR", e.message, e.stackTraceToString())
                }
            }
            else -> {
                result.notImplemented()
            }
        }
    }

    private fun renderPdfPageWithPdfium(filePath: String, pageNumber: Int, width: Int, height: Int): ByteArray {
        val file = File(filePath)
        val fileDescriptor = ParcelFileDescriptor.open(file, ParcelFileDescriptor.MODE_READ_ONLY)
        val pdfiumCore = PdfiumCore(context)

        try {
            val pdfDocument = pdfiumCore.newDocument(fileDescriptor)
            pdfiumCore.openPage(pdfDocument, pageNumber)

            // Get page size
            val pageWidth = pdfiumCore.getPageWidthPoint(pdfDocument, pageNumber)
            val pageHeight = pdfiumCore.getPageHeightPoint(pdfDocument, pageNumber)

            // // Scale dimensions
            // val scaleFactor = if (width > 0 && height > 0) {
            //     Math.min(width.toFloat() / pageWidth, height.toFloat() / pageHeight)
            // } else {
            //     // Use higher scale factor for better quality rendering
            //     // Device display density might be a good reference
            //     val displayMetrics = context.resources.displayMetrics
            //     displayMetrics.density * 2.0f // Multiplying by 2 for high quality
            // }

            // Use higher scale factor for best quality rendering
            val displayMetrics = context.resources.displayMetrics
            val scaleFactor = displayMetrics.density * 1.5f

            val finalWidth = (pageWidth * scaleFactor).toInt()
            val finalHeight = (pageHeight * scaleFactor).toInt()

            val bitmap = Bitmap.createBitmap(finalWidth, finalHeight, Bitmap.Config.ARGB_8888)
            bitmap.eraseColor(Color.WHITE) // White background

            pdfiumCore.renderPageBitmap(pdfDocument, bitmap, pageNumber, 0, 0, finalWidth, finalHeight, true)

            val stream = ByteArrayOutputStream()
            bitmap.compress(Bitmap.CompressFormat.PNG, 100, stream)
            val byteArray = stream.toByteArray()

            bitmap.recycle() // Clean up the bitmap
            pdfiumCore.closeDocument(pdfDocument)
            fileDescriptor.close()

            return byteArray
        } catch (e: Exception) {
            fileDescriptor.close()
            throw e
        }
    }

    private fun getPdfInfo(filePath: String): Map<String, Any> {
        val file = File(filePath)
        val fileDescriptor = ParcelFileDescriptor.open(file, ParcelFileDescriptor.MODE_READ_ONLY)
        val pdfiumCore = PdfiumCore(context)
        val pdfDocument = pdfiumCore.newDocument(fileDescriptor)

        val pageCount = pdfiumCore.getPageCount(pdfDocument)
        val pagesInfo = ArrayList<Map<String, Any>>()

        for (i in 0 until pageCount) {
            pdfiumCore.openPage(pdfDocument, i)
            val width = pdfiumCore.getPageWidthPoint(pdfDocument, i)
            val height = pdfiumCore.getPageHeightPoint(pdfDocument, i)

            pagesInfo.add(
                mapOf(
                    "width" to width,
                    "height" to height,
                    "index" to i,
                    "hasAnnotations" to true, // Pdfium supports annotations
                    "annotationsCount" to 1  // Assuming at least one annotation
                )
            )
        }

        pdfiumCore.closeDocument(pdfDocument)
        fileDescriptor.close()

        return mapOf(
            "pageCount" to pageCount,
            "pages" to pagesInfo,
            "metadata" to mapOf(
                "title" to "",
                "author" to "",
                "subject" to "",
                "keywords" to "",
                "creator" to "",
                "producer" to ""
            ),
            "hasAnnotations" to true
        )
    }
}
