//
//  AddNewIDNav.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/22/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct AddNewIDNav: View {
    @EnvironmentObject var userState: UserState
    @Binding var showMyIds: Bool
    @ObservedObject var newIdData: AddNewIDData
    var body: some View {
        ZStack {
            if newIdData.newIDPage == .name {
                NewIDName(newIdData: newIdData)
            } else if newIdData.newIDPage == .type {
                NewIDType(newIdData: newIdData)
            } else if newIdData.newIDPage == .scan {
                NewIDScan(newIdData: newIdData, showMyIds: $showMyIds)
            } else if newIdData.newIDPage == .pic {
                NewIDPic(newIdData: newIdData, showMyIds: $showMyIds)
            }
        }
    }
}

enum NewIDPages {
    case name
    case type
    case scan
    case pic
}

struct AddNewIDNav_Previews: PreviewProvider {
    static var previews: some View {
        AddNewIDNav(showMyIds: .constant(false), newIdData: AddNewIDData()).environmentObject(UserState())
    }
}
