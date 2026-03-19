// Request Model
struct LoginRequest: Codable {
    let Password: String
    let UserName: String
}

// Response Model
struct LoginResponse: Codable {
    let ContactID: String?
    let EmailID: String?
    let GSM: String?
    let JobCode: String?
    let Name: String?
    let Role: String?
}
