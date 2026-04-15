//
//  NotificationService.swift
//  Pomofox
//
//  Created by Diego Krause on 13/04/26.
//

import UserNotifications

final class NotificationService {
    static let shared = NotificationService()
    
    private init() {}
    
    func requestPermission() {
        UNUserNotificationCenter.current()
            .requestAuthorization(options: [.alert, .sound]) { granted, error in
                if let error {print("Erro: \(error)")}
            }
    }
    
    func send(for mode: TimerMode) {
        let content = UNMutableNotificationContent()
        content.sound = .default
        
        switch mode {
        case .pomodoro:
            content.title = "🍅 Pomodoro completo!"
            content.body = "Hora de descansar."
        case .shortBreak:
            content.title = "☕ Pausa encerrada"
            content.body = "Bora focar!"
        case .longBreak:
            content.title = "🎉 Pausa longa encerrada"
            content.body = "Novo ciclo começando."
        }
        
        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: nil
        )
        
        UNUserNotificationCenter.current().add(request) { error in
            if let error { print("Erro ao enviar: \(error)")}
        }
    }
    
    
}
