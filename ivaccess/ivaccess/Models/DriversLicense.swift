import Foundation
import FirebaseFirestore
import FirebaseFirestoreSwift

public struct DriversLicense: Codable, Identifiable {
  @DocumentID public var id: String?
  public var rawDLData: String?
  public var owner: String?
  
  public init(id: String = UUID().uuidString,
      rawDLData: String? = nil,
      owner: String? = nil) {
      self.id = id
      self.rawDLData = rawDLData
      self.owner = owner
  }
}
