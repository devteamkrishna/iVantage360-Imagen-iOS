struct ViewControllerIdentifiers {
    
    static let LoginViewController = "LoginViewController"
    static let SearchItemViewController = "SearchItemViewController"
}

import UIKit

enum ViewControllerType {
    case LoginViewController
    case SearchItemViewController
}

class ViewControllerHelper: NSObject {
    
    // This is used to retirve view controller and intents to reutilize the common code.
    
    class func getViewController(ofType viewControllerType: ViewControllerType) -> UIViewController {
        var viewController: UIViewController?
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        
        if viewControllerType == .LoginViewController {
            viewController = storyboard.instantiateViewController(withIdentifier: ViewControllerIdentifiers.LoginViewController) as! LoginViewController
        }
        else if viewControllerType == .SearchItemViewController {
            viewController = storyboard.instantiateViewController(withIdentifier: ViewControllerIdentifiers.SearchItemViewController) as! SearchItemViewController
        }
        else {
            print("Unknown view controller type")
        }
        
        if let vc = viewController {
            return vc
        }
        else {
            return UIViewController()
        }
    }
}
