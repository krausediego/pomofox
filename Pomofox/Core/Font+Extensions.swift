//
//  Font+Extensions.swift
//  Pomofox
//
//  Created by Diego Krause on 15/04/26.
//

import SwiftUI

extension Font {
    static func pixel(_ size: CGFloat) -> Font {
        .custom("VT323", size: size)
    }
}
