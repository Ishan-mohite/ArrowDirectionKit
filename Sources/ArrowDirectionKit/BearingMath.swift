//
//  ArrowDirectionKit
//
//  Created by Dresden AAI on 09.02.26.
//

import CoreLocation

public extension CLLocationCoordinate2D {
    func bearing(to target: CLLocationCoordinate2D) -> Double {
        let lat1 = latitude * .pi / 180
        let lon1 = longitude * .pi / 180
        let lat2 = target.latitude * .pi / 180
        let lon2 = target.longitude * .pi / 180

        let dLon = lon2 - lon1
        let y = sin(dLon) * cos(lat2)
        let x = cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(dLon)

        return atan2(y, x) * 180 / .pi
    }
}
