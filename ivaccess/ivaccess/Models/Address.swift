import Foundation
import FirebaseFirestore
import FirebaseFirestoreSwift

public struct Address: Codable, Identifiable {
  @DocumentID public var id: String?
  public var addrLine1: String?
  public var addrLine2: String?
  public var zipcode: String?
  public var city: String?
  public var state: String?
  public var owner: String?      // Parcels have Addresses also....
  
  public init(id: String = UUID().uuidString,
      addrLine1: String? = nil,
      addrLine2: String? = nil,
      zipcode: String? = nil,
      city: String? = nil,
      state: String? = nil,
      owner: String? = nil) {
      self.id = id
      self.addrLine1 = addrLine1
      self.addrLine2 = addrLine2
      self.zipcode = zipcode
      self.city = city
      self.state = state
      self.owner = owner
  }
}
