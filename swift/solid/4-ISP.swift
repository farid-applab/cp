// Interface Segregation Principle (ISP)

// Clients should not be forced to depend on methods that they do not use.

import Foundation

/*
protocol LocationService {
    func getCurrentLocation()
    func startGeofencing()
    func startBackgroundTracking()
}

class SimpleMapApp: LocationService {
    func getCurrentLocation() {
        print("Getting current location")
    }
    
    func startGeofencing() {
        fatalError("Not supported")
    }
    
    func startBackgroundTracking() {
        fatalError("Not supported")
    }
}

// Breakdown ISP
*/

protocol LocationQueryable {
    func getCurrentLocation()
}

protocol GeofencingCapable {
    func startGeofencing()
}

protocol BackgroundLocationTrackable {
    func startBackgroundTracking()
}

class SimpleMapApp: LocationQueryable {
    func getCurrentLocation() {
        print("Getting current location")
    }
}

class DeliveryApp: LocationQueryable, GeofencingCapable, BackgroundLocationTrackable {
    func getCurrentLocation() {
        print("Getting current location")
    }

    func startGeofencing() {
        print("Geofencing started")
    }

    func startBackgroundTracking() {
        print("Background tracking started")
    }
}

let simpleMapApp: SimpleMapApp = SimpleMapApp()
simpleMapApp.getCurrentLocation()


let deliveryApp: DeliveryApp = DeliveryApp()
deliveryApp.getCurrentLocation()
deliveryApp.startGeofencing()
deliveryApp.getCurrentLocation()
