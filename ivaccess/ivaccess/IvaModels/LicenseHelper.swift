//
//  LicenseHelper.swift
//  ivaccess
//
//  Created by Chad Beaulac on 5/24/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

class LicenseHelper {
    
    class func parseLicenseData(data: String) -> LicenseData {
        print("LicenseHelper.parseLincenseData parsing \(data)")
        let licValues = data.components(separatedBy: "\n")
        
        let firstName = getFirstName(prefix: "DCT", lines: licValues)
        let lastName = getValue(prefix: "DCS", lines: licValues)
        let hair = getValue(prefix: "DAZ", lines: licValues)
        let eye = getValue(prefix: "DAY", lines: licValues)
        let height = getValue(prefix: "ZNC", lines: licValues)
        let street1 = getValue(prefix: "DAG", lines: licValues)
        let city = getValue(prefix: "DAI", lines: licValues)
        let state = getValue(prefix: "DAJ", lines: licValues, capitalize: false)
        let zipcode = getValue(prefix: "DAK", lines: licValues, capitalize: false)

        let lic = LicenseData(firstName: firstName, lastName: lastName, hair: hair, eye: eye, height: height, street1: street1, street2: "", city: city, state: state, zipcode: zipcode, raw: data)
        
        return lic
    }
    
    class func getFirstName(prefix: String, lines: [String]) -> String {
        var value: String = ""
        let firstNames = getValue(prefix: prefix, lines: lines)
        let firstName = firstNames.components(separatedBy: " ")
        if firstNames.count > 0 {
             value = firstName[0]
        }
        return value
    }
    class func getValue(prefix: String, lines: [String], capitalize: Bool = true) -> String {
        var value: String = ""
        if let idx = lines.firstIndex(where: { $0.hasPrefix(prefix) }) {
            let line = lines[idx]
            print("Value ------- \(line)")
            value = String(line[line.index(line.startIndex, offsetBy: prefix.count)...])
            if capitalize {
                value = value.capitalized
            }
        }
        return value
    }
    
}

struct LicenseData {
    var firstName: String = ""
    var lastName: String = ""
    var hair: String = ""
    var eye: String = ""
    var height: String = ""
    var street1: String = ""
    var street2: String = ""
    var city: String = ""
    var state: String = ""
    var zipcode: String = ""
    var raw: String = ""
}



