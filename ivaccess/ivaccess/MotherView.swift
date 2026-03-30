//
//  MotherView.swift
//  nike-athlete-ios
//
//  Created by Xander Beaulac on 1/12/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct MotherView: View {
    @EnvironmentObject private var userState: UserState
    @State private var dragAmount = CGSize.zero
    var welcomeData = WelcomeData()

    var body: some View {
        return GeometryReader { geometry in
            ZStack {
                VStack(spacing: 0) {
                    if self.userState.currentPage == .myidQR {
                        MyIdentityParentView()
//                            .transition(.offset(x: -geometry.size.width))
                    } else if self.userState.currentPage == .otherIds {
                        OtherIdsView()
//                            .transition(.move(edge: .trailing))
                    } else if self.userState.currentPage == .specialsNav {
                        SpecialsNav()
                    } else if self.userState.currentPage == .activityNav {
                        ActivityNav(activityData: self.userState.activityData)
//                            .transition(.move(edge: .top))
                    } else if self.userState.currentPage == .profileNav {
                        ProfileNav(profileData: self.userState.profileData)
//                            .transition(.move(edge: .trailing))
                    } else if self.userState.currentPage == .welcome {
                        WelcomeNav(welcomeData: self.welcomeData)
                    }else if self.userState.currentPage == .do_1_1_10_upgrade {
                        VersionUpgradeView()
                    }
                    if self.userState.isShowingTabs {
                        TabLink()
                    }
                }
                
            }
            .edgesIgnoringSafeArea(.bottom)
        }
    }
}


struct MotherView_Previews: PreviewProvider {
    static var previews: some View {
        MotherView().environmentObject(UserState())
    }
}
