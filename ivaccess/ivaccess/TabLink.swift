//
//  TabLink.swift
//  nike-athlete-ios
//
//  Created by Xander Beaulac on 1/12/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct TabLink: View {
    
    @EnvironmentObject private var userState: UserState
    @State private var isShowingPost: Bool = false
    let width: CGFloat = 64
    
    var body: some View {
        HStack {
            Button(action: {
                withAnimation {
                    self.userState.currentPage = .myidQR
                }
            }) {
                if self.userState.currentPage == .myidQR {
                    Image(systemName: "rectangle.stack.person.crop.fill")
                        .imageScale(.large)
                        .accessibility(label: Text("ID"))
                        .frame(width: width)
                } else {
                    Image(systemName: "rectangle.stack.person.crop")
                        .imageScale(.large)
                        .accessibility(label: Text("ID"))
                        .frame(width: width)
                        .accentColor(.gray)
                }
            }
//            Button(action: {
//                withAnimation {
//                    self.userState.currentPage = .otherIds
//                }
//            }) {
//                if self.userState.currentPage == .otherIds {
//                    Image(systemName: "photo.on.rectangle.fill")
//                        .imageScale(.large)
//                        .accessibility(label: Text("ID"))
//                        .frame(width: width)
//                } else {
//                    Image(systemName: "photo.on.rectangle")
//                        .imageScale(.large)
//                        .accessibility(label: Text("ID"))
//                        .frame(width: width)
//                        .accentColor(.gray)
//                }
//            }
            Button(action: {
                withAnimation {
                    self.userState.currentPage = .profileNav
                }
            }) {
                if self.userState.currentPage == .profileNav {
                    Image(systemName: "person.crop.circle.fill")
                        .imageScale(.large)
                        .accessibility(label: Text("Profile"))
                        .frame(width: width)
                } else {
                    Image(systemName: "person.crop.circle")
                        .imageScale(.large)
                        .accessibility(label: Text("Profile"))
                        .frame(width: width)
                        .accentColor(.gray)
                }
            }
            Button(action: {
                withAnimation {
                    self.userState.currentPage = .activityNav
                }
            }) {
                if self.userState.currentPage == .activityNav {
                    Image(systemName: "sun.haze.fill")
                        .imageScale(.large)
                        .accessibility(label: Text("ID"))
                        .frame(width: width)
                } else {
                    Image(systemName: "sun.haze")
                        .imageScale(.large)
                        .accessibility(label: Text("ID"))
                        .frame(width: width)
                        .accentColor(.gray)
                }
            }
            Button(action: {
                withAnimation {
                    self.userState.currentPage = .specialsNav
                }
            }) {
                if self.userState.currentPage == .specialsNav {
                    Image(systemName: "exclamationmark.bubble.fill")
                        .imageScale(.large)
                        .accessibility(label: Text("ID"))
                        .frame(width: width)
                } else {
                    Image(systemName: "exclamationmark.bubble")
                        .imageScale(.large)
                        .accessibility(label: Text("ID"))
                        .frame(width: width)
                        .accentColor(.gray)
                }
            }
        }
        .padding(.vertical)
        .padding(.bottom, 32)
        .accentColor(.black)
        .edgesIgnoringSafeArea(.all)
        .frame(width: UIScreen.screenWidth)
        .background(Color(red: 0.98, green: 0.98, blue: 0.98, opacity: 0.85))
        
    }
}

struct TabLink_Previews: PreviewProvider {
    static var previews: some View {
        TabLink().environmentObject(UserState())
    }
}
