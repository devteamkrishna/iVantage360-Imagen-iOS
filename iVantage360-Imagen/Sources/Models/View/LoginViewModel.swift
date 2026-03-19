import Foundation

class LoginViewModel {
    
    // MARK: - Input Fields
    var username = ""
    var password = ""
    
    // MARK: - Validation
    var isLoginValid: Bool {
        !username.isEmpty && !password.isEmpty
    }
    
    // MARK: - Callback Closures
    var onSuccess: ((LoginResponse) -> Void)?
    var onError: ((String) -> Void)?
    
    // MARK: - Login API Call
    func loginUser() {
        guard isLoginValid else {
            onError?(AlertMessage.emptyEmailPassword)
            return
        }
        
        let request = LoginRequest(Password: password, UserName: username)
        
        APIService.shared.postRequest(url: API.Auth.login, body: request, responseType: LoginResponse.self) { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let response):
                    self.onSuccess?(response)
                case .failure(let error):
                    self.onError?(error.localizedDescription)
                }
            }
        }
    }
}
