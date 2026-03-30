//  This file was automatically generated and should not be edited.

import AWSAppSync

public struct CreateAddressInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(id: GraphQLID? = nil, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil) {
    graphQLMap = ["id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner]
  }

  public var id: GraphQLID? {
    get {
      return graphQLMap["id"] as! GraphQLID?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "id")
    }
  }

  public var addrLine1: String? {
    get {
      return graphQLMap["addrLine1"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "addrLine1")
    }
  }

  public var addrLine2: String? {
    get {
      return graphQLMap["addrLine2"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "addrLine2")
    }
  }

  public var zipcode: String? {
    get {
      return graphQLMap["zipcode"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "zipcode")
    }
  }

  public var city: String? {
    get {
      return graphQLMap["city"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "city")
    }
  }

  public var state: String? {
    get {
      return graphQLMap["state"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "state")
    }
  }

  public var owner: String? {
    get {
      return graphQLMap["owner"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "owner")
    }
  }
}

public struct ModelAddressConditionInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(addrLine1: ModelStringInput? = nil, addrLine2: ModelStringInput? = nil, zipcode: ModelStringInput? = nil, city: ModelStringInput? = nil, state: ModelStringInput? = nil, owner: ModelStringInput? = nil, and: [ModelAddressConditionInput?]? = nil, or: [ModelAddressConditionInput?]? = nil, not: ModelAddressConditionInput? = nil) {
    graphQLMap = ["addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "and": and, "or": or, "not": not]
  }

  public var addrLine1: ModelStringInput? {
    get {
      return graphQLMap["addrLine1"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "addrLine1")
    }
  }

  public var addrLine2: ModelStringInput? {
    get {
      return graphQLMap["addrLine2"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "addrLine2")
    }
  }

  public var zipcode: ModelStringInput? {
    get {
      return graphQLMap["zipcode"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "zipcode")
    }
  }

  public var city: ModelStringInput? {
    get {
      return graphQLMap["city"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "city")
    }
  }

  public var state: ModelStringInput? {
    get {
      return graphQLMap["state"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "state")
    }
  }

  public var owner: ModelStringInput? {
    get {
      return graphQLMap["owner"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "owner")
    }
  }

  public var and: [ModelAddressConditionInput?]? {
    get {
      return graphQLMap["and"] as! [ModelAddressConditionInput?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "and")
    }
  }

  public var or: [ModelAddressConditionInput?]? {
    get {
      return graphQLMap["or"] as! [ModelAddressConditionInput?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "or")
    }
  }

  public var not: ModelAddressConditionInput? {
    get {
      return graphQLMap["not"] as! ModelAddressConditionInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "not")
    }
  }
}

public struct ModelStringInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(ne: String? = nil, eq: String? = nil, le: String? = nil, lt: String? = nil, ge: String? = nil, gt: String? = nil, contains: String? = nil, notContains: String? = nil, between: [String?]? = nil, beginsWith: String? = nil, attributeExists: Bool? = nil, attributeType: ModelAttributeTypes? = nil, size: ModelSizeInput? = nil) {
    graphQLMap = ["ne": ne, "eq": eq, "le": le, "lt": lt, "ge": ge, "gt": gt, "contains": contains, "notContains": notContains, "between": between, "beginsWith": beginsWith, "attributeExists": attributeExists, "attributeType": attributeType, "size": size]
  }

  public var ne: String? {
    get {
      return graphQLMap["ne"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "ne")
    }
  }

  public var eq: String? {
    get {
      return graphQLMap["eq"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "eq")
    }
  }

  public var le: String? {
    get {
      return graphQLMap["le"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "le")
    }
  }

  public var lt: String? {
    get {
      return graphQLMap["lt"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "lt")
    }
  }

  public var ge: String? {
    get {
      return graphQLMap["ge"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "ge")
    }
  }

  public var gt: String? {
    get {
      return graphQLMap["gt"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "gt")
    }
  }

  public var contains: String? {
    get {
      return graphQLMap["contains"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "contains")
    }
  }

  public var notContains: String? {
    get {
      return graphQLMap["notContains"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "notContains")
    }
  }

  public var between: [String?]? {
    get {
      return graphQLMap["between"] as! [String?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "between")
    }
  }

  public var beginsWith: String? {
    get {
      return graphQLMap["beginsWith"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "beginsWith")
    }
  }

  public var attributeExists: Bool? {
    get {
      return graphQLMap["attributeExists"] as! Bool?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "attributeExists")
    }
  }

  public var attributeType: ModelAttributeTypes? {
    get {
      return graphQLMap["attributeType"] as! ModelAttributeTypes?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "attributeType")
    }
  }

  public var size: ModelSizeInput? {
    get {
      return graphQLMap["size"] as! ModelSizeInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "size")
    }
  }
}

public enum ModelAttributeTypes: RawRepresentable, Equatable, JSONDecodable, JSONEncodable {
  public typealias RawValue = String
  case binary
  case binarySet
  case bool
  case list
  case map
  case number
  case numberSet
  case string
  case stringSet
  case null
  /// Auto generated constant for unknown enum values
  case unknown(RawValue)

  public init?(rawValue: RawValue) {
    switch rawValue {
      case "binary": self = .binary
      case "binarySet": self = .binarySet
      case "bool": self = .bool
      case "list": self = .list
      case "map": self = .map
      case "number": self = .number
      case "numberSet": self = .numberSet
      case "string": self = .string
      case "stringSet": self = .stringSet
      case "_null": self = .null
      default: self = .unknown(rawValue)
    }
  }

  public var rawValue: RawValue {
    switch self {
      case .binary: return "binary"
      case .binarySet: return "binarySet"
      case .bool: return "bool"
      case .list: return "list"
      case .map: return "map"
      case .number: return "number"
      case .numberSet: return "numberSet"
      case .string: return "string"
      case .stringSet: return "stringSet"
      case .null: return "_null"
      case .unknown(let value): return value
    }
  }

  public static func == (lhs: ModelAttributeTypes, rhs: ModelAttributeTypes) -> Bool {
    switch (lhs, rhs) {
      case (.binary, .binary): return true
      case (.binarySet, .binarySet): return true
      case (.bool, .bool): return true
      case (.list, .list): return true
      case (.map, .map): return true
      case (.number, .number): return true
      case (.numberSet, .numberSet): return true
      case (.string, .string): return true
      case (.stringSet, .stringSet): return true
      case (.null, .null): return true
      case (.unknown(let lhsValue), .unknown(let rhsValue)): return lhsValue == rhsValue
      default: return false
    }
  }
}

public struct ModelSizeInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(ne: Int? = nil, eq: Int? = nil, le: Int? = nil, lt: Int? = nil, ge: Int? = nil, gt: Int? = nil, between: [Int?]? = nil) {
    graphQLMap = ["ne": ne, "eq": eq, "le": le, "lt": lt, "ge": ge, "gt": gt, "between": between]
  }

  public var ne: Int? {
    get {
      return graphQLMap["ne"] as! Int?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "ne")
    }
  }

  public var eq: Int? {
    get {
      return graphQLMap["eq"] as! Int?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "eq")
    }
  }

  public var le: Int? {
    get {
      return graphQLMap["le"] as! Int?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "le")
    }
  }

  public var lt: Int? {
    get {
      return graphQLMap["lt"] as! Int?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "lt")
    }
  }

  public var ge: Int? {
    get {
      return graphQLMap["ge"] as! Int?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "ge")
    }
  }

  public var gt: Int? {
    get {
      return graphQLMap["gt"] as! Int?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "gt")
    }
  }

  public var between: [Int?]? {
    get {
      return graphQLMap["between"] as! [Int?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "between")
    }
  }
}

public struct UpdateAddressInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil) {
    graphQLMap = ["id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner]
  }

  public var id: GraphQLID {
    get {
      return graphQLMap["id"] as! GraphQLID
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "id")
    }
  }

  public var addrLine1: String? {
    get {
      return graphQLMap["addrLine1"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "addrLine1")
    }
  }

  public var addrLine2: String? {
    get {
      return graphQLMap["addrLine2"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "addrLine2")
    }
  }

  public var zipcode: String? {
    get {
      return graphQLMap["zipcode"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "zipcode")
    }
  }

  public var city: String? {
    get {
      return graphQLMap["city"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "city")
    }
  }

  public var state: String? {
    get {
      return graphQLMap["state"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "state")
    }
  }

  public var owner: String? {
    get {
      return graphQLMap["owner"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "owner")
    }
  }
}

public struct DeleteAddressInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(id: GraphQLID? = nil) {
    graphQLMap = ["id": id]
  }

  public var id: GraphQLID? {
    get {
      return graphQLMap["id"] as! GraphQLID?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "id")
    }
  }
}

public struct CreateProfileInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(id: GraphQLID? = nil, firstname: String, lastname: String, idcode: String? = nil, userType: UserEnum? = nil, bio: String? = nil, status: String? = nil, emoji: String? = nil, profilePic: S3ObjectInput? = nil, owner: String? = nil, hair: String? = nil, eye: String? = nil, height: String? = nil, phoneNum: String? = nil) {
    graphQLMap = ["id": id, "firstname": firstname, "lastname": lastname, "idcode": idcode, "userType": userType, "bio": bio, "status": status, "emoji": emoji, "profilePic": profilePic, "owner": owner, "hair": hair, "eye": eye, "height": height, "phoneNum": phoneNum]
  }

  public var id: GraphQLID? {
    get {
      return graphQLMap["id"] as! GraphQLID?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "id")
    }
  }

  public var firstname: String {
    get {
      return graphQLMap["firstname"] as! String
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "firstname")
    }
  }

  public var lastname: String {
    get {
      return graphQLMap["lastname"] as! String
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "lastname")
    }
  }

  public var idcode: String? {
    get {
      return graphQLMap["idcode"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "idcode")
    }
  }

  public var userType: UserEnum? {
    get {
      return graphQLMap["userType"] as! UserEnum?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "userType")
    }
  }

  public var bio: String? {
    get {
      return graphQLMap["bio"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "bio")
    }
  }

  public var status: String? {
    get {
      return graphQLMap["status"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "status")
    }
  }

  public var emoji: String? {
    get {
      return graphQLMap["emoji"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "emoji")
    }
  }

  public var profilePic: S3ObjectInput? {
    get {
      return graphQLMap["profilePic"] as! S3ObjectInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "profilePic")
    }
  }

  public var owner: String? {
    get {
      return graphQLMap["owner"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "owner")
    }
  }

  public var hair: String? {
    get {
      return graphQLMap["hair"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "hair")
    }
  }

  public var eye: String? {
    get {
      return graphQLMap["eye"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "eye")
    }
  }

  public var height: String? {
    get {
      return graphQLMap["height"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "height")
    }
  }

  public var phoneNum: String? {
    get {
      return graphQLMap["phoneNum"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "phoneNum")
    }
  }
}

public enum UserEnum: RawRepresentable, Equatable, JSONDecodable, JSONEncodable {
  public typealias RawValue = String
  case allAccessId
  case restrictedAccessId
  case guest
  /// Auto generated constant for unknown enum values
  case unknown(RawValue)

  public init?(rawValue: RawValue) {
    switch rawValue {
      case "ALL_ACCESS_ID": self = .allAccessId
      case "RESTRICTED_ACCESS_ID": self = .restrictedAccessId
      case "GUEST": self = .guest
      default: self = .unknown(rawValue)
    }
  }

  public var rawValue: RawValue {
    switch self {
      case .allAccessId: return "ALL_ACCESS_ID"
      case .restrictedAccessId: return "RESTRICTED_ACCESS_ID"
      case .guest: return "GUEST"
      case .unknown(let value): return value
    }
  }

  public static func == (lhs: UserEnum, rhs: UserEnum) -> Bool {
    switch (lhs, rhs) {
      case (.allAccessId, .allAccessId): return true
      case (.restrictedAccessId, .restrictedAccessId): return true
      case (.guest, .guest): return true
      case (.unknown(let lhsValue), .unknown(let rhsValue)): return lhsValue == rhsValue
      default: return false
    }
  }
}

public struct S3ObjectInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(bucket: String, key: String, region: String, localUri: String, mimeType: String) {
    graphQLMap = ["bucket": bucket, "key": key, "region": region, "localUri": localUri, "mimeType": mimeType]
  }

  public var bucket: String {
    get {
      return graphQLMap["bucket"] as! String
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "bucket")
    }
  }

  public var key: String {
    get {
      return graphQLMap["key"] as! String
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "key")
    }
  }

  public var region: String {
    get {
      return graphQLMap["region"] as! String
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "region")
    }
  }

  public var localUri: String {
    get {
      return graphQLMap["localUri"] as! String
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "localUri")
    }
  }

  public var mimeType: String {
    get {
      return graphQLMap["mimeType"] as! String
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "mimeType")
    }
  }
}

public struct ModelProfileConditionInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(firstname: ModelStringInput? = nil, lastname: ModelStringInput? = nil, idcode: ModelStringInput? = nil, userType: ModelUserEnumInput? = nil, bio: ModelStringInput? = nil, status: ModelStringInput? = nil, emoji: ModelStringInput? = nil, owner: ModelStringInput? = nil, hair: ModelStringInput? = nil, eye: ModelStringInput? = nil, height: ModelStringInput? = nil, phoneNum: ModelStringInput? = nil, and: [ModelProfileConditionInput?]? = nil, or: [ModelProfileConditionInput?]? = nil, not: ModelProfileConditionInput? = nil) {
    graphQLMap = ["firstname": firstname, "lastname": lastname, "idcode": idcode, "userType": userType, "bio": bio, "status": status, "emoji": emoji, "owner": owner, "hair": hair, "eye": eye, "height": height, "phoneNum": phoneNum, "and": and, "or": or, "not": not]
  }

  public var firstname: ModelStringInput? {
    get {
      return graphQLMap["firstname"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "firstname")
    }
  }

  public var lastname: ModelStringInput? {
    get {
      return graphQLMap["lastname"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "lastname")
    }
  }

  public var idcode: ModelStringInput? {
    get {
      return graphQLMap["idcode"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "idcode")
    }
  }

  public var userType: ModelUserEnumInput? {
    get {
      return graphQLMap["userType"] as! ModelUserEnumInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "userType")
    }
  }

  public var bio: ModelStringInput? {
    get {
      return graphQLMap["bio"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "bio")
    }
  }

  public var status: ModelStringInput? {
    get {
      return graphQLMap["status"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "status")
    }
  }

  public var emoji: ModelStringInput? {
    get {
      return graphQLMap["emoji"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "emoji")
    }
  }

  public var owner: ModelStringInput? {
    get {
      return graphQLMap["owner"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "owner")
    }
  }

  public var hair: ModelStringInput? {
    get {
      return graphQLMap["hair"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "hair")
    }
  }

  public var eye: ModelStringInput? {
    get {
      return graphQLMap["eye"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "eye")
    }
  }

  public var height: ModelStringInput? {
    get {
      return graphQLMap["height"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "height")
    }
  }

  public var phoneNum: ModelStringInput? {
    get {
      return graphQLMap["phoneNum"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "phoneNum")
    }
  }

  public var and: [ModelProfileConditionInput?]? {
    get {
      return graphQLMap["and"] as! [ModelProfileConditionInput?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "and")
    }
  }

  public var or: [ModelProfileConditionInput?]? {
    get {
      return graphQLMap["or"] as! [ModelProfileConditionInput?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "or")
    }
  }

  public var not: ModelProfileConditionInput? {
    get {
      return graphQLMap["not"] as! ModelProfileConditionInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "not")
    }
  }
}

public struct ModelUserEnumInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(eq: UserEnum? = nil, ne: UserEnum? = nil) {
    graphQLMap = ["eq": eq, "ne": ne]
  }

  public var eq: UserEnum? {
    get {
      return graphQLMap["eq"] as! UserEnum?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "eq")
    }
  }

  public var ne: UserEnum? {
    get {
      return graphQLMap["ne"] as! UserEnum?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "ne")
    }
  }
}

public enum GroupTypeEnum: RawRepresentable, Equatable, JSONDecodable, JSONEncodable {
  public typealias RawValue = String
  case residence
  case guest
  /// Auto generated constant for unknown enum values
  case unknown(RawValue)

  public init?(rawValue: RawValue) {
    switch rawValue {
      case "RESIDENCE": self = .residence
      case "GUEST": self = .guest
      default: self = .unknown(rawValue)
    }
  }

  public var rawValue: RawValue {
    switch self {
      case .residence: return "RESIDENCE"
      case .guest: return "GUEST"
      case .unknown(let value): return value
    }
  }

  public static func == (lhs: GroupTypeEnum, rhs: GroupTypeEnum) -> Bool {
    switch (lhs, rhs) {
      case (.residence, .residence): return true
      case (.guest, .guest): return true
      case (.unknown(let lhsValue), .unknown(let rhsValue)): return lhsValue == rhsValue
      default: return false
    }
  }
}

public struct UpdateProfileInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(id: GraphQLID, firstname: String? = nil, lastname: String? = nil, idcode: String? = nil, userType: UserEnum? = nil, bio: String? = nil, status: String? = nil, emoji: String? = nil, profilePic: S3ObjectInput? = nil, owner: String? = nil, hair: String? = nil, eye: String? = nil, height: String? = nil, phoneNum: String? = nil) {
    graphQLMap = ["id": id, "firstname": firstname, "lastname": lastname, "idcode": idcode, "userType": userType, "bio": bio, "status": status, "emoji": emoji, "profilePic": profilePic, "owner": owner, "hair": hair, "eye": eye, "height": height, "phoneNum": phoneNum]
  }

  public var id: GraphQLID {
    get {
      return graphQLMap["id"] as! GraphQLID
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "id")
    }
  }

  public var firstname: String? {
    get {
      return graphQLMap["firstname"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "firstname")
    }
  }

  public var lastname: String? {
    get {
      return graphQLMap["lastname"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "lastname")
    }
  }

  public var idcode: String? {
    get {
      return graphQLMap["idcode"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "idcode")
    }
  }

  public var userType: UserEnum? {
    get {
      return graphQLMap["userType"] as! UserEnum?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "userType")
    }
  }

  public var bio: String? {
    get {
      return graphQLMap["bio"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "bio")
    }
  }

  public var status: String? {
    get {
      return graphQLMap["status"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "status")
    }
  }

  public var emoji: String? {
    get {
      return graphQLMap["emoji"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "emoji")
    }
  }

  public var profilePic: S3ObjectInput? {
    get {
      return graphQLMap["profilePic"] as! S3ObjectInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "profilePic")
    }
  }

  public var owner: String? {
    get {
      return graphQLMap["owner"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "owner")
    }
  }

  public var hair: String? {
    get {
      return graphQLMap["hair"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "hair")
    }
  }

  public var eye: String? {
    get {
      return graphQLMap["eye"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "eye")
    }
  }

  public var height: String? {
    get {
      return graphQLMap["height"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "height")
    }
  }

  public var phoneNum: String? {
    get {
      return graphQLMap["phoneNum"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "phoneNum")
    }
  }
}

public struct DeleteProfileInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(id: GraphQLID) {
    graphQLMap = ["id": id]
  }

  public var id: GraphQLID {
    get {
      return graphQLMap["id"] as! GraphQLID
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "id")
    }
  }
}

public struct CreateCardOwnerInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(id: GraphQLID? = nil, idcode: String, profileId: GraphQLID, idpic: S3ObjectInput? = nil, idcardType: IdCardTypeEnum? = nil, owner: String? = nil) {
    graphQLMap = ["id": id, "idcode": idcode, "profileID": profileId, "idpic": idpic, "idcardType": idcardType, "owner": owner]
  }

  public var id: GraphQLID? {
    get {
      return graphQLMap["id"] as! GraphQLID?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "id")
    }
  }

  public var idcode: String {
    get {
      return graphQLMap["idcode"] as! String
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "idcode")
    }
  }

  public var profileId: GraphQLID {
    get {
      return graphQLMap["profileID"] as! GraphQLID
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "profileID")
    }
  }

  public var idpic: S3ObjectInput? {
    get {
      return graphQLMap["idpic"] as! S3ObjectInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "idpic")
    }
  }

  public var idcardType: IdCardTypeEnum? {
    get {
      return graphQLMap["idcardType"] as! IdCardTypeEnum?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "idcardType")
    }
  }

  public var owner: String? {
    get {
      return graphQLMap["owner"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "owner")
    }
  }
}

public enum IdCardTypeEnum: RawRepresentable, Equatable, JSONDecodable, JSONEncodable {
  public typealias RawValue = String
  case allAccessId
  case restrictedAccessId
  case allAccessPunchcardId
  case restrictedAccessPunchcardId
  case guest
  /// Auto generated constant for unknown enum values
  case unknown(RawValue)

  public init?(rawValue: RawValue) {
    switch rawValue {
      case "ALL_ACCESS_ID": self = .allAccessId
      case "RESTRICTED_ACCESS_ID": self = .restrictedAccessId
      case "ALL_ACCESS_PUNCHCARD_ID": self = .allAccessPunchcardId
      case "RESTRICTED_ACCESS_PUNCHCARD_ID": self = .restrictedAccessPunchcardId
      case "GUEST": self = .guest
      default: self = .unknown(rawValue)
    }
  }

  public var rawValue: RawValue {
    switch self {
      case .allAccessId: return "ALL_ACCESS_ID"
      case .restrictedAccessId: return "RESTRICTED_ACCESS_ID"
      case .allAccessPunchcardId: return "ALL_ACCESS_PUNCHCARD_ID"
      case .restrictedAccessPunchcardId: return "RESTRICTED_ACCESS_PUNCHCARD_ID"
      case .guest: return "GUEST"
      case .unknown(let value): return value
    }
  }

  public static func == (lhs: IdCardTypeEnum, rhs: IdCardTypeEnum) -> Bool {
    switch (lhs, rhs) {
      case (.allAccessId, .allAccessId): return true
      case (.restrictedAccessId, .restrictedAccessId): return true
      case (.allAccessPunchcardId, .allAccessPunchcardId): return true
      case (.restrictedAccessPunchcardId, .restrictedAccessPunchcardId): return true
      case (.guest, .guest): return true
      case (.unknown(let lhsValue), .unknown(let rhsValue)): return lhsValue == rhsValue
      default: return false
    }
  }
}

public struct ModelCardOwnerConditionInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(profileId: ModelIDInput? = nil, idcardType: ModelIdCardTypeEnumInput? = nil, and: [ModelCardOwnerConditionInput?]? = nil, or: [ModelCardOwnerConditionInput?]? = nil, not: ModelCardOwnerConditionInput? = nil) {
    graphQLMap = ["profileID": profileId, "idcardType": idcardType, "and": and, "or": or, "not": not]
  }

  public var profileId: ModelIDInput? {
    get {
      return graphQLMap["profileID"] as! ModelIDInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "profileID")
    }
  }

  public var idcardType: ModelIdCardTypeEnumInput? {
    get {
      return graphQLMap["idcardType"] as! ModelIdCardTypeEnumInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "idcardType")
    }
  }

  public var and: [ModelCardOwnerConditionInput?]? {
    get {
      return graphQLMap["and"] as! [ModelCardOwnerConditionInput?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "and")
    }
  }

  public var or: [ModelCardOwnerConditionInput?]? {
    get {
      return graphQLMap["or"] as! [ModelCardOwnerConditionInput?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "or")
    }
  }

  public var not: ModelCardOwnerConditionInput? {
    get {
      return graphQLMap["not"] as! ModelCardOwnerConditionInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "not")
    }
  }
}

public struct ModelIDInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(ne: GraphQLID? = nil, eq: GraphQLID? = nil, le: GraphQLID? = nil, lt: GraphQLID? = nil, ge: GraphQLID? = nil, gt: GraphQLID? = nil, contains: GraphQLID? = nil, notContains: GraphQLID? = nil, between: [GraphQLID?]? = nil, beginsWith: GraphQLID? = nil, attributeExists: Bool? = nil, attributeType: ModelAttributeTypes? = nil, size: ModelSizeInput? = nil) {
    graphQLMap = ["ne": ne, "eq": eq, "le": le, "lt": lt, "ge": ge, "gt": gt, "contains": contains, "notContains": notContains, "between": between, "beginsWith": beginsWith, "attributeExists": attributeExists, "attributeType": attributeType, "size": size]
  }

  public var ne: GraphQLID? {
    get {
      return graphQLMap["ne"] as! GraphQLID?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "ne")
    }
  }

  public var eq: GraphQLID? {
    get {
      return graphQLMap["eq"] as! GraphQLID?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "eq")
    }
  }

  public var le: GraphQLID? {
    get {
      return graphQLMap["le"] as! GraphQLID?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "le")
    }
  }

  public var lt: GraphQLID? {
    get {
      return graphQLMap["lt"] as! GraphQLID?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "lt")
    }
  }

  public var ge: GraphQLID? {
    get {
      return graphQLMap["ge"] as! GraphQLID?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "ge")
    }
  }

  public var gt: GraphQLID? {
    get {
      return graphQLMap["gt"] as! GraphQLID?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "gt")
    }
  }

  public var contains: GraphQLID? {
    get {
      return graphQLMap["contains"] as! GraphQLID?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "contains")
    }
  }

  public var notContains: GraphQLID? {
    get {
      return graphQLMap["notContains"] as! GraphQLID?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "notContains")
    }
  }

  public var between: [GraphQLID?]? {
    get {
      return graphQLMap["between"] as! [GraphQLID?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "between")
    }
  }

  public var beginsWith: GraphQLID? {
    get {
      return graphQLMap["beginsWith"] as! GraphQLID?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "beginsWith")
    }
  }

  public var attributeExists: Bool? {
    get {
      return graphQLMap["attributeExists"] as! Bool?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "attributeExists")
    }
  }

  public var attributeType: ModelAttributeTypes? {
    get {
      return graphQLMap["attributeType"] as! ModelAttributeTypes?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "attributeType")
    }
  }

  public var size: ModelSizeInput? {
    get {
      return graphQLMap["size"] as! ModelSizeInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "size")
    }
  }
}

public struct ModelIdCardTypeEnumInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(eq: IdCardTypeEnum? = nil, ne: IdCardTypeEnum? = nil) {
    graphQLMap = ["eq": eq, "ne": ne]
  }

  public var eq: IdCardTypeEnum? {
    get {
      return graphQLMap["eq"] as! IdCardTypeEnum?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "eq")
    }
  }

  public var ne: IdCardTypeEnum? {
    get {
      return graphQLMap["ne"] as! IdCardTypeEnum?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "ne")
    }
  }
}

public struct UpdateCardOwnerInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(id: GraphQLID, idcode: String, profileId: GraphQLID? = nil, idpic: S3ObjectInput? = nil, idcardType: IdCardTypeEnum? = nil, owner: String? = nil) {
    graphQLMap = ["id": id, "idcode": idcode, "profileID": profileId, "idpic": idpic, "idcardType": idcardType, "owner": owner]
  }

  public var id: GraphQLID {
    get {
      return graphQLMap["id"] as! GraphQLID
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "id")
    }
  }

  public var idcode: String {
    get {
      return graphQLMap["idcode"] as! String
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "idcode")
    }
  }

  public var profileId: GraphQLID? {
    get {
      return graphQLMap["profileID"] as! GraphQLID?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "profileID")
    }
  }

  public var idpic: S3ObjectInput? {
    get {
      return graphQLMap["idpic"] as! S3ObjectInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "idpic")
    }
  }

  public var idcardType: IdCardTypeEnum? {
    get {
      return graphQLMap["idcardType"] as! IdCardTypeEnum?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "idcardType")
    }
  }

  public var owner: String? {
    get {
      return graphQLMap["owner"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "owner")
    }
  }
}

public struct DeleteCardOwnerInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(id: GraphQLID, idcode: String) {
    graphQLMap = ["id": id, "idcode": idcode]
  }

  public var id: GraphQLID {
    get {
      return graphQLMap["id"] as! GraphQLID
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "id")
    }
  }

  public var idcode: String {
    get {
      return graphQLMap["idcode"] as! String
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "idcode")
    }
  }
}

public struct CreateUserGroupInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(id: GraphQLID? = nil, groupType: GroupTypeEnum, owner: String? = nil) {
    graphQLMap = ["id": id, "groupType": groupType, "owner": owner]
  }

  public var id: GraphQLID? {
    get {
      return graphQLMap["id"] as! GraphQLID?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "id")
    }
  }

  public var groupType: GroupTypeEnum {
    get {
      return graphQLMap["groupType"] as! GroupTypeEnum
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "groupType")
    }
  }

  public var owner: String? {
    get {
      return graphQLMap["owner"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "owner")
    }
  }
}

public struct ModelUserGroupConditionInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(groupType: ModelGroupTypeEnumInput? = nil, owner: ModelStringInput? = nil, and: [ModelUserGroupConditionInput?]? = nil, or: [ModelUserGroupConditionInput?]? = nil, not: ModelUserGroupConditionInput? = nil) {
    graphQLMap = ["groupType": groupType, "owner": owner, "and": and, "or": or, "not": not]
  }

  public var groupType: ModelGroupTypeEnumInput? {
    get {
      return graphQLMap["groupType"] as! ModelGroupTypeEnumInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "groupType")
    }
  }

  public var owner: ModelStringInput? {
    get {
      return graphQLMap["owner"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "owner")
    }
  }

  public var and: [ModelUserGroupConditionInput?]? {
    get {
      return graphQLMap["and"] as! [ModelUserGroupConditionInput?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "and")
    }
  }

  public var or: [ModelUserGroupConditionInput?]? {
    get {
      return graphQLMap["or"] as! [ModelUserGroupConditionInput?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "or")
    }
  }

  public var not: ModelUserGroupConditionInput? {
    get {
      return graphQLMap["not"] as! ModelUserGroupConditionInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "not")
    }
  }
}

public struct ModelGroupTypeEnumInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(eq: GroupTypeEnum? = nil, ne: GroupTypeEnum? = nil) {
    graphQLMap = ["eq": eq, "ne": ne]
  }

  public var eq: GroupTypeEnum? {
    get {
      return graphQLMap["eq"] as! GroupTypeEnum?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "eq")
    }
  }

  public var ne: GroupTypeEnum? {
    get {
      return graphQLMap["ne"] as! GroupTypeEnum?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "ne")
    }
  }
}

public struct UpdateUserGroupInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(id: GraphQLID, groupType: GroupTypeEnum? = nil, owner: String? = nil) {
    graphQLMap = ["id": id, "groupType": groupType, "owner": owner]
  }

  public var id: GraphQLID {
    get {
      return graphQLMap["id"] as! GraphQLID
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "id")
    }
  }

  public var groupType: GroupTypeEnum? {
    get {
      return graphQLMap["groupType"] as! GroupTypeEnum?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "groupType")
    }
  }

  public var owner: String? {
    get {
      return graphQLMap["owner"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "owner")
    }
  }
}

public struct DeleteUserGroupInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(id: GraphQLID) {
    graphQLMap = ["id": id]
  }

  public var id: GraphQLID {
    get {
      return graphQLMap["id"] as! GraphQLID
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "id")
    }
  }
}

public struct CreateDriversLicenseInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(id: GraphQLID? = nil, rawDlData: String? = nil, owner: String? = nil) {
    graphQLMap = ["id": id, "rawDLData": rawDlData, "owner": owner]
  }

  public var id: GraphQLID? {
    get {
      return graphQLMap["id"] as! GraphQLID?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "id")
    }
  }

  public var rawDlData: String? {
    get {
      return graphQLMap["rawDLData"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "rawDLData")
    }
  }

  public var owner: String? {
    get {
      return graphQLMap["owner"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "owner")
    }
  }
}

public struct ModelDriversLicenseConditionInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(rawDlData: ModelStringInput? = nil, and: [ModelDriversLicenseConditionInput?]? = nil, or: [ModelDriversLicenseConditionInput?]? = nil, not: ModelDriversLicenseConditionInput? = nil) {
    graphQLMap = ["rawDLData": rawDlData, "and": and, "or": or, "not": not]
  }

  public var rawDlData: ModelStringInput? {
    get {
      return graphQLMap["rawDLData"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "rawDLData")
    }
  }

  public var and: [ModelDriversLicenseConditionInput?]? {
    get {
      return graphQLMap["and"] as! [ModelDriversLicenseConditionInput?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "and")
    }
  }

  public var or: [ModelDriversLicenseConditionInput?]? {
    get {
      return graphQLMap["or"] as! [ModelDriversLicenseConditionInput?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "or")
    }
  }

  public var not: ModelDriversLicenseConditionInput? {
    get {
      return graphQLMap["not"] as! ModelDriversLicenseConditionInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "not")
    }
  }
}

public struct UpdateDriversLicenseInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(id: GraphQLID, rawDlData: String? = nil, owner: String? = nil) {
    graphQLMap = ["id": id, "rawDLData": rawDlData, "owner": owner]
  }

  public var id: GraphQLID {
    get {
      return graphQLMap["id"] as! GraphQLID
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "id")
    }
  }

  public var rawDlData: String? {
    get {
      return graphQLMap["rawDLData"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "rawDLData")
    }
  }

  public var owner: String? {
    get {
      return graphQLMap["owner"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "owner")
    }
  }
}

public struct DeleteDriversLicenseInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(id: GraphQLID) {
    graphQLMap = ["id": id]
  }

  public var id: GraphQLID {
    get {
      return graphQLMap["id"] as! GraphQLID
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "id")
    }
  }
}

public struct ModelAddressFilterInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(id: ModelIDInput? = nil, addrLine1: ModelStringInput? = nil, addrLine2: ModelStringInput? = nil, zipcode: ModelStringInput? = nil, city: ModelStringInput? = nil, state: ModelStringInput? = nil, owner: ModelStringInput? = nil, and: [ModelAddressFilterInput?]? = nil, or: [ModelAddressFilterInput?]? = nil, not: ModelAddressFilterInput? = nil) {
    graphQLMap = ["id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "and": and, "or": or, "not": not]
  }

  public var id: ModelIDInput? {
    get {
      return graphQLMap["id"] as! ModelIDInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "id")
    }
  }

  public var addrLine1: ModelStringInput? {
    get {
      return graphQLMap["addrLine1"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "addrLine1")
    }
  }

  public var addrLine2: ModelStringInput? {
    get {
      return graphQLMap["addrLine2"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "addrLine2")
    }
  }

  public var zipcode: ModelStringInput? {
    get {
      return graphQLMap["zipcode"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "zipcode")
    }
  }

  public var city: ModelStringInput? {
    get {
      return graphQLMap["city"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "city")
    }
  }

  public var state: ModelStringInput? {
    get {
      return graphQLMap["state"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "state")
    }
  }

  public var owner: ModelStringInput? {
    get {
      return graphQLMap["owner"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "owner")
    }
  }

  public var and: [ModelAddressFilterInput?]? {
    get {
      return graphQLMap["and"] as! [ModelAddressFilterInput?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "and")
    }
  }

  public var or: [ModelAddressFilterInput?]? {
    get {
      return graphQLMap["or"] as! [ModelAddressFilterInput?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "or")
    }
  }

  public var not: ModelAddressFilterInput? {
    get {
      return graphQLMap["not"] as! ModelAddressFilterInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "not")
    }
  }
}

public struct ModelProfileFilterInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(id: ModelIDInput? = nil, firstname: ModelStringInput? = nil, lastname: ModelStringInput? = nil, idcode: ModelStringInput? = nil, userType: ModelUserEnumInput? = nil, bio: ModelStringInput? = nil, status: ModelStringInput? = nil, emoji: ModelStringInput? = nil, owner: ModelStringInput? = nil, hair: ModelStringInput? = nil, eye: ModelStringInput? = nil, height: ModelStringInput? = nil, phoneNum: ModelStringInput? = nil, and: [ModelProfileFilterInput?]? = nil, or: [ModelProfileFilterInput?]? = nil, not: ModelProfileFilterInput? = nil) {
    graphQLMap = ["id": id, "firstname": firstname, "lastname": lastname, "idcode": idcode, "userType": userType, "bio": bio, "status": status, "emoji": emoji, "owner": owner, "hair": hair, "eye": eye, "height": height, "phoneNum": phoneNum, "and": and, "or": or, "not": not]
  }

  public var id: ModelIDInput? {
    get {
      return graphQLMap["id"] as! ModelIDInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "id")
    }
  }

  public var firstname: ModelStringInput? {
    get {
      return graphQLMap["firstname"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "firstname")
    }
  }

  public var lastname: ModelStringInput? {
    get {
      return graphQLMap["lastname"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "lastname")
    }
  }

  public var idcode: ModelStringInput? {
    get {
      return graphQLMap["idcode"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "idcode")
    }
  }

  public var userType: ModelUserEnumInput? {
    get {
      return graphQLMap["userType"] as! ModelUserEnumInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "userType")
    }
  }

  public var bio: ModelStringInput? {
    get {
      return graphQLMap["bio"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "bio")
    }
  }

  public var status: ModelStringInput? {
    get {
      return graphQLMap["status"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "status")
    }
  }

  public var emoji: ModelStringInput? {
    get {
      return graphQLMap["emoji"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "emoji")
    }
  }

  public var owner: ModelStringInput? {
    get {
      return graphQLMap["owner"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "owner")
    }
  }

  public var hair: ModelStringInput? {
    get {
      return graphQLMap["hair"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "hair")
    }
  }

  public var eye: ModelStringInput? {
    get {
      return graphQLMap["eye"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "eye")
    }
  }

  public var height: ModelStringInput? {
    get {
      return graphQLMap["height"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "height")
    }
  }

  public var phoneNum: ModelStringInput? {
    get {
      return graphQLMap["phoneNum"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "phoneNum")
    }
  }

  public var and: [ModelProfileFilterInput?]? {
    get {
      return graphQLMap["and"] as! [ModelProfileFilterInput?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "and")
    }
  }

  public var or: [ModelProfileFilterInput?]? {
    get {
      return graphQLMap["or"] as! [ModelProfileFilterInput?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "or")
    }
  }

  public var not: ModelProfileFilterInput? {
    get {
      return graphQLMap["not"] as! ModelProfileFilterInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "not")
    }
  }
}

public enum ModelSortDirection: RawRepresentable, Equatable, JSONDecodable, JSONEncodable {
  public typealias RawValue = String
  case asc
  case desc
  /// Auto generated constant for unknown enum values
  case unknown(RawValue)

  public init?(rawValue: RawValue) {
    switch rawValue {
      case "ASC": self = .asc
      case "DESC": self = .desc
      default: self = .unknown(rawValue)
    }
  }

  public var rawValue: RawValue {
    switch self {
      case .asc: return "ASC"
      case .desc: return "DESC"
      case .unknown(let value): return value
    }
  }

  public static func == (lhs: ModelSortDirection, rhs: ModelSortDirection) -> Bool {
    switch (lhs, rhs) {
      case (.asc, .asc): return true
      case (.desc, .desc): return true
      case (.unknown(let lhsValue), .unknown(let rhsValue)): return lhsValue == rhsValue
      default: return false
    }
  }
}

public struct ModelStringKeyConditionInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(eq: String? = nil, le: String? = nil, lt: String? = nil, ge: String? = nil, gt: String? = nil, between: [String?]? = nil, beginsWith: String? = nil) {
    graphQLMap = ["eq": eq, "le": le, "lt": lt, "ge": ge, "gt": gt, "between": between, "beginsWith": beginsWith]
  }

  public var eq: String? {
    get {
      return graphQLMap["eq"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "eq")
    }
  }

  public var le: String? {
    get {
      return graphQLMap["le"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "le")
    }
  }

  public var lt: String? {
    get {
      return graphQLMap["lt"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "lt")
    }
  }

  public var ge: String? {
    get {
      return graphQLMap["ge"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "ge")
    }
  }

  public var gt: String? {
    get {
      return graphQLMap["gt"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "gt")
    }
  }

  public var between: [String?]? {
    get {
      return graphQLMap["between"] as! [String?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "between")
    }
  }

  public var beginsWith: String? {
    get {
      return graphQLMap["beginsWith"] as! String?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "beginsWith")
    }
  }
}

public struct ModelCardOwnerFilterInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(id: ModelIDInput? = nil, idcode: ModelStringInput? = nil, profileId: ModelIDInput? = nil, idcardType: ModelIdCardTypeEnumInput? = nil, owner: ModelStringInput? = nil, and: [ModelCardOwnerFilterInput?]? = nil, or: [ModelCardOwnerFilterInput?]? = nil, not: ModelCardOwnerFilterInput? = nil) {
    graphQLMap = ["id": id, "idcode": idcode, "profileID": profileId, "idcardType": idcardType, "owner": owner, "and": and, "or": or, "not": not]
  }

  public var id: ModelIDInput? {
    get {
      return graphQLMap["id"] as! ModelIDInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "id")
    }
  }

  public var idcode: ModelStringInput? {
    get {
      return graphQLMap["idcode"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "idcode")
    }
  }

  public var profileId: ModelIDInput? {
    get {
      return graphQLMap["profileID"] as! ModelIDInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "profileID")
    }
  }

  public var idcardType: ModelIdCardTypeEnumInput? {
    get {
      return graphQLMap["idcardType"] as! ModelIdCardTypeEnumInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "idcardType")
    }
  }

  public var owner: ModelStringInput? {
    get {
      return graphQLMap["owner"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "owner")
    }
  }

  public var and: [ModelCardOwnerFilterInput?]? {
    get {
      return graphQLMap["and"] as! [ModelCardOwnerFilterInput?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "and")
    }
  }

  public var or: [ModelCardOwnerFilterInput?]? {
    get {
      return graphQLMap["or"] as! [ModelCardOwnerFilterInput?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "or")
    }
  }

  public var not: ModelCardOwnerFilterInput? {
    get {
      return graphQLMap["not"] as! ModelCardOwnerFilterInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "not")
    }
  }
}

public struct ModelUserGroupFilterInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(id: ModelIDInput? = nil, groupType: ModelGroupTypeEnumInput? = nil, owner: ModelStringInput? = nil, and: [ModelUserGroupFilterInput?]? = nil, or: [ModelUserGroupFilterInput?]? = nil, not: ModelUserGroupFilterInput? = nil) {
    graphQLMap = ["id": id, "groupType": groupType, "owner": owner, "and": and, "or": or, "not": not]
  }

  public var id: ModelIDInput? {
    get {
      return graphQLMap["id"] as! ModelIDInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "id")
    }
  }

  public var groupType: ModelGroupTypeEnumInput? {
    get {
      return graphQLMap["groupType"] as! ModelGroupTypeEnumInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "groupType")
    }
  }

  public var owner: ModelStringInput? {
    get {
      return graphQLMap["owner"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "owner")
    }
  }

  public var and: [ModelUserGroupFilterInput?]? {
    get {
      return graphQLMap["and"] as! [ModelUserGroupFilterInput?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "and")
    }
  }

  public var or: [ModelUserGroupFilterInput?]? {
    get {
      return graphQLMap["or"] as! [ModelUserGroupFilterInput?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "or")
    }
  }

  public var not: ModelUserGroupFilterInput? {
    get {
      return graphQLMap["not"] as! ModelUserGroupFilterInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "not")
    }
  }
}

public struct ModelDriversLicenseFilterInput: GraphQLMapConvertible {
  public var graphQLMap: GraphQLMap

  public init(id: ModelIDInput? = nil, rawDlData: ModelStringInput? = nil, owner: ModelStringInput? = nil, and: [ModelDriversLicenseFilterInput?]? = nil, or: [ModelDriversLicenseFilterInput?]? = nil, not: ModelDriversLicenseFilterInput? = nil) {
    graphQLMap = ["id": id, "rawDLData": rawDlData, "owner": owner, "and": and, "or": or, "not": not]
  }

  public var id: ModelIDInput? {
    get {
      return graphQLMap["id"] as! ModelIDInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "id")
    }
  }

  public var rawDlData: ModelStringInput? {
    get {
      return graphQLMap["rawDLData"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "rawDLData")
    }
  }

  public var owner: ModelStringInput? {
    get {
      return graphQLMap["owner"] as! ModelStringInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "owner")
    }
  }

  public var and: [ModelDriversLicenseFilterInput?]? {
    get {
      return graphQLMap["and"] as! [ModelDriversLicenseFilterInput?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "and")
    }
  }

  public var or: [ModelDriversLicenseFilterInput?]? {
    get {
      return graphQLMap["or"] as! [ModelDriversLicenseFilterInput?]?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "or")
    }
  }

  public var not: ModelDriversLicenseFilterInput? {
    get {
      return graphQLMap["not"] as! ModelDriversLicenseFilterInput?
    }
    set {
      graphQLMap.updateValue(newValue, forKey: "not")
    }
  }
}

public final class CreateAddressMutation: GraphQLMutation {
  public static let operationString =
    "mutation CreateAddress($input: CreateAddressInput!, $condition: ModelAddressConditionInput) {\n  createAddress(input: $input, condition: $condition) {\n    __typename\n    id\n    addrLine1\n    addrLine2\n    zipcode\n    city\n    state\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public var input: CreateAddressInput
  public var condition: ModelAddressConditionInput?

  public init(input: CreateAddressInput, condition: ModelAddressConditionInput? = nil) {
    self.input = input
    self.condition = condition
  }

  public var variables: GraphQLMap? {
    return ["input": input, "condition": condition]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Mutation"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("createAddress", arguments: ["input": GraphQLVariable("input"), "condition": GraphQLVariable("condition")], type: .object(CreateAddress.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(createAddress: CreateAddress? = nil) {
      self.init(snapshot: ["__typename": "Mutation", "createAddress": createAddress.flatMap { $0.snapshot }])
    }

    public var createAddress: CreateAddress? {
      get {
        return (snapshot["createAddress"] as? Snapshot).flatMap { CreateAddress(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "createAddress")
      }
    }

    public struct CreateAddress: GraphQLSelectionSet {
      public static let possibleTypes = ["Address"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("addrLine1", type: .scalar(String.self)),
        GraphQLField("addrLine2", type: .scalar(String.self)),
        GraphQLField("zipcode", type: .scalar(String.self)),
        GraphQLField("city", type: .scalar(String.self)),
        GraphQLField("state", type: .scalar(String.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var addrLine1: String? {
        get {
          return snapshot["addrLine1"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "addrLine1")
        }
      }

      public var addrLine2: String? {
        get {
          return snapshot["addrLine2"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "addrLine2")
        }
      }

      public var zipcode: String? {
        get {
          return snapshot["zipcode"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "zipcode")
        }
      }

      public var city: String? {
        get {
          return snapshot["city"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "city")
        }
      }

      public var state: String? {
        get {
          return snapshot["state"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "state")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public final class UpdateAddressMutation: GraphQLMutation {
  public static let operationString =
    "mutation UpdateAddress($input: UpdateAddressInput!, $condition: ModelAddressConditionInput) {\n  updateAddress(input: $input, condition: $condition) {\n    __typename\n    id\n    addrLine1\n    addrLine2\n    zipcode\n    city\n    state\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public var input: UpdateAddressInput
  public var condition: ModelAddressConditionInput?

  public init(input: UpdateAddressInput, condition: ModelAddressConditionInput? = nil) {
    self.input = input
    self.condition = condition
  }

  public var variables: GraphQLMap? {
    return ["input": input, "condition": condition]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Mutation"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("updateAddress", arguments: ["input": GraphQLVariable("input"), "condition": GraphQLVariable("condition")], type: .object(UpdateAddress.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(updateAddress: UpdateAddress? = nil) {
      self.init(snapshot: ["__typename": "Mutation", "updateAddress": updateAddress.flatMap { $0.snapshot }])
    }

    public var updateAddress: UpdateAddress? {
      get {
        return (snapshot["updateAddress"] as? Snapshot).flatMap { UpdateAddress(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "updateAddress")
      }
    }

    public struct UpdateAddress: GraphQLSelectionSet {
      public static let possibleTypes = ["Address"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("addrLine1", type: .scalar(String.self)),
        GraphQLField("addrLine2", type: .scalar(String.self)),
        GraphQLField("zipcode", type: .scalar(String.self)),
        GraphQLField("city", type: .scalar(String.self)),
        GraphQLField("state", type: .scalar(String.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var addrLine1: String? {
        get {
          return snapshot["addrLine1"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "addrLine1")
        }
      }

      public var addrLine2: String? {
        get {
          return snapshot["addrLine2"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "addrLine2")
        }
      }

      public var zipcode: String? {
        get {
          return snapshot["zipcode"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "zipcode")
        }
      }

      public var city: String? {
        get {
          return snapshot["city"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "city")
        }
      }

      public var state: String? {
        get {
          return snapshot["state"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "state")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public final class DeleteAddressMutation: GraphQLMutation {
  public static let operationString =
    "mutation DeleteAddress($input: DeleteAddressInput!, $condition: ModelAddressConditionInput) {\n  deleteAddress(input: $input, condition: $condition) {\n    __typename\n    id\n    addrLine1\n    addrLine2\n    zipcode\n    city\n    state\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public var input: DeleteAddressInput
  public var condition: ModelAddressConditionInput?

  public init(input: DeleteAddressInput, condition: ModelAddressConditionInput? = nil) {
    self.input = input
    self.condition = condition
  }

  public var variables: GraphQLMap? {
    return ["input": input, "condition": condition]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Mutation"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("deleteAddress", arguments: ["input": GraphQLVariable("input"), "condition": GraphQLVariable("condition")], type: .object(DeleteAddress.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(deleteAddress: DeleteAddress? = nil) {
      self.init(snapshot: ["__typename": "Mutation", "deleteAddress": deleteAddress.flatMap { $0.snapshot }])
    }

    public var deleteAddress: DeleteAddress? {
      get {
        return (snapshot["deleteAddress"] as? Snapshot).flatMap { DeleteAddress(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "deleteAddress")
      }
    }

    public struct DeleteAddress: GraphQLSelectionSet {
      public static let possibleTypes = ["Address"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("addrLine1", type: .scalar(String.self)),
        GraphQLField("addrLine2", type: .scalar(String.self)),
        GraphQLField("zipcode", type: .scalar(String.self)),
        GraphQLField("city", type: .scalar(String.self)),
        GraphQLField("state", type: .scalar(String.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var addrLine1: String? {
        get {
          return snapshot["addrLine1"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "addrLine1")
        }
      }

      public var addrLine2: String? {
        get {
          return snapshot["addrLine2"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "addrLine2")
        }
      }

      public var zipcode: String? {
        get {
          return snapshot["zipcode"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "zipcode")
        }
      }

      public var city: String? {
        get {
          return snapshot["city"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "city")
        }
      }

      public var state: String? {
        get {
          return snapshot["state"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "state")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public final class CreateProfileMutation: GraphQLMutation {
  public static let operationString =
    "mutation CreateProfile($input: CreateProfileInput!, $condition: ModelProfileConditionInput) {\n  createProfile(input: $input, condition: $condition) {\n    __typename\n    id\n    firstname\n    lastname\n    idcode\n    userType\n    bio\n    status\n    emoji\n    profilePic {\n      __typename\n      ...S3Object\n    }\n    owner\n    hair\n    eye\n    height\n    phoneNum\n    addressObj {\n      __typename\n      id\n      addrLine1\n      addrLine2\n      zipcode\n      city\n      state\n      owner\n      createdAt\n      updatedAt\n    }\n    groupObj {\n      __typename\n      id\n      groupType\n      owner\n      createdAt\n      updatedAt\n    }\n    createdAt\n    updatedAt\n  }\n}"

  public static var requestString: String { return operationString.appending(S3Object.fragmentString) }

  public var input: CreateProfileInput
  public var condition: ModelProfileConditionInput?

  public init(input: CreateProfileInput, condition: ModelProfileConditionInput? = nil) {
    self.input = input
    self.condition = condition
  }

  public var variables: GraphQLMap? {
    return ["input": input, "condition": condition]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Mutation"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("createProfile", arguments: ["input": GraphQLVariable("input"), "condition": GraphQLVariable("condition")], type: .object(CreateProfile.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(createProfile: CreateProfile? = nil) {
      self.init(snapshot: ["__typename": "Mutation", "createProfile": createProfile.flatMap { $0.snapshot }])
    }

    public var createProfile: CreateProfile? {
      get {
        return (snapshot["createProfile"] as? Snapshot).flatMap { CreateProfile(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "createProfile")
      }
    }

    public struct CreateProfile: GraphQLSelectionSet {
      public static let possibleTypes = ["Profile"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("firstname", type: .nonNull(.scalar(String.self))),
        GraphQLField("lastname", type: .nonNull(.scalar(String.self))),
        GraphQLField("idcode", type: .scalar(String.self)),
        GraphQLField("userType", type: .scalar(UserEnum.self)),
        GraphQLField("bio", type: .scalar(String.self)),
        GraphQLField("status", type: .scalar(String.self)),
        GraphQLField("emoji", type: .scalar(String.self)),
        GraphQLField("profilePic", type: .object(ProfilePic.selections)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("hair", type: .scalar(String.self)),
        GraphQLField("eye", type: .scalar(String.self)),
        GraphQLField("height", type: .scalar(String.self)),
        GraphQLField("phoneNum", type: .scalar(String.self)),
        GraphQLField("addressObj", type: .object(AddressObj.selections)),
        GraphQLField("groupObj", type: .object(GroupObj.selections)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, firstname: String, lastname: String, idcode: String? = nil, userType: UserEnum? = nil, bio: String? = nil, status: String? = nil, emoji: String? = nil, profilePic: ProfilePic? = nil, owner: String? = nil, hair: String? = nil, eye: String? = nil, height: String? = nil, phoneNum: String? = nil, addressObj: AddressObj? = nil, groupObj: GroupObj? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "Profile", "id": id, "firstname": firstname, "lastname": lastname, "idcode": idcode, "userType": userType, "bio": bio, "status": status, "emoji": emoji, "profilePic": profilePic.flatMap { $0.snapshot }, "owner": owner, "hair": hair, "eye": eye, "height": height, "phoneNum": phoneNum, "addressObj": addressObj.flatMap { $0.snapshot }, "groupObj": groupObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var firstname: String {
        get {
          return snapshot["firstname"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "firstname")
        }
      }

      public var lastname: String {
        get {
          return snapshot["lastname"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "lastname")
        }
      }

      public var idcode: String? {
        get {
          return snapshot["idcode"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcode")
        }
      }

      public var userType: UserEnum? {
        get {
          return snapshot["userType"] as? UserEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "userType")
        }
      }

      public var bio: String? {
        get {
          return snapshot["bio"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "bio")
        }
      }

      public var status: String? {
        get {
          return snapshot["status"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "status")
        }
      }

      public var emoji: String? {
        get {
          return snapshot["emoji"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "emoji")
        }
      }

      public var profilePic: ProfilePic? {
        get {
          return (snapshot["profilePic"] as? Snapshot).flatMap { ProfilePic(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "profilePic")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var hair: String? {
        get {
          return snapshot["hair"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "hair")
        }
      }

      public var eye: String? {
        get {
          return snapshot["eye"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "eye")
        }
      }

      public var height: String? {
        get {
          return snapshot["height"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "height")
        }
      }

      public var phoneNum: String? {
        get {
          return snapshot["phoneNum"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "phoneNum")
        }
      }

      public var addressObj: AddressObj? {
        get {
          return (snapshot["addressObj"] as? Snapshot).flatMap { AddressObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "addressObj")
        }
      }

      public var groupObj: GroupObj? {
        get {
          return (snapshot["groupObj"] as? Snapshot).flatMap { GroupObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "groupObj")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }

      public struct ProfilePic: GraphQLSelectionSet {
        public static let possibleTypes = ["S3Object"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
          GraphQLField("key", type: .nonNull(.scalar(String.self))),
          GraphQLField("region", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(bucket: String, key: String, region: String) {
          self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var bucket: String {
          get {
            return snapshot["bucket"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bucket")
          }
        }

        public var key: String {
          get {
            return snapshot["key"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "key")
          }
        }

        public var region: String {
          get {
            return snapshot["region"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "region")
          }
        }

        public var fragments: Fragments {
          get {
            return Fragments(snapshot: snapshot)
          }
          set {
            snapshot += newValue.snapshot
          }
        }

        public struct Fragments {
          public var snapshot: Snapshot

          public var s3Object: S3Object {
            get {
              return S3Object(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }
        }
      }

      public struct AddressObj: GraphQLSelectionSet {
        public static let possibleTypes = ["Address"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("addrLine1", type: .scalar(String.self)),
          GraphQLField("addrLine2", type: .scalar(String.self)),
          GraphQLField("zipcode", type: .scalar(String.self)),
          GraphQLField("city", type: .scalar(String.self)),
          GraphQLField("state", type: .scalar(String.self)),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var addrLine1: String? {
          get {
            return snapshot["addrLine1"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "addrLine1")
          }
        }

        public var addrLine2: String? {
          get {
            return snapshot["addrLine2"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "addrLine2")
          }
        }

        public var zipcode: String? {
          get {
            return snapshot["zipcode"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "zipcode")
          }
        }

        public var city: String? {
          get {
            return snapshot["city"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "city")
          }
        }

        public var state: String? {
          get {
            return snapshot["state"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "state")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }
      }

      public struct GroupObj: GraphQLSelectionSet {
        public static let possibleTypes = ["UserGroup"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var groupType: GroupTypeEnum {
          get {
            return snapshot["groupType"]! as! GroupTypeEnum
          }
          set {
            snapshot.updateValue(newValue, forKey: "groupType")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }
      }
    }
  }
}

public final class UpdateProfileMutation: GraphQLMutation {
  public static let operationString =
    "mutation UpdateProfile($input: UpdateProfileInput!, $condition: ModelProfileConditionInput) {\n  updateProfile(input: $input, condition: $condition) {\n    __typename\n    id\n    firstname\n    lastname\n    idcode\n    userType\n    bio\n    status\n    emoji\n    profilePic {\n      __typename\n      ...S3Object\n    }\n    owner\n    hair\n    eye\n    height\n    phoneNum\n    addressObj {\n      __typename\n      id\n      addrLine1\n      addrLine2\n      zipcode\n      city\n      state\n      owner\n      createdAt\n      updatedAt\n    }\n    groupObj {\n      __typename\n      id\n      groupType\n      owner\n      createdAt\n      updatedAt\n    }\n    createdAt\n    updatedAt\n  }\n}"

  public static var requestString: String { return operationString.appending(S3Object.fragmentString) }

  public var input: UpdateProfileInput
  public var condition: ModelProfileConditionInput?

  public init(input: UpdateProfileInput, condition: ModelProfileConditionInput? = nil) {
    self.input = input
    self.condition = condition
  }

  public var variables: GraphQLMap? {
    return ["input": input, "condition": condition]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Mutation"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("updateProfile", arguments: ["input": GraphQLVariable("input"), "condition": GraphQLVariable("condition")], type: .object(UpdateProfile.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(updateProfile: UpdateProfile? = nil) {
      self.init(snapshot: ["__typename": "Mutation", "updateProfile": updateProfile.flatMap { $0.snapshot }])
    }

    public var updateProfile: UpdateProfile? {
      get {
        return (snapshot["updateProfile"] as? Snapshot).flatMap { UpdateProfile(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "updateProfile")
      }
    }

    public struct UpdateProfile: GraphQLSelectionSet {
      public static let possibleTypes = ["Profile"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("firstname", type: .nonNull(.scalar(String.self))),
        GraphQLField("lastname", type: .nonNull(.scalar(String.self))),
        GraphQLField("idcode", type: .scalar(String.self)),
        GraphQLField("userType", type: .scalar(UserEnum.self)),
        GraphQLField("bio", type: .scalar(String.self)),
        GraphQLField("status", type: .scalar(String.self)),
        GraphQLField("emoji", type: .scalar(String.self)),
        GraphQLField("profilePic", type: .object(ProfilePic.selections)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("hair", type: .scalar(String.self)),
        GraphQLField("eye", type: .scalar(String.self)),
        GraphQLField("height", type: .scalar(String.self)),
        GraphQLField("phoneNum", type: .scalar(String.self)),
        GraphQLField("addressObj", type: .object(AddressObj.selections)),
        GraphQLField("groupObj", type: .object(GroupObj.selections)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, firstname: String, lastname: String, idcode: String? = nil, userType: UserEnum? = nil, bio: String? = nil, status: String? = nil, emoji: String? = nil, profilePic: ProfilePic? = nil, owner: String? = nil, hair: String? = nil, eye: String? = nil, height: String? = nil, phoneNum: String? = nil, addressObj: AddressObj? = nil, groupObj: GroupObj? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "Profile", "id": id, "firstname": firstname, "lastname": lastname, "idcode": idcode, "userType": userType, "bio": bio, "status": status, "emoji": emoji, "profilePic": profilePic.flatMap { $0.snapshot }, "owner": owner, "hair": hair, "eye": eye, "height": height, "phoneNum": phoneNum, "addressObj": addressObj.flatMap { $0.snapshot }, "groupObj": groupObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var firstname: String {
        get {
          return snapshot["firstname"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "firstname")
        }
      }

      public var lastname: String {
        get {
          return snapshot["lastname"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "lastname")
        }
      }

      public var idcode: String? {
        get {
          return snapshot["idcode"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcode")
        }
      }

      public var userType: UserEnum? {
        get {
          return snapshot["userType"] as? UserEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "userType")
        }
      }

      public var bio: String? {
        get {
          return snapshot["bio"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "bio")
        }
      }

      public var status: String? {
        get {
          return snapshot["status"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "status")
        }
      }

      public var emoji: String? {
        get {
          return snapshot["emoji"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "emoji")
        }
      }

      public var profilePic: ProfilePic? {
        get {
          return (snapshot["profilePic"] as? Snapshot).flatMap { ProfilePic(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "profilePic")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var hair: String? {
        get {
          return snapshot["hair"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "hair")
        }
      }

      public var eye: String? {
        get {
          return snapshot["eye"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "eye")
        }
      }

      public var height: String? {
        get {
          return snapshot["height"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "height")
        }
      }

      public var phoneNum: String? {
        get {
          return snapshot["phoneNum"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "phoneNum")
        }
      }

      public var addressObj: AddressObj? {
        get {
          return (snapshot["addressObj"] as? Snapshot).flatMap { AddressObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "addressObj")
        }
      }

      public var groupObj: GroupObj? {
        get {
          return (snapshot["groupObj"] as? Snapshot).flatMap { GroupObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "groupObj")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }

      public struct ProfilePic: GraphQLSelectionSet {
        public static let possibleTypes = ["S3Object"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
          GraphQLField("key", type: .nonNull(.scalar(String.self))),
          GraphQLField("region", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(bucket: String, key: String, region: String) {
          self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var bucket: String {
          get {
            return snapshot["bucket"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bucket")
          }
        }

        public var key: String {
          get {
            return snapshot["key"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "key")
          }
        }

        public var region: String {
          get {
            return snapshot["region"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "region")
          }
        }

        public var fragments: Fragments {
          get {
            return Fragments(snapshot: snapshot)
          }
          set {
            snapshot += newValue.snapshot
          }
        }

        public struct Fragments {
          public var snapshot: Snapshot

          public var s3Object: S3Object {
            get {
              return S3Object(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }
        }
      }

      public struct AddressObj: GraphQLSelectionSet {
        public static let possibleTypes = ["Address"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("addrLine1", type: .scalar(String.self)),
          GraphQLField("addrLine2", type: .scalar(String.self)),
          GraphQLField("zipcode", type: .scalar(String.self)),
          GraphQLField("city", type: .scalar(String.self)),
          GraphQLField("state", type: .scalar(String.self)),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var addrLine1: String? {
          get {
            return snapshot["addrLine1"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "addrLine1")
          }
        }

        public var addrLine2: String? {
          get {
            return snapshot["addrLine2"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "addrLine2")
          }
        }

        public var zipcode: String? {
          get {
            return snapshot["zipcode"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "zipcode")
          }
        }

        public var city: String? {
          get {
            return snapshot["city"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "city")
          }
        }

        public var state: String? {
          get {
            return snapshot["state"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "state")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }
      }

      public struct GroupObj: GraphQLSelectionSet {
        public static let possibleTypes = ["UserGroup"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var groupType: GroupTypeEnum {
          get {
            return snapshot["groupType"]! as! GroupTypeEnum
          }
          set {
            snapshot.updateValue(newValue, forKey: "groupType")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }
      }
    }
  }
}

public final class DeleteProfileMutation: GraphQLMutation {
  public static let operationString =
    "mutation DeleteProfile($input: DeleteProfileInput!, $condition: ModelProfileConditionInput) {\n  deleteProfile(input: $input, condition: $condition) {\n    __typename\n    id\n    firstname\n    lastname\n    idcode\n    userType\n    bio\n    status\n    emoji\n    profilePic {\n      __typename\n      ...S3Object\n    }\n    owner\n    hair\n    eye\n    height\n    phoneNum\n    addressObj {\n      __typename\n      id\n      addrLine1\n      addrLine2\n      zipcode\n      city\n      state\n      owner\n      createdAt\n      updatedAt\n    }\n    groupObj {\n      __typename\n      id\n      groupType\n      owner\n      createdAt\n      updatedAt\n    }\n    createdAt\n    updatedAt\n  }\n}"

  public static var requestString: String { return operationString.appending(S3Object.fragmentString) }

  public var input: DeleteProfileInput
  public var condition: ModelProfileConditionInput?

  public init(input: DeleteProfileInput, condition: ModelProfileConditionInput? = nil) {
    self.input = input
    self.condition = condition
  }

  public var variables: GraphQLMap? {
    return ["input": input, "condition": condition]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Mutation"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("deleteProfile", arguments: ["input": GraphQLVariable("input"), "condition": GraphQLVariable("condition")], type: .object(DeleteProfile.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(deleteProfile: DeleteProfile? = nil) {
      self.init(snapshot: ["__typename": "Mutation", "deleteProfile": deleteProfile.flatMap { $0.snapshot }])
    }

    public var deleteProfile: DeleteProfile? {
      get {
        return (snapshot["deleteProfile"] as? Snapshot).flatMap { DeleteProfile(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "deleteProfile")
      }
    }

    public struct DeleteProfile: GraphQLSelectionSet {
      public static let possibleTypes = ["Profile"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("firstname", type: .nonNull(.scalar(String.self))),
        GraphQLField("lastname", type: .nonNull(.scalar(String.self))),
        GraphQLField("idcode", type: .scalar(String.self)),
        GraphQLField("userType", type: .scalar(UserEnum.self)),
        GraphQLField("bio", type: .scalar(String.self)),
        GraphQLField("status", type: .scalar(String.self)),
        GraphQLField("emoji", type: .scalar(String.self)),
        GraphQLField("profilePic", type: .object(ProfilePic.selections)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("hair", type: .scalar(String.self)),
        GraphQLField("eye", type: .scalar(String.self)),
        GraphQLField("height", type: .scalar(String.self)),
        GraphQLField("phoneNum", type: .scalar(String.self)),
        GraphQLField("addressObj", type: .object(AddressObj.selections)),
        GraphQLField("groupObj", type: .object(GroupObj.selections)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, firstname: String, lastname: String, idcode: String? = nil, userType: UserEnum? = nil, bio: String? = nil, status: String? = nil, emoji: String? = nil, profilePic: ProfilePic? = nil, owner: String? = nil, hair: String? = nil, eye: String? = nil, height: String? = nil, phoneNum: String? = nil, addressObj: AddressObj? = nil, groupObj: GroupObj? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "Profile", "id": id, "firstname": firstname, "lastname": lastname, "idcode": idcode, "userType": userType, "bio": bio, "status": status, "emoji": emoji, "profilePic": profilePic.flatMap { $0.snapshot }, "owner": owner, "hair": hair, "eye": eye, "height": height, "phoneNum": phoneNum, "addressObj": addressObj.flatMap { $0.snapshot }, "groupObj": groupObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var firstname: String {
        get {
          return snapshot["firstname"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "firstname")
        }
      }

      public var lastname: String {
        get {
          return snapshot["lastname"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "lastname")
        }
      }

      public var idcode: String? {
        get {
          return snapshot["idcode"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcode")
        }
      }

      public var userType: UserEnum? {
        get {
          return snapshot["userType"] as? UserEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "userType")
        }
      }

      public var bio: String? {
        get {
          return snapshot["bio"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "bio")
        }
      }

      public var status: String? {
        get {
          return snapshot["status"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "status")
        }
      }

      public var emoji: String? {
        get {
          return snapshot["emoji"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "emoji")
        }
      }

      public var profilePic: ProfilePic? {
        get {
          return (snapshot["profilePic"] as? Snapshot).flatMap { ProfilePic(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "profilePic")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var hair: String? {
        get {
          return snapshot["hair"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "hair")
        }
      }

      public var eye: String? {
        get {
          return snapshot["eye"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "eye")
        }
      }

      public var height: String? {
        get {
          return snapshot["height"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "height")
        }
      }

      public var phoneNum: String? {
        get {
          return snapshot["phoneNum"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "phoneNum")
        }
      }

      public var addressObj: AddressObj? {
        get {
          return (snapshot["addressObj"] as? Snapshot).flatMap { AddressObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "addressObj")
        }
      }

      public var groupObj: GroupObj? {
        get {
          return (snapshot["groupObj"] as? Snapshot).flatMap { GroupObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "groupObj")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }

      public struct ProfilePic: GraphQLSelectionSet {
        public static let possibleTypes = ["S3Object"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
          GraphQLField("key", type: .nonNull(.scalar(String.self))),
          GraphQLField("region", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(bucket: String, key: String, region: String) {
          self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var bucket: String {
          get {
            return snapshot["bucket"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bucket")
          }
        }

        public var key: String {
          get {
            return snapshot["key"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "key")
          }
        }

        public var region: String {
          get {
            return snapshot["region"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "region")
          }
        }

        public var fragments: Fragments {
          get {
            return Fragments(snapshot: snapshot)
          }
          set {
            snapshot += newValue.snapshot
          }
        }

        public struct Fragments {
          public var snapshot: Snapshot

          public var s3Object: S3Object {
            get {
              return S3Object(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }
        }
      }

      public struct AddressObj: GraphQLSelectionSet {
        public static let possibleTypes = ["Address"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("addrLine1", type: .scalar(String.self)),
          GraphQLField("addrLine2", type: .scalar(String.self)),
          GraphQLField("zipcode", type: .scalar(String.self)),
          GraphQLField("city", type: .scalar(String.self)),
          GraphQLField("state", type: .scalar(String.self)),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var addrLine1: String? {
          get {
            return snapshot["addrLine1"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "addrLine1")
          }
        }

        public var addrLine2: String? {
          get {
            return snapshot["addrLine2"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "addrLine2")
          }
        }

        public var zipcode: String? {
          get {
            return snapshot["zipcode"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "zipcode")
          }
        }

        public var city: String? {
          get {
            return snapshot["city"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "city")
          }
        }

        public var state: String? {
          get {
            return snapshot["state"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "state")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }
      }

      public struct GroupObj: GraphQLSelectionSet {
        public static let possibleTypes = ["UserGroup"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var groupType: GroupTypeEnum {
          get {
            return snapshot["groupType"]! as! GroupTypeEnum
          }
          set {
            snapshot.updateValue(newValue, forKey: "groupType")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }
      }
    }
  }
}

public final class CreateCardOwnerMutation: GraphQLMutation {
  public static let operationString =
    "mutation CreateCardOwner($input: CreateCardOwnerInput!, $condition: ModelCardOwnerConditionInput) {\n  createCardOwner(input: $input, condition: $condition) {\n    __typename\n    id\n    idcode\n    profileID\n    idpic {\n      __typename\n      ...S3Object\n    }\n    idcardType\n    owner\n    profileObj {\n      __typename\n      id\n      firstname\n      lastname\n      idcode\n      userType\n      bio\n      status\n      emoji\n      profilePic {\n        __typename\n        ...S3Object\n      }\n      owner\n      hair\n      eye\n      height\n      phoneNum\n      addressObj {\n        __typename\n        id\n        addrLine1\n        addrLine2\n        zipcode\n        city\n        state\n        owner\n        createdAt\n        updatedAt\n      }\n      groupObj {\n        __typename\n        id\n        groupType\n        owner\n        createdAt\n        updatedAt\n      }\n      createdAt\n      updatedAt\n    }\n    createdAt\n    updatedAt\n  }\n}"

  public static var requestString: String { return operationString.appending(S3Object.fragmentString) }

  public var input: CreateCardOwnerInput
  public var condition: ModelCardOwnerConditionInput?

  public init(input: CreateCardOwnerInput, condition: ModelCardOwnerConditionInput? = nil) {
    self.input = input
    self.condition = condition
  }

  public var variables: GraphQLMap? {
    return ["input": input, "condition": condition]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Mutation"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("createCardOwner", arguments: ["input": GraphQLVariable("input"), "condition": GraphQLVariable("condition")], type: .object(CreateCardOwner.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(createCardOwner: CreateCardOwner? = nil) {
      self.init(snapshot: ["__typename": "Mutation", "createCardOwner": createCardOwner.flatMap { $0.snapshot }])
    }

    public var createCardOwner: CreateCardOwner? {
      get {
        return (snapshot["createCardOwner"] as? Snapshot).flatMap { CreateCardOwner(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "createCardOwner")
      }
    }

    public struct CreateCardOwner: GraphQLSelectionSet {
      public static let possibleTypes = ["CardOwner"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("idcode", type: .nonNull(.scalar(String.self))),
        GraphQLField("profileID", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("idpic", type: .object(Idpic.selections)),
        GraphQLField("idcardType", type: .scalar(IdCardTypeEnum.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("profileObj", type: .object(ProfileObj.selections)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, idcode: String, profileId: GraphQLID, idpic: Idpic? = nil, idcardType: IdCardTypeEnum? = nil, owner: String? = nil, profileObj: ProfileObj? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "CardOwner", "id": id, "idcode": idcode, "profileID": profileId, "idpic": idpic.flatMap { $0.snapshot }, "idcardType": idcardType, "owner": owner, "profileObj": profileObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var idcode: String {
        get {
          return snapshot["idcode"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcode")
        }
      }

      public var profileId: GraphQLID {
        get {
          return snapshot["profileID"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "profileID")
        }
      }

      public var idpic: Idpic? {
        get {
          return (snapshot["idpic"] as? Snapshot).flatMap { Idpic(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "idpic")
        }
      }

      public var idcardType: IdCardTypeEnum? {
        get {
          return snapshot["idcardType"] as? IdCardTypeEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcardType")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var profileObj: ProfileObj? {
        get {
          return (snapshot["profileObj"] as? Snapshot).flatMap { ProfileObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "profileObj")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }

      public struct Idpic: GraphQLSelectionSet {
        public static let possibleTypes = ["S3Object"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
          GraphQLField("key", type: .nonNull(.scalar(String.self))),
          GraphQLField("region", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(bucket: String, key: String, region: String) {
          self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var bucket: String {
          get {
            return snapshot["bucket"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bucket")
          }
        }

        public var key: String {
          get {
            return snapshot["key"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "key")
          }
        }

        public var region: String {
          get {
            return snapshot["region"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "region")
          }
        }

        public var fragments: Fragments {
          get {
            return Fragments(snapshot: snapshot)
          }
          set {
            snapshot += newValue.snapshot
          }
        }

        public struct Fragments {
          public var snapshot: Snapshot

          public var s3Object: S3Object {
            get {
              return S3Object(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }
        }
      }

      public struct ProfileObj: GraphQLSelectionSet {
        public static let possibleTypes = ["Profile"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("firstname", type: .nonNull(.scalar(String.self))),
          GraphQLField("lastname", type: .nonNull(.scalar(String.self))),
          GraphQLField("idcode", type: .scalar(String.self)),
          GraphQLField("userType", type: .scalar(UserEnum.self)),
          GraphQLField("bio", type: .scalar(String.self)),
          GraphQLField("status", type: .scalar(String.self)),
          GraphQLField("emoji", type: .scalar(String.self)),
          GraphQLField("profilePic", type: .object(ProfilePic.selections)),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("hair", type: .scalar(String.self)),
          GraphQLField("eye", type: .scalar(String.self)),
          GraphQLField("height", type: .scalar(String.self)),
          GraphQLField("phoneNum", type: .scalar(String.self)),
          GraphQLField("addressObj", type: .object(AddressObj.selections)),
          GraphQLField("groupObj", type: .object(GroupObj.selections)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, firstname: String, lastname: String, idcode: String? = nil, userType: UserEnum? = nil, bio: String? = nil, status: String? = nil, emoji: String? = nil, profilePic: ProfilePic? = nil, owner: String? = nil, hair: String? = nil, eye: String? = nil, height: String? = nil, phoneNum: String? = nil, addressObj: AddressObj? = nil, groupObj: GroupObj? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "Profile", "id": id, "firstname": firstname, "lastname": lastname, "idcode": idcode, "userType": userType, "bio": bio, "status": status, "emoji": emoji, "profilePic": profilePic.flatMap { $0.snapshot }, "owner": owner, "hair": hair, "eye": eye, "height": height, "phoneNum": phoneNum, "addressObj": addressObj.flatMap { $0.snapshot }, "groupObj": groupObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var firstname: String {
          get {
            return snapshot["firstname"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "firstname")
          }
        }

        public var lastname: String {
          get {
            return snapshot["lastname"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "lastname")
          }
        }

        public var idcode: String? {
          get {
            return snapshot["idcode"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "idcode")
          }
        }

        public var userType: UserEnum? {
          get {
            return snapshot["userType"] as? UserEnum
          }
          set {
            snapshot.updateValue(newValue, forKey: "userType")
          }
        }

        public var bio: String? {
          get {
            return snapshot["bio"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bio")
          }
        }

        public var status: String? {
          get {
            return snapshot["status"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "status")
          }
        }

        public var emoji: String? {
          get {
            return snapshot["emoji"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "emoji")
          }
        }

        public var profilePic: ProfilePic? {
          get {
            return (snapshot["profilePic"] as? Snapshot).flatMap { ProfilePic(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "profilePic")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var hair: String? {
          get {
            return snapshot["hair"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "hair")
          }
        }

        public var eye: String? {
          get {
            return snapshot["eye"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "eye")
          }
        }

        public var height: String? {
          get {
            return snapshot["height"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "height")
          }
        }

        public var phoneNum: String? {
          get {
            return snapshot["phoneNum"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "phoneNum")
          }
        }

        public var addressObj: AddressObj? {
          get {
            return (snapshot["addressObj"] as? Snapshot).flatMap { AddressObj(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "addressObj")
          }
        }

        public var groupObj: GroupObj? {
          get {
            return (snapshot["groupObj"] as? Snapshot).flatMap { GroupObj(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "groupObj")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }

        public struct ProfilePic: GraphQLSelectionSet {
          public static let possibleTypes = ["S3Object"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
            GraphQLField("key", type: .nonNull(.scalar(String.self))),
            GraphQLField("region", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(bucket: String, key: String, region: String) {
            self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var bucket: String {
            get {
              return snapshot["bucket"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "bucket")
            }
          }

          public var key: String {
            get {
              return snapshot["key"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "key")
            }
          }

          public var region: String {
            get {
              return snapshot["region"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "region")
            }
          }

          public var fragments: Fragments {
            get {
              return Fragments(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }

          public struct Fragments {
            public var snapshot: Snapshot

            public var s3Object: S3Object {
              get {
                return S3Object(snapshot: snapshot)
              }
              set {
                snapshot += newValue.snapshot
              }
            }
          }
        }

        public struct AddressObj: GraphQLSelectionSet {
          public static let possibleTypes = ["Address"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
            GraphQLField("addrLine1", type: .scalar(String.self)),
            GraphQLField("addrLine2", type: .scalar(String.self)),
            GraphQLField("zipcode", type: .scalar(String.self)),
            GraphQLField("city", type: .scalar(String.self)),
            GraphQLField("state", type: .scalar(String.self)),
            GraphQLField("owner", type: .scalar(String.self)),
            GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
            GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
            self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var id: GraphQLID {
            get {
              return snapshot["id"]! as! GraphQLID
            }
            set {
              snapshot.updateValue(newValue, forKey: "id")
            }
          }

          public var addrLine1: String? {
            get {
              return snapshot["addrLine1"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "addrLine1")
            }
          }

          public var addrLine2: String? {
            get {
              return snapshot["addrLine2"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "addrLine2")
            }
          }

          public var zipcode: String? {
            get {
              return snapshot["zipcode"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "zipcode")
            }
          }

          public var city: String? {
            get {
              return snapshot["city"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "city")
            }
          }

          public var state: String? {
            get {
              return snapshot["state"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "state")
            }
          }

          public var owner: String? {
            get {
              return snapshot["owner"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "owner")
            }
          }

          public var createdAt: String {
            get {
              return snapshot["createdAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "createdAt")
            }
          }

          public var updatedAt: String {
            get {
              return snapshot["updatedAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "updatedAt")
            }
          }
        }

        public struct GroupObj: GraphQLSelectionSet {
          public static let possibleTypes = ["UserGroup"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
            GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
            GraphQLField("owner", type: .scalar(String.self)),
            GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
            GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
            self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var id: GraphQLID {
            get {
              return snapshot["id"]! as! GraphQLID
            }
            set {
              snapshot.updateValue(newValue, forKey: "id")
            }
          }

          public var groupType: GroupTypeEnum {
            get {
              return snapshot["groupType"]! as! GroupTypeEnum
            }
            set {
              snapshot.updateValue(newValue, forKey: "groupType")
            }
          }

          public var owner: String? {
            get {
              return snapshot["owner"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "owner")
            }
          }

          public var createdAt: String {
            get {
              return snapshot["createdAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "createdAt")
            }
          }

          public var updatedAt: String {
            get {
              return snapshot["updatedAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "updatedAt")
            }
          }
        }
      }
    }
  }
}

public final class UpdateCardOwnerMutation: GraphQLMutation {
  public static let operationString =
    "mutation UpdateCardOwner($input: UpdateCardOwnerInput!, $condition: ModelCardOwnerConditionInput) {\n  updateCardOwner(input: $input, condition: $condition) {\n    __typename\n    id\n    idcode\n    profileID\n    idpic {\n      __typename\n      ...S3Object\n    }\n    idcardType\n    owner\n    profileObj {\n      __typename\n      id\n      firstname\n      lastname\n      idcode\n      userType\n      bio\n      status\n      emoji\n      profilePic {\n        __typename\n        ...S3Object\n      }\n      owner\n      hair\n      eye\n      height\n      phoneNum\n      addressObj {\n        __typename\n        id\n        addrLine1\n        addrLine2\n        zipcode\n        city\n        state\n        owner\n        createdAt\n        updatedAt\n      }\n      groupObj {\n        __typename\n        id\n        groupType\n        owner\n        createdAt\n        updatedAt\n      }\n      createdAt\n      updatedAt\n    }\n    createdAt\n    updatedAt\n  }\n}"

  public static var requestString: String { return operationString.appending(S3Object.fragmentString) }

  public var input: UpdateCardOwnerInput
  public var condition: ModelCardOwnerConditionInput?

  public init(input: UpdateCardOwnerInput, condition: ModelCardOwnerConditionInput? = nil) {
    self.input = input
    self.condition = condition
  }

  public var variables: GraphQLMap? {
    return ["input": input, "condition": condition]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Mutation"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("updateCardOwner", arguments: ["input": GraphQLVariable("input"), "condition": GraphQLVariable("condition")], type: .object(UpdateCardOwner.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(updateCardOwner: UpdateCardOwner? = nil) {
      self.init(snapshot: ["__typename": "Mutation", "updateCardOwner": updateCardOwner.flatMap { $0.snapshot }])
    }

    public var updateCardOwner: UpdateCardOwner? {
      get {
        return (snapshot["updateCardOwner"] as? Snapshot).flatMap { UpdateCardOwner(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "updateCardOwner")
      }
    }

    public struct UpdateCardOwner: GraphQLSelectionSet {
      public static let possibleTypes = ["CardOwner"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("idcode", type: .nonNull(.scalar(String.self))),
        GraphQLField("profileID", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("idpic", type: .object(Idpic.selections)),
        GraphQLField("idcardType", type: .scalar(IdCardTypeEnum.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("profileObj", type: .object(ProfileObj.selections)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, idcode: String, profileId: GraphQLID, idpic: Idpic? = nil, idcardType: IdCardTypeEnum? = nil, owner: String? = nil, profileObj: ProfileObj? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "CardOwner", "id": id, "idcode": idcode, "profileID": profileId, "idpic": idpic.flatMap { $0.snapshot }, "idcardType": idcardType, "owner": owner, "profileObj": profileObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var idcode: String {
        get {
          return snapshot["idcode"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcode")
        }
      }

      public var profileId: GraphQLID {
        get {
          return snapshot["profileID"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "profileID")
        }
      }

      public var idpic: Idpic? {
        get {
          return (snapshot["idpic"] as? Snapshot).flatMap { Idpic(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "idpic")
        }
      }

      public var idcardType: IdCardTypeEnum? {
        get {
          return snapshot["idcardType"] as? IdCardTypeEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcardType")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var profileObj: ProfileObj? {
        get {
          return (snapshot["profileObj"] as? Snapshot).flatMap { ProfileObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "profileObj")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }

      public struct Idpic: GraphQLSelectionSet {
        public static let possibleTypes = ["S3Object"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
          GraphQLField("key", type: .nonNull(.scalar(String.self))),
          GraphQLField("region", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(bucket: String, key: String, region: String) {
          self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var bucket: String {
          get {
            return snapshot["bucket"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bucket")
          }
        }

        public var key: String {
          get {
            return snapshot["key"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "key")
          }
        }

        public var region: String {
          get {
            return snapshot["region"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "region")
          }
        }

        public var fragments: Fragments {
          get {
            return Fragments(snapshot: snapshot)
          }
          set {
            snapshot += newValue.snapshot
          }
        }

        public struct Fragments {
          public var snapshot: Snapshot

          public var s3Object: S3Object {
            get {
              return S3Object(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }
        }
      }

      public struct ProfileObj: GraphQLSelectionSet {
        public static let possibleTypes = ["Profile"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("firstname", type: .nonNull(.scalar(String.self))),
          GraphQLField("lastname", type: .nonNull(.scalar(String.self))),
          GraphQLField("idcode", type: .scalar(String.self)),
          GraphQLField("userType", type: .scalar(UserEnum.self)),
          GraphQLField("bio", type: .scalar(String.self)),
          GraphQLField("status", type: .scalar(String.self)),
          GraphQLField("emoji", type: .scalar(String.self)),
          GraphQLField("profilePic", type: .object(ProfilePic.selections)),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("hair", type: .scalar(String.self)),
          GraphQLField("eye", type: .scalar(String.self)),
          GraphQLField("height", type: .scalar(String.self)),
          GraphQLField("phoneNum", type: .scalar(String.self)),
          GraphQLField("addressObj", type: .object(AddressObj.selections)),
          GraphQLField("groupObj", type: .object(GroupObj.selections)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, firstname: String, lastname: String, idcode: String? = nil, userType: UserEnum? = nil, bio: String? = nil, status: String? = nil, emoji: String? = nil, profilePic: ProfilePic? = nil, owner: String? = nil, hair: String? = nil, eye: String? = nil, height: String? = nil, phoneNum: String? = nil, addressObj: AddressObj? = nil, groupObj: GroupObj? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "Profile", "id": id, "firstname": firstname, "lastname": lastname, "idcode": idcode, "userType": userType, "bio": bio, "status": status, "emoji": emoji, "profilePic": profilePic.flatMap { $0.snapshot }, "owner": owner, "hair": hair, "eye": eye, "height": height, "phoneNum": phoneNum, "addressObj": addressObj.flatMap { $0.snapshot }, "groupObj": groupObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var firstname: String {
          get {
            return snapshot["firstname"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "firstname")
          }
        }

        public var lastname: String {
          get {
            return snapshot["lastname"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "lastname")
          }
        }

        public var idcode: String? {
          get {
            return snapshot["idcode"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "idcode")
          }
        }

        public var userType: UserEnum? {
          get {
            return snapshot["userType"] as? UserEnum
          }
          set {
            snapshot.updateValue(newValue, forKey: "userType")
          }
        }

        public var bio: String? {
          get {
            return snapshot["bio"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bio")
          }
        }

        public var status: String? {
          get {
            return snapshot["status"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "status")
          }
        }

        public var emoji: String? {
          get {
            return snapshot["emoji"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "emoji")
          }
        }

        public var profilePic: ProfilePic? {
          get {
            return (snapshot["profilePic"] as? Snapshot).flatMap { ProfilePic(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "profilePic")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var hair: String? {
          get {
            return snapshot["hair"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "hair")
          }
        }

        public var eye: String? {
          get {
            return snapshot["eye"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "eye")
          }
        }

        public var height: String? {
          get {
            return snapshot["height"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "height")
          }
        }

        public var phoneNum: String? {
          get {
            return snapshot["phoneNum"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "phoneNum")
          }
        }

        public var addressObj: AddressObj? {
          get {
            return (snapshot["addressObj"] as? Snapshot).flatMap { AddressObj(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "addressObj")
          }
        }

        public var groupObj: GroupObj? {
          get {
            return (snapshot["groupObj"] as? Snapshot).flatMap { GroupObj(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "groupObj")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }

        public struct ProfilePic: GraphQLSelectionSet {
          public static let possibleTypes = ["S3Object"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
            GraphQLField("key", type: .nonNull(.scalar(String.self))),
            GraphQLField("region", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(bucket: String, key: String, region: String) {
            self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var bucket: String {
            get {
              return snapshot["bucket"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "bucket")
            }
          }

          public var key: String {
            get {
              return snapshot["key"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "key")
            }
          }

          public var region: String {
            get {
              return snapshot["region"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "region")
            }
          }

          public var fragments: Fragments {
            get {
              return Fragments(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }

          public struct Fragments {
            public var snapshot: Snapshot

            public var s3Object: S3Object {
              get {
                return S3Object(snapshot: snapshot)
              }
              set {
                snapshot += newValue.snapshot
              }
            }
          }
        }

        public struct AddressObj: GraphQLSelectionSet {
          public static let possibleTypes = ["Address"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
            GraphQLField("addrLine1", type: .scalar(String.self)),
            GraphQLField("addrLine2", type: .scalar(String.self)),
            GraphQLField("zipcode", type: .scalar(String.self)),
            GraphQLField("city", type: .scalar(String.self)),
            GraphQLField("state", type: .scalar(String.self)),
            GraphQLField("owner", type: .scalar(String.self)),
            GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
            GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
            self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var id: GraphQLID {
            get {
              return snapshot["id"]! as! GraphQLID
            }
            set {
              snapshot.updateValue(newValue, forKey: "id")
            }
          }

          public var addrLine1: String? {
            get {
              return snapshot["addrLine1"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "addrLine1")
            }
          }

          public var addrLine2: String? {
            get {
              return snapshot["addrLine2"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "addrLine2")
            }
          }

          public var zipcode: String? {
            get {
              return snapshot["zipcode"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "zipcode")
            }
          }

          public var city: String? {
            get {
              return snapshot["city"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "city")
            }
          }

          public var state: String? {
            get {
              return snapshot["state"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "state")
            }
          }

          public var owner: String? {
            get {
              return snapshot["owner"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "owner")
            }
          }

          public var createdAt: String {
            get {
              return snapshot["createdAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "createdAt")
            }
          }

          public var updatedAt: String {
            get {
              return snapshot["updatedAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "updatedAt")
            }
          }
        }

        public struct GroupObj: GraphQLSelectionSet {
          public static let possibleTypes = ["UserGroup"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
            GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
            GraphQLField("owner", type: .scalar(String.self)),
            GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
            GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
            self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var id: GraphQLID {
            get {
              return snapshot["id"]! as! GraphQLID
            }
            set {
              snapshot.updateValue(newValue, forKey: "id")
            }
          }

          public var groupType: GroupTypeEnum {
            get {
              return snapshot["groupType"]! as! GroupTypeEnum
            }
            set {
              snapshot.updateValue(newValue, forKey: "groupType")
            }
          }

          public var owner: String? {
            get {
              return snapshot["owner"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "owner")
            }
          }

          public var createdAt: String {
            get {
              return snapshot["createdAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "createdAt")
            }
          }

          public var updatedAt: String {
            get {
              return snapshot["updatedAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "updatedAt")
            }
          }
        }
      }
    }
  }
}

public final class DeleteCardOwnerMutation: GraphQLMutation {
  public static let operationString =
    "mutation DeleteCardOwner($input: DeleteCardOwnerInput!, $condition: ModelCardOwnerConditionInput) {\n  deleteCardOwner(input: $input, condition: $condition) {\n    __typename\n    id\n    idcode\n    profileID\n    idpic {\n      __typename\n      ...S3Object\n    }\n    idcardType\n    owner\n    profileObj {\n      __typename\n      id\n      firstname\n      lastname\n      idcode\n      userType\n      bio\n      status\n      emoji\n      profilePic {\n        __typename\n        ...S3Object\n      }\n      owner\n      hair\n      eye\n      height\n      phoneNum\n      addressObj {\n        __typename\n        id\n        addrLine1\n        addrLine2\n        zipcode\n        city\n        state\n        owner\n        createdAt\n        updatedAt\n      }\n      groupObj {\n        __typename\n        id\n        groupType\n        owner\n        createdAt\n        updatedAt\n      }\n      createdAt\n      updatedAt\n    }\n    createdAt\n    updatedAt\n  }\n}"

  public static var requestString: String { return operationString.appending(S3Object.fragmentString) }

  public var input: DeleteCardOwnerInput
  public var condition: ModelCardOwnerConditionInput?

  public init(input: DeleteCardOwnerInput, condition: ModelCardOwnerConditionInput? = nil) {
    self.input = input
    self.condition = condition
  }

  public var variables: GraphQLMap? {
    return ["input": input, "condition": condition]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Mutation"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("deleteCardOwner", arguments: ["input": GraphQLVariable("input"), "condition": GraphQLVariable("condition")], type: .object(DeleteCardOwner.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(deleteCardOwner: DeleteCardOwner? = nil) {
      self.init(snapshot: ["__typename": "Mutation", "deleteCardOwner": deleteCardOwner.flatMap { $0.snapshot }])
    }

    public var deleteCardOwner: DeleteCardOwner? {
      get {
        return (snapshot["deleteCardOwner"] as? Snapshot).flatMap { DeleteCardOwner(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "deleteCardOwner")
      }
    }

    public struct DeleteCardOwner: GraphQLSelectionSet {
      public static let possibleTypes = ["CardOwner"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("idcode", type: .nonNull(.scalar(String.self))),
        GraphQLField("profileID", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("idpic", type: .object(Idpic.selections)),
        GraphQLField("idcardType", type: .scalar(IdCardTypeEnum.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("profileObj", type: .object(ProfileObj.selections)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, idcode: String, profileId: GraphQLID, idpic: Idpic? = nil, idcardType: IdCardTypeEnum? = nil, owner: String? = nil, profileObj: ProfileObj? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "CardOwner", "id": id, "idcode": idcode, "profileID": profileId, "idpic": idpic.flatMap { $0.snapshot }, "idcardType": idcardType, "owner": owner, "profileObj": profileObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var idcode: String {
        get {
          return snapshot["idcode"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcode")
        }
      }

      public var profileId: GraphQLID {
        get {
          return snapshot["profileID"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "profileID")
        }
      }

      public var idpic: Idpic? {
        get {
          return (snapshot["idpic"] as? Snapshot).flatMap { Idpic(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "idpic")
        }
      }

      public var idcardType: IdCardTypeEnum? {
        get {
          return snapshot["idcardType"] as? IdCardTypeEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcardType")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var profileObj: ProfileObj? {
        get {
          return (snapshot["profileObj"] as? Snapshot).flatMap { ProfileObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "profileObj")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }

      public struct Idpic: GraphQLSelectionSet {
        public static let possibleTypes = ["S3Object"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
          GraphQLField("key", type: .nonNull(.scalar(String.self))),
          GraphQLField("region", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(bucket: String, key: String, region: String) {
          self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var bucket: String {
          get {
            return snapshot["bucket"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bucket")
          }
        }

        public var key: String {
          get {
            return snapshot["key"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "key")
          }
        }

        public var region: String {
          get {
            return snapshot["region"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "region")
          }
        }

        public var fragments: Fragments {
          get {
            return Fragments(snapshot: snapshot)
          }
          set {
            snapshot += newValue.snapshot
          }
        }

        public struct Fragments {
          public var snapshot: Snapshot

          public var s3Object: S3Object {
            get {
              return S3Object(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }
        }
      }

      public struct ProfileObj: GraphQLSelectionSet {
        public static let possibleTypes = ["Profile"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("firstname", type: .nonNull(.scalar(String.self))),
          GraphQLField("lastname", type: .nonNull(.scalar(String.self))),
          GraphQLField("idcode", type: .scalar(String.self)),
          GraphQLField("userType", type: .scalar(UserEnum.self)),
          GraphQLField("bio", type: .scalar(String.self)),
          GraphQLField("status", type: .scalar(String.self)),
          GraphQLField("emoji", type: .scalar(String.self)),
          GraphQLField("profilePic", type: .object(ProfilePic.selections)),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("hair", type: .scalar(String.self)),
          GraphQLField("eye", type: .scalar(String.self)),
          GraphQLField("height", type: .scalar(String.self)),
          GraphQLField("phoneNum", type: .scalar(String.self)),
          GraphQLField("addressObj", type: .object(AddressObj.selections)),
          GraphQLField("groupObj", type: .object(GroupObj.selections)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, firstname: String, lastname: String, idcode: String? = nil, userType: UserEnum? = nil, bio: String? = nil, status: String? = nil, emoji: String? = nil, profilePic: ProfilePic? = nil, owner: String? = nil, hair: String? = nil, eye: String? = nil, height: String? = nil, phoneNum: String? = nil, addressObj: AddressObj? = nil, groupObj: GroupObj? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "Profile", "id": id, "firstname": firstname, "lastname": lastname, "idcode": idcode, "userType": userType, "bio": bio, "status": status, "emoji": emoji, "profilePic": profilePic.flatMap { $0.snapshot }, "owner": owner, "hair": hair, "eye": eye, "height": height, "phoneNum": phoneNum, "addressObj": addressObj.flatMap { $0.snapshot }, "groupObj": groupObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var firstname: String {
          get {
            return snapshot["firstname"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "firstname")
          }
        }

        public var lastname: String {
          get {
            return snapshot["lastname"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "lastname")
          }
        }

        public var idcode: String? {
          get {
            return snapshot["idcode"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "idcode")
          }
        }

        public var userType: UserEnum? {
          get {
            return snapshot["userType"] as? UserEnum
          }
          set {
            snapshot.updateValue(newValue, forKey: "userType")
          }
        }

        public var bio: String? {
          get {
            return snapshot["bio"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bio")
          }
        }

        public var status: String? {
          get {
            return snapshot["status"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "status")
          }
        }

        public var emoji: String? {
          get {
            return snapshot["emoji"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "emoji")
          }
        }

        public var profilePic: ProfilePic? {
          get {
            return (snapshot["profilePic"] as? Snapshot).flatMap { ProfilePic(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "profilePic")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var hair: String? {
          get {
            return snapshot["hair"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "hair")
          }
        }

        public var eye: String? {
          get {
            return snapshot["eye"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "eye")
          }
        }

        public var height: String? {
          get {
            return snapshot["height"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "height")
          }
        }

        public var phoneNum: String? {
          get {
            return snapshot["phoneNum"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "phoneNum")
          }
        }

        public var addressObj: AddressObj? {
          get {
            return (snapshot["addressObj"] as? Snapshot).flatMap { AddressObj(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "addressObj")
          }
        }

        public var groupObj: GroupObj? {
          get {
            return (snapshot["groupObj"] as? Snapshot).flatMap { GroupObj(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "groupObj")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }

        public struct ProfilePic: GraphQLSelectionSet {
          public static let possibleTypes = ["S3Object"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
            GraphQLField("key", type: .nonNull(.scalar(String.self))),
            GraphQLField("region", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(bucket: String, key: String, region: String) {
            self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var bucket: String {
            get {
              return snapshot["bucket"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "bucket")
            }
          }

          public var key: String {
            get {
              return snapshot["key"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "key")
            }
          }

          public var region: String {
            get {
              return snapshot["region"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "region")
            }
          }

          public var fragments: Fragments {
            get {
              return Fragments(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }

          public struct Fragments {
            public var snapshot: Snapshot

            public var s3Object: S3Object {
              get {
                return S3Object(snapshot: snapshot)
              }
              set {
                snapshot += newValue.snapshot
              }
            }
          }
        }

        public struct AddressObj: GraphQLSelectionSet {
          public static let possibleTypes = ["Address"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
            GraphQLField("addrLine1", type: .scalar(String.self)),
            GraphQLField("addrLine2", type: .scalar(String.self)),
            GraphQLField("zipcode", type: .scalar(String.self)),
            GraphQLField("city", type: .scalar(String.self)),
            GraphQLField("state", type: .scalar(String.self)),
            GraphQLField("owner", type: .scalar(String.self)),
            GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
            GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
            self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var id: GraphQLID {
            get {
              return snapshot["id"]! as! GraphQLID
            }
            set {
              snapshot.updateValue(newValue, forKey: "id")
            }
          }

          public var addrLine1: String? {
            get {
              return snapshot["addrLine1"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "addrLine1")
            }
          }

          public var addrLine2: String? {
            get {
              return snapshot["addrLine2"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "addrLine2")
            }
          }

          public var zipcode: String? {
            get {
              return snapshot["zipcode"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "zipcode")
            }
          }

          public var city: String? {
            get {
              return snapshot["city"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "city")
            }
          }

          public var state: String? {
            get {
              return snapshot["state"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "state")
            }
          }

          public var owner: String? {
            get {
              return snapshot["owner"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "owner")
            }
          }

          public var createdAt: String {
            get {
              return snapshot["createdAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "createdAt")
            }
          }

          public var updatedAt: String {
            get {
              return snapshot["updatedAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "updatedAt")
            }
          }
        }

        public struct GroupObj: GraphQLSelectionSet {
          public static let possibleTypes = ["UserGroup"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
            GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
            GraphQLField("owner", type: .scalar(String.self)),
            GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
            GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
            self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var id: GraphQLID {
            get {
              return snapshot["id"]! as! GraphQLID
            }
            set {
              snapshot.updateValue(newValue, forKey: "id")
            }
          }

          public var groupType: GroupTypeEnum {
            get {
              return snapshot["groupType"]! as! GroupTypeEnum
            }
            set {
              snapshot.updateValue(newValue, forKey: "groupType")
            }
          }

          public var owner: String? {
            get {
              return snapshot["owner"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "owner")
            }
          }

          public var createdAt: String {
            get {
              return snapshot["createdAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "createdAt")
            }
          }

          public var updatedAt: String {
            get {
              return snapshot["updatedAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "updatedAt")
            }
          }
        }
      }
    }
  }
}

public final class CreateUserGroupMutation: GraphQLMutation {
  public static let operationString =
    "mutation CreateUserGroup($input: CreateUserGroupInput!, $condition: ModelUserGroupConditionInput) {\n  createUserGroup(input: $input, condition: $condition) {\n    __typename\n    id\n    groupType\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public var input: CreateUserGroupInput
  public var condition: ModelUserGroupConditionInput?

  public init(input: CreateUserGroupInput, condition: ModelUserGroupConditionInput? = nil) {
    self.input = input
    self.condition = condition
  }

  public var variables: GraphQLMap? {
    return ["input": input, "condition": condition]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Mutation"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("createUserGroup", arguments: ["input": GraphQLVariable("input"), "condition": GraphQLVariable("condition")], type: .object(CreateUserGroup.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(createUserGroup: CreateUserGroup? = nil) {
      self.init(snapshot: ["__typename": "Mutation", "createUserGroup": createUserGroup.flatMap { $0.snapshot }])
    }

    public var createUserGroup: CreateUserGroup? {
      get {
        return (snapshot["createUserGroup"] as? Snapshot).flatMap { CreateUserGroup(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "createUserGroup")
      }
    }

    public struct CreateUserGroup: GraphQLSelectionSet {
      public static let possibleTypes = ["UserGroup"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var groupType: GroupTypeEnum {
        get {
          return snapshot["groupType"]! as! GroupTypeEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "groupType")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public final class UpdateUserGroupMutation: GraphQLMutation {
  public static let operationString =
    "mutation UpdateUserGroup($input: UpdateUserGroupInput!, $condition: ModelUserGroupConditionInput) {\n  updateUserGroup(input: $input, condition: $condition) {\n    __typename\n    id\n    groupType\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public var input: UpdateUserGroupInput
  public var condition: ModelUserGroupConditionInput?

  public init(input: UpdateUserGroupInput, condition: ModelUserGroupConditionInput? = nil) {
    self.input = input
    self.condition = condition
  }

  public var variables: GraphQLMap? {
    return ["input": input, "condition": condition]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Mutation"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("updateUserGroup", arguments: ["input": GraphQLVariable("input"), "condition": GraphQLVariable("condition")], type: .object(UpdateUserGroup.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(updateUserGroup: UpdateUserGroup? = nil) {
      self.init(snapshot: ["__typename": "Mutation", "updateUserGroup": updateUserGroup.flatMap { $0.snapshot }])
    }

    public var updateUserGroup: UpdateUserGroup? {
      get {
        return (snapshot["updateUserGroup"] as? Snapshot).flatMap { UpdateUserGroup(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "updateUserGroup")
      }
    }

    public struct UpdateUserGroup: GraphQLSelectionSet {
      public static let possibleTypes = ["UserGroup"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var groupType: GroupTypeEnum {
        get {
          return snapshot["groupType"]! as! GroupTypeEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "groupType")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public final class DeleteUserGroupMutation: GraphQLMutation {
  public static let operationString =
    "mutation DeleteUserGroup($input: DeleteUserGroupInput!, $condition: ModelUserGroupConditionInput) {\n  deleteUserGroup(input: $input, condition: $condition) {\n    __typename\n    id\n    groupType\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public var input: DeleteUserGroupInput
  public var condition: ModelUserGroupConditionInput?

  public init(input: DeleteUserGroupInput, condition: ModelUserGroupConditionInput? = nil) {
    self.input = input
    self.condition = condition
  }

  public var variables: GraphQLMap? {
    return ["input": input, "condition": condition]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Mutation"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("deleteUserGroup", arguments: ["input": GraphQLVariable("input"), "condition": GraphQLVariable("condition")], type: .object(DeleteUserGroup.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(deleteUserGroup: DeleteUserGroup? = nil) {
      self.init(snapshot: ["__typename": "Mutation", "deleteUserGroup": deleteUserGroup.flatMap { $0.snapshot }])
    }

    public var deleteUserGroup: DeleteUserGroup? {
      get {
        return (snapshot["deleteUserGroup"] as? Snapshot).flatMap { DeleteUserGroup(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "deleteUserGroup")
      }
    }

    public struct DeleteUserGroup: GraphQLSelectionSet {
      public static let possibleTypes = ["UserGroup"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var groupType: GroupTypeEnum {
        get {
          return snapshot["groupType"]! as! GroupTypeEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "groupType")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public final class CreateDriversLicenseMutation: GraphQLMutation {
  public static let operationString =
    "mutation CreateDriversLicense($input: CreateDriversLicenseInput!, $condition: ModelDriversLicenseConditionInput) {\n  createDriversLicense(input: $input, condition: $condition) {\n    __typename\n    id\n    rawDLData\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public var input: CreateDriversLicenseInput
  public var condition: ModelDriversLicenseConditionInput?

  public init(input: CreateDriversLicenseInput, condition: ModelDriversLicenseConditionInput? = nil) {
    self.input = input
    self.condition = condition
  }

  public var variables: GraphQLMap? {
    return ["input": input, "condition": condition]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Mutation"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("createDriversLicense", arguments: ["input": GraphQLVariable("input"), "condition": GraphQLVariable("condition")], type: .object(CreateDriversLicense.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(createDriversLicense: CreateDriversLicense? = nil) {
      self.init(snapshot: ["__typename": "Mutation", "createDriversLicense": createDriversLicense.flatMap { $0.snapshot }])
    }

    public var createDriversLicense: CreateDriversLicense? {
      get {
        return (snapshot["createDriversLicense"] as? Snapshot).flatMap { CreateDriversLicense(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "createDriversLicense")
      }
    }

    public struct CreateDriversLicense: GraphQLSelectionSet {
      public static let possibleTypes = ["DriversLicense"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("rawDLData", type: .scalar(String.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, rawDlData: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "DriversLicense", "id": id, "rawDLData": rawDlData, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var rawDlData: String? {
        get {
          return snapshot["rawDLData"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "rawDLData")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public final class UpdateDriversLicenseMutation: GraphQLMutation {
  public static let operationString =
    "mutation UpdateDriversLicense($input: UpdateDriversLicenseInput!, $condition: ModelDriversLicenseConditionInput) {\n  updateDriversLicense(input: $input, condition: $condition) {\n    __typename\n    id\n    rawDLData\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public var input: UpdateDriversLicenseInput
  public var condition: ModelDriversLicenseConditionInput?

  public init(input: UpdateDriversLicenseInput, condition: ModelDriversLicenseConditionInput? = nil) {
    self.input = input
    self.condition = condition
  }

  public var variables: GraphQLMap? {
    return ["input": input, "condition": condition]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Mutation"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("updateDriversLicense", arguments: ["input": GraphQLVariable("input"), "condition": GraphQLVariable("condition")], type: .object(UpdateDriversLicense.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(updateDriversLicense: UpdateDriversLicense? = nil) {
      self.init(snapshot: ["__typename": "Mutation", "updateDriversLicense": updateDriversLicense.flatMap { $0.snapshot }])
    }

    public var updateDriversLicense: UpdateDriversLicense? {
      get {
        return (snapshot["updateDriversLicense"] as? Snapshot).flatMap { UpdateDriversLicense(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "updateDriversLicense")
      }
    }

    public struct UpdateDriversLicense: GraphQLSelectionSet {
      public static let possibleTypes = ["DriversLicense"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("rawDLData", type: .scalar(String.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, rawDlData: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "DriversLicense", "id": id, "rawDLData": rawDlData, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var rawDlData: String? {
        get {
          return snapshot["rawDLData"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "rawDLData")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public final class DeleteDriversLicenseMutation: GraphQLMutation {
  public static let operationString =
    "mutation DeleteDriversLicense($input: DeleteDriversLicenseInput!, $condition: ModelDriversLicenseConditionInput) {\n  deleteDriversLicense(input: $input, condition: $condition) {\n    __typename\n    id\n    rawDLData\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public var input: DeleteDriversLicenseInput
  public var condition: ModelDriversLicenseConditionInput?

  public init(input: DeleteDriversLicenseInput, condition: ModelDriversLicenseConditionInput? = nil) {
    self.input = input
    self.condition = condition
  }

  public var variables: GraphQLMap? {
    return ["input": input, "condition": condition]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Mutation"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("deleteDriversLicense", arguments: ["input": GraphQLVariable("input"), "condition": GraphQLVariable("condition")], type: .object(DeleteDriversLicense.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(deleteDriversLicense: DeleteDriversLicense? = nil) {
      self.init(snapshot: ["__typename": "Mutation", "deleteDriversLicense": deleteDriversLicense.flatMap { $0.snapshot }])
    }

    public var deleteDriversLicense: DeleteDriversLicense? {
      get {
        return (snapshot["deleteDriversLicense"] as? Snapshot).flatMap { DeleteDriversLicense(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "deleteDriversLicense")
      }
    }

    public struct DeleteDriversLicense: GraphQLSelectionSet {
      public static let possibleTypes = ["DriversLicense"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("rawDLData", type: .scalar(String.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, rawDlData: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "DriversLicense", "id": id, "rawDLData": rawDlData, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var rawDlData: String? {
        get {
          return snapshot["rawDLData"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "rawDLData")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public final class GetAddressQuery: GraphQLQuery {
  public static let operationString =
    "query GetAddress($id: ID!) {\n  getAddress(id: $id) {\n    __typename\n    id\n    addrLine1\n    addrLine2\n    zipcode\n    city\n    state\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public var id: GraphQLID

  public init(id: GraphQLID) {
    self.id = id
  }

  public var variables: GraphQLMap? {
    return ["id": id]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Query"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("getAddress", arguments: ["id": GraphQLVariable("id")], type: .object(GetAddress.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(getAddress: GetAddress? = nil) {
      self.init(snapshot: ["__typename": "Query", "getAddress": getAddress.flatMap { $0.snapshot }])
    }

    public var getAddress: GetAddress? {
      get {
        return (snapshot["getAddress"] as? Snapshot).flatMap { GetAddress(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "getAddress")
      }
    }

    public struct GetAddress: GraphQLSelectionSet {
      public static let possibleTypes = ["Address"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("addrLine1", type: .scalar(String.self)),
        GraphQLField("addrLine2", type: .scalar(String.self)),
        GraphQLField("zipcode", type: .scalar(String.self)),
        GraphQLField("city", type: .scalar(String.self)),
        GraphQLField("state", type: .scalar(String.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var addrLine1: String? {
        get {
          return snapshot["addrLine1"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "addrLine1")
        }
      }

      public var addrLine2: String? {
        get {
          return snapshot["addrLine2"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "addrLine2")
        }
      }

      public var zipcode: String? {
        get {
          return snapshot["zipcode"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "zipcode")
        }
      }

      public var city: String? {
        get {
          return snapshot["city"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "city")
        }
      }

      public var state: String? {
        get {
          return snapshot["state"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "state")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public final class ListAddresssQuery: GraphQLQuery {
  public static let operationString =
    "query ListAddresss($filter: ModelAddressFilterInput, $limit: Int, $nextToken: String) {\n  listAddresss(filter: $filter, limit: $limit, nextToken: $nextToken) {\n    __typename\n    items {\n      __typename\n      id\n      addrLine1\n      addrLine2\n      zipcode\n      city\n      state\n      owner\n      createdAt\n      updatedAt\n    }\n    nextToken\n  }\n}"

  public var filter: ModelAddressFilterInput?
  public var limit: Int?
  public var nextToken: String?

  public init(filter: ModelAddressFilterInput? = nil, limit: Int? = nil, nextToken: String? = nil) {
    self.filter = filter
    self.limit = limit
    self.nextToken = nextToken
  }

  public var variables: GraphQLMap? {
    return ["filter": filter, "limit": limit, "nextToken": nextToken]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Query"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("listAddresss", arguments: ["filter": GraphQLVariable("filter"), "limit": GraphQLVariable("limit"), "nextToken": GraphQLVariable("nextToken")], type: .object(ListAddresss.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(listAddresss: ListAddresss? = nil) {
      self.init(snapshot: ["__typename": "Query", "listAddresss": listAddresss.flatMap { $0.snapshot }])
    }

    public var listAddresss: ListAddresss? {
      get {
        return (snapshot["listAddresss"] as? Snapshot).flatMap { ListAddresss(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "listAddresss")
      }
    }

    public struct ListAddresss: GraphQLSelectionSet {
      public static let possibleTypes = ["ModelAddressConnection"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("items", type: .list(.object(Item.selections))),
        GraphQLField("nextToken", type: .scalar(String.self)),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(items: [Item?]? = nil, nextToken: String? = nil) {
        self.init(snapshot: ["__typename": "ModelAddressConnection", "items": items.flatMap { $0.map { $0.flatMap { $0.snapshot } } }, "nextToken": nextToken])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var items: [Item?]? {
        get {
          return (snapshot["items"] as? [Snapshot?]).flatMap { $0.map { $0.flatMap { Item(snapshot: $0) } } }
        }
        set {
          snapshot.updateValue(newValue.flatMap { $0.map { $0.flatMap { $0.snapshot } } }, forKey: "items")
        }
      }

      public var nextToken: String? {
        get {
          return snapshot["nextToken"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "nextToken")
        }
      }

      public struct Item: GraphQLSelectionSet {
        public static let possibleTypes = ["Address"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("addrLine1", type: .scalar(String.self)),
          GraphQLField("addrLine2", type: .scalar(String.self)),
          GraphQLField("zipcode", type: .scalar(String.self)),
          GraphQLField("city", type: .scalar(String.self)),
          GraphQLField("state", type: .scalar(String.self)),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var addrLine1: String? {
          get {
            return snapshot["addrLine1"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "addrLine1")
          }
        }

        public var addrLine2: String? {
          get {
            return snapshot["addrLine2"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "addrLine2")
          }
        }

        public var zipcode: String? {
          get {
            return snapshot["zipcode"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "zipcode")
          }
        }

        public var city: String? {
          get {
            return snapshot["city"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "city")
          }
        }

        public var state: String? {
          get {
            return snapshot["state"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "state")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }
      }
    }
  }
}

public final class GetProfileQuery: GraphQLQuery {
  public static let operationString =
    "query GetProfile($id: ID!) {\n  getProfile(id: $id) {\n    __typename\n    id\n    firstname\n    lastname\n    idcode\n    userType\n    bio\n    status\n    emoji\n    profilePic {\n      __typename\n      ...S3Object\n    }\n    owner\n    hair\n    eye\n    height\n    phoneNum\n    addressObj {\n      __typename\n      id\n      addrLine1\n      addrLine2\n      zipcode\n      city\n      state\n      owner\n      createdAt\n      updatedAt\n    }\n    groupObj {\n      __typename\n      id\n      groupType\n      owner\n      createdAt\n      updatedAt\n    }\n    createdAt\n    updatedAt\n  }\n}"

  public static var requestString: String { return operationString.appending(S3Object.fragmentString) }

  public var id: GraphQLID

  public init(id: GraphQLID) {
    self.id = id
  }

  public var variables: GraphQLMap? {
    return ["id": id]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Query"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("getProfile", arguments: ["id": GraphQLVariable("id")], type: .object(GetProfile.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(getProfile: GetProfile? = nil) {
      self.init(snapshot: ["__typename": "Query", "getProfile": getProfile.flatMap { $0.snapshot }])
    }

    public var getProfile: GetProfile? {
      get {
        return (snapshot["getProfile"] as? Snapshot).flatMap { GetProfile(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "getProfile")
      }
    }

    public struct GetProfile: GraphQLSelectionSet {
      public static let possibleTypes = ["Profile"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("firstname", type: .nonNull(.scalar(String.self))),
        GraphQLField("lastname", type: .nonNull(.scalar(String.self))),
        GraphQLField("idcode", type: .scalar(String.self)),
        GraphQLField("userType", type: .scalar(UserEnum.self)),
        GraphQLField("bio", type: .scalar(String.self)),
        GraphQLField("status", type: .scalar(String.self)),
        GraphQLField("emoji", type: .scalar(String.self)),
        GraphQLField("profilePic", type: .object(ProfilePic.selections)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("hair", type: .scalar(String.self)),
        GraphQLField("eye", type: .scalar(String.self)),
        GraphQLField("height", type: .scalar(String.self)),
        GraphQLField("phoneNum", type: .scalar(String.self)),
        GraphQLField("addressObj", type: .object(AddressObj.selections)),
        GraphQLField("groupObj", type: .object(GroupObj.selections)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, firstname: String, lastname: String, idcode: String? = nil, userType: UserEnum? = nil, bio: String? = nil, status: String? = nil, emoji: String? = nil, profilePic: ProfilePic? = nil, owner: String? = nil, hair: String? = nil, eye: String? = nil, height: String? = nil, phoneNum: String? = nil, addressObj: AddressObj? = nil, groupObj: GroupObj? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "Profile", "id": id, "firstname": firstname, "lastname": lastname, "idcode": idcode, "userType": userType, "bio": bio, "status": status, "emoji": emoji, "profilePic": profilePic.flatMap { $0.snapshot }, "owner": owner, "hair": hair, "eye": eye, "height": height, "phoneNum": phoneNum, "addressObj": addressObj.flatMap { $0.snapshot }, "groupObj": groupObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var firstname: String {
        get {
          return snapshot["firstname"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "firstname")
        }
      }

      public var lastname: String {
        get {
          return snapshot["lastname"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "lastname")
        }
      }

      public var idcode: String? {
        get {
          return snapshot["idcode"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcode")
        }
      }

      public var userType: UserEnum? {
        get {
          return snapshot["userType"] as? UserEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "userType")
        }
      }

      public var bio: String? {
        get {
          return snapshot["bio"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "bio")
        }
      }

      public var status: String? {
        get {
          return snapshot["status"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "status")
        }
      }

      public var emoji: String? {
        get {
          return snapshot["emoji"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "emoji")
        }
      }

      public var profilePic: ProfilePic? {
        get {
          return (snapshot["profilePic"] as? Snapshot).flatMap { ProfilePic(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "profilePic")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var hair: String? {
        get {
          return snapshot["hair"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "hair")
        }
      }

      public var eye: String? {
        get {
          return snapshot["eye"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "eye")
        }
      }

      public var height: String? {
        get {
          return snapshot["height"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "height")
        }
      }

      public var phoneNum: String? {
        get {
          return snapshot["phoneNum"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "phoneNum")
        }
      }

      public var addressObj: AddressObj? {
        get {
          return (snapshot["addressObj"] as? Snapshot).flatMap { AddressObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "addressObj")
        }
      }

      public var groupObj: GroupObj? {
        get {
          return (snapshot["groupObj"] as? Snapshot).flatMap { GroupObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "groupObj")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }

      public struct ProfilePic: GraphQLSelectionSet {
        public static let possibleTypes = ["S3Object"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
          GraphQLField("key", type: .nonNull(.scalar(String.self))),
          GraphQLField("region", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(bucket: String, key: String, region: String) {
          self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var bucket: String {
          get {
            return snapshot["bucket"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bucket")
          }
        }

        public var key: String {
          get {
            return snapshot["key"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "key")
          }
        }

        public var region: String {
          get {
            return snapshot["region"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "region")
          }
        }

        public var fragments: Fragments {
          get {
            return Fragments(snapshot: snapshot)
          }
          set {
            snapshot += newValue.snapshot
          }
        }

        public struct Fragments {
          public var snapshot: Snapshot

          public var s3Object: S3Object {
            get {
              return S3Object(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }
        }
      }

      public struct AddressObj: GraphQLSelectionSet {
        public static let possibleTypes = ["Address"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("addrLine1", type: .scalar(String.self)),
          GraphQLField("addrLine2", type: .scalar(String.self)),
          GraphQLField("zipcode", type: .scalar(String.self)),
          GraphQLField("city", type: .scalar(String.self)),
          GraphQLField("state", type: .scalar(String.self)),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var addrLine1: String? {
          get {
            return snapshot["addrLine1"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "addrLine1")
          }
        }

        public var addrLine2: String? {
          get {
            return snapshot["addrLine2"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "addrLine2")
          }
        }

        public var zipcode: String? {
          get {
            return snapshot["zipcode"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "zipcode")
          }
        }

        public var city: String? {
          get {
            return snapshot["city"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "city")
          }
        }

        public var state: String? {
          get {
            return snapshot["state"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "state")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }
      }

      public struct GroupObj: GraphQLSelectionSet {
        public static let possibleTypes = ["UserGroup"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var groupType: GroupTypeEnum {
          get {
            return snapshot["groupType"]! as! GroupTypeEnum
          }
          set {
            snapshot.updateValue(newValue, forKey: "groupType")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }
      }
    }
  }
}

public final class ListProfilesQuery: GraphQLQuery {
  public static let operationString =
    "query ListProfiles($id: ID, $filter: ModelProfileFilterInput, $limit: Int, $nextToken: String, $sortDirection: ModelSortDirection) {\n  listProfiles(id: $id, filter: $filter, limit: $limit, nextToken: $nextToken, sortDirection: $sortDirection) {\n    __typename\n    items {\n      __typename\n      id\n      firstname\n      lastname\n      idcode\n      userType\n      bio\n      status\n      emoji\n      profilePic {\n        __typename\n        ...S3Object\n      }\n      owner\n      hair\n      eye\n      height\n      phoneNum\n      addressObj {\n        __typename\n        id\n        addrLine1\n        addrLine2\n        zipcode\n        city\n        state\n        owner\n        createdAt\n        updatedAt\n      }\n      groupObj {\n        __typename\n        id\n        groupType\n        owner\n        createdAt\n        updatedAt\n      }\n      createdAt\n      updatedAt\n    }\n    nextToken\n  }\n}"

  public static var requestString: String { return operationString.appending(S3Object.fragmentString) }

  public var id: GraphQLID?
  public var filter: ModelProfileFilterInput?
  public var limit: Int?
  public var nextToken: String?
  public var sortDirection: ModelSortDirection?

  public init(id: GraphQLID? = nil, filter: ModelProfileFilterInput? = nil, limit: Int? = nil, nextToken: String? = nil, sortDirection: ModelSortDirection? = nil) {
    self.id = id
    self.filter = filter
    self.limit = limit
    self.nextToken = nextToken
    self.sortDirection = sortDirection
  }

  public var variables: GraphQLMap? {
    return ["id": id, "filter": filter, "limit": limit, "nextToken": nextToken, "sortDirection": sortDirection]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Query"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("listProfiles", arguments: ["id": GraphQLVariable("id"), "filter": GraphQLVariable("filter"), "limit": GraphQLVariable("limit"), "nextToken": GraphQLVariable("nextToken"), "sortDirection": GraphQLVariable("sortDirection")], type: .object(ListProfile.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(listProfiles: ListProfile? = nil) {
      self.init(snapshot: ["__typename": "Query", "listProfiles": listProfiles.flatMap { $0.snapshot }])
    }

    public var listProfiles: ListProfile? {
      get {
        return (snapshot["listProfiles"] as? Snapshot).flatMap { ListProfile(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "listProfiles")
      }
    }

    public struct ListProfile: GraphQLSelectionSet {
      public static let possibleTypes = ["ModelProfileConnection"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("items", type: .list(.object(Item.selections))),
        GraphQLField("nextToken", type: .scalar(String.self)),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(items: [Item?]? = nil, nextToken: String? = nil) {
        self.init(snapshot: ["__typename": "ModelProfileConnection", "items": items.flatMap { $0.map { $0.flatMap { $0.snapshot } } }, "nextToken": nextToken])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var items: [Item?]? {
        get {
          return (snapshot["items"] as? [Snapshot?]).flatMap { $0.map { $0.flatMap { Item(snapshot: $0) } } }
        }
        set {
          snapshot.updateValue(newValue.flatMap { $0.map { $0.flatMap { $0.snapshot } } }, forKey: "items")
        }
      }

      public var nextToken: String? {
        get {
          return snapshot["nextToken"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "nextToken")
        }
      }

      public struct Item: GraphQLSelectionSet {
        public static let possibleTypes = ["Profile"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("firstname", type: .nonNull(.scalar(String.self))),
          GraphQLField("lastname", type: .nonNull(.scalar(String.self))),
          GraphQLField("idcode", type: .scalar(String.self)),
          GraphQLField("userType", type: .scalar(UserEnum.self)),
          GraphQLField("bio", type: .scalar(String.self)),
          GraphQLField("status", type: .scalar(String.self)),
          GraphQLField("emoji", type: .scalar(String.self)),
          GraphQLField("profilePic", type: .object(ProfilePic.selections)),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("hair", type: .scalar(String.self)),
          GraphQLField("eye", type: .scalar(String.self)),
          GraphQLField("height", type: .scalar(String.self)),
          GraphQLField("phoneNum", type: .scalar(String.self)),
          GraphQLField("addressObj", type: .object(AddressObj.selections)),
          GraphQLField("groupObj", type: .object(GroupObj.selections)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, firstname: String, lastname: String, idcode: String? = nil, userType: UserEnum? = nil, bio: String? = nil, status: String? = nil, emoji: String? = nil, profilePic: ProfilePic? = nil, owner: String? = nil, hair: String? = nil, eye: String? = nil, height: String? = nil, phoneNum: String? = nil, addressObj: AddressObj? = nil, groupObj: GroupObj? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "Profile", "id": id, "firstname": firstname, "lastname": lastname, "idcode": idcode, "userType": userType, "bio": bio, "status": status, "emoji": emoji, "profilePic": profilePic.flatMap { $0.snapshot }, "owner": owner, "hair": hair, "eye": eye, "height": height, "phoneNum": phoneNum, "addressObj": addressObj.flatMap { $0.snapshot }, "groupObj": groupObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var firstname: String {
          get {
            return snapshot["firstname"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "firstname")
          }
        }

        public var lastname: String {
          get {
            return snapshot["lastname"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "lastname")
          }
        }

        public var idcode: String? {
          get {
            return snapshot["idcode"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "idcode")
          }
        }

        public var userType: UserEnum? {
          get {
            return snapshot["userType"] as? UserEnum
          }
          set {
            snapshot.updateValue(newValue, forKey: "userType")
          }
        }

        public var bio: String? {
          get {
            return snapshot["bio"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bio")
          }
        }

        public var status: String? {
          get {
            return snapshot["status"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "status")
          }
        }

        public var emoji: String? {
          get {
            return snapshot["emoji"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "emoji")
          }
        }

        public var profilePic: ProfilePic? {
          get {
            return (snapshot["profilePic"] as? Snapshot).flatMap { ProfilePic(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "profilePic")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var hair: String? {
          get {
            return snapshot["hair"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "hair")
          }
        }

        public var eye: String? {
          get {
            return snapshot["eye"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "eye")
          }
        }

        public var height: String? {
          get {
            return snapshot["height"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "height")
          }
        }

        public var phoneNum: String? {
          get {
            return snapshot["phoneNum"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "phoneNum")
          }
        }

        public var addressObj: AddressObj? {
          get {
            return (snapshot["addressObj"] as? Snapshot).flatMap { AddressObj(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "addressObj")
          }
        }

        public var groupObj: GroupObj? {
          get {
            return (snapshot["groupObj"] as? Snapshot).flatMap { GroupObj(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "groupObj")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }

        public struct ProfilePic: GraphQLSelectionSet {
          public static let possibleTypes = ["S3Object"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
            GraphQLField("key", type: .nonNull(.scalar(String.self))),
            GraphQLField("region", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(bucket: String, key: String, region: String) {
            self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var bucket: String {
            get {
              return snapshot["bucket"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "bucket")
            }
          }

          public var key: String {
            get {
              return snapshot["key"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "key")
            }
          }

          public var region: String {
            get {
              return snapshot["region"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "region")
            }
          }

          public var fragments: Fragments {
            get {
              return Fragments(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }

          public struct Fragments {
            public var snapshot: Snapshot

            public var s3Object: S3Object {
              get {
                return S3Object(snapshot: snapshot)
              }
              set {
                snapshot += newValue.snapshot
              }
            }
          }
        }

        public struct AddressObj: GraphQLSelectionSet {
          public static let possibleTypes = ["Address"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
            GraphQLField("addrLine1", type: .scalar(String.self)),
            GraphQLField("addrLine2", type: .scalar(String.self)),
            GraphQLField("zipcode", type: .scalar(String.self)),
            GraphQLField("city", type: .scalar(String.self)),
            GraphQLField("state", type: .scalar(String.self)),
            GraphQLField("owner", type: .scalar(String.self)),
            GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
            GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
            self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var id: GraphQLID {
            get {
              return snapshot["id"]! as! GraphQLID
            }
            set {
              snapshot.updateValue(newValue, forKey: "id")
            }
          }

          public var addrLine1: String? {
            get {
              return snapshot["addrLine1"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "addrLine1")
            }
          }

          public var addrLine2: String? {
            get {
              return snapshot["addrLine2"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "addrLine2")
            }
          }

          public var zipcode: String? {
            get {
              return snapshot["zipcode"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "zipcode")
            }
          }

          public var city: String? {
            get {
              return snapshot["city"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "city")
            }
          }

          public var state: String? {
            get {
              return snapshot["state"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "state")
            }
          }

          public var owner: String? {
            get {
              return snapshot["owner"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "owner")
            }
          }

          public var createdAt: String {
            get {
              return snapshot["createdAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "createdAt")
            }
          }

          public var updatedAt: String {
            get {
              return snapshot["updatedAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "updatedAt")
            }
          }
        }

        public struct GroupObj: GraphQLSelectionSet {
          public static let possibleTypes = ["UserGroup"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
            GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
            GraphQLField("owner", type: .scalar(String.self)),
            GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
            GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
            self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var id: GraphQLID {
            get {
              return snapshot["id"]! as! GraphQLID
            }
            set {
              snapshot.updateValue(newValue, forKey: "id")
            }
          }

          public var groupType: GroupTypeEnum {
            get {
              return snapshot["groupType"]! as! GroupTypeEnum
            }
            set {
              snapshot.updateValue(newValue, forKey: "groupType")
            }
          }

          public var owner: String? {
            get {
              return snapshot["owner"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "owner")
            }
          }

          public var createdAt: String {
            get {
              return snapshot["createdAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "createdAt")
            }
          }

          public var updatedAt: String {
            get {
              return snapshot["updatedAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "updatedAt")
            }
          }
        }
      }
    }
  }
}

public final class GetCardOwnerQuery: GraphQLQuery {
  public static let operationString =
    "query GetCardOwner($id: ID!, $idcode: String!) {\n  getCardOwner(id: $id, idcode: $idcode) {\n    __typename\n    id\n    idcode\n    profileID\n    idpic {\n      __typename\n      ...S3Object\n    }\n    idcardType\n    owner\n    profileObj {\n      __typename\n      id\n      firstname\n      lastname\n      idcode\n      userType\n      bio\n      status\n      emoji\n      profilePic {\n        __typename\n        ...S3Object\n      }\n      owner\n      hair\n      eye\n      height\n      phoneNum\n      addressObj {\n        __typename\n        id\n        addrLine1\n        addrLine2\n        zipcode\n        city\n        state\n        owner\n        createdAt\n        updatedAt\n      }\n      groupObj {\n        __typename\n        id\n        groupType\n        owner\n        createdAt\n        updatedAt\n      }\n      createdAt\n      updatedAt\n    }\n    createdAt\n    updatedAt\n  }\n}"

  public static var requestString: String { return operationString.appending(S3Object.fragmentString) }

  public var id: GraphQLID
  public var idcode: String

  public init(id: GraphQLID, idcode: String) {
    self.id = id
    self.idcode = idcode
  }

  public var variables: GraphQLMap? {
    return ["id": id, "idcode": idcode]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Query"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("getCardOwner", arguments: ["id": GraphQLVariable("id"), "idcode": GraphQLVariable("idcode")], type: .object(GetCardOwner.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(getCardOwner: GetCardOwner? = nil) {
      self.init(snapshot: ["__typename": "Query", "getCardOwner": getCardOwner.flatMap { $0.snapshot }])
    }

    public var getCardOwner: GetCardOwner? {
      get {
        return (snapshot["getCardOwner"] as? Snapshot).flatMap { GetCardOwner(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "getCardOwner")
      }
    }

    public struct GetCardOwner: GraphQLSelectionSet {
      public static let possibleTypes = ["CardOwner"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("idcode", type: .nonNull(.scalar(String.self))),
        GraphQLField("profileID", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("idpic", type: .object(Idpic.selections)),
        GraphQLField("idcardType", type: .scalar(IdCardTypeEnum.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("profileObj", type: .object(ProfileObj.selections)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, idcode: String, profileId: GraphQLID, idpic: Idpic? = nil, idcardType: IdCardTypeEnum? = nil, owner: String? = nil, profileObj: ProfileObj? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "CardOwner", "id": id, "idcode": idcode, "profileID": profileId, "idpic": idpic.flatMap { $0.snapshot }, "idcardType": idcardType, "owner": owner, "profileObj": profileObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var idcode: String {
        get {
          return snapshot["idcode"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcode")
        }
      }

      public var profileId: GraphQLID {
        get {
          return snapshot["profileID"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "profileID")
        }
      }

      public var idpic: Idpic? {
        get {
          return (snapshot["idpic"] as? Snapshot).flatMap { Idpic(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "idpic")
        }
      }

      public var idcardType: IdCardTypeEnum? {
        get {
          return snapshot["idcardType"] as? IdCardTypeEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcardType")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var profileObj: ProfileObj? {
        get {
          return (snapshot["profileObj"] as? Snapshot).flatMap { ProfileObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "profileObj")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }

      public struct Idpic: GraphQLSelectionSet {
        public static let possibleTypes = ["S3Object"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
          GraphQLField("key", type: .nonNull(.scalar(String.self))),
          GraphQLField("region", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(bucket: String, key: String, region: String) {
          self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var bucket: String {
          get {
            return snapshot["bucket"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bucket")
          }
        }

        public var key: String {
          get {
            return snapshot["key"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "key")
          }
        }

        public var region: String {
          get {
            return snapshot["region"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "region")
          }
        }

        public var fragments: Fragments {
          get {
            return Fragments(snapshot: snapshot)
          }
          set {
            snapshot += newValue.snapshot
          }
        }

        public struct Fragments {
          public var snapshot: Snapshot

          public var s3Object: S3Object {
            get {
              return S3Object(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }
        }
      }

      public struct ProfileObj: GraphQLSelectionSet {
        public static let possibleTypes = ["Profile"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("firstname", type: .nonNull(.scalar(String.self))),
          GraphQLField("lastname", type: .nonNull(.scalar(String.self))),
          GraphQLField("idcode", type: .scalar(String.self)),
          GraphQLField("userType", type: .scalar(UserEnum.self)),
          GraphQLField("bio", type: .scalar(String.self)),
          GraphQLField("status", type: .scalar(String.self)),
          GraphQLField("emoji", type: .scalar(String.self)),
          GraphQLField("profilePic", type: .object(ProfilePic.selections)),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("hair", type: .scalar(String.self)),
          GraphQLField("eye", type: .scalar(String.self)),
          GraphQLField("height", type: .scalar(String.self)),
          GraphQLField("phoneNum", type: .scalar(String.self)),
          GraphQLField("addressObj", type: .object(AddressObj.selections)),
          GraphQLField("groupObj", type: .object(GroupObj.selections)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, firstname: String, lastname: String, idcode: String? = nil, userType: UserEnum? = nil, bio: String? = nil, status: String? = nil, emoji: String? = nil, profilePic: ProfilePic? = nil, owner: String? = nil, hair: String? = nil, eye: String? = nil, height: String? = nil, phoneNum: String? = nil, addressObj: AddressObj? = nil, groupObj: GroupObj? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "Profile", "id": id, "firstname": firstname, "lastname": lastname, "idcode": idcode, "userType": userType, "bio": bio, "status": status, "emoji": emoji, "profilePic": profilePic.flatMap { $0.snapshot }, "owner": owner, "hair": hair, "eye": eye, "height": height, "phoneNum": phoneNum, "addressObj": addressObj.flatMap { $0.snapshot }, "groupObj": groupObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var firstname: String {
          get {
            return snapshot["firstname"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "firstname")
          }
        }

        public var lastname: String {
          get {
            return snapshot["lastname"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "lastname")
          }
        }

        public var idcode: String? {
          get {
            return snapshot["idcode"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "idcode")
          }
        }

        public var userType: UserEnum? {
          get {
            return snapshot["userType"] as? UserEnum
          }
          set {
            snapshot.updateValue(newValue, forKey: "userType")
          }
        }

        public var bio: String? {
          get {
            return snapshot["bio"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bio")
          }
        }

        public var status: String? {
          get {
            return snapshot["status"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "status")
          }
        }

        public var emoji: String? {
          get {
            return snapshot["emoji"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "emoji")
          }
        }

        public var profilePic: ProfilePic? {
          get {
            return (snapshot["profilePic"] as? Snapshot).flatMap { ProfilePic(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "profilePic")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var hair: String? {
          get {
            return snapshot["hair"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "hair")
          }
        }

        public var eye: String? {
          get {
            return snapshot["eye"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "eye")
          }
        }

        public var height: String? {
          get {
            return snapshot["height"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "height")
          }
        }

        public var phoneNum: String? {
          get {
            return snapshot["phoneNum"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "phoneNum")
          }
        }

        public var addressObj: AddressObj? {
          get {
            return (snapshot["addressObj"] as? Snapshot).flatMap { AddressObj(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "addressObj")
          }
        }

        public var groupObj: GroupObj? {
          get {
            return (snapshot["groupObj"] as? Snapshot).flatMap { GroupObj(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "groupObj")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }

        public struct ProfilePic: GraphQLSelectionSet {
          public static let possibleTypes = ["S3Object"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
            GraphQLField("key", type: .nonNull(.scalar(String.self))),
            GraphQLField("region", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(bucket: String, key: String, region: String) {
            self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var bucket: String {
            get {
              return snapshot["bucket"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "bucket")
            }
          }

          public var key: String {
            get {
              return snapshot["key"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "key")
            }
          }

          public var region: String {
            get {
              return snapshot["region"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "region")
            }
          }

          public var fragments: Fragments {
            get {
              return Fragments(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }

          public struct Fragments {
            public var snapshot: Snapshot

            public var s3Object: S3Object {
              get {
                return S3Object(snapshot: snapshot)
              }
              set {
                snapshot += newValue.snapshot
              }
            }
          }
        }

        public struct AddressObj: GraphQLSelectionSet {
          public static let possibleTypes = ["Address"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
            GraphQLField("addrLine1", type: .scalar(String.self)),
            GraphQLField("addrLine2", type: .scalar(String.self)),
            GraphQLField("zipcode", type: .scalar(String.self)),
            GraphQLField("city", type: .scalar(String.self)),
            GraphQLField("state", type: .scalar(String.self)),
            GraphQLField("owner", type: .scalar(String.self)),
            GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
            GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
            self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var id: GraphQLID {
            get {
              return snapshot["id"]! as! GraphQLID
            }
            set {
              snapshot.updateValue(newValue, forKey: "id")
            }
          }

          public var addrLine1: String? {
            get {
              return snapshot["addrLine1"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "addrLine1")
            }
          }

          public var addrLine2: String? {
            get {
              return snapshot["addrLine2"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "addrLine2")
            }
          }

          public var zipcode: String? {
            get {
              return snapshot["zipcode"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "zipcode")
            }
          }

          public var city: String? {
            get {
              return snapshot["city"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "city")
            }
          }

          public var state: String? {
            get {
              return snapshot["state"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "state")
            }
          }

          public var owner: String? {
            get {
              return snapshot["owner"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "owner")
            }
          }

          public var createdAt: String {
            get {
              return snapshot["createdAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "createdAt")
            }
          }

          public var updatedAt: String {
            get {
              return snapshot["updatedAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "updatedAt")
            }
          }
        }

        public struct GroupObj: GraphQLSelectionSet {
          public static let possibleTypes = ["UserGroup"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
            GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
            GraphQLField("owner", type: .scalar(String.self)),
            GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
            GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
            self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var id: GraphQLID {
            get {
              return snapshot["id"]! as! GraphQLID
            }
            set {
              snapshot.updateValue(newValue, forKey: "id")
            }
          }

          public var groupType: GroupTypeEnum {
            get {
              return snapshot["groupType"]! as! GroupTypeEnum
            }
            set {
              snapshot.updateValue(newValue, forKey: "groupType")
            }
          }

          public var owner: String? {
            get {
              return snapshot["owner"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "owner")
            }
          }

          public var createdAt: String {
            get {
              return snapshot["createdAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "createdAt")
            }
          }

          public var updatedAt: String {
            get {
              return snapshot["updatedAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "updatedAt")
            }
          }
        }
      }
    }
  }
}

public final class ListCardOwnersQuery: GraphQLQuery {
  public static let operationString =
    "query ListCardOwners($id: ID, $idcode: ModelStringKeyConditionInput, $filter: ModelCardOwnerFilterInput, $limit: Int, $nextToken: String, $sortDirection: ModelSortDirection) {\n  listCardOwners(id: $id, idcode: $idcode, filter: $filter, limit: $limit, nextToken: $nextToken, sortDirection: $sortDirection) {\n    __typename\n    items {\n      __typename\n      id\n      idcode\n      profileID\n      idpic {\n        __typename\n        ...S3Object\n      }\n      idcardType\n      owner\n      profileObj {\n        __typename\n        id\n        firstname\n        lastname\n        idcode\n        userType\n        bio\n        status\n        emoji\n        owner\n        hair\n        eye\n        height\n        phoneNum\n        createdAt\n        updatedAt\n      }\n      createdAt\n      updatedAt\n    }\n    nextToken\n  }\n}"

  public static var requestString: String { return operationString.appending(S3Object.fragmentString) }

  public var id: GraphQLID?
  public var idcode: ModelStringKeyConditionInput?
  public var filter: ModelCardOwnerFilterInput?
  public var limit: Int?
  public var nextToken: String?
  public var sortDirection: ModelSortDirection?

  public init(id: GraphQLID? = nil, idcode: ModelStringKeyConditionInput? = nil, filter: ModelCardOwnerFilterInput? = nil, limit: Int? = nil, nextToken: String? = nil, sortDirection: ModelSortDirection? = nil) {
    self.id = id
    self.idcode = idcode
    self.filter = filter
    self.limit = limit
    self.nextToken = nextToken
    self.sortDirection = sortDirection
  }

  public var variables: GraphQLMap? {
    return ["id": id, "idcode": idcode, "filter": filter, "limit": limit, "nextToken": nextToken, "sortDirection": sortDirection]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Query"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("listCardOwners", arguments: ["id": GraphQLVariable("id"), "idcode": GraphQLVariable("idcode"), "filter": GraphQLVariable("filter"), "limit": GraphQLVariable("limit"), "nextToken": GraphQLVariable("nextToken"), "sortDirection": GraphQLVariable("sortDirection")], type: .object(ListCardOwner.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(listCardOwners: ListCardOwner? = nil) {
      self.init(snapshot: ["__typename": "Query", "listCardOwners": listCardOwners.flatMap { $0.snapshot }])
    }

    public var listCardOwners: ListCardOwner? {
      get {
        return (snapshot["listCardOwners"] as? Snapshot).flatMap { ListCardOwner(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "listCardOwners")
      }
    }

    public struct ListCardOwner: GraphQLSelectionSet {
      public static let possibleTypes = ["ModelCardOwnerConnection"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("items", type: .list(.object(Item.selections))),
        GraphQLField("nextToken", type: .scalar(String.self)),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(items: [Item?]? = nil, nextToken: String? = nil) {
        self.init(snapshot: ["__typename": "ModelCardOwnerConnection", "items": items.flatMap { $0.map { $0.flatMap { $0.snapshot } } }, "nextToken": nextToken])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var items: [Item?]? {
        get {
          return (snapshot["items"] as? [Snapshot?]).flatMap { $0.map { $0.flatMap { Item(snapshot: $0) } } }
        }
        set {
          snapshot.updateValue(newValue.flatMap { $0.map { $0.flatMap { $0.snapshot } } }, forKey: "items")
        }
      }

      public var nextToken: String? {
        get {
          return snapshot["nextToken"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "nextToken")
        }
      }

      public struct Item: GraphQLSelectionSet {
        public static let possibleTypes = ["CardOwner"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("idcode", type: .nonNull(.scalar(String.self))),
          GraphQLField("profileID", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("idpic", type: .object(Idpic.selections)),
          GraphQLField("idcardType", type: .scalar(IdCardTypeEnum.self)),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("profileObj", type: .object(ProfileObj.selections)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, idcode: String, profileId: GraphQLID, idpic: Idpic? = nil, idcardType: IdCardTypeEnum? = nil, owner: String? = nil, profileObj: ProfileObj? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "CardOwner", "id": id, "idcode": idcode, "profileID": profileId, "idpic": idpic.flatMap { $0.snapshot }, "idcardType": idcardType, "owner": owner, "profileObj": profileObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var idcode: String {
          get {
            return snapshot["idcode"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "idcode")
          }
        }

        public var profileId: GraphQLID {
          get {
            return snapshot["profileID"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "profileID")
          }
        }

        public var idpic: Idpic? {
          get {
            return (snapshot["idpic"] as? Snapshot).flatMap { Idpic(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "idpic")
          }
        }

        public var idcardType: IdCardTypeEnum? {
          get {
            return snapshot["idcardType"] as? IdCardTypeEnum
          }
          set {
            snapshot.updateValue(newValue, forKey: "idcardType")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var profileObj: ProfileObj? {
          get {
            return (snapshot["profileObj"] as? Snapshot).flatMap { ProfileObj(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "profileObj")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }

        public struct Idpic: GraphQLSelectionSet {
          public static let possibleTypes = ["S3Object"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
            GraphQLField("key", type: .nonNull(.scalar(String.self))),
            GraphQLField("region", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(bucket: String, key: String, region: String) {
            self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var bucket: String {
            get {
              return snapshot["bucket"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "bucket")
            }
          }

          public var key: String {
            get {
              return snapshot["key"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "key")
            }
          }

          public var region: String {
            get {
              return snapshot["region"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "region")
            }
          }

          public var fragments: Fragments {
            get {
              return Fragments(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }

          public struct Fragments {
            public var snapshot: Snapshot

            public var s3Object: S3Object {
              get {
                return S3Object(snapshot: snapshot)
              }
              set {
                snapshot += newValue.snapshot
              }
            }
          }
        }

        public struct ProfileObj: GraphQLSelectionSet {
          public static let possibleTypes = ["Profile"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
            GraphQLField("firstname", type: .nonNull(.scalar(String.self))),
            GraphQLField("lastname", type: .nonNull(.scalar(String.self))),
            GraphQLField("idcode", type: .scalar(String.self)),
            GraphQLField("userType", type: .scalar(UserEnum.self)),
            GraphQLField("bio", type: .scalar(String.self)),
            GraphQLField("status", type: .scalar(String.self)),
            GraphQLField("emoji", type: .scalar(String.self)),
            GraphQLField("owner", type: .scalar(String.self)),
            GraphQLField("hair", type: .scalar(String.self)),
            GraphQLField("eye", type: .scalar(String.self)),
            GraphQLField("height", type: .scalar(String.self)),
            GraphQLField("phoneNum", type: .scalar(String.self)),
            GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
            GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(id: GraphQLID, firstname: String, lastname: String, idcode: String? = nil, userType: UserEnum? = nil, bio: String? = nil, status: String? = nil, emoji: String? = nil, owner: String? = nil, hair: String? = nil, eye: String? = nil, height: String? = nil, phoneNum: String? = nil, createdAt: String, updatedAt: String) {
            self.init(snapshot: ["__typename": "Profile", "id": id, "firstname": firstname, "lastname": lastname, "idcode": idcode, "userType": userType, "bio": bio, "status": status, "emoji": emoji, "owner": owner, "hair": hair, "eye": eye, "height": height, "phoneNum": phoneNum, "createdAt": createdAt, "updatedAt": updatedAt])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var id: GraphQLID {
            get {
              return snapshot["id"]! as! GraphQLID
            }
            set {
              snapshot.updateValue(newValue, forKey: "id")
            }
          }

          public var firstname: String {
            get {
              return snapshot["firstname"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "firstname")
            }
          }

          public var lastname: String {
            get {
              return snapshot["lastname"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "lastname")
            }
          }

          public var idcode: String? {
            get {
              return snapshot["idcode"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "idcode")
            }
          }

          public var userType: UserEnum? {
            get {
              return snapshot["userType"] as? UserEnum
            }
            set {
              snapshot.updateValue(newValue, forKey: "userType")
            }
          }

          public var bio: String? {
            get {
              return snapshot["bio"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "bio")
            }
          }

          public var status: String? {
            get {
              return snapshot["status"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "status")
            }
          }

          public var emoji: String? {
            get {
              return snapshot["emoji"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "emoji")
            }
          }

          public var owner: String? {
            get {
              return snapshot["owner"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "owner")
            }
          }

          public var hair: String? {
            get {
              return snapshot["hair"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "hair")
            }
          }

          public var eye: String? {
            get {
              return snapshot["eye"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "eye")
            }
          }

          public var height: String? {
            get {
              return snapshot["height"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "height")
            }
          }

          public var phoneNum: String? {
            get {
              return snapshot["phoneNum"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "phoneNum")
            }
          }

          public var createdAt: String {
            get {
              return snapshot["createdAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "createdAt")
            }
          }

          public var updatedAt: String {
            get {
              return snapshot["updatedAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "updatedAt")
            }
          }
        }
      }
    }
  }
}

public final class GetUserGroupQuery: GraphQLQuery {
  public static let operationString =
    "query GetUserGroup($id: ID!) {\n  getUserGroup(id: $id) {\n    __typename\n    id\n    groupType\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public var id: GraphQLID

  public init(id: GraphQLID) {
    self.id = id
  }

  public var variables: GraphQLMap? {
    return ["id": id]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Query"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("getUserGroup", arguments: ["id": GraphQLVariable("id")], type: .object(GetUserGroup.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(getUserGroup: GetUserGroup? = nil) {
      self.init(snapshot: ["__typename": "Query", "getUserGroup": getUserGroup.flatMap { $0.snapshot }])
    }

    public var getUserGroup: GetUserGroup? {
      get {
        return (snapshot["getUserGroup"] as? Snapshot).flatMap { GetUserGroup(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "getUserGroup")
      }
    }

    public struct GetUserGroup: GraphQLSelectionSet {
      public static let possibleTypes = ["UserGroup"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var groupType: GroupTypeEnum {
        get {
          return snapshot["groupType"]! as! GroupTypeEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "groupType")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public final class ListUserGroupsQuery: GraphQLQuery {
  public static let operationString =
    "query ListUserGroups($id: ID, $filter: ModelUserGroupFilterInput, $limit: Int, $nextToken: String, $sortDirection: ModelSortDirection) {\n  listUserGroups(id: $id, filter: $filter, limit: $limit, nextToken: $nextToken, sortDirection: $sortDirection) {\n    __typename\n    items {\n      __typename\n      id\n      groupType\n      owner\n      createdAt\n      updatedAt\n    }\n    nextToken\n  }\n}"

  public var id: GraphQLID?
  public var filter: ModelUserGroupFilterInput?
  public var limit: Int?
  public var nextToken: String?
  public var sortDirection: ModelSortDirection?

  public init(id: GraphQLID? = nil, filter: ModelUserGroupFilterInput? = nil, limit: Int? = nil, nextToken: String? = nil, sortDirection: ModelSortDirection? = nil) {
    self.id = id
    self.filter = filter
    self.limit = limit
    self.nextToken = nextToken
    self.sortDirection = sortDirection
  }

  public var variables: GraphQLMap? {
    return ["id": id, "filter": filter, "limit": limit, "nextToken": nextToken, "sortDirection": sortDirection]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Query"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("listUserGroups", arguments: ["id": GraphQLVariable("id"), "filter": GraphQLVariable("filter"), "limit": GraphQLVariable("limit"), "nextToken": GraphQLVariable("nextToken"), "sortDirection": GraphQLVariable("sortDirection")], type: .object(ListUserGroup.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(listUserGroups: ListUserGroup? = nil) {
      self.init(snapshot: ["__typename": "Query", "listUserGroups": listUserGroups.flatMap { $0.snapshot }])
    }

    public var listUserGroups: ListUserGroup? {
      get {
        return (snapshot["listUserGroups"] as? Snapshot).flatMap { ListUserGroup(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "listUserGroups")
      }
    }

    public struct ListUserGroup: GraphQLSelectionSet {
      public static let possibleTypes = ["ModelUserGroupConnection"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("items", type: .list(.object(Item.selections))),
        GraphQLField("nextToken", type: .scalar(String.self)),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(items: [Item?]? = nil, nextToken: String? = nil) {
        self.init(snapshot: ["__typename": "ModelUserGroupConnection", "items": items.flatMap { $0.map { $0.flatMap { $0.snapshot } } }, "nextToken": nextToken])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var items: [Item?]? {
        get {
          return (snapshot["items"] as? [Snapshot?]).flatMap { $0.map { $0.flatMap { Item(snapshot: $0) } } }
        }
        set {
          snapshot.updateValue(newValue.flatMap { $0.map { $0.flatMap { $0.snapshot } } }, forKey: "items")
        }
      }

      public var nextToken: String? {
        get {
          return snapshot["nextToken"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "nextToken")
        }
      }

      public struct Item: GraphQLSelectionSet {
        public static let possibleTypes = ["UserGroup"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var groupType: GroupTypeEnum {
          get {
            return snapshot["groupType"]! as! GroupTypeEnum
          }
          set {
            snapshot.updateValue(newValue, forKey: "groupType")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }
      }
    }
  }
}

public final class GetDriversLicenseQuery: GraphQLQuery {
  public static let operationString =
    "query GetDriversLicense($id: ID!) {\n  getDriversLicense(id: $id) {\n    __typename\n    id\n    rawDLData\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public var id: GraphQLID

  public init(id: GraphQLID) {
    self.id = id
  }

  public var variables: GraphQLMap? {
    return ["id": id]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Query"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("getDriversLicense", arguments: ["id": GraphQLVariable("id")], type: .object(GetDriversLicense.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(getDriversLicense: GetDriversLicense? = nil) {
      self.init(snapshot: ["__typename": "Query", "getDriversLicense": getDriversLicense.flatMap { $0.snapshot }])
    }

    public var getDriversLicense: GetDriversLicense? {
      get {
        return (snapshot["getDriversLicense"] as? Snapshot).flatMap { GetDriversLicense(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "getDriversLicense")
      }
    }

    public struct GetDriversLicense: GraphQLSelectionSet {
      public static let possibleTypes = ["DriversLicense"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("rawDLData", type: .scalar(String.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, rawDlData: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "DriversLicense", "id": id, "rawDLData": rawDlData, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var rawDlData: String? {
        get {
          return snapshot["rawDLData"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "rawDLData")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public final class ListDriversLicensesQuery: GraphQLQuery {
  public static let operationString =
    "query ListDriversLicenses($id: ID, $filter: ModelDriversLicenseFilterInput, $limit: Int, $nextToken: String, $sortDirection: ModelSortDirection) {\n  listDriversLicenses(id: $id, filter: $filter, limit: $limit, nextToken: $nextToken, sortDirection: $sortDirection) {\n    __typename\n    items {\n      __typename\n      id\n      rawDLData\n      owner\n      createdAt\n      updatedAt\n    }\n    nextToken\n  }\n}"

  public var id: GraphQLID?
  public var filter: ModelDriversLicenseFilterInput?
  public var limit: Int?
  public var nextToken: String?
  public var sortDirection: ModelSortDirection?

  public init(id: GraphQLID? = nil, filter: ModelDriversLicenseFilterInput? = nil, limit: Int? = nil, nextToken: String? = nil, sortDirection: ModelSortDirection? = nil) {
    self.id = id
    self.filter = filter
    self.limit = limit
    self.nextToken = nextToken
    self.sortDirection = sortDirection
  }

  public var variables: GraphQLMap? {
    return ["id": id, "filter": filter, "limit": limit, "nextToken": nextToken, "sortDirection": sortDirection]
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Query"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("listDriversLicenses", arguments: ["id": GraphQLVariable("id"), "filter": GraphQLVariable("filter"), "limit": GraphQLVariable("limit"), "nextToken": GraphQLVariable("nextToken"), "sortDirection": GraphQLVariable("sortDirection")], type: .object(ListDriversLicense.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(listDriversLicenses: ListDriversLicense? = nil) {
      self.init(snapshot: ["__typename": "Query", "listDriversLicenses": listDriversLicenses.flatMap { $0.snapshot }])
    }

    public var listDriversLicenses: ListDriversLicense? {
      get {
        return (snapshot["listDriversLicenses"] as? Snapshot).flatMap { ListDriversLicense(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "listDriversLicenses")
      }
    }

    public struct ListDriversLicense: GraphQLSelectionSet {
      public static let possibleTypes = ["ModelDriversLicenseConnection"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("items", type: .list(.object(Item.selections))),
        GraphQLField("nextToken", type: .scalar(String.self)),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(items: [Item?]? = nil, nextToken: String? = nil) {
        self.init(snapshot: ["__typename": "ModelDriversLicenseConnection", "items": items.flatMap { $0.map { $0.flatMap { $0.snapshot } } }, "nextToken": nextToken])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var items: [Item?]? {
        get {
          return (snapshot["items"] as? [Snapshot?]).flatMap { $0.map { $0.flatMap { Item(snapshot: $0) } } }
        }
        set {
          snapshot.updateValue(newValue.flatMap { $0.map { $0.flatMap { $0.snapshot } } }, forKey: "items")
        }
      }

      public var nextToken: String? {
        get {
          return snapshot["nextToken"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "nextToken")
        }
      }

      public struct Item: GraphQLSelectionSet {
        public static let possibleTypes = ["DriversLicense"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("rawDLData", type: .scalar(String.self)),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, rawDlData: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "DriversLicense", "id": id, "rawDLData": rawDlData, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var rawDlData: String? {
          get {
            return snapshot["rawDLData"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "rawDLData")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }
      }
    }
  }
}

public final class OnCreateAddressSubscription: GraphQLSubscription {
  public static let operationString =
    "subscription OnCreateAddress {\n  onCreateAddress {\n    __typename\n    id\n    addrLine1\n    addrLine2\n    zipcode\n    city\n    state\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public init() {
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Subscription"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("onCreateAddress", type: .object(OnCreateAddress.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(onCreateAddress: OnCreateAddress? = nil) {
      self.init(snapshot: ["__typename": "Subscription", "onCreateAddress": onCreateAddress.flatMap { $0.snapshot }])
    }

    public var onCreateAddress: OnCreateAddress? {
      get {
        return (snapshot["onCreateAddress"] as? Snapshot).flatMap { OnCreateAddress(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "onCreateAddress")
      }
    }

    public struct OnCreateAddress: GraphQLSelectionSet {
      public static let possibleTypes = ["Address"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("addrLine1", type: .scalar(String.self)),
        GraphQLField("addrLine2", type: .scalar(String.self)),
        GraphQLField("zipcode", type: .scalar(String.self)),
        GraphQLField("city", type: .scalar(String.self)),
        GraphQLField("state", type: .scalar(String.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var addrLine1: String? {
        get {
          return snapshot["addrLine1"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "addrLine1")
        }
      }

      public var addrLine2: String? {
        get {
          return snapshot["addrLine2"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "addrLine2")
        }
      }

      public var zipcode: String? {
        get {
          return snapshot["zipcode"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "zipcode")
        }
      }

      public var city: String? {
        get {
          return snapshot["city"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "city")
        }
      }

      public var state: String? {
        get {
          return snapshot["state"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "state")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public final class OnUpdateAddressSubscription: GraphQLSubscription {
  public static let operationString =
    "subscription OnUpdateAddress {\n  onUpdateAddress {\n    __typename\n    id\n    addrLine1\n    addrLine2\n    zipcode\n    city\n    state\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public init() {
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Subscription"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("onUpdateAddress", type: .object(OnUpdateAddress.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(onUpdateAddress: OnUpdateAddress? = nil) {
      self.init(snapshot: ["__typename": "Subscription", "onUpdateAddress": onUpdateAddress.flatMap { $0.snapshot }])
    }

    public var onUpdateAddress: OnUpdateAddress? {
      get {
        return (snapshot["onUpdateAddress"] as? Snapshot).flatMap { OnUpdateAddress(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "onUpdateAddress")
      }
    }

    public struct OnUpdateAddress: GraphQLSelectionSet {
      public static let possibleTypes = ["Address"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("addrLine1", type: .scalar(String.self)),
        GraphQLField("addrLine2", type: .scalar(String.self)),
        GraphQLField("zipcode", type: .scalar(String.self)),
        GraphQLField("city", type: .scalar(String.self)),
        GraphQLField("state", type: .scalar(String.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var addrLine1: String? {
        get {
          return snapshot["addrLine1"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "addrLine1")
        }
      }

      public var addrLine2: String? {
        get {
          return snapshot["addrLine2"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "addrLine2")
        }
      }

      public var zipcode: String? {
        get {
          return snapshot["zipcode"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "zipcode")
        }
      }

      public var city: String? {
        get {
          return snapshot["city"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "city")
        }
      }

      public var state: String? {
        get {
          return snapshot["state"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "state")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public final class OnDeleteAddressSubscription: GraphQLSubscription {
  public static let operationString =
    "subscription OnDeleteAddress {\n  onDeleteAddress {\n    __typename\n    id\n    addrLine1\n    addrLine2\n    zipcode\n    city\n    state\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public init() {
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Subscription"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("onDeleteAddress", type: .object(OnDeleteAddress.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(onDeleteAddress: OnDeleteAddress? = nil) {
      self.init(snapshot: ["__typename": "Subscription", "onDeleteAddress": onDeleteAddress.flatMap { $0.snapshot }])
    }

    public var onDeleteAddress: OnDeleteAddress? {
      get {
        return (snapshot["onDeleteAddress"] as? Snapshot).flatMap { OnDeleteAddress(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "onDeleteAddress")
      }
    }

    public struct OnDeleteAddress: GraphQLSelectionSet {
      public static let possibleTypes = ["Address"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("addrLine1", type: .scalar(String.self)),
        GraphQLField("addrLine2", type: .scalar(String.self)),
        GraphQLField("zipcode", type: .scalar(String.self)),
        GraphQLField("city", type: .scalar(String.self)),
        GraphQLField("state", type: .scalar(String.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var addrLine1: String? {
        get {
          return snapshot["addrLine1"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "addrLine1")
        }
      }

      public var addrLine2: String? {
        get {
          return snapshot["addrLine2"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "addrLine2")
        }
      }

      public var zipcode: String? {
        get {
          return snapshot["zipcode"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "zipcode")
        }
      }

      public var city: String? {
        get {
          return snapshot["city"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "city")
        }
      }

      public var state: String? {
        get {
          return snapshot["state"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "state")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public final class OnCreateProfileSubscription: GraphQLSubscription {
  public static let operationString =
    "subscription OnCreateProfile {\n  onCreateProfile {\n    __typename\n    id\n    firstname\n    lastname\n    idcode\n    userType\n    bio\n    status\n    emoji\n    profilePic {\n      __typename\n      ...S3Object\n    }\n    owner\n    hair\n    eye\n    height\n    phoneNum\n    addressObj {\n      __typename\n      id\n      addrLine1\n      addrLine2\n      zipcode\n      city\n      state\n      owner\n      createdAt\n      updatedAt\n    }\n    groupObj {\n      __typename\n      id\n      groupType\n      owner\n      createdAt\n      updatedAt\n    }\n    createdAt\n    updatedAt\n  }\n}"

  public static var requestString: String { return operationString.appending(S3Object.fragmentString) }

  public init() {
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Subscription"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("onCreateProfile", type: .object(OnCreateProfile.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(onCreateProfile: OnCreateProfile? = nil) {
      self.init(snapshot: ["__typename": "Subscription", "onCreateProfile": onCreateProfile.flatMap { $0.snapshot }])
    }

    public var onCreateProfile: OnCreateProfile? {
      get {
        return (snapshot["onCreateProfile"] as? Snapshot).flatMap { OnCreateProfile(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "onCreateProfile")
      }
    }

    public struct OnCreateProfile: GraphQLSelectionSet {
      public static let possibleTypes = ["Profile"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("firstname", type: .nonNull(.scalar(String.self))),
        GraphQLField("lastname", type: .nonNull(.scalar(String.self))),
        GraphQLField("idcode", type: .scalar(String.self)),
        GraphQLField("userType", type: .scalar(UserEnum.self)),
        GraphQLField("bio", type: .scalar(String.self)),
        GraphQLField("status", type: .scalar(String.self)),
        GraphQLField("emoji", type: .scalar(String.self)),
        GraphQLField("profilePic", type: .object(ProfilePic.selections)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("hair", type: .scalar(String.self)),
        GraphQLField("eye", type: .scalar(String.self)),
        GraphQLField("height", type: .scalar(String.self)),
        GraphQLField("phoneNum", type: .scalar(String.self)),
        GraphQLField("addressObj", type: .object(AddressObj.selections)),
        GraphQLField("groupObj", type: .object(GroupObj.selections)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, firstname: String, lastname: String, idcode: String? = nil, userType: UserEnum? = nil, bio: String? = nil, status: String? = nil, emoji: String? = nil, profilePic: ProfilePic? = nil, owner: String? = nil, hair: String? = nil, eye: String? = nil, height: String? = nil, phoneNum: String? = nil, addressObj: AddressObj? = nil, groupObj: GroupObj? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "Profile", "id": id, "firstname": firstname, "lastname": lastname, "idcode": idcode, "userType": userType, "bio": bio, "status": status, "emoji": emoji, "profilePic": profilePic.flatMap { $0.snapshot }, "owner": owner, "hair": hair, "eye": eye, "height": height, "phoneNum": phoneNum, "addressObj": addressObj.flatMap { $0.snapshot }, "groupObj": groupObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var firstname: String {
        get {
          return snapshot["firstname"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "firstname")
        }
      }

      public var lastname: String {
        get {
          return snapshot["lastname"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "lastname")
        }
      }

      public var idcode: String? {
        get {
          return snapshot["idcode"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcode")
        }
      }

      public var userType: UserEnum? {
        get {
          return snapshot["userType"] as? UserEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "userType")
        }
      }

      public var bio: String? {
        get {
          return snapshot["bio"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "bio")
        }
      }

      public var status: String? {
        get {
          return snapshot["status"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "status")
        }
      }

      public var emoji: String? {
        get {
          return snapshot["emoji"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "emoji")
        }
      }

      public var profilePic: ProfilePic? {
        get {
          return (snapshot["profilePic"] as? Snapshot).flatMap { ProfilePic(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "profilePic")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var hair: String? {
        get {
          return snapshot["hair"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "hair")
        }
      }

      public var eye: String? {
        get {
          return snapshot["eye"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "eye")
        }
      }

      public var height: String? {
        get {
          return snapshot["height"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "height")
        }
      }

      public var phoneNum: String? {
        get {
          return snapshot["phoneNum"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "phoneNum")
        }
      }

      public var addressObj: AddressObj? {
        get {
          return (snapshot["addressObj"] as? Snapshot).flatMap { AddressObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "addressObj")
        }
      }

      public var groupObj: GroupObj? {
        get {
          return (snapshot["groupObj"] as? Snapshot).flatMap { GroupObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "groupObj")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }

      public struct ProfilePic: GraphQLSelectionSet {
        public static let possibleTypes = ["S3Object"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
          GraphQLField("key", type: .nonNull(.scalar(String.self))),
          GraphQLField("region", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(bucket: String, key: String, region: String) {
          self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var bucket: String {
          get {
            return snapshot["bucket"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bucket")
          }
        }

        public var key: String {
          get {
            return snapshot["key"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "key")
          }
        }

        public var region: String {
          get {
            return snapshot["region"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "region")
          }
        }

        public var fragments: Fragments {
          get {
            return Fragments(snapshot: snapshot)
          }
          set {
            snapshot += newValue.snapshot
          }
        }

        public struct Fragments {
          public var snapshot: Snapshot

          public var s3Object: S3Object {
            get {
              return S3Object(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }
        }
      }

      public struct AddressObj: GraphQLSelectionSet {
        public static let possibleTypes = ["Address"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("addrLine1", type: .scalar(String.self)),
          GraphQLField("addrLine2", type: .scalar(String.self)),
          GraphQLField("zipcode", type: .scalar(String.self)),
          GraphQLField("city", type: .scalar(String.self)),
          GraphQLField("state", type: .scalar(String.self)),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var addrLine1: String? {
          get {
            return snapshot["addrLine1"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "addrLine1")
          }
        }

        public var addrLine2: String? {
          get {
            return snapshot["addrLine2"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "addrLine2")
          }
        }

        public var zipcode: String? {
          get {
            return snapshot["zipcode"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "zipcode")
          }
        }

        public var city: String? {
          get {
            return snapshot["city"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "city")
          }
        }

        public var state: String? {
          get {
            return snapshot["state"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "state")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }
      }

      public struct GroupObj: GraphQLSelectionSet {
        public static let possibleTypes = ["UserGroup"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var groupType: GroupTypeEnum {
          get {
            return snapshot["groupType"]! as! GroupTypeEnum
          }
          set {
            snapshot.updateValue(newValue, forKey: "groupType")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }
      }
    }
  }
}

public final class OnUpdateProfileSubscription: GraphQLSubscription {
  public static let operationString =
    "subscription OnUpdateProfile {\n  onUpdateProfile {\n    __typename\n    id\n    firstname\n    lastname\n    idcode\n    userType\n    bio\n    status\n    emoji\n    profilePic {\n      __typename\n      ...S3Object\n    }\n    owner\n    hair\n    eye\n    height\n    phoneNum\n    addressObj {\n      __typename\n      id\n      addrLine1\n      addrLine2\n      zipcode\n      city\n      state\n      owner\n      createdAt\n      updatedAt\n    }\n    groupObj {\n      __typename\n      id\n      groupType\n      owner\n      createdAt\n      updatedAt\n    }\n    createdAt\n    updatedAt\n  }\n}"

  public static var requestString: String { return operationString.appending(S3Object.fragmentString) }

  public init() {
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Subscription"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("onUpdateProfile", type: .object(OnUpdateProfile.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(onUpdateProfile: OnUpdateProfile? = nil) {
      self.init(snapshot: ["__typename": "Subscription", "onUpdateProfile": onUpdateProfile.flatMap { $0.snapshot }])
    }

    public var onUpdateProfile: OnUpdateProfile? {
      get {
        return (snapshot["onUpdateProfile"] as? Snapshot).flatMap { OnUpdateProfile(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "onUpdateProfile")
      }
    }

    public struct OnUpdateProfile: GraphQLSelectionSet {
      public static let possibleTypes = ["Profile"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("firstname", type: .nonNull(.scalar(String.self))),
        GraphQLField("lastname", type: .nonNull(.scalar(String.self))),
        GraphQLField("idcode", type: .scalar(String.self)),
        GraphQLField("userType", type: .scalar(UserEnum.self)),
        GraphQLField("bio", type: .scalar(String.self)),
        GraphQLField("status", type: .scalar(String.self)),
        GraphQLField("emoji", type: .scalar(String.self)),
        GraphQLField("profilePic", type: .object(ProfilePic.selections)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("hair", type: .scalar(String.self)),
        GraphQLField("eye", type: .scalar(String.self)),
        GraphQLField("height", type: .scalar(String.self)),
        GraphQLField("phoneNum", type: .scalar(String.self)),
        GraphQLField("addressObj", type: .object(AddressObj.selections)),
        GraphQLField("groupObj", type: .object(GroupObj.selections)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, firstname: String, lastname: String, idcode: String? = nil, userType: UserEnum? = nil, bio: String? = nil, status: String? = nil, emoji: String? = nil, profilePic: ProfilePic? = nil, owner: String? = nil, hair: String? = nil, eye: String? = nil, height: String? = nil, phoneNum: String? = nil, addressObj: AddressObj? = nil, groupObj: GroupObj? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "Profile", "id": id, "firstname": firstname, "lastname": lastname, "idcode": idcode, "userType": userType, "bio": bio, "status": status, "emoji": emoji, "profilePic": profilePic.flatMap { $0.snapshot }, "owner": owner, "hair": hair, "eye": eye, "height": height, "phoneNum": phoneNum, "addressObj": addressObj.flatMap { $0.snapshot }, "groupObj": groupObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var firstname: String {
        get {
          return snapshot["firstname"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "firstname")
        }
      }

      public var lastname: String {
        get {
          return snapshot["lastname"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "lastname")
        }
      }

      public var idcode: String? {
        get {
          return snapshot["idcode"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcode")
        }
      }

      public var userType: UserEnum? {
        get {
          return snapshot["userType"] as? UserEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "userType")
        }
      }

      public var bio: String? {
        get {
          return snapshot["bio"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "bio")
        }
      }

      public var status: String? {
        get {
          return snapshot["status"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "status")
        }
      }

      public var emoji: String? {
        get {
          return snapshot["emoji"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "emoji")
        }
      }

      public var profilePic: ProfilePic? {
        get {
          return (snapshot["profilePic"] as? Snapshot).flatMap { ProfilePic(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "profilePic")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var hair: String? {
        get {
          return snapshot["hair"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "hair")
        }
      }

      public var eye: String? {
        get {
          return snapshot["eye"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "eye")
        }
      }

      public var height: String? {
        get {
          return snapshot["height"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "height")
        }
      }

      public var phoneNum: String? {
        get {
          return snapshot["phoneNum"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "phoneNum")
        }
      }

      public var addressObj: AddressObj? {
        get {
          return (snapshot["addressObj"] as? Snapshot).flatMap { AddressObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "addressObj")
        }
      }

      public var groupObj: GroupObj? {
        get {
          return (snapshot["groupObj"] as? Snapshot).flatMap { GroupObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "groupObj")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }

      public struct ProfilePic: GraphQLSelectionSet {
        public static let possibleTypes = ["S3Object"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
          GraphQLField("key", type: .nonNull(.scalar(String.self))),
          GraphQLField("region", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(bucket: String, key: String, region: String) {
          self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var bucket: String {
          get {
            return snapshot["bucket"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bucket")
          }
        }

        public var key: String {
          get {
            return snapshot["key"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "key")
          }
        }

        public var region: String {
          get {
            return snapshot["region"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "region")
          }
        }

        public var fragments: Fragments {
          get {
            return Fragments(snapshot: snapshot)
          }
          set {
            snapshot += newValue.snapshot
          }
        }

        public struct Fragments {
          public var snapshot: Snapshot

          public var s3Object: S3Object {
            get {
              return S3Object(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }
        }
      }

      public struct AddressObj: GraphQLSelectionSet {
        public static let possibleTypes = ["Address"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("addrLine1", type: .scalar(String.self)),
          GraphQLField("addrLine2", type: .scalar(String.self)),
          GraphQLField("zipcode", type: .scalar(String.self)),
          GraphQLField("city", type: .scalar(String.self)),
          GraphQLField("state", type: .scalar(String.self)),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var addrLine1: String? {
          get {
            return snapshot["addrLine1"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "addrLine1")
          }
        }

        public var addrLine2: String? {
          get {
            return snapshot["addrLine2"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "addrLine2")
          }
        }

        public var zipcode: String? {
          get {
            return snapshot["zipcode"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "zipcode")
          }
        }

        public var city: String? {
          get {
            return snapshot["city"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "city")
          }
        }

        public var state: String? {
          get {
            return snapshot["state"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "state")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }
      }

      public struct GroupObj: GraphQLSelectionSet {
        public static let possibleTypes = ["UserGroup"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var groupType: GroupTypeEnum {
          get {
            return snapshot["groupType"]! as! GroupTypeEnum
          }
          set {
            snapshot.updateValue(newValue, forKey: "groupType")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }
      }
    }
  }
}

public final class OnDeleteProfileSubscription: GraphQLSubscription {
  public static let operationString =
    "subscription OnDeleteProfile {\n  onDeleteProfile {\n    __typename\n    id\n    firstname\n    lastname\n    idcode\n    userType\n    bio\n    status\n    emoji\n    profilePic {\n      __typename\n      ...S3Object\n    }\n    owner\n    hair\n    eye\n    height\n    phoneNum\n    addressObj {\n      __typename\n      id\n      addrLine1\n      addrLine2\n      zipcode\n      city\n      state\n      owner\n      createdAt\n      updatedAt\n    }\n    groupObj {\n      __typename\n      id\n      groupType\n      owner\n      createdAt\n      updatedAt\n    }\n    createdAt\n    updatedAt\n  }\n}"

  public static var requestString: String { return operationString.appending(S3Object.fragmentString) }

  public init() {
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Subscription"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("onDeleteProfile", type: .object(OnDeleteProfile.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(onDeleteProfile: OnDeleteProfile? = nil) {
      self.init(snapshot: ["__typename": "Subscription", "onDeleteProfile": onDeleteProfile.flatMap { $0.snapshot }])
    }

    public var onDeleteProfile: OnDeleteProfile? {
      get {
        return (snapshot["onDeleteProfile"] as? Snapshot).flatMap { OnDeleteProfile(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "onDeleteProfile")
      }
    }

    public struct OnDeleteProfile: GraphQLSelectionSet {
      public static let possibleTypes = ["Profile"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("firstname", type: .nonNull(.scalar(String.self))),
        GraphQLField("lastname", type: .nonNull(.scalar(String.self))),
        GraphQLField("idcode", type: .scalar(String.self)),
        GraphQLField("userType", type: .scalar(UserEnum.self)),
        GraphQLField("bio", type: .scalar(String.self)),
        GraphQLField("status", type: .scalar(String.self)),
        GraphQLField("emoji", type: .scalar(String.self)),
        GraphQLField("profilePic", type: .object(ProfilePic.selections)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("hair", type: .scalar(String.self)),
        GraphQLField("eye", type: .scalar(String.self)),
        GraphQLField("height", type: .scalar(String.self)),
        GraphQLField("phoneNum", type: .scalar(String.self)),
        GraphQLField("addressObj", type: .object(AddressObj.selections)),
        GraphQLField("groupObj", type: .object(GroupObj.selections)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, firstname: String, lastname: String, idcode: String? = nil, userType: UserEnum? = nil, bio: String? = nil, status: String? = nil, emoji: String? = nil, profilePic: ProfilePic? = nil, owner: String? = nil, hair: String? = nil, eye: String? = nil, height: String? = nil, phoneNum: String? = nil, addressObj: AddressObj? = nil, groupObj: GroupObj? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "Profile", "id": id, "firstname": firstname, "lastname": lastname, "idcode": idcode, "userType": userType, "bio": bio, "status": status, "emoji": emoji, "profilePic": profilePic.flatMap { $0.snapshot }, "owner": owner, "hair": hair, "eye": eye, "height": height, "phoneNum": phoneNum, "addressObj": addressObj.flatMap { $0.snapshot }, "groupObj": groupObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var firstname: String {
        get {
          return snapshot["firstname"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "firstname")
        }
      }

      public var lastname: String {
        get {
          return snapshot["lastname"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "lastname")
        }
      }

      public var idcode: String? {
        get {
          return snapshot["idcode"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcode")
        }
      }

      public var userType: UserEnum? {
        get {
          return snapshot["userType"] as? UserEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "userType")
        }
      }

      public var bio: String? {
        get {
          return snapshot["bio"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "bio")
        }
      }

      public var status: String? {
        get {
          return snapshot["status"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "status")
        }
      }

      public var emoji: String? {
        get {
          return snapshot["emoji"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "emoji")
        }
      }

      public var profilePic: ProfilePic? {
        get {
          return (snapshot["profilePic"] as? Snapshot).flatMap { ProfilePic(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "profilePic")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var hair: String? {
        get {
          return snapshot["hair"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "hair")
        }
      }

      public var eye: String? {
        get {
          return snapshot["eye"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "eye")
        }
      }

      public var height: String? {
        get {
          return snapshot["height"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "height")
        }
      }

      public var phoneNum: String? {
        get {
          return snapshot["phoneNum"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "phoneNum")
        }
      }

      public var addressObj: AddressObj? {
        get {
          return (snapshot["addressObj"] as? Snapshot).flatMap { AddressObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "addressObj")
        }
      }

      public var groupObj: GroupObj? {
        get {
          return (snapshot["groupObj"] as? Snapshot).flatMap { GroupObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "groupObj")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }

      public struct ProfilePic: GraphQLSelectionSet {
        public static let possibleTypes = ["S3Object"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
          GraphQLField("key", type: .nonNull(.scalar(String.self))),
          GraphQLField("region", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(bucket: String, key: String, region: String) {
          self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var bucket: String {
          get {
            return snapshot["bucket"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bucket")
          }
        }

        public var key: String {
          get {
            return snapshot["key"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "key")
          }
        }

        public var region: String {
          get {
            return snapshot["region"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "region")
          }
        }

        public var fragments: Fragments {
          get {
            return Fragments(snapshot: snapshot)
          }
          set {
            snapshot += newValue.snapshot
          }
        }

        public struct Fragments {
          public var snapshot: Snapshot

          public var s3Object: S3Object {
            get {
              return S3Object(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }
        }
      }

      public struct AddressObj: GraphQLSelectionSet {
        public static let possibleTypes = ["Address"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("addrLine1", type: .scalar(String.self)),
          GraphQLField("addrLine2", type: .scalar(String.self)),
          GraphQLField("zipcode", type: .scalar(String.self)),
          GraphQLField("city", type: .scalar(String.self)),
          GraphQLField("state", type: .scalar(String.self)),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var addrLine1: String? {
          get {
            return snapshot["addrLine1"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "addrLine1")
          }
        }

        public var addrLine2: String? {
          get {
            return snapshot["addrLine2"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "addrLine2")
          }
        }

        public var zipcode: String? {
          get {
            return snapshot["zipcode"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "zipcode")
          }
        }

        public var city: String? {
          get {
            return snapshot["city"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "city")
          }
        }

        public var state: String? {
          get {
            return snapshot["state"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "state")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }
      }

      public struct GroupObj: GraphQLSelectionSet {
        public static let possibleTypes = ["UserGroup"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var groupType: GroupTypeEnum {
          get {
            return snapshot["groupType"]! as! GroupTypeEnum
          }
          set {
            snapshot.updateValue(newValue, forKey: "groupType")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }
      }
    }
  }
}

public final class OnCreateCardOwnerSubscription: GraphQLSubscription {
  public static let operationString =
    "subscription OnCreateCardOwner {\n  onCreateCardOwner {\n    __typename\n    id\n    idcode\n    profileID\n    idpic {\n      __typename\n      ...S3Object\n    }\n    idcardType\n    owner\n    profileObj {\n      __typename\n      id\n      firstname\n      lastname\n      idcode\n      userType\n      bio\n      status\n      emoji\n      profilePic {\n        __typename\n        ...S3Object\n      }\n      owner\n      hair\n      eye\n      height\n      phoneNum\n      addressObj {\n        __typename\n        id\n        addrLine1\n        addrLine2\n        zipcode\n        city\n        state\n        owner\n        createdAt\n        updatedAt\n      }\n      groupObj {\n        __typename\n        id\n        groupType\n        owner\n        createdAt\n        updatedAt\n      }\n      createdAt\n      updatedAt\n    }\n    createdAt\n    updatedAt\n  }\n}"

  public static var requestString: String { return operationString.appending(S3Object.fragmentString) }

  public init() {
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Subscription"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("onCreateCardOwner", type: .object(OnCreateCardOwner.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(onCreateCardOwner: OnCreateCardOwner? = nil) {
      self.init(snapshot: ["__typename": "Subscription", "onCreateCardOwner": onCreateCardOwner.flatMap { $0.snapshot }])
    }

    public var onCreateCardOwner: OnCreateCardOwner? {
      get {
        return (snapshot["onCreateCardOwner"] as? Snapshot).flatMap { OnCreateCardOwner(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "onCreateCardOwner")
      }
    }

    public struct OnCreateCardOwner: GraphQLSelectionSet {
      public static let possibleTypes = ["CardOwner"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("idcode", type: .nonNull(.scalar(String.self))),
        GraphQLField("profileID", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("idpic", type: .object(Idpic.selections)),
        GraphQLField("idcardType", type: .scalar(IdCardTypeEnum.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("profileObj", type: .object(ProfileObj.selections)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, idcode: String, profileId: GraphQLID, idpic: Idpic? = nil, idcardType: IdCardTypeEnum? = nil, owner: String? = nil, profileObj: ProfileObj? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "CardOwner", "id": id, "idcode": idcode, "profileID": profileId, "idpic": idpic.flatMap { $0.snapshot }, "idcardType": idcardType, "owner": owner, "profileObj": profileObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var idcode: String {
        get {
          return snapshot["idcode"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcode")
        }
      }

      public var profileId: GraphQLID {
        get {
          return snapshot["profileID"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "profileID")
        }
      }

      public var idpic: Idpic? {
        get {
          return (snapshot["idpic"] as? Snapshot).flatMap { Idpic(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "idpic")
        }
      }

      public var idcardType: IdCardTypeEnum? {
        get {
          return snapshot["idcardType"] as? IdCardTypeEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcardType")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var profileObj: ProfileObj? {
        get {
          return (snapshot["profileObj"] as? Snapshot).flatMap { ProfileObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "profileObj")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }

      public struct Idpic: GraphQLSelectionSet {
        public static let possibleTypes = ["S3Object"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
          GraphQLField("key", type: .nonNull(.scalar(String.self))),
          GraphQLField("region", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(bucket: String, key: String, region: String) {
          self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var bucket: String {
          get {
            return snapshot["bucket"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bucket")
          }
        }

        public var key: String {
          get {
            return snapshot["key"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "key")
          }
        }

        public var region: String {
          get {
            return snapshot["region"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "region")
          }
        }

        public var fragments: Fragments {
          get {
            return Fragments(snapshot: snapshot)
          }
          set {
            snapshot += newValue.snapshot
          }
        }

        public struct Fragments {
          public var snapshot: Snapshot

          public var s3Object: S3Object {
            get {
              return S3Object(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }
        }
      }

      public struct ProfileObj: GraphQLSelectionSet {
        public static let possibleTypes = ["Profile"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("firstname", type: .nonNull(.scalar(String.self))),
          GraphQLField("lastname", type: .nonNull(.scalar(String.self))),
          GraphQLField("idcode", type: .scalar(String.self)),
          GraphQLField("userType", type: .scalar(UserEnum.self)),
          GraphQLField("bio", type: .scalar(String.self)),
          GraphQLField("status", type: .scalar(String.self)),
          GraphQLField("emoji", type: .scalar(String.self)),
          GraphQLField("profilePic", type: .object(ProfilePic.selections)),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("hair", type: .scalar(String.self)),
          GraphQLField("eye", type: .scalar(String.self)),
          GraphQLField("height", type: .scalar(String.self)),
          GraphQLField("phoneNum", type: .scalar(String.self)),
          GraphQLField("addressObj", type: .object(AddressObj.selections)),
          GraphQLField("groupObj", type: .object(GroupObj.selections)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, firstname: String, lastname: String, idcode: String? = nil, userType: UserEnum? = nil, bio: String? = nil, status: String? = nil, emoji: String? = nil, profilePic: ProfilePic? = nil, owner: String? = nil, hair: String? = nil, eye: String? = nil, height: String? = nil, phoneNum: String? = nil, addressObj: AddressObj? = nil, groupObj: GroupObj? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "Profile", "id": id, "firstname": firstname, "lastname": lastname, "idcode": idcode, "userType": userType, "bio": bio, "status": status, "emoji": emoji, "profilePic": profilePic.flatMap { $0.snapshot }, "owner": owner, "hair": hair, "eye": eye, "height": height, "phoneNum": phoneNum, "addressObj": addressObj.flatMap { $0.snapshot }, "groupObj": groupObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var firstname: String {
          get {
            return snapshot["firstname"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "firstname")
          }
        }

        public var lastname: String {
          get {
            return snapshot["lastname"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "lastname")
          }
        }

        public var idcode: String? {
          get {
            return snapshot["idcode"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "idcode")
          }
        }

        public var userType: UserEnum? {
          get {
            return snapshot["userType"] as? UserEnum
          }
          set {
            snapshot.updateValue(newValue, forKey: "userType")
          }
        }

        public var bio: String? {
          get {
            return snapshot["bio"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bio")
          }
        }

        public var status: String? {
          get {
            return snapshot["status"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "status")
          }
        }

        public var emoji: String? {
          get {
            return snapshot["emoji"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "emoji")
          }
        }

        public var profilePic: ProfilePic? {
          get {
            return (snapshot["profilePic"] as? Snapshot).flatMap { ProfilePic(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "profilePic")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var hair: String? {
          get {
            return snapshot["hair"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "hair")
          }
        }

        public var eye: String? {
          get {
            return snapshot["eye"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "eye")
          }
        }

        public var height: String? {
          get {
            return snapshot["height"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "height")
          }
        }

        public var phoneNum: String? {
          get {
            return snapshot["phoneNum"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "phoneNum")
          }
        }

        public var addressObj: AddressObj? {
          get {
            return (snapshot["addressObj"] as? Snapshot).flatMap { AddressObj(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "addressObj")
          }
        }

        public var groupObj: GroupObj? {
          get {
            return (snapshot["groupObj"] as? Snapshot).flatMap { GroupObj(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "groupObj")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }

        public struct ProfilePic: GraphQLSelectionSet {
          public static let possibleTypes = ["S3Object"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
            GraphQLField("key", type: .nonNull(.scalar(String.self))),
            GraphQLField("region", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(bucket: String, key: String, region: String) {
            self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var bucket: String {
            get {
              return snapshot["bucket"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "bucket")
            }
          }

          public var key: String {
            get {
              return snapshot["key"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "key")
            }
          }

          public var region: String {
            get {
              return snapshot["region"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "region")
            }
          }

          public var fragments: Fragments {
            get {
              return Fragments(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }

          public struct Fragments {
            public var snapshot: Snapshot

            public var s3Object: S3Object {
              get {
                return S3Object(snapshot: snapshot)
              }
              set {
                snapshot += newValue.snapshot
              }
            }
          }
        }

        public struct AddressObj: GraphQLSelectionSet {
          public static let possibleTypes = ["Address"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
            GraphQLField("addrLine1", type: .scalar(String.self)),
            GraphQLField("addrLine2", type: .scalar(String.self)),
            GraphQLField("zipcode", type: .scalar(String.self)),
            GraphQLField("city", type: .scalar(String.self)),
            GraphQLField("state", type: .scalar(String.self)),
            GraphQLField("owner", type: .scalar(String.self)),
            GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
            GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
            self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var id: GraphQLID {
            get {
              return snapshot["id"]! as! GraphQLID
            }
            set {
              snapshot.updateValue(newValue, forKey: "id")
            }
          }

          public var addrLine1: String? {
            get {
              return snapshot["addrLine1"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "addrLine1")
            }
          }

          public var addrLine2: String? {
            get {
              return snapshot["addrLine2"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "addrLine2")
            }
          }

          public var zipcode: String? {
            get {
              return snapshot["zipcode"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "zipcode")
            }
          }

          public var city: String? {
            get {
              return snapshot["city"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "city")
            }
          }

          public var state: String? {
            get {
              return snapshot["state"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "state")
            }
          }

          public var owner: String? {
            get {
              return snapshot["owner"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "owner")
            }
          }

          public var createdAt: String {
            get {
              return snapshot["createdAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "createdAt")
            }
          }

          public var updatedAt: String {
            get {
              return snapshot["updatedAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "updatedAt")
            }
          }
        }

        public struct GroupObj: GraphQLSelectionSet {
          public static let possibleTypes = ["UserGroup"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
            GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
            GraphQLField("owner", type: .scalar(String.self)),
            GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
            GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
            self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var id: GraphQLID {
            get {
              return snapshot["id"]! as! GraphQLID
            }
            set {
              snapshot.updateValue(newValue, forKey: "id")
            }
          }

          public var groupType: GroupTypeEnum {
            get {
              return snapshot["groupType"]! as! GroupTypeEnum
            }
            set {
              snapshot.updateValue(newValue, forKey: "groupType")
            }
          }

          public var owner: String? {
            get {
              return snapshot["owner"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "owner")
            }
          }

          public var createdAt: String {
            get {
              return snapshot["createdAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "createdAt")
            }
          }

          public var updatedAt: String {
            get {
              return snapshot["updatedAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "updatedAt")
            }
          }
        }
      }
    }
  }
}

public final class OnUpdateCardOwnerSubscription: GraphQLSubscription {
  public static let operationString =
    "subscription OnUpdateCardOwner {\n  onUpdateCardOwner {\n    __typename\n    id\n    idcode\n    profileID\n    idpic {\n      __typename\n      ...S3Object\n    }\n    idcardType\n    owner\n    profileObj {\n      __typename\n      id\n      firstname\n      lastname\n      idcode\n      userType\n      bio\n      status\n      emoji\n      profilePic {\n        __typename\n        ...S3Object\n      }\n      owner\n      hair\n      eye\n      height\n      phoneNum\n      addressObj {\n        __typename\n        id\n        addrLine1\n        addrLine2\n        zipcode\n        city\n        state\n        owner\n        createdAt\n        updatedAt\n      }\n      groupObj {\n        __typename\n        id\n        groupType\n        owner\n        createdAt\n        updatedAt\n      }\n      createdAt\n      updatedAt\n    }\n    createdAt\n    updatedAt\n  }\n}"

  public static var requestString: String { return operationString.appending(S3Object.fragmentString) }

  public init() {
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Subscription"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("onUpdateCardOwner", type: .object(OnUpdateCardOwner.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(onUpdateCardOwner: OnUpdateCardOwner? = nil) {
      self.init(snapshot: ["__typename": "Subscription", "onUpdateCardOwner": onUpdateCardOwner.flatMap { $0.snapshot }])
    }

    public var onUpdateCardOwner: OnUpdateCardOwner? {
      get {
        return (snapshot["onUpdateCardOwner"] as? Snapshot).flatMap { OnUpdateCardOwner(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "onUpdateCardOwner")
      }
    }

    public struct OnUpdateCardOwner: GraphQLSelectionSet {
      public static let possibleTypes = ["CardOwner"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("idcode", type: .nonNull(.scalar(String.self))),
        GraphQLField("profileID", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("idpic", type: .object(Idpic.selections)),
        GraphQLField("idcardType", type: .scalar(IdCardTypeEnum.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("profileObj", type: .object(ProfileObj.selections)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, idcode: String, profileId: GraphQLID, idpic: Idpic? = nil, idcardType: IdCardTypeEnum? = nil, owner: String? = nil, profileObj: ProfileObj? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "CardOwner", "id": id, "idcode": idcode, "profileID": profileId, "idpic": idpic.flatMap { $0.snapshot }, "idcardType": idcardType, "owner": owner, "profileObj": profileObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var idcode: String {
        get {
          return snapshot["idcode"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcode")
        }
      }

      public var profileId: GraphQLID {
        get {
          return snapshot["profileID"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "profileID")
        }
      }

      public var idpic: Idpic? {
        get {
          return (snapshot["idpic"] as? Snapshot).flatMap { Idpic(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "idpic")
        }
      }

      public var idcardType: IdCardTypeEnum? {
        get {
          return snapshot["idcardType"] as? IdCardTypeEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcardType")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var profileObj: ProfileObj? {
        get {
          return (snapshot["profileObj"] as? Snapshot).flatMap { ProfileObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "profileObj")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }

      public struct Idpic: GraphQLSelectionSet {
        public static let possibleTypes = ["S3Object"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
          GraphQLField("key", type: .nonNull(.scalar(String.self))),
          GraphQLField("region", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(bucket: String, key: String, region: String) {
          self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var bucket: String {
          get {
            return snapshot["bucket"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bucket")
          }
        }

        public var key: String {
          get {
            return snapshot["key"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "key")
          }
        }

        public var region: String {
          get {
            return snapshot["region"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "region")
          }
        }

        public var fragments: Fragments {
          get {
            return Fragments(snapshot: snapshot)
          }
          set {
            snapshot += newValue.snapshot
          }
        }

        public struct Fragments {
          public var snapshot: Snapshot

          public var s3Object: S3Object {
            get {
              return S3Object(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }
        }
      }

      public struct ProfileObj: GraphQLSelectionSet {
        public static let possibleTypes = ["Profile"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("firstname", type: .nonNull(.scalar(String.self))),
          GraphQLField("lastname", type: .nonNull(.scalar(String.self))),
          GraphQLField("idcode", type: .scalar(String.self)),
          GraphQLField("userType", type: .scalar(UserEnum.self)),
          GraphQLField("bio", type: .scalar(String.self)),
          GraphQLField("status", type: .scalar(String.self)),
          GraphQLField("emoji", type: .scalar(String.self)),
          GraphQLField("profilePic", type: .object(ProfilePic.selections)),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("hair", type: .scalar(String.self)),
          GraphQLField("eye", type: .scalar(String.self)),
          GraphQLField("height", type: .scalar(String.self)),
          GraphQLField("phoneNum", type: .scalar(String.self)),
          GraphQLField("addressObj", type: .object(AddressObj.selections)),
          GraphQLField("groupObj", type: .object(GroupObj.selections)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, firstname: String, lastname: String, idcode: String? = nil, userType: UserEnum? = nil, bio: String? = nil, status: String? = nil, emoji: String? = nil, profilePic: ProfilePic? = nil, owner: String? = nil, hair: String? = nil, eye: String? = nil, height: String? = nil, phoneNum: String? = nil, addressObj: AddressObj? = nil, groupObj: GroupObj? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "Profile", "id": id, "firstname": firstname, "lastname": lastname, "idcode": idcode, "userType": userType, "bio": bio, "status": status, "emoji": emoji, "profilePic": profilePic.flatMap { $0.snapshot }, "owner": owner, "hair": hair, "eye": eye, "height": height, "phoneNum": phoneNum, "addressObj": addressObj.flatMap { $0.snapshot }, "groupObj": groupObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var firstname: String {
          get {
            return snapshot["firstname"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "firstname")
          }
        }

        public var lastname: String {
          get {
            return snapshot["lastname"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "lastname")
          }
        }

        public var idcode: String? {
          get {
            return snapshot["idcode"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "idcode")
          }
        }

        public var userType: UserEnum? {
          get {
            return snapshot["userType"] as? UserEnum
          }
          set {
            snapshot.updateValue(newValue, forKey: "userType")
          }
        }

        public var bio: String? {
          get {
            return snapshot["bio"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bio")
          }
        }

        public var status: String? {
          get {
            return snapshot["status"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "status")
          }
        }

        public var emoji: String? {
          get {
            return snapshot["emoji"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "emoji")
          }
        }

        public var profilePic: ProfilePic? {
          get {
            return (snapshot["profilePic"] as? Snapshot).flatMap { ProfilePic(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "profilePic")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var hair: String? {
          get {
            return snapshot["hair"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "hair")
          }
        }

        public var eye: String? {
          get {
            return snapshot["eye"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "eye")
          }
        }

        public var height: String? {
          get {
            return snapshot["height"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "height")
          }
        }

        public var phoneNum: String? {
          get {
            return snapshot["phoneNum"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "phoneNum")
          }
        }

        public var addressObj: AddressObj? {
          get {
            return (snapshot["addressObj"] as? Snapshot).flatMap { AddressObj(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "addressObj")
          }
        }

        public var groupObj: GroupObj? {
          get {
            return (snapshot["groupObj"] as? Snapshot).flatMap { GroupObj(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "groupObj")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }

        public struct ProfilePic: GraphQLSelectionSet {
          public static let possibleTypes = ["S3Object"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
            GraphQLField("key", type: .nonNull(.scalar(String.self))),
            GraphQLField("region", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(bucket: String, key: String, region: String) {
            self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var bucket: String {
            get {
              return snapshot["bucket"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "bucket")
            }
          }

          public var key: String {
            get {
              return snapshot["key"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "key")
            }
          }

          public var region: String {
            get {
              return snapshot["region"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "region")
            }
          }

          public var fragments: Fragments {
            get {
              return Fragments(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }

          public struct Fragments {
            public var snapshot: Snapshot

            public var s3Object: S3Object {
              get {
                return S3Object(snapshot: snapshot)
              }
              set {
                snapshot += newValue.snapshot
              }
            }
          }
        }

        public struct AddressObj: GraphQLSelectionSet {
          public static let possibleTypes = ["Address"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
            GraphQLField("addrLine1", type: .scalar(String.self)),
            GraphQLField("addrLine2", type: .scalar(String.self)),
            GraphQLField("zipcode", type: .scalar(String.self)),
            GraphQLField("city", type: .scalar(String.self)),
            GraphQLField("state", type: .scalar(String.self)),
            GraphQLField("owner", type: .scalar(String.self)),
            GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
            GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
            self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var id: GraphQLID {
            get {
              return snapshot["id"]! as! GraphQLID
            }
            set {
              snapshot.updateValue(newValue, forKey: "id")
            }
          }

          public var addrLine1: String? {
            get {
              return snapshot["addrLine1"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "addrLine1")
            }
          }

          public var addrLine2: String? {
            get {
              return snapshot["addrLine2"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "addrLine2")
            }
          }

          public var zipcode: String? {
            get {
              return snapshot["zipcode"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "zipcode")
            }
          }

          public var city: String? {
            get {
              return snapshot["city"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "city")
            }
          }

          public var state: String? {
            get {
              return snapshot["state"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "state")
            }
          }

          public var owner: String? {
            get {
              return snapshot["owner"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "owner")
            }
          }

          public var createdAt: String {
            get {
              return snapshot["createdAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "createdAt")
            }
          }

          public var updatedAt: String {
            get {
              return snapshot["updatedAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "updatedAt")
            }
          }
        }

        public struct GroupObj: GraphQLSelectionSet {
          public static let possibleTypes = ["UserGroup"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
            GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
            GraphQLField("owner", type: .scalar(String.self)),
            GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
            GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
            self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var id: GraphQLID {
            get {
              return snapshot["id"]! as! GraphQLID
            }
            set {
              snapshot.updateValue(newValue, forKey: "id")
            }
          }

          public var groupType: GroupTypeEnum {
            get {
              return snapshot["groupType"]! as! GroupTypeEnum
            }
            set {
              snapshot.updateValue(newValue, forKey: "groupType")
            }
          }

          public var owner: String? {
            get {
              return snapshot["owner"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "owner")
            }
          }

          public var createdAt: String {
            get {
              return snapshot["createdAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "createdAt")
            }
          }

          public var updatedAt: String {
            get {
              return snapshot["updatedAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "updatedAt")
            }
          }
        }
      }
    }
  }
}

public final class OnDeleteCardOwnerSubscription: GraphQLSubscription {
  public static let operationString =
    "subscription OnDeleteCardOwner {\n  onDeleteCardOwner {\n    __typename\n    id\n    idcode\n    profileID\n    idpic {\n      __typename\n      ...S3Object\n    }\n    idcardType\n    owner\n    profileObj {\n      __typename\n      id\n      firstname\n      lastname\n      idcode\n      userType\n      bio\n      status\n      emoji\n      profilePic {\n        __typename\n        ...S3Object\n      }\n      owner\n      hair\n      eye\n      height\n      phoneNum\n      addressObj {\n        __typename\n        id\n        addrLine1\n        addrLine2\n        zipcode\n        city\n        state\n        owner\n        createdAt\n        updatedAt\n      }\n      groupObj {\n        __typename\n        id\n        groupType\n        owner\n        createdAt\n        updatedAt\n      }\n      createdAt\n      updatedAt\n    }\n    createdAt\n    updatedAt\n  }\n}"

  public static var requestString: String { return operationString.appending(S3Object.fragmentString) }

  public init() {
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Subscription"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("onDeleteCardOwner", type: .object(OnDeleteCardOwner.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(onDeleteCardOwner: OnDeleteCardOwner? = nil) {
      self.init(snapshot: ["__typename": "Subscription", "onDeleteCardOwner": onDeleteCardOwner.flatMap { $0.snapshot }])
    }

    public var onDeleteCardOwner: OnDeleteCardOwner? {
      get {
        return (snapshot["onDeleteCardOwner"] as? Snapshot).flatMap { OnDeleteCardOwner(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "onDeleteCardOwner")
      }
    }

    public struct OnDeleteCardOwner: GraphQLSelectionSet {
      public static let possibleTypes = ["CardOwner"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("idcode", type: .nonNull(.scalar(String.self))),
        GraphQLField("profileID", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("idpic", type: .object(Idpic.selections)),
        GraphQLField("idcardType", type: .scalar(IdCardTypeEnum.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("profileObj", type: .object(ProfileObj.selections)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, idcode: String, profileId: GraphQLID, idpic: Idpic? = nil, idcardType: IdCardTypeEnum? = nil, owner: String? = nil, profileObj: ProfileObj? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "CardOwner", "id": id, "idcode": idcode, "profileID": profileId, "idpic": idpic.flatMap { $0.snapshot }, "idcardType": idcardType, "owner": owner, "profileObj": profileObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var idcode: String {
        get {
          return snapshot["idcode"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcode")
        }
      }

      public var profileId: GraphQLID {
        get {
          return snapshot["profileID"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "profileID")
        }
      }

      public var idpic: Idpic? {
        get {
          return (snapshot["idpic"] as? Snapshot).flatMap { Idpic(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "idpic")
        }
      }

      public var idcardType: IdCardTypeEnum? {
        get {
          return snapshot["idcardType"] as? IdCardTypeEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "idcardType")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var profileObj: ProfileObj? {
        get {
          return (snapshot["profileObj"] as? Snapshot).flatMap { ProfileObj(snapshot: $0) }
        }
        set {
          snapshot.updateValue(newValue?.snapshot, forKey: "profileObj")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }

      public struct Idpic: GraphQLSelectionSet {
        public static let possibleTypes = ["S3Object"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
          GraphQLField("key", type: .nonNull(.scalar(String.self))),
          GraphQLField("region", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(bucket: String, key: String, region: String) {
          self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var bucket: String {
          get {
            return snapshot["bucket"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bucket")
          }
        }

        public var key: String {
          get {
            return snapshot["key"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "key")
          }
        }

        public var region: String {
          get {
            return snapshot["region"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "region")
          }
        }

        public var fragments: Fragments {
          get {
            return Fragments(snapshot: snapshot)
          }
          set {
            snapshot += newValue.snapshot
          }
        }

        public struct Fragments {
          public var snapshot: Snapshot

          public var s3Object: S3Object {
            get {
              return S3Object(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }
        }
      }

      public struct ProfileObj: GraphQLSelectionSet {
        public static let possibleTypes = ["Profile"]

        public static let selections: [GraphQLSelection] = [
          GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
          GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
          GraphQLField("firstname", type: .nonNull(.scalar(String.self))),
          GraphQLField("lastname", type: .nonNull(.scalar(String.self))),
          GraphQLField("idcode", type: .scalar(String.self)),
          GraphQLField("userType", type: .scalar(UserEnum.self)),
          GraphQLField("bio", type: .scalar(String.self)),
          GraphQLField("status", type: .scalar(String.self)),
          GraphQLField("emoji", type: .scalar(String.self)),
          GraphQLField("profilePic", type: .object(ProfilePic.selections)),
          GraphQLField("owner", type: .scalar(String.self)),
          GraphQLField("hair", type: .scalar(String.self)),
          GraphQLField("eye", type: .scalar(String.self)),
          GraphQLField("height", type: .scalar(String.self)),
          GraphQLField("phoneNum", type: .scalar(String.self)),
          GraphQLField("addressObj", type: .object(AddressObj.selections)),
          GraphQLField("groupObj", type: .object(GroupObj.selections)),
          GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
          GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
        ]

        public var snapshot: Snapshot

        public init(snapshot: Snapshot) {
          self.snapshot = snapshot
        }

        public init(id: GraphQLID, firstname: String, lastname: String, idcode: String? = nil, userType: UserEnum? = nil, bio: String? = nil, status: String? = nil, emoji: String? = nil, profilePic: ProfilePic? = nil, owner: String? = nil, hair: String? = nil, eye: String? = nil, height: String? = nil, phoneNum: String? = nil, addressObj: AddressObj? = nil, groupObj: GroupObj? = nil, createdAt: String, updatedAt: String) {
          self.init(snapshot: ["__typename": "Profile", "id": id, "firstname": firstname, "lastname": lastname, "idcode": idcode, "userType": userType, "bio": bio, "status": status, "emoji": emoji, "profilePic": profilePic.flatMap { $0.snapshot }, "owner": owner, "hair": hair, "eye": eye, "height": height, "phoneNum": phoneNum, "addressObj": addressObj.flatMap { $0.snapshot }, "groupObj": groupObj.flatMap { $0.snapshot }, "createdAt": createdAt, "updatedAt": updatedAt])
        }

        public var __typename: String {
          get {
            return snapshot["__typename"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "__typename")
          }
        }

        public var id: GraphQLID {
          get {
            return snapshot["id"]! as! GraphQLID
          }
          set {
            snapshot.updateValue(newValue, forKey: "id")
          }
        }

        public var firstname: String {
          get {
            return snapshot["firstname"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "firstname")
          }
        }

        public var lastname: String {
          get {
            return snapshot["lastname"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "lastname")
          }
        }

        public var idcode: String? {
          get {
            return snapshot["idcode"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "idcode")
          }
        }

        public var userType: UserEnum? {
          get {
            return snapshot["userType"] as? UserEnum
          }
          set {
            snapshot.updateValue(newValue, forKey: "userType")
          }
        }

        public var bio: String? {
          get {
            return snapshot["bio"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "bio")
          }
        }

        public var status: String? {
          get {
            return snapshot["status"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "status")
          }
        }

        public var emoji: String? {
          get {
            return snapshot["emoji"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "emoji")
          }
        }

        public var profilePic: ProfilePic? {
          get {
            return (snapshot["profilePic"] as? Snapshot).flatMap { ProfilePic(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "profilePic")
          }
        }

        public var owner: String? {
          get {
            return snapshot["owner"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "owner")
          }
        }

        public var hair: String? {
          get {
            return snapshot["hair"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "hair")
          }
        }

        public var eye: String? {
          get {
            return snapshot["eye"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "eye")
          }
        }

        public var height: String? {
          get {
            return snapshot["height"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "height")
          }
        }

        public var phoneNum: String? {
          get {
            return snapshot["phoneNum"] as? String
          }
          set {
            snapshot.updateValue(newValue, forKey: "phoneNum")
          }
        }

        public var addressObj: AddressObj? {
          get {
            return (snapshot["addressObj"] as? Snapshot).flatMap { AddressObj(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "addressObj")
          }
        }

        public var groupObj: GroupObj? {
          get {
            return (snapshot["groupObj"] as? Snapshot).flatMap { GroupObj(snapshot: $0) }
          }
          set {
            snapshot.updateValue(newValue?.snapshot, forKey: "groupObj")
          }
        }

        public var createdAt: String {
          get {
            return snapshot["createdAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "createdAt")
          }
        }

        public var updatedAt: String {
          get {
            return snapshot["updatedAt"]! as! String
          }
          set {
            snapshot.updateValue(newValue, forKey: "updatedAt")
          }
        }

        public struct ProfilePic: GraphQLSelectionSet {
          public static let possibleTypes = ["S3Object"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
            GraphQLField("key", type: .nonNull(.scalar(String.self))),
            GraphQLField("region", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(bucket: String, key: String, region: String) {
            self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var bucket: String {
            get {
              return snapshot["bucket"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "bucket")
            }
          }

          public var key: String {
            get {
              return snapshot["key"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "key")
            }
          }

          public var region: String {
            get {
              return snapshot["region"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "region")
            }
          }

          public var fragments: Fragments {
            get {
              return Fragments(snapshot: snapshot)
            }
            set {
              snapshot += newValue.snapshot
            }
          }

          public struct Fragments {
            public var snapshot: Snapshot

            public var s3Object: S3Object {
              get {
                return S3Object(snapshot: snapshot)
              }
              set {
                snapshot += newValue.snapshot
              }
            }
          }
        }

        public struct AddressObj: GraphQLSelectionSet {
          public static let possibleTypes = ["Address"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
            GraphQLField("addrLine1", type: .scalar(String.self)),
            GraphQLField("addrLine2", type: .scalar(String.self)),
            GraphQLField("zipcode", type: .scalar(String.self)),
            GraphQLField("city", type: .scalar(String.self)),
            GraphQLField("state", type: .scalar(String.self)),
            GraphQLField("owner", type: .scalar(String.self)),
            GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
            GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(id: GraphQLID, addrLine1: String? = nil, addrLine2: String? = nil, zipcode: String? = nil, city: String? = nil, state: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
            self.init(snapshot: ["__typename": "Address", "id": id, "addrLine1": addrLine1, "addrLine2": addrLine2, "zipcode": zipcode, "city": city, "state": state, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var id: GraphQLID {
            get {
              return snapshot["id"]! as! GraphQLID
            }
            set {
              snapshot.updateValue(newValue, forKey: "id")
            }
          }

          public var addrLine1: String? {
            get {
              return snapshot["addrLine1"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "addrLine1")
            }
          }

          public var addrLine2: String? {
            get {
              return snapshot["addrLine2"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "addrLine2")
            }
          }

          public var zipcode: String? {
            get {
              return snapshot["zipcode"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "zipcode")
            }
          }

          public var city: String? {
            get {
              return snapshot["city"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "city")
            }
          }

          public var state: String? {
            get {
              return snapshot["state"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "state")
            }
          }

          public var owner: String? {
            get {
              return snapshot["owner"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "owner")
            }
          }

          public var createdAt: String {
            get {
              return snapshot["createdAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "createdAt")
            }
          }

          public var updatedAt: String {
            get {
              return snapshot["updatedAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "updatedAt")
            }
          }
        }

        public struct GroupObj: GraphQLSelectionSet {
          public static let possibleTypes = ["UserGroup"]

          public static let selections: [GraphQLSelection] = [
            GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
            GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
            GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
            GraphQLField("owner", type: .scalar(String.self)),
            GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
            GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
          ]

          public var snapshot: Snapshot

          public init(snapshot: Snapshot) {
            self.snapshot = snapshot
          }

          public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
            self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
          }

          public var __typename: String {
            get {
              return snapshot["__typename"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "__typename")
            }
          }

          public var id: GraphQLID {
            get {
              return snapshot["id"]! as! GraphQLID
            }
            set {
              snapshot.updateValue(newValue, forKey: "id")
            }
          }

          public var groupType: GroupTypeEnum {
            get {
              return snapshot["groupType"]! as! GroupTypeEnum
            }
            set {
              snapshot.updateValue(newValue, forKey: "groupType")
            }
          }

          public var owner: String? {
            get {
              return snapshot["owner"] as? String
            }
            set {
              snapshot.updateValue(newValue, forKey: "owner")
            }
          }

          public var createdAt: String {
            get {
              return snapshot["createdAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "createdAt")
            }
          }

          public var updatedAt: String {
            get {
              return snapshot["updatedAt"]! as! String
            }
            set {
              snapshot.updateValue(newValue, forKey: "updatedAt")
            }
          }
        }
      }
    }
  }
}

public final class OnCreateUserGroupSubscription: GraphQLSubscription {
  public static let operationString =
    "subscription OnCreateUserGroup {\n  onCreateUserGroup {\n    __typename\n    id\n    groupType\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public init() {
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Subscription"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("onCreateUserGroup", type: .object(OnCreateUserGroup.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(onCreateUserGroup: OnCreateUserGroup? = nil) {
      self.init(snapshot: ["__typename": "Subscription", "onCreateUserGroup": onCreateUserGroup.flatMap { $0.snapshot }])
    }

    public var onCreateUserGroup: OnCreateUserGroup? {
      get {
        return (snapshot["onCreateUserGroup"] as? Snapshot).flatMap { OnCreateUserGroup(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "onCreateUserGroup")
      }
    }

    public struct OnCreateUserGroup: GraphQLSelectionSet {
      public static let possibleTypes = ["UserGroup"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var groupType: GroupTypeEnum {
        get {
          return snapshot["groupType"]! as! GroupTypeEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "groupType")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public final class OnUpdateUserGroupSubscription: GraphQLSubscription {
  public static let operationString =
    "subscription OnUpdateUserGroup {\n  onUpdateUserGroup {\n    __typename\n    id\n    groupType\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public init() {
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Subscription"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("onUpdateUserGroup", type: .object(OnUpdateUserGroup.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(onUpdateUserGroup: OnUpdateUserGroup? = nil) {
      self.init(snapshot: ["__typename": "Subscription", "onUpdateUserGroup": onUpdateUserGroup.flatMap { $0.snapshot }])
    }

    public var onUpdateUserGroup: OnUpdateUserGroup? {
      get {
        return (snapshot["onUpdateUserGroup"] as? Snapshot).flatMap { OnUpdateUserGroup(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "onUpdateUserGroup")
      }
    }

    public struct OnUpdateUserGroup: GraphQLSelectionSet {
      public static let possibleTypes = ["UserGroup"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var groupType: GroupTypeEnum {
        get {
          return snapshot["groupType"]! as! GroupTypeEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "groupType")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public final class OnDeleteUserGroupSubscription: GraphQLSubscription {
  public static let operationString =
    "subscription OnDeleteUserGroup {\n  onDeleteUserGroup {\n    __typename\n    id\n    groupType\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public init() {
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Subscription"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("onDeleteUserGroup", type: .object(OnDeleteUserGroup.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(onDeleteUserGroup: OnDeleteUserGroup? = nil) {
      self.init(snapshot: ["__typename": "Subscription", "onDeleteUserGroup": onDeleteUserGroup.flatMap { $0.snapshot }])
    }

    public var onDeleteUserGroup: OnDeleteUserGroup? {
      get {
        return (snapshot["onDeleteUserGroup"] as? Snapshot).flatMap { OnDeleteUserGroup(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "onDeleteUserGroup")
      }
    }

    public struct OnDeleteUserGroup: GraphQLSelectionSet {
      public static let possibleTypes = ["UserGroup"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("groupType", type: .nonNull(.scalar(GroupTypeEnum.self))),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, groupType: GroupTypeEnum, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "UserGroup", "id": id, "groupType": groupType, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var groupType: GroupTypeEnum {
        get {
          return snapshot["groupType"]! as! GroupTypeEnum
        }
        set {
          snapshot.updateValue(newValue, forKey: "groupType")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public final class OnCreateDriversLicenseSubscription: GraphQLSubscription {
  public static let operationString =
    "subscription OnCreateDriversLicense {\n  onCreateDriversLicense {\n    __typename\n    id\n    rawDLData\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public init() {
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Subscription"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("onCreateDriversLicense", type: .object(OnCreateDriversLicense.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(onCreateDriversLicense: OnCreateDriversLicense? = nil) {
      self.init(snapshot: ["__typename": "Subscription", "onCreateDriversLicense": onCreateDriversLicense.flatMap { $0.snapshot }])
    }

    public var onCreateDriversLicense: OnCreateDriversLicense? {
      get {
        return (snapshot["onCreateDriversLicense"] as? Snapshot).flatMap { OnCreateDriversLicense(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "onCreateDriversLicense")
      }
    }

    public struct OnCreateDriversLicense: GraphQLSelectionSet {
      public static let possibleTypes = ["DriversLicense"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("rawDLData", type: .scalar(String.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, rawDlData: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "DriversLicense", "id": id, "rawDLData": rawDlData, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var rawDlData: String? {
        get {
          return snapshot["rawDLData"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "rawDLData")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public final class OnUpdateDriversLicenseSubscription: GraphQLSubscription {
  public static let operationString =
    "subscription OnUpdateDriversLicense {\n  onUpdateDriversLicense {\n    __typename\n    id\n    rawDLData\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public init() {
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Subscription"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("onUpdateDriversLicense", type: .object(OnUpdateDriversLicense.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(onUpdateDriversLicense: OnUpdateDriversLicense? = nil) {
      self.init(snapshot: ["__typename": "Subscription", "onUpdateDriversLicense": onUpdateDriversLicense.flatMap { $0.snapshot }])
    }

    public var onUpdateDriversLicense: OnUpdateDriversLicense? {
      get {
        return (snapshot["onUpdateDriversLicense"] as? Snapshot).flatMap { OnUpdateDriversLicense(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "onUpdateDriversLicense")
      }
    }

    public struct OnUpdateDriversLicense: GraphQLSelectionSet {
      public static let possibleTypes = ["DriversLicense"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("rawDLData", type: .scalar(String.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, rawDlData: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "DriversLicense", "id": id, "rawDLData": rawDlData, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var rawDlData: String? {
        get {
          return snapshot["rawDLData"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "rawDLData")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public final class OnDeleteDriversLicenseSubscription: GraphQLSubscription {
  public static let operationString =
    "subscription OnDeleteDriversLicense {\n  onDeleteDriversLicense {\n    __typename\n    id\n    rawDLData\n    owner\n    createdAt\n    updatedAt\n  }\n}"

  public init() {
  }

  public struct Data: GraphQLSelectionSet {
    public static let possibleTypes = ["Subscription"]

    public static let selections: [GraphQLSelection] = [
      GraphQLField("onDeleteDriversLicense", type: .object(OnDeleteDriversLicense.selections)),
    ]

    public var snapshot: Snapshot

    public init(snapshot: Snapshot) {
      self.snapshot = snapshot
    }

    public init(onDeleteDriversLicense: OnDeleteDriversLicense? = nil) {
      self.init(snapshot: ["__typename": "Subscription", "onDeleteDriversLicense": onDeleteDriversLicense.flatMap { $0.snapshot }])
    }

    public var onDeleteDriversLicense: OnDeleteDriversLicense? {
      get {
        return (snapshot["onDeleteDriversLicense"] as? Snapshot).flatMap { OnDeleteDriversLicense(snapshot: $0) }
      }
      set {
        snapshot.updateValue(newValue?.snapshot, forKey: "onDeleteDriversLicense")
      }
    }

    public struct OnDeleteDriversLicense: GraphQLSelectionSet {
      public static let possibleTypes = ["DriversLicense"]

      public static let selections: [GraphQLSelection] = [
        GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
        GraphQLField("id", type: .nonNull(.scalar(GraphQLID.self))),
        GraphQLField("rawDLData", type: .scalar(String.self)),
        GraphQLField("owner", type: .scalar(String.self)),
        GraphQLField("createdAt", type: .nonNull(.scalar(String.self))),
        GraphQLField("updatedAt", type: .nonNull(.scalar(String.self))),
      ]

      public var snapshot: Snapshot

      public init(snapshot: Snapshot) {
        self.snapshot = snapshot
      }

      public init(id: GraphQLID, rawDlData: String? = nil, owner: String? = nil, createdAt: String, updatedAt: String) {
        self.init(snapshot: ["__typename": "DriversLicense", "id": id, "rawDLData": rawDlData, "owner": owner, "createdAt": createdAt, "updatedAt": updatedAt])
      }

      public var __typename: String {
        get {
          return snapshot["__typename"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "__typename")
        }
      }

      public var id: GraphQLID {
        get {
          return snapshot["id"]! as! GraphQLID
        }
        set {
          snapshot.updateValue(newValue, forKey: "id")
        }
      }

      public var rawDlData: String? {
        get {
          return snapshot["rawDLData"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "rawDLData")
        }
      }

      public var owner: String? {
        get {
          return snapshot["owner"] as? String
        }
        set {
          snapshot.updateValue(newValue, forKey: "owner")
        }
      }

      public var createdAt: String {
        get {
          return snapshot["createdAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "createdAt")
        }
      }

      public var updatedAt: String {
        get {
          return snapshot["updatedAt"]! as! String
        }
        set {
          snapshot.updateValue(newValue, forKey: "updatedAt")
        }
      }
    }
  }
}

public struct S3Object: GraphQLFragment {
  public static let fragmentString =
    "fragment S3Object on S3Object {\n  __typename\n  bucket\n  key\n  region\n}"

  public static let possibleTypes = ["S3Object"]

  public static let selections: [GraphQLSelection] = [
    GraphQLField("__typename", type: .nonNull(.scalar(String.self))),
    GraphQLField("bucket", type: .nonNull(.scalar(String.self))),
    GraphQLField("key", type: .nonNull(.scalar(String.self))),
    GraphQLField("region", type: .nonNull(.scalar(String.self))),
  ]

  public var snapshot: Snapshot

  public init(snapshot: Snapshot) {
    self.snapshot = snapshot
  }

  public init(bucket: String, key: String, region: String) {
    self.init(snapshot: ["__typename": "S3Object", "bucket": bucket, "key": key, "region": region])
  }

  public var __typename: String {
    get {
      return snapshot["__typename"]! as! String
    }
    set {
      snapshot.updateValue(newValue, forKey: "__typename")
    }
  }

  public var bucket: String {
    get {
      return snapshot["bucket"]! as! String
    }
    set {
      snapshot.updateValue(newValue, forKey: "bucket")
    }
  }

  public var key: String {
    get {
      return snapshot["key"]! as! String
    }
    set {
      snapshot.updateValue(newValue, forKey: "key")
    }
  }

  public var region: String {
    get {
      return snapshot["region"]! as! String
    }
    set {
      snapshot.updateValue(newValue, forKey: "region")
    }
  }
}



extension S3Object: AWSS3ObjectProtocol {
  public func getBucketName() -> String {
      return bucket
  }

  public func getKeyName() -> String {
      return key
  }

  public func getRegion() -> String {
      return region
  }
}

extension S3ObjectInput: AWSS3ObjectProtocol, AWSS3InputObjectProtocol {
  public func getLocalSourceFileURL() -> URL? {
      return URL(string: self.localUri)
  }

  public func getMimeType() -> String {
      return self.mimeType
  }

  public func getBucketName() -> String {
      return self.bucket
  }

  public func getKeyName() -> String {
      return self.key
  }

  public func getRegion() -> String {
      return self.region
  }

}

import AWSS3
extension AWSS3PreSignedURLBuilder: AWSS3ObjectPresignedURLGenerator  {
  public func getPresignedURL(s3Object: AWSS3ObjectProtocol) -> URL? {
      let request = AWSS3GetPreSignedURLRequest()
      request.bucket = s3Object.getBucketName()
      request.key = s3Object.getKeyName()
      var url : URL?
      self.getPreSignedURL(request).continueWith { (task) -> Any? in
          url = task.result as URL?
          }.waitUntilFinished()
      return url
  }
}

extension AWSS3TransferUtility: AWSS3ObjectManager {

  public func download(s3Object: AWSS3ObjectProtocol, toURL: URL, completion: @escaping ((Bool, Error?) -> Void)) {

      let completionBlock: AWSS3TransferUtilityDownloadCompletionHandlerBlock = { task, url, data, error  -> Void in
          if let _ = error {
              completion(false, error)
          } else {
              completion(true, nil)
          }
      }
      let _ = self.download(to: toURL, bucket: s3Object.getBucketName(), key: s3Object.getKeyName(), expression: nil, completionHandler: completionBlock)
  }

  public func upload(s3Object: AWSS3ObjectProtocol & AWSS3InputObjectProtocol, completion: @escaping ((_ success: Bool, _ error: Error?) -> Void)) {
      let completionBlock : AWSS3TransferUtilityUploadCompletionHandlerBlock = { task, error  -> Void in
          if let _ = error {
              completion(false, error)
          } else {
              completion(true, nil)
          }
      }
      let _ = self.uploadFile(s3Object.getLocalSourceFileURL()!, bucket: s3Object.getBucketName(), key: s3Object.getKeyName(), contentType: s3Object.getMimeType(), expression: nil, completionHandler: completionBlock).continueWith { (task) -> Any? in
          if let err = task.error {
              completion(false, err)
          }
          return nil
      }
  }
}