//
//  TotalsBoxView.swift
//  BaseballScorecard
//
//  Created by Sean McDonald on 10/13/26.
//

import SwiftUI

struct TotalsBoxView: View {
    let cellHeight: CGFloat
    let cellWidth: CGFloat
    @Binding var stat: Int?
    
    var body: some View {
        TextField("", value: $stat, format: .number)
            .keyboardType(.numbersAndPunctuation)
            .multilineTextAlignment(.center)
            .frame(width: cellWidth, height: cellHeight)
            .overlay(Rectangle().stroke(.primary, lineWidth: 0.5))
    }
}

