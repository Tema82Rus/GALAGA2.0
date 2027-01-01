//
//  Projectile.swift
//  Galaga2.0
//
//  Created by Artem Yaroshenko on 02.01.2027.
//

import SpriteKit

/// Класс снаряда
final class Projectile: SKSpriteNode {
    
    // MARK: - Private Properties
    
    private let imageShoot = SKTexture(image: .lasers10)
    private let speedFlight: CGFloat = 350
    private let distanceFlight: CGFloat = 700
    private var durationFlight: Double { TimeInterval(distanceFlight / speedFlight)
    }
    
    // MARK: - Initialisers
    init() {
        super.init(
            texture: imageShoot,
            color: .cyan,
            size: CGSize(width: 6, height: 18)
        )
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Public Methods
    
    /// Speed = y / duration
    func moveUp() {
        guard let scene else { return }
        
        let distanceToTop = scene.frame.maxY
        + size.height / 2
        - position.y
        
        let duration = TimeInterval(distanceToTop / speedFlight )
        
        let moveAction = SKAction.moveBy(
            x: 0,
            y: distanceToTop,
            duration: duration
        )
        
        let removeAction = SKAction.removeFromParent()
        
        let sequence = SKAction.sequence([
            moveAction,
            removeAction
        ])
        
        run(sequence)
    }
}
