import UIKit
import WebKit

class CrossSiteScriptingExerciseVC: UIViewController, WKUIDelegate {
    @IBOutlet weak var webview: WKWebView!
    @IBOutlet weak var textField: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()
        webview.uiDelegate = self
        webview.configuration.defaultWebpagePreferences.allowsContentJavaScript = true
    }
    
    @IBAction func loadItemPressed() {
        let webText = "Welcome to XSS Exercise !!! \n Here is UIWebView ! \(textField.text ?? "")"
        webview.loadHTMLString(webText, baseURL: nil)
    }

    func webView(_ webView: WKWebView, runJavaScriptAlertPanelWithMessage message: String, initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping () -> Void) {
        let alertController = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        alertController.addAction(UIAlertAction(title: "OK", style: .default, handler: { _ in
            completionHandler()
        }))
        present(alertController, animated: true, completion: nil)
    }
}
