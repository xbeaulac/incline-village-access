//
//  VersionTests.swift
//  ivaccess
//
//  Created by Chad Beaulac on 7/23/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import XCTest
@testable import ivaccess

import Firebase
import Combine
import FirebaseFirestore
import FirebaseFirestoreSwift

class VersionTests : XCTestCase {
    
    private var subscriptions = Set<AnyCancellable>()
    
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }
    
    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
        //self.clearFirestore()
    }
    
    func testGetAppVersion() throws {
        print("Version: \(Bundle.main.longVersionNumber)")
        print("AppName: \(Bundle.main.appName)")
        print("BundleId: \(Bundle.main.bundleId)")
        XCTAssertEqual("1.1.10", Bundle.main.longVersionNumber)
        XCTAssert("1.1.10".isVersion(equalTo: Bundle.main.longVersionNumber))
    }
    
}


