//
//  startMainMenu.swift
//  rhythm
//
//  Created by Angela on 3/12/26.
//

import SwiftUI

struct startMainMenu: View {
    
    var body: some View {
        NavigationStack {
            
            VStack(spacing: 40) {

                NavigationLink("Song Selection") {
                    SongList(songInfo: Songs(
                        name: "Snow Halation",
                        artistName: "Muse",
                        albumArt: "snowHalationArt"
                    ))
                }
                .padding()
                .background(Color.customTeal)
                .shadow(radius: 5)
                .border(Color(.black), width: 0.8)
                .foregroundStyle(Color.black)
                .clipShape(Rectangle())
                
                Button("Multiplayer Mode") {
                    
                }
                .padding()
                .background(Color.customTeal)
                .shadow(radius: 5)
                .border(Color(.black), width: 0.8)
                .foregroundStyle(Color.black)
                .clipShape(Rectangle())
                
            }
        }
        
        
        
        
    }
}


#Preview ("Landscape Left", traits: .landscapeLeft){
    startMainMenu()
}
