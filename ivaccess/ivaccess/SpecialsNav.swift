//
//  SpecialsNav.swift
//  ivaccess
//
//  Created by Chad Beaulac on 5/17/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct SpecialsNav: View {
    @EnvironmentObject private var userState: UserState
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 10) {
                HStack {
                    Image("iva-icon256")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 64, height: 64)
                        .padding(.leading)
                    Text("Specials")
                        .font(.custom("Manrope-Bold", size: 32))
                    Spacer()
                }
                .frame(height: self.userState.headerHeight)
                SpecialView(specialName: "Tennis", specialImage: "tennis2", specialText: "There are 5 open courts this afternoon. Book them before they're gone!", specialAction: .tennis)
                SpecialView(specialName: "Golf", specialImage: "golf2", specialText: "There are 3 more open slots at the Championship Course. Book now!", specialAction: .golf)
//                SpecialView(specialName: "Azzara's", specialImage: "azzaras1", specialText: "Want great Italian food? Buy 1 get 1 half off for any pasta dish at Azzara's!", specialAction: .view)
//                SpecialView(specialName: "Mofo's", specialImage: "mofos1", specialText: "Hankering for some pizza? Go to Mofo's and get your third pizza free!", specialAction: .view)
                Spacer()
            }
        }
    }
}

struct SpecialsNav_Previews: PreviewProvider {
    static var previews: some View {
        SpecialsNav().environmentObject(UserState())
    }
}
