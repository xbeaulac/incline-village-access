//
//  ProfileQrTests.swift
//  ivaccessTests
//
//  Created by Chad Beaulac on 8/30/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import XCTest

class ProfileQrTests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    /**
     This test doesn't have any asserts but it's here to show that we can call ProfileQr.getProfileQrCode without throwing and error
     */
    func testEncodeProfileQrCode() throws {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct results.
        let qrCode = ProfileQrCode(id: "a-user-id", parcelId: "12345")
        var profQr = ProfileQr()
        let result = profQr.getProfileQrData(profileQrCode: qrCode)
        let strResult = String(data: result, encoding: .utf8)
        print ("Str Result: \(strResult!)")
    }
    
    /**
    Decode a JSON String into a ProfileQrCode
     */
    func testDecodeProfileQrCode() throws {
        let json = """
        {"id":"a-user-id-1","parcelId":"1234567"}
        """
        let profQr = ProfileQr()
        let qrCode = profQr.getProfileQr(jsonStr: json)!
        XCTAssertEqual(qrCode.id, "a-user-id-1")
        XCTAssertEqual(qrCode.parcelId, "1234567")
    }

    /**
    Decode an invalid JSON String into a ProfileQrCode
     */
    func testDecodeBadProfileQrCode() throws {
        let json = """
        {"wrong-id":"a-user-id-1","parcelId":"1234567"}
        """
        let profQr = ProfileQr()
        let qrCode = profQr.getProfileQr(jsonStr: json)
        XCTAssertNil(qrCode)
    }

}
