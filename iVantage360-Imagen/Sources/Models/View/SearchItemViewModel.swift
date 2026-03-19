import UIKit
import Foundation

class SearchItemViewModel {
    
    // MARK: - Input Fields
    var capturedImage = UIImage()
    var inventoryId = ""
    var itemCode = ""
    var itemId = ""
    
    // MARK: - Validation
    var isItemCodeValid: Bool {
        !itemCode.isEmpty
    }
    
    // MARK: - Callback Closures
    var onItemLookUpSuccess: (([SearchItemResponse]) -> Void)?
    var onUploadImageSuccess: ((UploadImageResponse) -> Void)?
    var onError: ((String) -> Void)?
    
    // MARK: - Login API Call
    func searchItem() {
        guard isItemCodeValid else {
            onError?(AlertMessage.emptyItemCode)
            return
        }
        
        APIService.shared.getRequest(url: "\(API.Images.itemLookUp)\(itemCode)", responseType: SearchItemResponse.self) { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let response):
                    self.onItemLookUpSuccess?(response)
                case .failure(let error):
                    self.onError?(error.localizedDescription)
                }
            }
        }
    }
    
    // MARK: - Upload Captured Image API Call
    func uploadCapturedImage() {
        let request = ["isOpenAIImage": String(false), "inventoryId": inventoryId, "itemId": itemId]
        
        APIService.shared.uploadImage(image: capturedImage, url: API.Images.uploadImage, parameters: request) { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let response):
                    self.onUploadImageSuccess?(response)
                case .failure(let error):
                    self.onError?(error.localizedDescription)
                }
            }
        }
    }
}
