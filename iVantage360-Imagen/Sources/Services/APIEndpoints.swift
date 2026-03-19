struct API {
    static let baseURL = "https://posapidev.iconnectgroup.com/api"

    struct Auth {
        static let getAuthToken = "\(baseURL)/GetAuthToken"
        static let login = "\(baseURL)/Pos/UserLogin"
    }

    struct Images {
        static let itemLookUp = "\(baseURL)/Images/ItemLookup?search="
        static let uploadImage = "\(baseURL)/appImage/upload"
        static let saveImages = "\(baseURL)/image/saveImagesDetails"
    }
}
