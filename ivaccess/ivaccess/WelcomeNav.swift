//
//  WelcomeNav.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/15/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct WelcomeNav: View {
    @EnvironmentObject private var userState: UserState
    @ObservedObject var welcomeData: WelcomeData
    
    var body: some View {
        switch welcomeData.welcomePage {
        
        case .who:
            print("WelcomeName page who")
        case .name:
            print("WelcomeName page name")
        case .phone:
            print("WelcomeName page phone")
        case .address:
            print("WelcomeName page address")
        case .license:
            print("WelcomeName page license")
        case .idcard:
            print("WelcomeName page idcard")
        case .cardtype:
            print("WelcomeName page cardtype")
        case .idpic:
            print("WelcomeName page idpic")
        case .profilepic:
            print("WelcomeName page profilepic")
        case .parcel:
            print("WelcomeName page parcel")
        }
        return ZStack {
            Image("beach1")
            .resizable()
            .scaledToFill()
            .edgesIgnoringSafeArea(.all)
            .frame(maxWidth: UIScreen.screenWidth, maxHeight: UIScreen.screenHeight)
            Rectangle()
                .edgesIgnoringSafeArea(.all)
                .foregroundColor(Color(red: .zero, green: .zero, blue: .zero, opacity: 0.45))
            if welcomeData.welcomePage == .who {
                WhoAreYouView(welcomeData: welcomeData)
            } else if welcomeData.welcomePage == .name {
                NameView(welcomeData: welcomeData, firstname: welcomeData.licenseData.firstName, lastname: welcomeData.licenseData.lastName)
            } else if welcomeData.welcomePage == .license {
                UseLicenseView(welcomeData: welcomeData)
            } else if welcomeData.welcomePage == .idcard {
                UseIdView(welcomeData: welcomeData)
            } else if welcomeData.welcomePage == .cardtype {
                CardTypeView(welcomeData: welcomeData)
            } else if welcomeData.welcomePage == .idpic {
                TakeIDPicView(welcomeData: welcomeData)
            } else if welcomeData.welcomePage == .profilepic {
                UseProfilePicView(welcomeData: welcomeData)
            } else if welcomeData.welcomePage == .address {
                // Pass the address values into AddressView
                // to default the values in the form.
                // If the user scanned their drivers license,
                // the fields will be filled out already.
                AddressView(welcomeData: welcomeData, street1: welcomeData.licenseData.street1, street2: welcomeData.licenseData.street2, city: welcomeData.licenseData.city, state: welcomeData.licenseData.state, zipcode: welcomeData.licenseData.zipcode)
            } else if welcomeData.welcomePage == .phone {
                PhoneNumberView(welcomeData: welcomeData, phoneNum: userState.profileData.profile.phoneNum ?? "")
            } else if welcomeData.welcomePage == .parcel {
                ParcelView(welcomeData: welcomeData)
            }
        }
    }
}

enum WelcomePages {
    case who
    case name
    case phone
    case address
    case license
    case idcard
    case cardtype
    case idpic
    case profilepic
    case parcel
}

struct WelcomeNav_Previews: PreviewProvider {
    static var previews: some View {
        WelcomeNav(welcomeData: WelcomeData()).environmentObject(UserState())
    }
}
