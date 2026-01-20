//
//  AddDestinationView.swift
//  TravelAldente
//

import SwiftUI

struct AddDestinationView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var trip: Trip
    @ObservedObject var viewModel: TripViewModel
    
    @State private var name = ""
    @State private var location = ""
    @State private var notes = ""
    @State private var visitDate = Date()
    @State private var suggestedAttractions: [String] = []
    @State private var selectedAttractions: Set<String> = []
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Destination Name")
                                .font(.system(size: 16, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                            
                            TextField("Enter destination name", text: $name)
                                .font(.system(size: 16, design: .rounded))
                                .padding()
                                .background(Color.white.opacity(0.1))
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Location")
                                .font(.system(size: 16, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                            
                            TextField("Enter location", text: $location)
                                .font(.system(size: 16, design: .rounded))
                                .padding()
                                .background(Color.white.opacity(0.1))
                                .foregroundColor(.white)
                                .cornerRadius(12)
                                .onChange(of: location) { newValue in
                                    if newValue.count > 3 {
                                        suggestedAttractions = viewModel.getSuggestedAttractions(for: newValue)
                                    }
                                }
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Visit Date")
                                .font(.system(size: 16, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                            
                            DatePicker("", selection: $visitDate, in: trip.startDate...trip.endDate, displayedComponents: .date)
                                .datePickerStyle(.compact)
                                .labelsHidden()
                                .colorScheme(.dark)
                                .padding()
                                .background(Color.white.opacity(0.1))
                                .cornerRadius(12)
                        }
                        
                        if !suggestedAttractions.isEmpty {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Suggested Attractions")
                                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                                    .foregroundColor(.white)
                                
                                ForEach(suggestedAttractions, id: \.self) { attraction in
                                    Button(action: {
                                        if selectedAttractions.contains(attraction) {
                                            selectedAttractions.remove(attraction)
                                        } else {
                                            selectedAttractions.insert(attraction)
                                        }
                                    }) {
                                        HStack {
                                            Image(systemName: selectedAttractions.contains(attraction) ? "checkmark.circle.fill" : "circle")
                                                .foregroundColor(selectedAttractions.contains(attraction) ? .appAccent : .white.opacity(0.3))
                                            
                                            Text(attraction)
                                                .font(.system(size: 14, design: .rounded))
                                                .foregroundColor(.white)
                                            
                                            Spacer()
                                        }
                                        .padding()
                                        .background(Color.white.opacity(0.1))
                                        .cornerRadius(12)
                                    }
                                }
                            }
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Notes")
                                .font(.system(size: 16, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                            
                            TextEditor(text: $notes)
                                .font(.system(size: 16, design: .rounded))
                                .frame(height: 100)
                                .padding(8)
                                .background(Color.white.opacity(0.1))
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                        
                        Button(action: saveDestination) {
                            Text("Add Destination")
                                .font(.system(size: 18, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 56)
                                .background(name.isEmpty || location.isEmpty ? Color.gray : Color.appPrimary)
                                .cornerRadius(16)
                        }
                        .disabled(name.isEmpty || location.isEmpty)
                        .padding(.top, 20)
                    }
                    .padding()
                }
            }
            .navigationTitle("Add Destination")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar(content: {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundColor(.white)
                }
            })
        }
    }
    
    private func saveDestination() {
        let destination = Destination(
            name: name,
            location: location,
            visitDate: visitDate,
            notes: notes,
            attractions: Array(selectedAttractions)
        )
        trip.destinations.append(destination)
        viewModel.updateTrip(trip)
        dismiss()
    }
}

#Preview {
    AddDestinationView(
        trip: .constant(Trip(name: "Test", startDate: Date(), endDate: Date())),
        viewModel: TripViewModel()
    )
}

