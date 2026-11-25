//
//  PKDrawingStorage.swift
//  BaseballScorecard
//
//  Created by Sean McDonald on 11/25/26.
//

import PencilKit

extension PKDrawing {
    // Normalize drawing data to display correctly regardless of screen size
    func designData(scale: CGFloat) -> Data {
        let transform = CGAffineTransform(scaleX: 1 / scale, y: 1 / scale)
        return self.transformed(using: transform).dataRepresentation()
    }
    
    static func fromDesignData(_ data: Data, scale: CGFloat) -> PKDrawing {
        guard let stored = try? PKDrawing(data: data) else {
            return PKDrawing()
        }
        let transform = CGAffineTransform(scaleX: scale, y: scale)
        return stored.transformed(using: transform)
    }
}
