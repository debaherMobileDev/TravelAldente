//
//  AddActivityView.swift
//  TravelAldente
//

import SwiftUI

struct AddActivityView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var trip: Trip
    @ObservedObject var viewModel: TripViewModel
    
    @State private var title = ""
    @State private var description = ""
    @State private var location = ""
    @State private var date = Date()
    @State private var rating = 0
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Activity Title")
                                .font(.system(size: 16, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                            
                            TextField("Enter activity title", text: $title)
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
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Date")
                                .font(.system(size: 16, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                            
                            DatePicker("", selection: $date, in: trip.startDate...trip.endDate, displayedComponents: [.date, .hourAndMinute])
                                .datePickerStyle(.compact)
                                .labelsHidden()
                                .colorScheme(.dark)
                                .padding()
                                .background(Color.white.opacity(0.1))
                                .cornerRadius(12)
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Description")
                                .font(.system(size: 16, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                            
                            TextEditor(text: $description)
                                .font(.system(size: 16, design: .rounded))
                                .frame(height: 120)
                                .padding(8)
                                .background(Color.white.opacity(0.1))
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Rating")
                                .font(.system(size: 16, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                            
                            HStack(spacing: 16) {
                                ForEach(1...5, id: \.self) { star in
                                    Button(action: {
                                        rating = star
                                    }) {
                                        Image(systemName: star <= rating ? "star.fill" : "star")
                                            .font(.system(size: 28))
                                            .foregroundColor(star <= rating ? .appAccent : .white.opacity(0.3))
                                    }
                                }
                            }
                            .padding()
                            .background(Color.white.opacity(0.1))
                            .cornerRadius(12)
                        }
                        
                        Button(action: saveActivity) {
                            Text("Add Activity")
                                .font(.system(size: 18, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 56)
                                .background(title.isEmpty ? Color.gray : Color.appPrimary)
                                .cornerRadius(16)
                        }
                        .disabled(title.isEmpty)
                        .padding(.top, 20)
                    }
                    .padding()
                }
            }
            .navigationTitle("Add Activity")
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
    
    private func saveActivity() {
        let activity = Activity(
            title: title,
            description: description,
            date: date,
            location: location,
            rating: rating
        )
        trip.activities.append(activity)
        viewModel.updateTrip(trip)
        dismiss()
    }
}

#Preview {
    AddActivityView(
        trip: .constant(Trip(name: "Test", startDate: Date(), endDate: Date())),
        viewModel: TripViewModel()
    )
}

