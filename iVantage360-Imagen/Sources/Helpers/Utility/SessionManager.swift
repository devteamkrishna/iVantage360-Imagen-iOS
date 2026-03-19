import Foundation

final class SessionManager {
    static let shared = SessionManager()

    private let userDefaults = UserDefaults.standard
    private let authKey = "AuthResponse"
    private let loginKey = "LoginResponse"

    private init() {}

    // MARK: - Save
    func saveAuthResponse(_ response: AuthResponse) {
        do {
            let data = try JSONEncoder().encode(response)
            userDefaults.set(data, forKey: authKey)
        } catch {
            print("Failed to save Auth Response:", error)
        }
    }
    
    func saveLoginResponse(_ response: LoginResponse) {
        do {
            let data = try JSONEncoder().encode(response)
            userDefaults.set(data, forKey: loginKey)
        } catch {
            print("Failed to save Login Response:", error)
        }
    }

    // MARK: - Get
    func getAuthResponse() -> AuthResponse? {
        guard let data = userDefaults.data(forKey: authKey) else { return nil }
        return try? JSONDecoder().decode(AuthResponse.self, from: data)
    }
    
    func getLoginResponse() -> LoginResponse? {
        guard let data = userDefaults.data(forKey: loginKey) else { return nil }
        return try? JSONDecoder().decode(LoginResponse.self, from: data)
    }

    // MARK: - Remove
    func clearResponse() {
        userDefaults.removeObject(forKey: authKey)
        userDefaults.removeObject(forKey: loginKey)
    }

    // MARK: - Token Convenience
    var authToken: String? {
        get { getAuthResponse()?.access_token }
    }
    
    var contactId: String? {
        get { getLoginResponse()?.ContactID }
    }

    var isLoggedIn: Bool {
        return authToken != nil && contactId != nil
    }
}
