import UIKit

class LoginViewController: UIViewController, UITextFieldDelegate {

    // MARK: - Outlets (View)
    @IBOutlet weak var txtUserID: UITextField!
    @IBOutlet weak var txtPassword: UITextField!
    
    // MARK: - ViewModel
    private var viewModel = LoginViewModel()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        bindViewModel()
    }
    
    // MARK: - Bind ViewModel Callbacks
    private func bindViewModel() {
        viewModel.onSuccess = { [weak self] response in
            self?.hideLoader()
            SessionManager.shared.saveLoginResponse(response)
            
            if let vc = ViewControllerHelper.getViewController(ofType: .SearchItemViewController) as? SearchItemViewController {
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
        if textField == txtUserID {
            txtPassword.becomeFirstResponder()
        }
        else {
            textField.resignFirstResponder()
        }
        
        return true
    }
    
    // MARK: - User Actions
    @IBAction func loginTapped(_ sender: UIButton) {
        showLoader()
        viewModel.username = txtUserID.text ?? ""
        viewModel.password = txtPassword.text ?? ""
        viewModel.loginUser()
    }
    
    @IBAction func cancelTapped(_ sender: UIButton) {
        SessionManager.shared.clearResponse()
        self.navigationController?.popViewController(animated: true)
    }
}
