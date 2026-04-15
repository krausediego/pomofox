//
//  ContentView.swift
//  Pomofox
//
//  Created by Diego Krause on 13/04/26.
//

import SwiftUI

struct TimerView: View {
    @ObservedObject var viewModel: TimerViewModel
    
    var body: some View {
        ZStack {
            VStack(spacing: 24) {
                ControlButtons(viewModel: viewModel)
                TimerRing(viewModel: viewModel)
                CycleIndicator(viewModel: viewModel)
                ModeSelector(viewModel: viewModel)
            }
            .padding(.vertical, 12)
        }
        .frame(width: 360, height: 400)
        .background(.ultraThinMaterial)
        .onAppear {
            NSFontManager.shared.availableFontFamilies.forEach { print($0) }
            viewModel.requestNotificationPermission()
        }
    }
}

struct ModeSelector: View {
    @ObservedObject var viewModel: TimerViewModel
    
    var body: some View {
        HStack(spacing: 6) {
            ForEach(TimerMode.allCases, id: \.self) { mode in
                Button(mode.rawValue) {
                    viewModel.selectMode(mode)
                }
                
                .buttonStyle(ModeSelectorButtonStyle(isSelected: viewModel.mode == mode))
                .font(.pixel(16))
            }
        }
        .frame(maxWidth: .infinity)
    }
}

struct TimerRing: View {
    @ObservedObject var viewModel: TimerViewModel
    
    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.white.opacity(0.15), lineWidth: 10)
            
            Circle()
                .trim(from: 0, to: viewModel.progress)
                .stroke(Color.white, style: StrokeStyle(lineWidth: 10, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .animation(.linear(duration: 1), value: viewModel.progress)
            
            Text(viewModel.timeString)
                .font(.pixel(52))
                .foregroundStyle(.white)
                .contentTransition(.numericText())
                .animation(.spring(duration: 0.3), value: viewModel.timeString)
        }
        .frame(width: 180, height: 180)
    }
    
    var modeColor: Color {
        switch viewModel.mode {
        case .pomodoro: return .red
        case .shortBreak: return .green
        case .longBreak: return .blue
        }
    }
}

struct CycleIndicator: View {
    @ObservedObject var viewModel: TimerViewModel
    
    var body: some View {
        HStack(spacing: 4) {
            Text("cycle: \(viewModel.cycle)")
                .font(.pixel(18))
                .textCase(.uppercase)
                .baselineOffset(-2)
                .foregroundStyle(Color(hex: "#303030"))
            
            ForEach(0..<4, id: \.self) { index in
                Image(systemName: "apple.logo")
                    .foregroundStyle(Color(hex: index < viewModel.completedInCycle ? "#D47941" : "#484848"))
            }
        }
        .padding(.horizontal, 14)
        .frame(height: 36)
        .background(Color(hex: "#CBCBCB"))
        .cornerRadius(8)
    }
}

struct ControlButtons: View {
    @ObservedObject var viewModel: TimerViewModel
    
    var body: some View {
        HStack(spacing: 12) {
            Button {
                viewModel.isRunning ? viewModel.pause() : viewModel.start()
            } label: {
                Image(systemName: viewModel.isRunning ? "pause.fill" : "play.fill")
                    .font(.title2)
                    .foregroundStyle(Color(hex: "#9D511F"))
            }
            .buttonStyle(PrimaryButtonStyle())
            .keyboardShortcut(.space, modifiers: [])
            
            Button {
                viewModel.reset()
            } label: {
                Image(systemName: "arrow.2.circlepath")
            }
            .buttonStyle(IconButtonStyle())
            
            Button {
                viewModel.skip()
            } label: {
                Image(systemName: "forward.fill")
            }
            .buttonStyle(PrimaryButtonStyle())
        }
    }
}

struct PrimaryButtonStyle: ButtonStyle {
    var width: CGFloat = 36
    var height: CGFloat = 36
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(width: width, height: height)
            .background(Color(hex: "#D47941"))
            .foregroundStyle(.white)
            .cornerRadius(8)
            .offset(y: configuration.isPressed ? 2 : 0)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color(hex: "#8B4A1F"))
                    .offset(y: 3)
            )
            .animation(.easeOut(duration: 0.1), value: configuration.isPressed)
    }
}

struct IconButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(width: 36, height: 36)
            .background(Color(hex: "#4F4F4F"))
            .foregroundStyle(.white)
            .cornerRadius(8)
            .offset(y: configuration.isPressed ? 2 : 0)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color(hex: "#3B3C39"))
                    .offset(y: 3)
            )
            .animation(.easeOut(duration: 0.1), value: configuration.isPressed)
    }
}

struct ModeSelectorButtonStyle: ButtonStyle {
    let isSelected: Bool
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(height: 36)
            .font(.pixel(18))
            .textCase(.uppercase)
            .padding(.horizontal, 14)
            .background(isSelected ? Color(hex: "#D47941") : Color(hex: "#CBCBCB"))
            .foregroundStyle(isSelected ? Color(hex: "#7D3610") : Color(hex: "#484848"))
            .cornerRadius(8)
            .offset(y: configuration.isPressed ? 2 : 0)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(isSelected ? Color(hex: "#8B4A1F") : Color(hex: "#959698"))
                    .offset(y: 3)
            )
            .animation(.easeOut(duration: 0.1), value: configuration.isPressed)
    }
}
