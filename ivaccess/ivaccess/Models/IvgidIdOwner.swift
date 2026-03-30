//
//  IvgidIdOwner.swift
//  ivaccess
//
//  Created by Chad Beaulac on 7/12/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//
import Foundation
import FirebaseFirestore
import FirebaseFirestoreSwift

public struct IvgidIdOwner: Codable, Identifiable  {
    
    public var id: String

    
    public init(owner: String) {
        self.id = owner
    }
}
