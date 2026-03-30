import Foundation
import FirebaseFirestore
import FirebaseFirestoreSwift

public enum IdCardTypeEnum: String, Codable {
  case allAccessId = "ALL_ACCESS_ID"
  case restrictedAccessId = "RESTRICTED_ACCESS_ID"
  case allAccessPunchcardId = "ALL_ACCESS_PUNCHCARD_ID"
  case restrictedAccessPunchcardId = "RESTRICTED_ACCESS_PUNCHCARD_ID"
  case guest = "GUEST"
}
