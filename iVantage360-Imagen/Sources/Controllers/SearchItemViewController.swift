import UIKit

class SearchItemViewController: UIViewController, UITextFieldDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate {

    // MARK: - Outlets (View)
    @IBOutlet weak var txtSearch: UITextField!
    @IBOutlet weak var lblItemID: UILabel!
    @IBOutlet weak var lblDescription: UILabel!
    @IBOutlet weak var lblCategory: UILabel!
    @IBOutlet weak var btnProceed: UIButton!
    @IBOutlet weak var imageCaptured: UIImageView!
    @IBOutlet weak var viewSelectedItem: UIView!
    
    // MARK: - ViewModel
    private var viewModel = SearchItemViewModel()
    
    // MARK: - Properties
    let dropDown = DropDown()
    let imagePicker = UIImagePickerController()
    var item: SearchItemResponse?
    var items = [SearchItemResponse]()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        bindViewModel()
    }
    
    private func setupUI() {
        lblItemID.setAttributedText(segments: [
            TextSegment("Item ID: ", size: 16, color: .black, isBold: true),
            TextSegment(item?.item_id ?? "")
        ])
        
        lblDescription.setAttributedText(segments: [
            TextSegment("Description: ", size: 16, color: .black, isBold: true),
            TextSegment("\(item?.description_1 ?? "") \(item?.description_2 ?? "")")
        ])
        
        lblCategory.setAttributedText(segments: [
            TextSegment("Category: ", size: 16, color: .black, isBold: true),
            TextSegment(item?.category_name ?? "")
        ])
        
        imagePicker.delegate = self
        btnProceed.isHidden = true
    }
    
    private func setupDropDown() {
        dropDown.anchorView = txtSearch
        dropDown.bottomOffset = CGPoint(x: 0, y:(dropDown.anchorView?.plainView.bounds.height) ?? 40.0)
        dropDown.width = txtSearch.bounds.width
        
        dropDown.dataSource = items.map() { item in
            "\(item.item_id ?? "") - \(item.description_1 ?? "") \(item.description_2 ?? "")"
        }
        
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            self.item = self.items[index]
            
            self.txtSearch.resignFirstResponder()
            self.viewSelectedItem.isHidden = false
            self.setupUI()
        }
        
        dropDown.show()
    }
    
    // MARK: - Bind ViewModel Callbacks
    private func bindViewModel() {
        viewModel.onItemLookUpSuccess = { [weak self] response in
            self?.hideLoader()
            
            self?.items = response
            self?.setupDropDown()
        }
        
        viewModel.onUploadImageSuccess = { [weak self] response in
            self?.hideLoader()
        }
        
        viewModel.onError = { [weak self] errorMessage in
            self?.hideLoader()
            AlertHelper.showAlert(on: self ?? UIViewController(), title: AlertTitle.error, message: errorMessage)
        }
    }
    
    // MARK: - UITextField Delegate
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        
        showLoader()
        viewModel.itemCode = txtSearch.text ?? ""
        viewModel.searchItem()
        
        return true
    }
    
    // MARK: - UIImagePickerControllerDelegate
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let image = info[.originalImage] as? UIImage {
            imageCaptured.image = image
            btnProceed.isHidden = false
        }
        picker.dismiss(animated: true, completion: nil)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
    
    // MARK: - User Actions
    @IBAction func logoutClicked(_ sender: UIButton) {
        AlertHelper.showOKCancelAlertWithCompletion(on: self, title: AlertTitle.logout, message: AlertMessage.logout, onOk: {
            SessionManager.shared.clearResponse()
            self.navigationController?.popToRootViewController(animated: true)
        }, onCancel: {
            // If you want to do anything if user cancel the request
        })
    }
    
    @IBAction func textSearched(_ sender: UITextField) {
        if sender.text?.count ?? 0 > 2 {
            showLoader()
            viewModel.itemCode = sender.text ?? ""
            viewModel.searchItem()
        }
        
        dropDown.hide()
    }
    
    @IBAction func cameraClicked(_ sender: UIButton) {
        // Check if the device has a camera
        if UIImagePickerController.isSourceTypeAvailable(.camera) {
            imagePicker.sourceType = .camera
            imagePicker.allowsEditing = false
            self.present(imagePicker, animated: true, completion: nil)
        } else {
            AlertHelper.showAlert(on: self, title: AlertTitle.error, message: AlertMessage.cameraNotAvailable)
        }
    }
    
    @IBAction func proceedClicked(_ sender: UIButton) {
        showLoader()
        viewModel.inventoryId = "\(self.item?.inventory_id ?? 0)"
        viewModel.itemId = self.item?.item_id ?? ""
        viewModel.capturedImage = self.imageCaptured.image ?? UIImage()
        viewModel.uploadCapturedImage()
    }
}
