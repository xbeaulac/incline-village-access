//
//  OtherIdsView.swift
//  ivaccess
//
//  Created by Chad Beaulac on 5/17/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct OtherIdsView: View {
    @EnvironmentObject private var userState: UserState
    @State var isShowingPicChooser = false
    @ObservedObject var photoData = PhotoDataObservable()
    
    func handleIdPic(uiImage: UIImage) {
        isShowingPicChooser = false
    }
    
    var body: some View {
        return ZStack {
            VStack {
                HStack {
                    Image("iva-icon256")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 64, height: 44)
                        .padding(.leading)
                    Text("Other IDs")
                        .font(.custom("Manrope-Bold", size: 32))
                        .foregroundColor(.black)
                    Spacer()
                    Button(action: {
                        withAnimation {
                            self.isShowingPicChooser = true
                        }
                    }) {
                        Image(systemName: "rectangle.stack.badge.plus")
                            .resizable()
                            .scaledToFit()
                            .accentColor(.blue)
                            .frame(width: 32)
                            .padding(5)
                            .padding(.horizontal)
                    }
                    .frame(height: self.userState.headerHeight)
                }
                Spacer()
                Text("Oh no!")
                    .font(.custom("Lato-Regular", size: 20))
                    .padding(.vertical)
                Text("You don't have any other IDs yet.")
                    .font(.custom("Lato-Regular", size: 20))
                Text("Tap the plus button to take pictures of your other IDs.")
                    .font(.custom("Lato-Regular", size: 20))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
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

struct OtherIdsView_Previews: PreviewProvider {
    static var previews: some View {
        OtherIdsView().environmentObject(UserState())
    }
}
