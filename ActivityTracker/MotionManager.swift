//
//  MotionManager.swift
//  ActivityTracker
//
//  Created by Kevin.Buhain.1m on 2026-03-24.
//

import CoreMotion
import Combine

class MotionManager: ObservableObject {
    
    private var motion = CMMotionManager()
    
    @Published var accelerationX: Double = 0
    
    init() {
        motion.startAccelerometerUpdates(to: .main) { data, _ in
            self.accelerationX = data?.acceleration.x ?? 0
        }
    }
}
