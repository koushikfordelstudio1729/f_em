// ios/PdfRendererPlugin.swift
import UIKit
import PDFKit

@available(iOS 11.0, *)
class PdfRendererPlugin: NSObject, FlutterPlugin {
    static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(name: "com.emudhra.emSigner/pdf_render", binaryMessenger: registrar.messenger())
        let instance = PdfRendererPlugin()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }
    
    func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "renderPdfPage":
            guard let args = call.arguments as? [String: Any],
                  let filePath = args["filePath"] as? String,
                  let pageNumber = args["pageNumber"] as? Int,
                  let width = args["width"] as? Int,
                  let height = args["height"] as? Int else {
                result(FlutterError(code: "INVALID_ARGUMENTS", message: "Invalid arguments", details: nil))
                return
            }
            
            do {
                let imageData = try renderPdfPage(filePath: filePath, pageNumber: pageNumber, width: width, height: height)
                result(imageData)
            } catch {
                result(FlutterError(code: "PDF_RENDER_ERROR", message: error.localizedDescription, details: nil))
            }
            
        case "getPdfInfo":
            guard let args = call.arguments as? [String: Any],
                  let filePath = args["filePath"] as? String else {
                result(FlutterError(code: "INVALID_ARGUMENTS", message: "Invalid arguments", details: nil))
                return
            }
            
            do {
                let info = try getPdfInfo(filePath: filePath)
                result(info)
            } catch {
                result(FlutterError(code: "PDF_INFO_ERROR", message: error.localizedDescription, details: nil))
            }
            
            
        default:
            result(FlutterMethodNotImplemented)
        }
    }


    private func renderPdfPage(filePath: String, pageNumber: Int, width: Int, height: Int) throws -> Data {
        guard let pdfDocument = PDFDocument(url: URL(fileURLWithPath: filePath)),
            let pdfPage = pdfDocument.page(at: pageNumber) else {
            throw NSError(domain: "PdfRendererPlugin", code: 1, userInfo: [NSLocalizedDescriptionKey: "Failed to load PDF or page"])
        }
        
        // Get original page bounds
        let pageBounds = pdfPage.bounds(for: .mediaBox)
        
        // Determine target size
        let targetWidth: Int
        let targetHeight: Int
        
        if width > 0 && height > 0 {
            // Use requested dimensions
            targetWidth = width
            targetHeight = height
        } else {
            // Use a reasonable default size based on the device
            // Limit maximum dimension to avoid memory issues
            let maxDimension: CGFloat = 1024 // Much lower than previous implementation
            let aspectRatio = pageBounds.width / pageBounds.height
            
            if pageBounds.width > pageBounds.height {
                targetWidth = min(Int(maxDimension), Int(pageBounds.width))
                targetHeight = Int(CGFloat(targetWidth) / aspectRatio)
            } else {
                targetHeight = min(Int(maxDimension), Int(pageBounds.height))
                targetWidth = Int(CGFloat(targetHeight) * aspectRatio)
            }
        }
        
        // Create a bitmap context directly at the target size
        let targetSize = CGSize(width: targetWidth, height: targetHeight)
        
        // Use UIGraphicsImageRenderer with appropriate scale (1.0 to avoid unnecessary memory usage)
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1.0 // Explicitly use 1.0 scale to avoid multiplying by screen scale
        format.opaque = true
        
        let renderer = UIGraphicsImageRenderer(size: targetSize, format: format)
        
        let image = renderer.image { context in
            // Fill with white background
            UIColor.white.set()
            context.fill(CGRect(origin: .zero, size: targetSize))
            
            // Get the CGContext
            let ctx = context.cgContext
            
            // Save the current graphics state
            ctx.saveGState()
            
            // Flip coordinates for PDF rendering
            ctx.translateBy(x: 0, y: targetSize.height)
            ctx.scaleBy(x: 1.0, y: -1.0)
            
            // Scale to fit the target size
            let scaleX = CGFloat(targetWidth) / pageBounds.width
            let scaleY = CGFloat(targetHeight) / pageBounds.height
            ctx.scaleBy(x: scaleX, y: scaleY)
            
            // Draw the PDF page
            pdfPage.draw(with: .mediaBox, to: ctx)
            
            // Restore the graphics state
            ctx.restoreGState()
        }
        
        // Use JPEG compression for smaller memory footprint
        // Adjust quality setting to balance between image quality and memory usage
        let compressionQuality: CGFloat = 0.7 // Medium-high quality
        
        guard let imageData = image.jpegData(compressionQuality: compressionQuality) else {
            throw NSError(domain: "PdfRendererPlugin", code: 2, userInfo: [NSLocalizedDescriptionKey: "Failed to convert image to JPEG data"])
        }
        
        return imageData
    }

    // Older Code

    // private func renderPdfPage(filePath: String, pageNumber: Int, width: Int, height: Int) throws -> Data {
    //     guard let pdfDocument = PDFDocument(url: URL(fileURLWithPath: filePath)),
    //           let pdfPage = pdfDocument.page(at: pageNumber) else {
    //         throw NSError(domain: "PdfRendererPlugin", code: 1, userInfo: [NSLocalizedDescriptionKey: "Failed to load PDF or page"])
    //     }
        
    //     let pageBounds = pdfPage.bounds(for: .mediaBox)
    //     let renderer = UIGraphicsImageRenderer(size: pageBounds.size)
        
    //     let image = renderer.image { context in
    //         UIColor.white.set()
    //         context.fill(pageBounds)
            
    //         context.cgContext.translateBy(x: 0, y: pageBounds.size.height)
    //         context.cgContext.scaleBy(x: 1.0, y: -1.0)
            
    //         pdfPage.draw(with: .mediaBox, to: context.cgContext)
    //     }
        
    //     // Resize if needed
    //     var finalImage = image
    //     if width > 0 && height > 0 {
    //         let size = CGSize(width: width, height: height)
    //         UIGraphicsBeginImageContextWithOptions(size, false, 0)
    //         image.draw(in: CGRect(origin: .zero, size: size))
    //         if let resizedImage = UIGraphicsGetImageFromCurrentImageContext() {
    //             finalImage = resizedImage
    //         }
    //         UIGraphicsEndImageContext()
    //     }
        
    //     guard let imageData = finalImage.pngData() else {
    //         throw NSError(domain: "PdfRendererPlugin", code: 2, userInfo: [NSLocalizedDescriptionKey: "Failed to convert image to PNG data"])
    //     }
        
    //     return imageData
    // }


    // Higher Quality but Crash Code
    
    // private func renderPdfPage(filePath: String, pageNumber: Int, width: Int, height: Int) throws -> Data {
    //     guard let pdfDocument = PDFDocument(url: URL(fileURLWithPath: filePath)),
    //           let pdfPage = pdfDocument.page(at: pageNumber) else {
    //         throw NSError(domain: "PdfRendererPlugin", code: 1, userInfo: [NSLocalizedDescriptionKey: "Failed to load PDF or page"])
    //     }
        
    //     let pageBounds = pdfPage.bounds(for: .mediaBox)
    //     let screenScale = UIScreen.main.scale
        
    //     // Calculate scale factor based on requested dimensions or use device scale
    //     let scaleFactor: CGFloat
    //     // if width > 0 && height > 0 {
    //     //     let widthScale = CGFloat(width) / pageBounds.width
    //     //     let heightScale = CGFloat(height) / pageBounds.height
    //     //     scaleFactor = min(widthScale, heightScale)
    //     // } else {
    //         // Use higher scale factor for better quality
    //         scaleFactor = screenScale * 3.0
    //     // }
        
    //     let finalWidth = pageBounds.width * scaleFactor
    //     let finalHeight = pageBounds.height * scaleFactor
    //     let finalSize = CGSize(width: finalWidth, height: finalHeight)
        
    //     // Use high-quality rendering settings
    //     let format = UIGraphicsImageRendererFormat()
    //     format.scale = screenScale
    //     format.opaque = true
    //     format.preferredRange = .standard
        
    //     let renderer = UIGraphicsImageRenderer(size: finalSize, format: format)
        
    //     let image = renderer.image { context in
    //         // Fill with white background
    //         UIColor.white.set()
    //         context.fill(CGRect(origin: .zero, size: finalSize))
            
    //         // Setup Core Graphics context for PDF rendering
    //         let ctx = context.cgContext
            
    //         // Flip coordinates to match PDF coordinate system
    //         ctx.translateBy(x: 0, y: finalHeight)
    //         ctx.scaleBy(x: scaleFactor, y: -scaleFactor)
            
    //         // Render PDF page with high quality options
    //         pdfPage.draw(with: .mediaBox, to: ctx)
    //     }
        
    //     // Resize if needed
    //     // var finalImage = image
    //     // if width > 0 && height > 0 {
    //     //     let size = CGSize(width: width, height: height)
    //     //     UIGraphicsBeginImageContextWithOptions(size, false, 0)
    //     //     image.draw(in: CGRect(origin: .zero, size: size))
    //     //     if let resizedImage = UIGraphicsGetImageFromCurrentImageContext() {
    //     //         finalImage = resizedImage
    //     //     }
    //     //     UIGraphicsEndImageContext()
    //     // }
        
    //     guard let imageData = image.pngData() else {
    //         throw NSError(domain: "PdfRendererPlugin", code: 2, userInfo: [NSLocalizedDescriptionKey: "Failed to convert image to PNG data"])
    //     }
        
    //     return imageData
    // }
    
    private func getPdfInfo(filePath: String) throws -> [String: Any] {
        guard let pdfDocument = PDFDocument(url: URL(fileURLWithPath: filePath)) else {
            throw NSError(domain: "PdfRendererPlugin", code: 1, userInfo: [NSLocalizedDescriptionKey: "Failed to load PDF"])
        }
        
        let pageCount = pdfDocument.pageCount
        var pagesInfo: [[String: Any]] = []
        
        for i in 0..<pageCount {
            if let page = pdfDocument.page(at: i) {
                let bounds = page.bounds(for: .mediaBox)
                pagesInfo.append([
                    "width": Int(bounds.width),
                    "height": Int(bounds.height),
                    "index": i,
                    "hasAnnotations": false,
                    "annotationsCount": 0
                ])
            }
        }
        
        // Get metadata if available
        var metadata: [String: Any] = [:]
        if let documentAttributes = pdfDocument.documentAttributes {
            if let title = documentAttributes[PDFDocumentAttribute.titleAttribute] as? String {
                metadata["title"] = title
            }
            if let author = documentAttributes[PDFDocumentAttribute.authorAttribute] as? String {
                metadata["author"] = author
            }
            if let subject = documentAttributes[PDFDocumentAttribute.subjectAttribute] as? String {
                metadata["subject"] = subject
            }
            if let keywords = documentAttributes[PDFDocumentAttribute.keywordsAttribute] as? [String] {
                metadata["keywords"] = keywords.joined(separator: ", ")
            }
            if let creator = documentAttributes[PDFDocumentAttribute.creatorAttribute] as? String {
                metadata["creator"] = creator
            }
            if let producer = documentAttributes[PDFDocumentAttribute.producerAttribute] as? String {
                metadata["producer"] = producer
            }
        }
        
        return [
            "pageCount": pageCount,
            "pages": pagesInfo,
            "metadata": metadata,
            "hasAnnotations": false
        ]
    }
}
