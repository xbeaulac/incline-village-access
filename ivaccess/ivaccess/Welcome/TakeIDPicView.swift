//
//  TakeIDPicView.swift
//  ivaccess
//
//  Created by Xander Beaulac on 5/18/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct TakeIDPicView: View {
    @EnvironmentObject var userState: UserState
    @ObservedObject var welcomeData: WelcomeData
    @State var isShowingPicChooser = false
    @ObservedObject var photoData = PhotoDataObservable()
    
    func handleIdPic(uiImage: UIImage) {
        self.welcomeData.idPhoto = uiImage
        self.welcomeData.welcomePage = .profilepic
        self.isShowingPicChooser = false
    }

    var body: some View {
        
        return ZStack {
            VStack {
                Text("Take A Picture For Your IVGID Picture ID.")
                    .font(.custom("Manrope-Bold", size: 32))
                    .foregroundColor(.white)
                    .padding()
                Button(action: {
                    withAnimation {
                        self.isShowingPicChooser = true
                    }
                }) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 36)
                            .foregroundColor(.blue)
                        Text("Ok!")
                            .foregroundColor(.white)
                            .font(.custom("Manrope-Bold", size: 28))
                            .multilineTextAlignment(.center)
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
                            self.welcomeData.welcomePage = .cardtype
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
            if self.isShowingPicChooser {
                PicChooserParent(isShowingPicChooser: $isShowingPicChooser, photoData: photoData)
                    .shadow(radius: 10)
            }
        }.onAppear {
            self.photoData.completionHandler = self.handleIdPic
        }
    }
}

struct TakeIDPicView_Previews: PreviewProvider {
    static var previews: some View {
        TakeIDPicView(welcomeData: WelcomeData())
    }
}
