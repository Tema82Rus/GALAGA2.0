//
//  Player.swift
//  Galaga2.0
//
//  Created by Artem Yaroshenko on 28.12.2026.
//

import SpriteKit

final class Player: SKSpriteNode {
    
    // MARK: - Private Properties
    
    private let playerImage = SKTexture(image: .ship1)
    private let playerColor = UIColor.cyan
    private let playerSize = CGSize(width: 80, height: 80)
    private let shootionInterval: TimeInterval = 0.5
    
    // MARK: -  Initialisers
    
    init() {
        super.init(
            texture: playerImage,
            color: playerColor,
            size: playerSize
        )
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Public Methods
    
    func startShooting() {
        let shootAction = SKAction.run { [weak self] in
            self?.shoot()
        }
        
        let waitAction = SKAction.wait(forDuration: shootionInterval)
        
        let shootingSequence = SKAction.sequence([
            shootAction,
            waitAction
        ])
        
        run(.repeatForever(shootingSequence))
    }
    
    // MARK: - Private Methods
    
    private func shoot() {
        guard let scene else { return }
        
        let projectile = Projectile()
        
        projectile.position = CGPoint(
            x: position.x,
            y: position.y + size.height / 2 + projectile.size.height / 2)
        
        scene.addChild(projectile)
        projectile.moveUp()
    }
}
