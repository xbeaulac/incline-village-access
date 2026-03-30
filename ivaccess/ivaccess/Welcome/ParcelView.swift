//
//  ParcelView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 7/18/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct ParcelView: View {
    @EnvironmentObject private var userState: UserState
    @ObservedObject var welcomeData: WelcomeData
    @State var parcelId: String = ""
    @State var error: Bool = false
    @State var errorText: String = ""
    
    
    let parcelURL = URL(string: "https://www.shopincline.com/PunchCards/ParcelLU.aspx")
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                Text("We have to connect your IVGID ID with its parcel")
                    .font(.custom("Manrope-Bold", size: 22))
                    .foregroundColor(.white)
                Text(" ")
                HStack {
                    Text("Option 1 - Enter parcel ID below and click Next")
                        .font(.custom("Manrope-Bold", size: 20))
                        .foregroundColor(.white)
                    Spacer()
                }
                VStack(spacing: 0) {
                    if error {
                        Text(errorText)
                        .font(.custom("Manrope-Bold", size: 15))
                        .foregroundColor(.red)
                    }
                    TextField("1234567890", text: $parcelId)
                        .keyboardType(.numberPad)
                        .textContentType(.telephoneNumber)
                        .font(.custom("Manrope-Light", size: 30))
                        .foregroundColor(self.parcelId == "" ? .gray : .black)
                        .frame(height: UIScreen.screenHeight/10)
                        .padding(.leading)
                        .background(Color(red: 0.98, green: 0.98, blue: 0.98, opacity: 0.85))
                        .padding(.vertical)
                    Button(action: {
                        UIApplication.shared.open(self.parcelURL!)
                    }) {
                        Text("If you don't know your parcel ID, ")
                            .font(.custom("Manrope-Regular", size: 18))
                            .foregroundColor(.white)
                            + Text("tap this")
                                .font(.custom("Manrope-Regular", size: 18))
                                .foregroundColor(.white)
                                .underline()
                    }
                }
                Button(action: {
                    self.userState.createUniqueParcel(parcelId: self.parcelId)
                        .sink(receiveCompletion: { error in
                            switch error {
                            case .failure(let error):
                                switch error {
                                case .parcelIdAlreadyExists:
                                    DispatchQueue.main.async {
                                        self.errorText = "\(self.parcelId) already exists. Choose a unique value or join a parcel using option 2"
                                        self.error = true
                                    }
                                case .documentNotFound, .documentWriteError,.documentConversionError,.notImplemented, .unknownError:
                                    DispatchQueue.main.async {
                                        self.errorText = "\(self.parcelId) Unknown error. Try option 2 or enter a different parcel ID"
                                        self.error = true
                                    }
                                }
                                print("ParcelView Failed: \(String(describing: error))")
                            case .finished:
                                print("ParcelView SINK finished")
                            }
                        }, receiveValue: { result in
                            print("createParcel result as value: \(result)")
                            DispatchQueue.main.async {
                                print("createParcel setting page to .phone ")
                                self.error = false
                                withAnimation {
                                    self.welcomeData.parcel = result
                                    self.welcomeData.welcomePage = .phone
                                    // Set the parcel ID in the profile
                                    self.userState.profileData.profile.parcelNum = self.parcelId
                                }
                            }
                        })
                        .store(in: &self.userState.subscriptions)
                }) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 36)
                            .foregroundColor(parcelId == "" ? .gray : self.userState.profileData.profile.userType == .guest ? .green : .blue)
                        Text("Next")
                            .foregroundColor(.white)
                            .font(.custom("Manrope-Bold", size: 28))
                            .multilineTextAlignment(.center)
                    }
                    .frame(width: UIScreen.screenWidth/4, height: UIScreen.screenHeight/14)
                    .shadow(radius: 10)
                    .padding(.vertical)
                }
                .buttonStyle(ShrinkingButtonStyle())
                .disabled(self.parcelId != "" ? false : true)
                Spacer()
            }
            .modifier(DismissingKeyboard())
            .padding(.top, userState.headerHeight)

//            VStack {
//                HStack {
//                    Button(action: {
//                        withAnimation {
//                            self.welcomeData.welcomePage = .name
//                        }
//                    }) {
//                        Image(systemName: "chevron.left")
//                            .resizable()
//                            .scaledToFit()
//                            .accentColor(.white)
//                            .frame(width: 16)
//                            .padding(5)
//                            .padding(.horizontal)
//                    }
//                    Spacer()
//                }
//                Spacer()
//            }
        }
    }
}

struct ParcelView_Previews: PreviewProvider {
    static var previews: some View {
        ZStack {
            Image("beach1")
                .resizable()
                .scaledToFill()
                .edgesIgnoringSafeArea(.all)
                .frame(maxWidth: UIScreen.screenWidth, maxHeight: UIScreen.screenHeight)
            Rectangle()
                .edgesIgnoringSafeArea(.all)
                .foregroundColor(Color(red: .zero, green: .zero, blue: .zero, opacity: 0.45))
            ParcelView(welcomeData: WelcomeData(), parcelId: "1231231234").environmentObject(UserState())
        }
    }
}
