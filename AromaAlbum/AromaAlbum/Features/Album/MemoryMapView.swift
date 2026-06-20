import SwiftUI
import MapKit

struct MemoryMapView: View {
    @EnvironmentObject var appState: AppState
    @State private var position: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 23.12, longitude: 113.32),
            span: MKCoordinateSpan(latitudeDelta: 3, longitudeDelta: 3)
        )
    )
    @State private var selectedMemory: Memory? = nil

    private var memoriesWithLocation: [Memory] {
        appState.memories.filter { $0.coordinate != nil }
    }

    var body: some View {
        ZStack {
            Map(position: $position) {
                ForEach(memoriesWithLocation) { memory in
                    if let coord = memory.coordinate {
                        Annotation("", coordinate: coord) {
                            Button(action: { selectedMemory = memory }) {
                                ZStack {
                                    Circle()
                                        .fill(memory.recipe.family.rawValue.scentColor)
                                        .frame(width: 36, height: 36)
                                        .overlay(Circle().strokeBorder(.white.opacity(0.3), lineWidth: 1))
                                    Text(memory.emotion.emoji).font(.captionM)
                                }
                            }
                        }
                    }
                }
            }
            .ignoresSafeArea()

            if let memory = selectedMemory {
                VStack {
                    Spacer()
                    GlassCard {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(memory.title).font(.labelL).foregroundStyle(Color.textPrimary)
                                Text(memory.locationName).font(.captionM).foregroundStyle(Color.textSecondary)
                            }
                            Spacer()
                            Button(action: { selectedMemory = nil }) {
                                Image(systemName: "xmark").foregroundStyle(Color.textMuted)
                            }
                        }
                    }
                    .padding()
                    .padding(.bottom, 20)
                }
            }
        }
        .navigationTitle("气味地图")
        .navigationBarTitleDisplayMode(.inline)
    }
}
