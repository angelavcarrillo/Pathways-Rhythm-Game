//
//  SongChoiceTile.swift
//  rhythm
//
//  Created by Angela on 2/27/26.
//

import SwiftUI
import Foundation

struct SongChoiceTile: View {
    
    @Binding var songInfo: Songs
    var difficultyChosen: () -> Void
    
    var body: some View {
        ZStack {
            
            RoundedRectangle(cornerRadius: 10)
                .shadow(radius: 10)
                .foregroundColor(.customTeal)
                //.resizable()
                .frame(width: 260, height: 250)
                .border(Color(.black), width: 0.5)
                
                
            VStack {
                Image (songInfo.albumArt)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 140)
                    .shadow(radius: 10)
                    .border(Color(.black), width: 0.5)

                
                HStack {
                    Text(songInfo.name)
                    Text(songInfo.artistName)
                }
                
                Picker("Choose the game difficulty.", selection: $songInfo.difficultyLevels){
                            ForEach(Difficulty.allCases,id: \.self){
                                Text($0.rawValue)
                            }
                        }
                        .pickerStyle(.segmented)
                        .onChange(of: songInfo.difficultyLevels){_ in difficultyChosen()
                        }
                        .frame(width:250)
                        .clipped()
                        .fixedSize(horizontal: true, vertical: false)
                        //.scaleEffect(CGSize(width: 2, height: 2))
            }
            
            
                
            
                
        }
    }
}

//#Preview {
//    SongChoiceTile(songInfo:.constant( Songs(name:"Crossing Field", artistName:"LiSA", albumArt:"crossingFieldArt")) )
//}
