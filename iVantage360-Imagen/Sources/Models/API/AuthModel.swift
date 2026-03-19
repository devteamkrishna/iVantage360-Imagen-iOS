// Request Model
struct AuthRequest: Codable {
    let AuthCode: String
    let grant_type: String
}

// Response Model
struct AuthResponse: Codable {
    let IsFurnServe: String?
    let Name: String?
    let access_token: String?
    let expires_in: Int?
    let token_type: String?
}
