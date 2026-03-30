import Foundation
import FirebaseFirestore
import FirebaseFirestoreSwift

public struct CardOwner: Codable, Identifiable {
  @DocumentID public var id: String?
  public var idcode: String
  public var profileID: String
  public var idpic: String?
  public var idcardType: IdCardTypeEnum?
  public var owner: String?
  public var profileObj: Profile?
  
  public init(id: String = UUID().uuidString,
      idcode: String,
      profileID: String,
      idpic: String? = nil,
      idcardType: IdCardTypeEnum? = nil,
      owner: String? = nil,
      profileObj: Profile? = nil) {
      self.id = id
      self.idcode = idcode
      self.profileID = profileID
      self.idpic = idpic
      self.idcardType = idcardType
      self.owner = owner
      self.profileObj = profileObj
  }
}
