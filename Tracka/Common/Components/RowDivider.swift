//
//  RowDivider.swift
//  Tracka
//
//  Created by yeni on 10/4/24.
//

import SwiftUI

struct RowDivider: View {
    var body: some View {
        DividerLine(startX: 65)
            .stroke(Color.rowDividerGray, lineWidth: 0.5)
    }
}
