import Foundation
import FirebaseFirestore
import FirebaseFirestoreSwift

public struct Profile: Codable, Identifiable  {
    public var id: String
    var firstname: String
    var lastname: String
    var email: String?
    var idcode: String?
    var userType: UserEnum?
    var bio: String?
    var status: String?
    var emoji: String?
    var profilePic: String?
    var owner: String?
    var hair: String?
    var eye: String?
    var height: String?
    var phoneNum: String?
    var parcelNum: String?
    var addressObj: Address?
    var groupObj: UserGroup?
    var version: String?
    var idList: [IdentityDataItem]? = []

    enum CodingKeys: String, CodingKey {
        case id
        case firstname
        case lastname
        case email
        case idcode
        case userType
        case bio
        case status
        case emoji
        case profilePic
        case owner
        case hair
        case eye
        case height
        case phoneNum
        case addressObj
        case groupObj
        case version
        case idList
        case parcelNum
    }
    
    // Derieved property
    var name: String {
        set(newName) {
            let trimmed = newName.trimmingCharacters(in: .whitespacesAndNewlines)
            let nameParts = trimmed.components(separatedBy: " ")
            self.firstname = nameParts[0]
            let lastParts = nameParts.dropFirst()
            lastname = lastParts.joined(separator: " ").trimmingCharacters(in: .whitespacesAndNewlines)
        }
        get {
            return firstname + " " + lastname
        }
    }
    
    
    public init(id: String,
                firstname: String,
                lastname: String,
                email: String? = nil,
                idcode: String? = nil,
                userType: UserEnum? = nil,
                bio: String? = nil,
                status: String? = nil,
                emoji: String? = nil,
                profilePic: String? = nil,
                owner: String? = nil,
                hair: String? = nil,
                eye: String? = nil,
                height: String? = nil,
                phoneNum: String? = nil,
                parcelNum: String? = nil,
                version: String? = nil) {
        self.id = id
        self.firstname = firstname
        self.lastname = lastname
        self.email = email
        self.idcode = idcode
        self.userType = userType
        self.bio = bio
        self.status = status
        self.emoji = emoji
        self.profilePic = profilePic
        self.owner = owner
        self.hair = hair
        self.eye = eye
        self.height = height
        self.phoneNum = phoneNum
        self.parcelNum = parcelNum
        self.version = version
    }
}

public struct ParcelQR: Codable, Identifiable {
    public var id: String?
    var firstname: String?
    var lastname: String?
    var parcelId: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case firstname
        case lastname
        case parcelId
    }
    
    public init(id: String,
                firstname: String,
                lastname: String,
                parcelId: String) {
        self.id = id
        self.firstname = firstname
        self.lastname = lastname
        self.parcelId = parcelId
    }
}
