import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene else { return }
        configureSideMenu()
        configureRootController(windowScene: windowScene)
        handleURLContexts(connectionOptions.urlContexts)
    }

    func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
        handleURLContexts(URLContexts)
    }
}

extension SceneDelegate {
    func configureRootController(windowScene: UIWindowScene) {
        let window = UIWindow(windowScene: windowScene)
        let menuTC = MenuTableViewController()
        let sideMenuViewController = SideMenuController()
        sideMenuViewController.embed(sideViewController: menuTC)
        menuTC.assets = Asset.allAssets()
        window.rootViewController = sideMenuViewController
        window.makeKeyAndVisible()
        self.window = window
    }

    func configureSideMenu() {
        SideMenuController.preferences.drawing.menuButtonImage = UIImage(named: "menu")
        SideMenuController.preferences.drawing.sidePanelPosition = .underCenterPanelLeft
        SideMenuController.preferences.drawing.sidePanelWidth = 300
        SideMenuController.preferences.drawing.centerPanelShadow = true
        SideMenuController.preferences.animating.statusBarBehaviour = .horizontalPan
        SideMenuController.preferences.animating.transitionAnimator = FadeAnimator.self
    }

    func handleURLContexts(_ URLContexts: Set<UIOpenURLContext>) {
        for context in URLContexts {
            handleIGoatURL(context.url)
        }
    }

    @discardableResult
    func handleIGoatURL(_ url: URL) -> Bool {
        if url.scheme?.caseInsensitiveCompare("igoat") == .orderedSame,
            let queryInfo = url.parmetersInfo
            {
                let mobileNo = queryInfo["contactNumber"] ?? ""
            let message = queryInfo["message"] ?? ""
            UIAlertController.showAlertWith(title: "iGoat", message: "Message \"\(message)\" sent to \(mobileNo)")
                return true
        }
        return false
    }
}
