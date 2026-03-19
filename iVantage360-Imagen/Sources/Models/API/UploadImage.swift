// Response Model
struct UploadImageResponse: Codable {
    let message: String?
    let fileName: String?
    let path: String?
    let isOpenAIImage: String?
}
