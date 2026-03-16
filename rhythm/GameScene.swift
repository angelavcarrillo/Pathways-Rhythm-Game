//
//  GameScene.swift
//  rhythm
//
//  Created by Angela on 10/17/25.
//

import SpriteKit
import SwiftUI
import GameplayKit
import AVFoundation
import Foundation

let appDelegate = UIApplication.shared.delegate as! AppDelegate


class GameScene: SKScene {


    var shapeTimer: Timer?
    var selectedSong: Songs?
    override func didMove(to view: SKView) {

        scaleMode = .resizeFill
        backgroundColor = .white
        //startBackgroundTimer()
        lanesBg()
        startGamePlay()
        
        
        
        
        
        
   
    }//end func

    
    func startGamePlay(){
        for noteData in idSmileBeatMap {
                    let note = SKSpriteNode(color: .cyan, size: CGSize(width: 80, height: 40))
                    note.position = CGPoint(x: lanes[noteData.lane], y: size.height + 50)
                    note.name = "note"
                    note.zPosition = 2 // in front of floating shapes
                    addChild(note)
                    
                    let move = SKAction.moveTo(y: notesHit - 40, duration: noteData.time)
                    let remove = SKAction.removeFromParent()
                    note.run(SKAction.sequence([move, remove]))
                    fallingNote.append(note)
                }
        
        
    }

    func generateRandomShape(){
        let randomWidth = CGFloat.random(in: frame.minX...frame.maxX)
        let randomHeight = CGFloat.random(in: frame.minY...frame.maxY)
        let randomSize = CGFloat.random(in:10...40)
        //let randomSizee = CGFloat.random(in:10...40)
        let customColor: [SKColor] = [
            .customBlue,
            .customRed,
            .customPink
        ]
        let color = customColor.randomElement()!
        
        let offset: CGFloat = randomSize * 1.2
        let circle = SKShapeNode(circleOfRadius: randomSize)
        circle.position = CGPoint(x: randomWidth - randomHeight, y: randomHeight)
        circle.zPosition = -10
       // circle.fillColor = color
        circle.strokeColor = color
        addChild(circle)
        
        let square = SKShapeNode(rectOf: CGSize(width: randomSize * 2, height: randomSize * 2))
        square.position = CGPoint(x: randomWidth + randomHeight, y: randomHeight)
        square.zPosition = -5
        //square.fillColor = color
        square.strokeColor = color
            
        addChild(square)
        
        let diamond = SKShapeNode(rectOf: CGSize(width: randomSize, height: randomSize))
        diamond.position = CGPoint(x: randomWidth, y: randomHeight + offset)
        diamond.zRotation = .pi / 4
        diamond.strokeColor = color
        diamond.lineWidth = 2
        diamond.zPosition = -10
        addChild(diamond)
        
        let up = SKAction.moveBy(x:0,y:20,duration: 2)
        let down = SKAction.moveBy(x:0,y:-20,duration:2)
        circle.run(SKAction.repeatForever(SKAction.sequence([up, down])  ))
        square.run(SKAction.repeatForever(SKAction.sequence([up, down])  ))
        diamond.run(SKAction.repeatForever(SKAction.sequence([up, down])  ))

    }
    
    func startBackgroundTimer(){
        shapeTimer?.invalidate()
        shapeTimer = Timer.scheduledTimer(withTimeInterval: 0.8, repeats: true) { _ in
            self.generateRandomShape()
        }    }
    
 


    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)
        //let touchedNode = nodes(at: location)
        let node = atPoint(location)
        let laneTapped = nearestLane(x: location.x)
        
        checkHit(lane: laneTapped)
        
    }
    
    func nearestLane(x: CGFloat) -> Int {
        var closest = 0
                var distance = abs(x - lanes[0])

                for i in 1..<lanes.count {

                    let newDistance = abs(x - lanes[i])

                    if newDistance < distance {
                        distance = newDistance
                        closest = i
                    }
                }

                return closest
        
        
    }
    
    func checkHit(lane: Int) {

        for note in fallingNote {

            guard let noteLane = note.userData?["lane"] as? Int else { continue }

            if noteLane == lane {

                let distance = abs(note.position.y - notesHit)

                if distance < 60 {

                    print("Perfect!")

                    note.removeFromParent()
                    return
                }
            }
        }

        print("Miss")
    }
    
    override func didChangeSize(_ oldSize: CGSize) {
            removeAllChildren()
          //  startBackgroundTimer()

//            switch currentScene {
//            case .mainMenu:
//                startMainMenu()
//            case .songSelection:
//                openSongList?()
//            }
        }
    


    // BEAT MAP LGIC BELOW
struct NotesLogic{
    let lane: Int
    let time: Double
}

var fallingNote: [SKSpriteNode] = []
var songTime: TimeInterval = 0
var nextNote = 0

var lanes: [CGFloat] = []
var notesHit: CGFloat = 150

let idSmileBeatMap: [NotesLogic] = [
    NotesLogic(lane: 0, time: 1.0),
    NotesLogic(lane: 1, time: 1.5),
    NotesLogic(lane: 2, time: 2.0),
    NotesLogic(lane: 3, time: 2.5),
     NotesLogic(lane: 1, time: 3.0),
     NotesLogic(lane: 0, time: 3.5),
    NotesLogic(lane: 2, time: 4.0),
    NotesLogic(lane: 3, time: 4.5),
    NotesLogic(lane: 0, time: 5.0)
]
    

func lanesBg(){
    let laneWidth = size.width / 5
    
    lanes = [
        laneWidth * 1,
        laneWidth * 2,
        laneWidth * 3,
        laneWidth * 4
    ]
    
    for laneX in lanes {

                let laneLine = SKShapeNode(rectOf: CGSize(width: 4, height: size.height))
                laneLine.position = CGPoint(x: laneX, y: size.height / 2)
                laneLine.strokeColor = .gray
                laneLine.zPosition = -1
                addChild(laneLine)
            }

            let hitLine = SKShapeNode(rectOf: CGSize(width: size.width, height: 6))
            hitLine.position = CGPoint(x: size.width / 2, y: notesHit)
            hitLine.fillColor = .white
            hitLine.strokeColor = .white
            addChild(hitLine)
    
    
    
    
}

func noteSpawn(lane: Int){
    let note = SKSpriteNode(color: .cyan, size: CGSize(width: 80, height: 40))

            note.position = CGPoint(
                x: lanes[lane],
                y: size.height + 50
            )

            note.name = "note"
            note.userData = ["lane": lane]

            addChild(note)
            fallingNote.append(note)

            let move = SKAction.moveTo(y: notesHit - 40, duration: 2.0)
            let remove = SKAction.removeFromParent()

            note.run(SKAction.sequence([move, remove]))
    
    
    
}

    
    
    
}
    
  
