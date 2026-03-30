//
//  UseIdView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/17/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI
import Combine

struct UseIdView: View {
    @EnvironmentObject var userState: UserState
    @ObservedObject var welcomeData: WelcomeData
    @State var isShowingScanner = false
    @State var isShowingInfoMsg = false
    
    func scannerCompletionHandler(_ scannedText: String) {
        print("UserIdView.scannerCompletionHandler scannedText: \(scannedText)")
        let cardIdHelper = IvgidIdOwnerBD()
        // canScanCard returns a Future. Create a sink and process result
        cardIdHelper.canScanCard(scannedText: scannedText)
            .sink(receiveCompletion: { error in
                switch error {
                case .failure(let error):
                    print("canScanCard SINK Failed: \(String(describing: error))")
                //self.subscriptions.removeAll()
                case .finished:
                    print("canScanCard SINK finished")
                }
            }, receiveValue: { result in
                if result {
                    DispatchQueue.main.async {
                        withAnimation {
                            self.welcomeData.welcomePage = .cardtype
                        }
                        self.welcomeData.idCodeText = scannedText
                    }
                }
                else {
                    DispatchQueue.main.async {
                        self.isShowingInfoMsg = true
                        self.isShowingScanner = false
                    }
                }
            })
            .store(in: &welcomeData.subscriptions)
    }
    
    var body: some View {
        return VStack {
            if isShowingScanner == true {
                ScannerView(isShowingScanner: $isShowingScanner, completionHandler: scannerCompletionHandler)
                    .edgesIgnoringSafeArea(.bottom)
            } else {
                ZStack {
                    VStack {
                        Text("Please Scan Your IVGID Picture ID")
                            .font(.custom("Manrope-Bold", size: 32))
                            .foregroundColor(.white)
                            .padding()
                        if isShowingInfoMsg {
                            Text("The Card you scanned is owned by somebody else. You cannot scan this card.")
                                .font(.custom("Manrope-Bold", size: 18))
                                .foregroundColor(.red)
                                .padding(.horizontal)
                        }
                        Button(action: {
                            withAnimation {
                                self.isShowingScanner = true
                            }
                        }) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 36)
                                    .foregroundColor(welcomeData.userType == .guest ? .green : .blue)
                                HStack(spacing: 0) {
                                    Text("Scan")
                                        .foregroundColor(.white)
                                        .font(.custom("Manrope-Bold", size: 28))
                                        .multilineTextAlignment(.center)
                                    Image(systemName: "barcode.viewfinder")
                                        .resizable()
                                        .scaledToFit()
                                        .foregroundColor(.white)
                                        .frame(width: 32)
                                        .padding(5)
                                }
                            }
                            .frame(width: UIScreen.screenWidth/3, height: UIScreen.screenHeight/12)
                            .shadow(radius: 10)
                            .padding(.vertical)
                        }
                        .buttonStyle(ShrinkingButtonStyle())
                        Spacer()
                    }
                    .padding(.top, userState.headerHeight)
                    VStack {
                        HStack {
                            Button(action: {
                                withAnimation {
                                    self.welcomeData.welcomePage = .license
                                }
                            }) {
                                Image(systemName: "chevron.left")
                                    .resizable()
                                    .scaledToFit()
                                    .accentColor(.white)
                                    .frame(width: 16)
                                    .padding(5)
                                    .padding(.horizontal)
                            }
                            Spacer()
                        }
                        Spacer()
                    }
                }
            }
        }
    }
}

struct UseIdView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            UseIdView(welcomeData: WelcomeData(), isShowingInfoMsg: false)
                .previewDevice(PreviewDevice(rawValue: "iPhone XS Max"))
                .previewDisplayName("iPhone XS Max")
                .environmentObject(UserState())
            UseIdView(welcomeData: WelcomeData(), isShowingInfoMsg: true)
                .previewDevice(PreviewDevice(rawValue: "iPhone XS Max"))
                .previewDisplayName("iPhone XS Max")
                .environmentObject(UserState())
        }
    }
}
