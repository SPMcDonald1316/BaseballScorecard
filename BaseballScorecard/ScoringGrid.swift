//
//  ScoringGrid.swift
//  BaseballScorecard
//
//  Created by Sean McDonald on 10/13/26.
//

import SwiftUI
import PencilKit

struct ScoringGrid: View {
    @Binding var drawing: PKDrawing
    let rowCount: Int
    let inningCount: Int
    let rowHeight: CGFloat
    let headerHeight: CGFloat
    
    var body: some View {
        Grid(horizontalSpacing: 0, verticalSpacing: 0) {
            GridRow {
                ForEach(1...inningCount, id: \.self) { inning in
                    Text("\(inning)")
                        .frame(width: rowHeight, height: headerHeight)
                        .overlay(Rectangle().stroke(.primary, lineWidth: 0.5))
                        .background(Color.primary)
                        .foregroundStyle(Color(uiColor: .systemBackground))
                }
            }
            
            ForEach(1...rowCount, id: \.self) { row in
                GridRow {
                    ForEach(1...inningCount, id: \.self) { _ in
                        ScoreBoxView(side: rowHeight)
                    }
                }
            }
            
            GridRow {
                ForEach(1...inningCount, id: \.self) { _ in
                    InnTotalsView(side: rowHeight)
                }
            }
        }
        .overlay {
            CanvasView(drawing: $drawing)
        }
    }
}

#Preview {
//    ScoringGrid(rowCount: 9, inningCount: 9, rowHeight: 90, headerHeight: 30)
}
