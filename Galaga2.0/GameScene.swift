//
//  GameScene.swift
//  Galaga2.0
//
//  Created by Artem Yaroshenko on 27.12.2026.
//

import SpriteKit
import GameplayKit

class GameScene: SKScene {
    
    // MARK: - Private Properties
    
    private var label : SKLabelNode?
    private var spinnyNode : SKShapeNode?
    private var player: Player?
    
    // MARK: - Override methods
    
    override func didMove(to view: SKView) {
        print("Scene size: \(size)")
        print("Scene frame: \(frame)")
        print("Scene anchor point: \(anchorPoint)")
        print("Center: \(CGPoint(x: size.width / 2, y: size.height / 2))")
        
        setupBackground()
        setupPlayer()
        
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)
        print("Touch position: \(location)")
        movePlayer(to: location)
    }
    
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)
        print("Touch moved: \(location)")
        movePlayer(to: location)
    }
    
    override func update(_ currentTime: TimeInterval) {
        // Called before each frame is rendered
    }
    
    // MARK: - Private methods
    
    private func setupBackground() {
        //space
        let background = SKSpriteNode(imageNamed: "SpaceBackground")
        background.position = CGPoint(x: 0, y: 0)
        background.size = self.size
        background.zPosition = -2
        
        //stars
        let stars = SKSpriteNode(imageNamed: "SpaceBackgroundStars")
        stars.position = CGPoint(x: 0, y: 0)
        stars.size = self.size
        stars.zPosition = -1
        
        addChild(background)
        addChild(stars)
    }
    
    private func setupPlayer() {
        let newPlayer = Player()
        
        newPlayer.size = CGSize(width: 60, height: 60)
        newPlayer.position = CGPoint(x: 0, y: -size.height * 0.35)
        
        addChild(newPlayer)
        
        player = newPlayer
    }
    
    private func movePlayer(to location: CGPoint) {
        guard let player else { return }
        
        let halfWidth = player.size.width / 2
        let halfHeight = player.size.height / 2
        
        let minX = frame.minX + halfWidth
        let maxX = frame.maxX - halfWidth
        
        let minY = frame.minY + halfHeight
        let maxY = frame.maxY - halfHeight
        
        let newX = min(max(location.x, minX), maxX)
        let newY = min(max(location.y, minY), maxY)
        
        
        print("Scene frame: \(frame)")
        print("Player size: \(player.size)")
        print("Player position: \(CGPoint(x: newX, y: newY))")
        
        player.position = CGPoint(x: newX, y: newY)
    }
}

//CGSize Размер объекта
//
//CGPoint Положение объекта
//
//CGFloat Числовое значение
