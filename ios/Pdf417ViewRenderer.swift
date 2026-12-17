import UIKit

@objc(Pdf417ViewRenderer)
public class Pdf417ViewRenderer: NSObject {
  private weak var container: UIView?
  private var rows: Int?
  private var errorCorrectionLevel: Int?
  private var currentText: String?

  @objc public init(container: UIView) {
      self.container = container
  }

  @objc public func setText(_ text: String) {
    currentText = text
    render()
  }
  
  @objc public func setRows(_ rows: NSNumber?) {
    self.rows = rows?.intValue
    render()
  }
  
  @objc public func setErrorCorrectionLevel(_ level: NSNumber?) {
    self.errorCorrectionLevel = level?.intValue
    render()
  }

  private func render() {
    guard let container = container else { return }
    guard let text = currentText else { return }
    
    container.subviews.forEach { $0.removeFromSuperview() }
    
    guard let data = text.data(using: .ascii) else { return }
    
    DispatchQueue.global(qos: .userInitiated).async {
      if let filter = CIFilter(name: "CIPDF417BarcodeGenerator") {
        filter.setValue(data, forKey: "inputMessage")
        
        // Set rows if specified
        if let rows = self.rows {
          filter.setValue(rows, forKey: "inputRows")
        }
        
        // Set error correction level if specified  
        if let errorCorrectionLevel = self.errorCorrectionLevel {
          filter.setValue(errorCorrectionLevel, forKey: "inputCorrectionLevel")
        }
        
        let transform = CGAffineTransform(scaleX: 3, y: 3)
        
        if let output = filter.outputImage?.transformed(by: transform) {
          let image = UIImage(ciImage: output)
            
          DispatchQueue.main.async {
              let imageView = UIImageView(image: image)
              imageView.frame = CGRect(
                x: 0,
                y: 0,
                width: container.bounds.width,
                height: container.bounds.height
              )
              imageView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
              container.addSubview(imageView)
          }
        }
      }
    }
  }
}
