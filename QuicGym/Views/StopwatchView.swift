//
//  StopwatchView.swift
//  QuicGym
//
//  Created by Marco Vasquez on 1/11/26.
//

import SwiftData
import SwiftUI

struct StopwatchView: View {
    @State private var time: TimeInterval = 0.0
    @State private var isRunning = false
    @State private var timer: Timer?
    @State private var isEditingTime = false
    @State private var selectedHours: Int = 0
    @State private var selectedMinutes: Int = 0

    @Bindable var workout: Workout

    let formatter: DateComponentsFormatter = {
        let formatter = DateComponentsFormatter()
        formatter.zeroFormattingBehavior = .pad
        formatter.unitsStyle = .positional
        formatter.allowedUnits = [.hour, .minute, .second]
        return formatter
    }()

    var body: some View {
        VStack {
            Text(formatter.string(from: time) ?? "00:00:00")
                .font(.title2)
                .monospacedDigit()
                .onTapGesture {
                    // Initialize pickers from current time
                    let total = Int(time)
                    selectedHours = (total / 3600) % 24
                    selectedMinutes = (total % 3600) / 60
                    isEditingTime = true
                }
                .accessibilityAddTraits(.isButton)
                .accessibilityHint("Double tap to edit duration")

            GlassEffectContainer {
                HStack {
                    Button {
                        isRunning ? stopTimer() : startTimer()
                    } label: {
                        Image(
                            systemName: isRunning ? "pause.fill" : "play.fill"
                        )
                        .resizable()
                        .scaledToFit()
                        .frame(width: 25, height: 25)
                    }
                    .padding()
                    .foregroundStyle(isRunning ? .red : .green)
                    .buttonStyle(.plain)

                    Button {
                        resetTimer()
                    } label: {
                        Image(systemName: "arrow.trianglehead.counterclockwise")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 25, height: 25)
                    }
                    .padding()
                    .buttonStyle(.plain)
                }
            }
            .sheet(isPresented: $isEditingTime) {
                WheelTimeSheet(
                    hours: $selectedHours,
                    minutes: $selectedMinutes,
                    onSave: {
                        let totalSeconds =
                            selectedHours * 3600 + selectedMinutes * 60
                        time = TimeInterval(totalSeconds)
                        workout.duration = time
                        isEditingTime = false
                    },
                    onCancel: {
                        isEditingTime = false
                    }
                )
                .presentationDetents([.height(300), .medium])
            }
        }
        .onAppear {
            time = workout.duration
            let total = Int(time)
            selectedHours = (total / 3600) % 24
            selectedMinutes = (total % 3600) / 60
        }
        .onDisappear {
            updateWorkout()
        }
    }

    private func startTimer() {
        isRunning = true
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) {
            _ in
            time += 1.0
        }
        RunLoop.current.add(timer!, forMode: .common)
    }

    private func stopTimer() {
        isRunning = false
        timer?.invalidate()
        updateWorkout()
    }

    private func resetTimer() {
        stopTimer()
        time = 0.0
        workout.duration = 0.0
    }

    private func updateWorkout() {
        if time > 0 && time != workout.duration {
            workout.duration = time
        }
    }
}

struct WheelTimeSheet: View {
    @Binding var hours: Int
    @Binding var minutes: Int
    var onSave: () -> Void
    var onCancel: () -> Void

    var body: some View {
        NavigationStack {
            HStack(spacing: 0) {
                Picker("Hours", selection: $hours) {
                    ForEach(0..<24, id: \.self) { h in
                        Text(String(format: "%02d", h))
                            .monospacedDigit()
                            .tag(h)
                    }
                }
                .pickerStyle(.wheel)

                Text(":")
                    .font(.title)
                    .monospacedDigit()
                    .frame(width: 24)

                Picker("Minutes", selection: $minutes) {
                    ForEach(0..<60, id: \.self) { m in
                        Text(String(format: "%02d", m))
                            .monospacedDigit()
                            .tag(m)
                    }
                }
                .pickerStyle(.wheel)
            }
            .padding(.horizontal)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { onCancel() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { onSave() }
                }
            }
        }
    }
}

#Preview {
    StopwatchView(workout: Workout(title: "Test"))
}
