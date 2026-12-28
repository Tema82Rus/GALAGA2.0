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
    
    
    // MARK: -  Initialisers
    init() {
        super.init(
            texture: playerImage,
            color: playerColor,
            size: playerSize
        )
        debugPlayer()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Private Methods
    
    private func debugPlayer() {
        print("Player size: \(playerSize)")
    }
}
