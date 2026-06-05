import Foundation
import CoreTelephony

// Отслеживает состояние авиа-режима через CoreTelephony.
// API Apple не отдаёт авиа-режим напрямую — определяем по косвенному признаку:
// есть симка/оператор, но cellular radio выключен.
//
// Ограничения:
// - Симулятор: нет реального cellular, всегда airplaneOn=false
// - iPad WiFi / iPod: то же самое
// - CoreTelephony не пушит события, поэтому поллим раз в секунду
final class AirplaneModeMonitor {
    typealias StateHandler = (_ airplaneOn: Bool) -> Void

    private let telephonyInfo = CTTelephonyNetworkInfo()
    private let pollInterval: TimeInterval
    private let stateHandler: StateHandler

    private var timer: Timer?
    private var lastState: Bool?

    init(pollInterval: TimeInterval = 1.0, stateHandler: @escaping StateHandler) {
        self.pollInterval = pollInterval
        self.stateHandler = stateHandler
    }

    func start() {
        emitIfChanged()
        let timer = Timer.scheduledTimer(withTimeInterval: pollInterval, repeats: true) { [weak self] _ in
            self?.emitIfChanged()
        }
        RunLoop.current.add(timer, forMode: .common)
        self.timer = timer
    }

    func stop() {
        timer?.invalidate()
        timer = nil
    }

    deinit {
        stop()
    }

    private func emitIfChanged() {
        let current = isAirplaneModeOn()
        guard current != lastState else { return }
        lastState = current
        stateHandler(current)
    }

    private func isAirplaneModeOn() -> Bool {
        guard let carriers = telephonyInfo.serviceSubscriberCellularProviders, !carriers.isEmpty else {
            return false
        }
        guard let radioTech = telephonyInfo.serviceCurrentRadioAccessTechnology else {
            return true
        }
        return radioTech.isEmpty
    }
}
