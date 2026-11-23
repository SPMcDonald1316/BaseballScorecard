//
//  IPBoxView.swift
//  BaseballScorecard
//
//  Created by Sean McDonald on 10/20/26.
//

import SwiftUI

struct IPBoxView: View {
    let cellHeight: CGFloat
    let cellWidth: CGFloat
    @Binding var ip: String
    
    var body: some View {
        TextField("", text: $ip)
            .keyboardType(.numbersAndPunctuation)
            .multilineTextAlignment(.center)
            .frame(width: cellWidth, height: cellHeight)
            .overlay(Rectangle().stroke(.primary, lineWidth: 0.5))
    }
}

#Preview {
    @Previewable @State var pitcher = PitcherLine()
    IPBoxView(cellHeight: 30, cellWidth: 30, ip: $pitcher.inningsPitched)
}
