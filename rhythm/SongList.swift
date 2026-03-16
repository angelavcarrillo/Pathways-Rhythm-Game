//
//  SongList.swift
//  rhythm
//
//  Created by Angela on 1/30/26.
//

import SwiftUI
import Foundation
import AVFoundation

struct Songs: Hashable,Identifiable {
    let id = UUID()
    var name: String
    var artistName: String
    //var songURL: String
    var albumArt: String
    var difficultyLevels: Difficulty = .Easy
    
}

enum Difficulty: String, CaseIterable{
    case Easy, Medium, Hard, Expert
    
}

struct SongList: View {
    

    
    
    let allSongs = [
        Songs(name: "Snow Halation", artistName: "Muse",albumArt: "snowHalationArt"),
        Songs(name: "START:DASH!!", artistName: "Muse",albumArt: "startdashArt"),
        Songs(name: "Crossing Field", artistName: "LiSA",albumArt: "crossingFieldArt"),
        Songs(name: "Daybreak Frontline", artistName: "Orangestar",albumArt: "daybreakFrontlineArt"),
        Songs(name: "Tondemo Wonderz", artistName: "sasakure.UK",albumArt: "tondemoWonderzArt"),
        Songs(name: "IDSmile", artistName: "25-ji",albumArt: "idSmileArt"),
        Songs(name: "Bitter Choco Deco", artistName: "25-ji",albumArt: "bitterChocoArt"),
//        Songs(name: "Song 8", artistName: "Artist 8"),
//        Songs(name: "Song 9", artistName: "Artist 9"),
//        Songs(name: "Song 10", artistName: "Artist 10"),
    ]

   @State private var difficulty: String = "Easy"
   @State private var selectedSong: Songs
    
    @State private var showReadyPopUp = false
    @State private var startGame = false
    init(songInfo: Songs){
        _selectedSong = State(initialValue: songInfo)
    }
    
    
    var body: some View {
      
        NavigationStack {
            ZStack {
                HStack{
                    List(allSongs){ song in
                        HStack{
                            Image(song.albumArt)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 80)
                                .shadow(radius: 10)
                            
                                .frame(width: 50)
                            VStack {
                                Text(song.name)
                                Text(song.artistName)
                            }
                            Spacer()
                            
                        }
                        .background(selectedSong.id == song.id ? Color.white.opacity(0.3) : Color.clear)
                        .contentShape(Rectangle() )
                        .onTapGesture { selectedSong = song }
                        .listRowBackground(Rectangle()
                            .fill(Color(.customTeal))
                                           
                            .border(Color(.black), width: 0.5)
                            .padding(.vertical, 10)
                            .padding(.horizontal,20)
                            .shadow(radius: 5)
                        )
                        .listRowSeparator(.hidden)
                        .listRowInsets(.init(top: 0, leading: 50, bottom: 0, trailing: 40))
                        
                    }
                    .scrollContentBackground(.hidden)
                    .scrollIndicators(.hidden)
                    
                    ZStack{
                        
                        SongChoiceTile(songInfo: $selectedSong){showReadyPopUp = true }
                    }
                }
                
                if showReadyPopUp{
                    Color.black.opacity(0.4)
                        .ignoresSafeArea()
                    VStack(spacing: 20){
                        Text("READY?")
                            .font(Font.largeTitle.bold())
                        HStack(spacing: 30){
                            Button("BACK"){
                                showReadyPopUp = false
                                    
                                    
                            }
                            .padding()
                            .background(Color.white)
                            .shadow(radius: 5)
                            .border(Color(.black), width: 0.8)
                            .foregroundStyle(Color.black)
                            .clipShape(Rectangle())
                            //.cornerRadius(10)
                            Spacer()
                                .frame(width: 50)
                            Button("CONTINUE"){
                                showReadyPopUp = false
                                startGame = true
                            }
                            .padding()
                            .background(Color.white)
                            .shadow(radius: 5)
                            .border(Color(.black), width: 0.8)
                            .foregroundStyle(Color.black)
                            .clipShape(Rectangle())
                            .navigationDestination(isPresented: $startGame) {
                                GameView(song: selectedSong)
                            }
                            //.cornerRadius(10)
                        }
                    }
                    //for reaDY Pop up
                    .frame (width:500, height: 200)
                    .background(Color.customBlue)
                    .border(Color(.black), width: 0.5)
                    .cornerRadius(15)
                    .shadow(radius: 10)
                }
                
            }
            
        }
        .navigationDestination(isPresented: $startGame){
            GameView(song: selectedSong)
        }
            
        
    }
}

#Preview ("Landscape Left", traits: .landscapeLeft){
    SongList(songInfo: Songs(name:"IDSmile", artistName:"25-ji", albumArt:"idSmileArt"))
}
