//
//  ContentView.swift
//  BucketList
//
//  Created by Дарья on 28.08.2025.
//
import MapKit
import SwiftUI

struct ContentView: View {
    enum MapType {
        case standard, hybrid
    }
    
    let startPosition = MapCameraPosition.region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 59.9343, longitude: 30.3351),
            span: MKCoordinateSpan(latitudeDelta: 0.6, longitudeDelta: 1)
        )
    )
    
    @State private var viewModel = ViewModel()
    
    var body: some View {
        if viewModel.isUnlocked {
            
            MapReader { proxy in
                Map(initialPosition: startPosition) {
                    ForEach(viewModel.locations) { location in
                        Annotation(location.name, coordinate: location.coordinate) {
                            Image(systemName: "star.circle")
                                .resizable()
                                .foregroundStyle(.red)
                                .frame(width: 44, height: 44)
                                .background(.white)
                                .clipShape(.circle)
                                .contextMenu {
                                    Button("Edit") {
                                        viewModel.selectedPlace = location
                                    }
                                }
                        }
                    }
                }
                .mapStyle(viewModel.mapStyle(for: viewModel.selectedMapType))
                .onTapGesture { position in
                    if let coordinate = proxy.convert(position, from: .local) {
                        viewModel.addLocation(at: coordinate)
                    }
                }
                .sheet(item: $viewModel.selectedPlace) { place in
                    EditView(location: place) {
                        viewModel.updateLocation(location: $0)
                    }
                }
                .overlay(alignment: .topTrailing) {
                    Picker("Map Style", selection: $viewModel.selectedMapType) {
                        Text("Standard").tag(MapType.standard)
                        Text("Hybrid").tag(MapType.hybrid)
                    }
                    .pickerStyle(.segmented)
                    .background(.ultraThinMaterial)
                    .padding()
                }
            }
            
        } else {
            
            Button("Unlock Places", action: viewModel.authenticate)
                .padding()
                .background(.blue)
                .foregroundColor(.white)
                .clipShape(.capsule)
                .alert(viewModel.alertTitle, isPresented: $viewModel.showingAlert) {
                    Button("OK", role: .cancel) { }
                } message: {
                    Text(viewModel.alertMessage)
                }
        }
    }
}



#Preview {
    ContentView()
}
