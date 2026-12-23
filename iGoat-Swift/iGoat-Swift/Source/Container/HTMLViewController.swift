//TODO: Make a generic HTML handler
import UIKit
import WebKit

class HTMLViewController: UIViewController {
    @IBOutlet weak var webView: WKWebView!
    
    var contentString: String? = nil {
        didSet {
            loadWebView(from: contentString ?? "")
        }
    }
    
    var contentHTMLFile: String? = nil {
        didSet {
            let filePath = Bundle.main.path(forResource: contentHTMLFile, ofType: nil) ?? ""
            let fileContents = (try? String(contentsOfFile: filePath, encoding: .utf8)) ?? ""
            loadWebView(from: fileContents)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        if let contentString = contentString {
            loadWebView(from: contentString)
        } else if let contentHTMLFile = contentHTMLFile {
            let filePath = Bundle.main.path(forResource: contentHTMLFile, ofType: nil) ?? ""
            let fileContents = (try? String(contentsOfFile: filePath, encoding: .utf8)) ?? ""
            loadWebView(from: fileContents)
        }
    }
}

extension HTMLViewController {
    func loadWebView(from content:String) {
        guard let webView = webView else { return }
        let baseURL = URL(fileURLWithPath: Bundle.main.resourcePath!, isDirectory: true)
        webView.loadHTMLString(content, baseURL: baseURL)
    }
    
    @IBAction func backItemPressed() {
        dismiss(animated: true, completion: nil)
    }
}
