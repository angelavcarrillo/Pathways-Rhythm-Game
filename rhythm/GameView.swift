//
//  GameView.swift
//  rhythm
//
//  Created by Angela on 3/7/26.
//

import SwiftUI
import SpriteKit

struct GameView: View {
    var song: Songs
    
    
    var scene: SKScene {
        let scene = GameScene()
        scene.selectedSong = song
        scene.size = CGSize(width: UIScreen.main.bounds.width,height: UIScreen.main.bounds.height)
        scene.scaleMode = .resizeFill
        return scene
    }
    
    
    var body: some View {
        SpriteView(scene: scene)
            .ignoresSafeArea()
    }
}

//#Preview {
//    GameView()
//}
