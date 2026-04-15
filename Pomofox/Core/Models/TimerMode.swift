//
//  TimerMode.swift
//  Pomofox
//
//  Created by Diego Krause on 13/04/26.
//

import Foundation

enum TimerMode: String, CaseIterable {
    case pomodoro = "pomodoro"
    case shortBreak = "short break"
    case longBreak = "long break"
    
    var duration: TimeInterval {
        switch self {
        case .pomodoro:
            return 5
        case .shortBreak:
            return 5
        case .longBreak:
            return 15 * 60
        }
    }
}
