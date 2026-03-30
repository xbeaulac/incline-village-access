import Foundation
import FirebaseFirestore
import FirebaseFirestoreSwift

public enum UserEnum: String, Codable {
  case allAccessId = "ALL_ACCESS_ID"
  case restrictedAccessId = "RESTRICTED_ACCESS_ID"
  case guest = "GUEST"
}
