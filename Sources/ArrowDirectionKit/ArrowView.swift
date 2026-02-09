//
//  SwiftUIView.swift
//  ArrowDirectionKit
//
//  Created by Dresden AAI on 09.02.26.
//

import SwiftUI
import CoreLocation

public struct ArrowView<Content: View>: View {

        let userLocation: CLLocationCoordinate2D
        let targetLocation: CLLocationCoordinate2D
        let userHeading: Double   // degrees
        let content: Content

        public init(
            userLocation: CLLocationCoordinate2D,
            targetLocation: CLLocationCoordinate2D,
            userHeading: Double,
            @ViewBuilder content: () -> Content
        ) {
            self.userLocation = userLocation
            self.targetLocation = targetLocation
            self.userHeading = userHeading
            self.content = content()
        }

        private var rotationAngle: Double {
            let bearing = userLocation.bearing(to: targetLocation)
            return bearing - userHeading
        }

        public var body: some View {
            content
                .rotationEffect(.degrees(rotationAngle))
                //.background(Color.clear)
        }
        
    }

#if DEBUG
#Preview {
    ArrowView(userLocation: .init(latitude: 0, longitude: 0),
              targetLocation: .init(latitude: 0, longitude:0 ),
              userHeading: 90)
    {
        Image("arrow", bundle: .module)
            .resizable()
            .frame(width: 402, height: 402)
            .shadow(radius: 4)
            
    }
}
#endif
