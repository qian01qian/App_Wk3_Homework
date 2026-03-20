import SwiftUI

struct HomeView: View {
    // 第一排書籍資料
    let popularBooks = [
        Book(
            b_title: "Fashionopolis",
            b_author: "Dana Thomas",
            b_image: "1",
            b_rating: 4,
            b_description: "An investigative look into the price of fast fashion and the future of clothes, exploring the environmental and ethical impact of the global garment industry.",
            b_price: 220
        ),
        Book(
            b_title: "Chanel",
            b_author: "Patrick Mauriès",
            b_image: "2",
            b_rating: 5,
            b_description: "A comprehensive collection of Chanel's catwalk creations, featuring the legendary designs of Coco Chanel and Karl Lagerfeld through stunning photography.",
            b_price: 880
        ),
        Book(
            b_title: "Calligraphy",
            b_author: "June & Lucy",
            b_image: "3",
            b_rating: 3,
            b_description: "A practical guide to modern lettering and hand lettering, perfect for beginners looking to master the art of beautiful handwriting and creative journaling.",
            b_price: 450
        )
    ]

    // 第二排書籍資料
    let newestbook = [
        Book(
            b_title: "Yves Saint Laurent",
            b_author: "Suzy Menkes",
            b_image: "4",
            b_rating: 5,
            b_description: "A spectacular visual journey through 40 years of haute couture from one of the best-known and most trend-setting brands in fashion.",
            b_price: 520
        ),
        Book(
            b_title: "The Book of Signs",
            b_author: "Rudolf Koch",
            b_image: "5",
            b_rating: 4,
            b_description: "A comprehensive collection of Chanel's catwalk creations, featuring the legendary designs of Coco Chanel and Karl Lagerfeld through stunning photography.",
            b_price: 850
        ),
        Book(
            b_title: "Stitched Up",
            b_author: "Tansy E. Hoskins",
            b_image: "6",
            b_rating: 5,
            b_description: "An anti-capitalist analysis of the fashion industry, unpicking the links between fashion, consumerism, and global inequality with sharp critical insight.",
            b_price: 650
        )
    ]

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 25) {
                    // 標題 Popular
                    Text("Popular Books")
                        .font(.title)
                        .bold()
                        .padding(.horizontal)

                    HorizontalSection(books: popularBooks, showRating: false)

                    // 標題 Newest
                    Text("Newest Books")
                        .font(.title)
                        .bold()
                        .padding(.horizontal)

                    HorizontalSection(books: newestbook, showRating: true)
                }
            }
            .navigationBarItems(
                leading: Image(systemName: "line.3.horizontal"),
                trailing: Image(systemName: "magnifyingglass")
            )
        }
    }
}

struct HorizontalSection: View {
    let books: [Book]
    var showRating: Bool = false

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(spacing: 20) {
                ForEach(books) { book in
                    NavigationLink(destination: BookDetailView(book: book)) {
                        VStack(alignment: .leading, spacing: 4) {
                            Image(book.b_image)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 150, height: 220)
                                .clipped()
                                .cornerRadius(8)

                            if showRating {
                                HStack(spacing: 2) {
                                    ForEach(0..<5) { index in
                                        Image(systemName: "star.fill")
                                            .font(.caption2)
                                            .foregroundColor(index < book.b_rating ? .yellow : .gray.opacity(0.3))
                                    }
                                }
                                .padding(.top, 4)
                            }

                            Text(book.b_title)
                                .font(.headline)
                                .foregroundColor(.black)
                                .lineLimit(1)

                            Text(book.b_author)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                                .lineLimit(1)
                        }
                        .frame(width: 150)
                    }
                }
            }
            .padding(.horizontal)
        }
    }
}

struct BookDetailView: View {
    let book: Book
    @State private var isBookmarked: Bool = false

    var body: some View {
        VStack(spacing: 20) {
            Image(book.b_image)
                .resizable()
                .scaledToFit()
                .frame(height: 300)
                .cornerRadius(10)
                .shadow(radius: 10)

            VStack(spacing: 8) {
                Text(book.b_title)
                    .font(.title)
                    .bold()
                Text(book.b_author)
                    .foregroundColor(.gray)

                HStack {
                    ForEach(0..<5) { index in
                        Image(systemName: "star.fill")
                            .foregroundColor(index < book.b_rating ? .yellow : .gray.opacity(0.3))
                    }
                    Text("\(book.b_rating).0 / 5.0")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
            }

            Text(book.b_description)
                .font(.body)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Spacer()

            Button(action: {
                // TODO: Handle purchase action
            }) {
                Text("BUY NOW FOR \(book.b_price,format: .number.precision(.fractionLength(2)))")
                    .bold()
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.purple)
                    .cornerRadius(10)
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    isBookmarked.toggle()
                }) {
                    Image(systemName: isBookmarked ? "bookmark.fill" : "bookmark")
                        .foregroundColor(isBookmarked ? .purple : .gray)
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
