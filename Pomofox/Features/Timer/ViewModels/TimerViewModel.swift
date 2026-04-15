//
//  TimerViewModel.swift
//  Pomofox
//
//  Created by Diego Krause on 13/04/26.
//

import SwiftUI
import Combine

@MainActor
class TimerViewModel: ObservableObject {
    @Published var mode: TimerMode = .pomodoro
    @Published var timeRemaining: TimeInterval = TimerMode.pomodoro.duration
    @Published var isRunning: Bool = false
    @Published var completedInCycle: Int = 0
    @Published var cycle: Int = 1
    @Published var menuBarTitle: String = ""
    
    private var timer: Timer?
    
    var progress: Double {
        1.0 - (timeRemaining / mode.duration)
    }
    
    var timeString: String {
        let minutes = Int(timeRemaining) / 60
        let seconds = Int(timeRemaining) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    func start() {
        isRunning = true
            menuBarTitle = timeString
            timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
                Task { @MainActor in
                    self?.tick()
                }
            }
    }
    
    private func tick() {
        guard timeRemaining > 0 else {
            complete()
            return
        }
        timeRemaining -= 1
        menuBarTitle = isRunning ? timeString : ""
    }
    
    private func complete() {
        pause()
        NotificationService.shared.send(for: mode)
        
        if mode == .pomodoro {
            completedInCycle += 1
            if completedInCycle >= 4 {
                completedInCycle = 0
                cycle += 1
                selectMode(.longBreak)
            } else {
                selectMode(.shortBreak)
            }
        } else {
            selectMode(.pomodoro)
        }
    }
    
    func pause() {
        isRunning = false
        timer?.invalidate()
        timer = nil
    }
    
    func reset() {
        pause()
        timeRemaining = mode.duration
    }
    
    func skip() {
        pause()
        nextMode()
    }
    
    func selectMode(_ newMode: TimerMode) {
        pause()
        mode = newMode
        timeRemaining = newMode.duration
    }
    
    private func nextMode() {
        switch mode {
        case .pomodoro: selectMode(.shortBreak)
        case .shortBreak: selectMode(.pomodoro)
        case .longBreak: selectMode(.pomodoro)
        }
    }
    
    func requestNotificationPermission() {
        NotificationService.shared.requestPermission()
    }
}
