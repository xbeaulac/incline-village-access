import Foundation
import FirebaseFirestore
import FirebaseFirestoreSwift

public struct UserGroup: Codable, Identifiable {
  @DocumentID public var id: String?
  public var groupType: GroupTypeEnum
  public var owner: String?
  
  public init(id: String = UUID().uuidString,
      groupType: GroupTypeEnum,
      owner: String? = nil) {
      self.id = id
      self.groupType = groupType
      self.owner = owner
  }
}
