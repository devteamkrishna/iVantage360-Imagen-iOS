// Response Model
struct SearchItemResponse: Codable {
    let category_id: Int?
    let category_name: String?
    let description_1: String?
    let description_2: String?
    let inventory_id: Int?
    let item_id: String?
    let item_name: String?
    let item_type: String?
    let item_type_id: Int?
    let supplier_id: Int?
    let supplier_name: String?
}
