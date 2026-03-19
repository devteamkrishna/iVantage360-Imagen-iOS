import UIKit

class AuthenticationViewController: UIViewController, UITextFieldDelegate {
    
    // MARK: - Outlets (View)
    @IBOutlet weak var txtCompanyName: UITextField!
    
    // MARK: - ViewModel
    private var viewModel = AuthViewModel()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        bindViewModel()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if SessionManager.shared.isLoggedIn {
            if let vc = ViewControllerHelper.getViewController(ofType: .SearchItemViewController) as? SearchItemViewController {
                self.navigationController?.pushViewController(vc, animated: true)
            }
        }
    }
    
    // MARK: - Bind ViewModel Callbacks
    private func bindViewModel() {
        viewModel.onSuccess = { [weak self] response in
            self?.hideLoader()
            self?.txtCompanyName.text = ""
            SessionManager.shared.saveAuthResponse(response)
            
            if let vc = ViewControllerHelper.getViewController(ofType: .LoginViewController) as? LoginViewController {
                self?.navigationController?.pushViewController(vc, animated: true)
            }
        }
        
        viewModel.onError = { [weak self] errorMessage in
            self?.hideLoader()
            AlertHelper.showAlert(on: self ?? UIViewController(), title: AlertTitle.error, message: errorMessage)
        }
    }
    
    // MARK: - UITextField Delegate
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    
    // MARK: - User Actions
    @IBAction func submitTapped(_ sender: UIButton) {
        showLoader()
        txtCompanyName.resignFirstResponder()
        viewModel.authCode = txtCompanyName.text ?? ""
        viewModel.getAuthCode()
    }
}
