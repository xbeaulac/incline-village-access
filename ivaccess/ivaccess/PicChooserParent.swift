//
//  PicChooserParent.swift
//  ivaccess
//
//  Created by Chad Beaulac on 5/18/20.
//  Copyright © 2020 Incline Village Tech LLC. All rights reserved.
//

import SwiftUI

struct PicChooserParent: View {
    @EnvironmentObject private var userState: UserState
    @Binding var isShowingPicChooser: Bool
    @ObservedObject var photoData: PhotoDataObservable
    
    var body: some View {
        return ZStack {
            Rectangle()
                .foregroundColor(Color(red: .zero, green: .zero, blue: .zero, opacity: 0.15))
                .edgesIgnoringSafeArea([.top, .bottom])
                .onTapGesture {
                    withAnimation {
                        self.isShowingPicChooser = false
                    }
                    
            }
            PicChooser(photoData: photoData)
                .shadow(radius: 10)
        }
    }
}

struct PicChooserParent_Previews: PreviewProvider {
    static var previews: some View {
         PreviewWrapper()
     }
     
     struct PreviewWrapper: View {
        @ObservedObject var photoData = PhotoDataObservable()
         
         var body: some View {
            return PicChooserParent(isShowingPicChooser: .constant(true), photoData: photoData)
         }
     }
}
