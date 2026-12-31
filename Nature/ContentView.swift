import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 0) {
            // 標題固定在捲動區域外
            HStack(spacing: 32) {
                Image(systemName: "arrow.left")
                Text("觀察記錄").font(.title2)
                Spacer()
                Image(systemName: "ellipsis").rotationEffect(.degrees(90))
            }
            .font(.title3)
            .padding(.horizontal, 20)
            .frame(height: 56)
            .background(Color(.systemBackground))
            .zIndex(1)

            ScrollView {
                VStack(spacing: 0) {
                    HStack(spacing: 10) {
                        Image("Avatar").resizable().frame(width: 32, height: 32)
                            .clipShape(Circle())
                        Text("ignatttia48")
                        Spacer(minLength: 4)
                        Text("2026/03/11 • 07:59").foregroundStyle(Color(.secondaryLabel))
                    }
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                    .padding(.horizontal)
                    .frame(height: 53)

                    Image("Moth").resizable().scaledToFit()
                    SpeciesRow(name: "橙帶藍尺蛾", scientificName: "Milionia zonea pryeri")
                    Divider()
                    HStack(spacing: 0) {
                        TabIcon(symbol: "info.circle.fill", selected: true)
                        TabIcon(symbol: "bubble.left.and.bubble.right.fill", selected: false)
                        TabIcon(symbol: "star.fill", selected: false)
                    }
                    .background(Color(.systemBackground))

                    Image("Location").resizable().scaledToFit()
                        .padding(.horizontal).padding(.vertical, 24)
                    Divider()
                    DetailsView()
                }
            }
            .background(Color(.systemGroupedBackground))
        }
    }
}

struct SpeciesRow: View {
    let name: String
    let scientificName: String

    var body: some View {
        HStack(spacing: 15) {
            Image("Species").resizable().frame(width: 41, height: 41)
            VStack(alignment: .leading, spacing: 10) {
                Text(name).font(.title3)
                Text(scientificName).italic().foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: "arrow.right").font(.title2).foregroundStyle(.secondary)
        }
        .padding(.horizontal)
        .frame(minHeight: 88)
        .background(Color(.systemBackground))
    }
}

// 用屬性決定每個圖示和底線的顏色
struct TabIcon: View {
    let symbol: String
    let selected: Bool
    let green = Color(red: 0.4, green: 0.59, blue: 0)

    var body: some View {
        Image(systemName: symbol)
            .font(.title2)
            .foregroundStyle(selected ? green : Color.gray)
            .frame(maxWidth: .infinity, minHeight: 58)
            .overlay(alignment: .bottom) {
                Rectangle().fill(selected ? green : Color.clear).frame(height: 3)
            }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}

struct DetailsView: View {
    let green = Color(red: 0.55, green: 0.72, blue: 0.17)

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("資料品質").font(.title3)
            VStack(spacing: 14) {
                Text("需要 ID")
                ZStack {
                    Rectangle().frame(height: 6)
                    HStack {
                        checkmark
                        Spacer()
                        checkmark
                        Spacer()
                        checkmark
                    }
                }
                HStack {
                    Text("一般等級")
                    Spacer()
                    Text("研究等級")
                }
            }
            .foregroundStyle(green)
            .padding(.bottom, 46)

            Divider().padding(.horizontal, -16)
            Text("詮釋資料").font(.title3).padding(.top, 16).padding(.bottom, 32)
            InfoRow(title: "ID", value: "154837270")
            InfoRow(title: "UUID", value: "32df4b67-89c9-4710-27ae-98ab55f0a187")
            InfoRow(title: "URL", value: "[https://taiwan.inaturalist.org/observations/154837270](https://taiwan.inaturalist.org/observations/150775270)")
        }
        .foregroundStyle(.secondary)
        .padding(.horizontal)
        .padding(.top, 32)
    }

    var checkmark: some View {
        Image(systemName: "checkmark.circle")
            .font(.system(size: 25))
            .background(Color(.systemGroupedBackground), in: Circle())
    }
}

struct InfoRow: View {
    let title: String
    // LocalizedStringKey支援Markdown 連結
    let value: LocalizedStringKey

    var body: some View {
        HStack(alignment: .top, spacing: 4) {
            Text(title).bold().frame(width: 54, alignment: .leading)
            Text(value).tint(.secondary).fixedSize(horizontal: false, vertical: true)
        }
        .padding(.bottom, 24)
    }
}
