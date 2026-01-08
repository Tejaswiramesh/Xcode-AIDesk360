import SwiftUI

struct AdminAnalyticsView: View {

    var body: some View {
        VStack(spacing: 0) {

            ScrollView {
                VStack(spacing: 24) {

                    // MARK: - Tickets by Category
                    VStack(alignment: .leading, spacing: 16) {

                        Text("Tickets by Category")
                            .font(.system(size: 16, weight: .semibold))

                        HStack(alignment: .bottom, spacing: 16) {

                            barItem(value: 0.6, label: "Hard", color: Color.blue.opacity(0.25), percent: "60%")
                            barItem(value: 0.8, label: "Soft", color: Color.blue.opacity(0.55), percent: "80%")
                            barItem(value: 0.4, label: "Net",  color: Color.blue.opacity(0.8),  percent: "40%")
                            barItem(value: 0.9, label: "Acc",  color: Color.blue,              percent: "90%")
                        }
                        .frame(height: 180)
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                    )
                    .padding(.horizontal, 20)

                    // MARK: - Resolution Time Trend
                    VStack(alignment: .leading, spacing: 16) {

                        Text("Resolution Time Trend")
                            .font(.system(size: 16, weight: .semibold))

                        RoundedRectangle(cornerRadius: 12)
                            .stroke(style: StrokeStyle(lineWidth: 1, dash: [6]))
                            .foregroundColor(Color.gray.opacity(0.4))
                            .frame(height: 140)
                            .overlay(
                                Text("Line Chart Visualization")
                                    .font(.system(size: 13))
                                    .foregroundColor(.gray)
                            )
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                    )
                    .padding(.horizontal, 20)

                    Spacer(minLength: 40)
                }
                .padding(.top, 24)
            }
        }
        .background(Color.white)
    }

    // MARK: - Bar Item
    private func barItem(
        value: CGFloat,
        label: String,
        color: Color,
        percent: String
    ) -> some View {

        VStack(spacing: 8) {

            Text(percent)
                .font(.system(size: 12, weight: .medium))

            RoundedRectangle(cornerRadius: 8)
                .fill(color)
                .frame(height: value * 120)

            Text(label)
                .font(.system(size: 12))
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity, alignment: .bottom)
    }
}
