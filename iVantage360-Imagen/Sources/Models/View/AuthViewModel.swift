import Foundation

class AuthViewModel {
    
    // MARK: - Input Fields
    var grantType = "password"
    var authCode = ""
    
    // MARK: - Validation
    var isAuthValid: Bool {
        !grantType.isEmpty && !authCode.isEmpty
    }
    
    // MARK: - Callback Closures
    var onSuccess: ((AuthResponse) -> Void)?
    var onError: ((String) -> Void)?
    
    // MARK: - Auth API Call
    func getAuthCode() {
        guard isAuthValid else {
            onError?(AlertMessage.emptyAuthCode)
            return
        }
        
        let request = AuthRequest(AuthCode: authCode, grant_type: grantType)
        
        APIService.shared.postRequest(url: API.Auth.getAuthToken, body: request, responseType: AuthResponse.self) { result in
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
