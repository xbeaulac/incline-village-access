//
//  OtherIDParentView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/24/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct OtherIDParentView: View {
    @EnvironmentObject private var userState: UserState
    @ObservedObject var otherIdData = AddOtherIDData()
    @State private var showOtherIds = true
    var body: some View {
        Text("beep")
    }
}

struct OtherIDParentView_Previews: PreviewProvider {
    static var previews: some View {
        OtherIDParentView().environmentObject(UserState())
    }
}
