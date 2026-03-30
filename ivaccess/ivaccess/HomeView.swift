//
//  HomeView.swift
//  nike-athlete-ios
//
//  Created by Chad Beaulac on 10/27/19.
//  Copyright © 2019 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI
import SDWebImageSwiftUI

struct HomeView: View {
    @EnvironmentObject private var userState: UserState
    @State var showingIntro = true
    
    
    var body: some View {
        
        return VStack {
            
            if self.userState.loggedIn {
                MotherView()
            }
            else {
                LoginFederatedView()
            }
        }
    }
}


struct BackgroundView: View {
    var body: some View {
        Color(red: 0.95, green: 0.95, blue: 0.95, opacity: 1.0).edgesIgnoringSafeArea(.all)
    }
}


struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        ForEach(["iPhone XS Max", "iPhone SE"], id: \.self) { deviceName in
            HomeView()
                .previewDevice(PreviewDevice(rawValue: deviceName))
                .previewDisplayName(deviceName)
        }
        .environmentObject(UserState())
    }
}
