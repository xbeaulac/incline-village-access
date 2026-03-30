//
//  ivaccessTests.swift
//  ivaccessTests
//
//  Created by Chad Beaulac on 4/25/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import XCTest
@testable import ivaccess

import Firebase
import FirebaseFirestore
import FirebaseFirestoreSwift

class ivaccessTests: XCTestCase {
    
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }
    
    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }
    
    func testExample() throws {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct results.
    }
    
    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        self.measure {
            // Put the code you want to measure the time of here.
        }
    }
    
    func testReadIdList1() throws {
        let bundle = Bundle(for: classForCoder)
        
        let idlist: [IdentityDataItem]? = DataHelper.decodeFromBundle("id-1", withExtension: "json", withBundle: bundle)
        
        XCTAssertNotNil(idlist)
        XCTAssertEqual(1, idlist!.count)
    }
    
    func testDateRange() throws {
        var id: IdentityDataItem = IdentityDataItem(barcodeText: "22549871", name: "Chad Beaulac", idType: .allAccessPictureId, idPic: UIImage(named: "skiing1"))
        // Valid dates aren't set for allAccessPictureId, only dayUsePass
        id.setDefaultValidDates()
        XCTAssertNil(id.validStartDate)
        // Change pass type to dayUsePass and set valid dates again
        id.idType = .dayUsePass
        id.setDefaultValidDates()
        XCTAssertNotNil(id.validStartDate)
    }
    
    
    func testLicenseHelper() throws {
        let lic =
"""
ANSI someansicode
DCBNONE
DCDNONE
DBA02252027
DCSLASTNAME
DCTFIRST MIDDLE
DBD01302019
DBB02201970
DBC1
DAYBLU
DAU052 in
DAG123 MAIN STREET
DAIINCLINE VILLAGE
DAJNV
DAK894518530
DAQ1122334455
DCF000157927070515281620
DCGUSA
DCHNONE
DAH
DAZBROWN
DCE5
DCK0016670201001
DCU

ZNZNAY
ZNB10102008
ZNC6`01``
ZND200
ZNENCDL
ZNFNCDL
ZNGF
ZNH00166702010
ZNI3
"""
        
        let licAddr = LicenseHelper.parseLicenseData(data: lic)
        XCTAssertEqual("First", licAddr.firstName)
        XCTAssertEqual("Lastname", licAddr.lastName)
        XCTAssertEqual("Brown", licAddr.hair)
        XCTAssertEqual("Blu", licAddr.eye)
        XCTAssertEqual("6`01``", licAddr.height)
        XCTAssertEqual("123 Main Street", licAddr.street1)
        XCTAssertEqual("Incline Village", licAddr.city)
        XCTAssertEqual("NV", licAddr.state)
        XCTAssertEqual("894518530", licAddr.zipcode)

    }

    func testLicenseNoMiddleName() throws {
        let lic = ["DCTFIRST"]
        XCTAssertEqual("First", LicenseHelper.getFirstName(prefix: "DCT", lines: lic))
    }
    
    func testLogEvent() {
        // FirebaseApp.configure()
        
        EventLogger.logPassTransfer();

        XCTAssert(true)
    }
}


