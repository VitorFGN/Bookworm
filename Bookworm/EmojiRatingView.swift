//
//  EmojiRatingView.swift
//  Bookworm
//
//  Created by Vitor Grangeia on 25/08/25.
//

import SwiftUI

struct EmojiRatingView: View {
    
    let rating: Int

    var body: some View {
        switch rating {
        case 1:
            Text("🙂‍↔️")
        case 2:
            Text("🦜")
        case 3:
            Text("🏴‍☠️")
        case 4:
            Text("😌")
        default:
            Text("🙂‍↕️")
        }
    }
}

#Preview {
    EmojiRatingView(rating: 5)
}
