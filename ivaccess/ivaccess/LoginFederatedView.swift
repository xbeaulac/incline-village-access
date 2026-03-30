//
//  LoginFederatedView.swift
//  ivaccess
//
//  Created by Chad Beaulac on 4/27/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI
import SDWebImageSwiftUI

struct LoginFederatedView: View {
    @EnvironmentObject private var userState: UserState
    
    let animations = [
        IntroItem(name: "basketball1"),
        IntroItem(name: "beach1"),
        IntroItem(name: "beach2"),
        IntroItem(name: "golf1"),
        IntroItem(name: "golf2"),
        IntroItem(name: "golf3"),
        IntroItem(name: "hiking1"),
        IntroItem(name: "hiking2"),
        IntroItem(name: "hiking3"),
        IntroItem(name: "skiing1"),
        IntroItem(name: "skiing2"),
        IntroItem(name: "snowboarding1"),
        IntroItem(name: "swimming1"),
        IntroItem(name: "tennis1"),
        IntroItem(name: "tennis2")
    ]
    
    var body: some View {
        
        let randomNum = Int.random(in: 0..<(animations.count))
        let intro = animations[randomNum].name
        
        return ZStack {
            GeometryReader { geometry in
                Image("\(intro)")
                    .resizable()
                    .scaledToFill()
                    .edgesIgnoringSafeArea(.all)
            }
            LoginFederatedPanel()
        }
    }
}

struct LoginFederatedView_Previews: PreviewProvider {
    static var previews: some View {
        LoginFederatedView().environmentObject(UserState())
    }
}

struct IntroItem {
    let name: String
}
