// Dependency inversion principle (DIP)

// Depend upon abstractions, [not] concretes.
// Abstractions should not depend on details. Details should depend on abstractions.
// High-level modules should not depend on low-level modules. Both should depend on the abstraction.

import Foundation


/*
class LightBulb {
    func turnOn() {
        print("LightBulb is turned on")
    }

    func turnOff() {
        print("LightBulb is turned off")
    }
}

class Switch {
    private let lightBulb: LightBulb

    init(lightBulb: LightBulb) {
        self.lightBulb = lightBulb
    }

    func operate() {
        lightBulb.turnOn()
    }
}

let lightBulb: LightBulb = LightBulb()
let mySwitch: Switch = Switch(lightBulb: lightBulb)
mySwitch.operate() // Output: LightBulb is turned on

// Breakingdown ISP
*/

protocol Switchable {
    func turnOn()
    func turnOff()
}

class LightBulb: Switchable {
    func turnOn() {
        print("LightBulb is turned on")
    }

    func turnOff() {
        print("LightBulb is turned off")
    }
}

class Switch {
    private let device: Switchable

    init(device: Switchable) {
        self.device = device
    }

    func operate() {
        device.turnOn()
    }
}

let lightBulb: LightBulb =  LightBulb()
let mySwitch: Switch = Switch(device: lightBulb)
mySwitch.operate()



// Developers depend on an abstract version control system (e.g., Git) 
// to manage and track changes to the codebase. 
// They don’t depend on specific details of how Git works internally. 

// MARK: - Version Control Protocol (Abstraction)
protocol VersionControl {
    func commit(message: String)
    func push()
    func pull()
}

// MARK: - Git Implementation (Concrete Detail)
class GitVersionControl: VersionControl {
    func commit(message: String) {
        print("Committing changes to Git with message: \(message)")
    }

    func push() {
        print("Pushing changes to remote Git repository.")
    }

    func pull() {
        print("Pulling changes from remote Git repository.")
    }
}

// MARK: - High-Level Module (Team)
class DevelopmentTeam {
    private let versionControl: VersionControl

    init(versionControl: VersionControl) {
        self.versionControl = versionControl
    }

    func makeCommit(message: String) {
        versionControl.commit(message: message)
    }

    func performPush() {
        versionControl.push()
    }

    func performPull() {
        versionControl.pull()
    }
}

let git: GitVersionControl = GitVersionControl()
let team: DevelopmentTeam = DevelopmentTeam(versionControl: git)

team.performPull()
team.makeCommit(message: "Initial commit")
team.performPush()
