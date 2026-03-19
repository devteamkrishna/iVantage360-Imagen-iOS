import UIKit

struct TextSegment {
    let text: String
    let fontSize: CGFloat
    let color: UIColor
    let isBold: Bool

    init(_ text: String, size: CGFloat = 17, color: UIColor = .black, isBold: Bool = false) {
        self.text = text
        self.fontSize = size
        self.color = color
        self.isBold = isBold
    }

    // Returns scaled Arial font for device type
    var scaledFont: UIFont {
        let adjustedSize: CGFloat = UIDevice.current.userInterfaceIdiom == .pad ? fontSize * 1.5 : fontSize
        let fontName = isBold ? "TimesNewRomanPS-BoldMT" : "TimesNewRomanPSMT"
        return UIFont(name: fontName, size: adjustedSize) ?? UIFont.systemFont(ofSize: adjustedSize)
    }
}
