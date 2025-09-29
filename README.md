# Expense Tracker App

A sleek and modern Flutter application for tracking personal expenses with intuitive UI and data visualization.

## 📱 Features

- **Add Expenses**: Easily add new expenses with title, category, and amount
- **View Expenses**: See all your expenses in a clean list view with dates
- **Delete Expenses**: Swipe to delete unwanted expense entries
- **Total Calculation**: Automatically calculates and displays total expenses
- **Data Visualization**: Interactive bar chart showing weekly expense patterns
- **Persistent Storage**: Uses SharedPreferences to save data locally
- **Dark Theme**: Modern dark UI with neon green accents for better visibility



## 🛠️ Technologies Used

- **Flutter**: Cross-platform mobile development framework
- **Dart**: Programming language
- **SharedPreferences**: For local data persistence
- **fl_chart**: For creating beautiful charts
- **flutter_slidable**: For swipeable list items
- **intl**: For date formatting

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.9.2 or higher)
- Dart SDK
- Android Studio or VS Code
- Android/iOS emulator or physical device

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/your-username/expense_tracker_app.git
   ```

2. Navigate to the project directory:
   ```bash
   cd expense_tracker_app
   ```

3. Install dependencies:
   ```bash
   flutter pub get
   ```

4. Run the app:
   ```bash
   flutter run
   ```

## 🎯 Usage

1. Tap the **+** button to add a new expense
2. Fill in the expense details:
   - Title (e.g., "Groceries")
   - Category (e.g., "Food")
   - Amount (e.g., "50.00")
3. Tap **Save** to add the expense
4. View your expenses in the list with:
   - Title and category
   - Date of expense
   - Amount
5. Swipe left on any expense to delete it
6. View your total expenses at the top
7. See your weekly expense patterns in the interactive chart

## 📁 Project Structure

```
lib/
├── Component/
│   ├── MySizedBox.dart        # Custom spacing widget
│   ├── MyTextFormField.dart   # Custom text input field
│   ├── mybutton.dart          # Custom button widget
│   └── mychart.dart           # Expense visualization chart
├── screens/
│   └── homepage.dart          # Main application screen
└── main.dart                  # Entry point of the application
```

## 🎨 UI Design

The app features a modern dark theme with the following color scheme:
- Primary Color: Neon Green (#00E676)
- Background: Dark Gray (#121212)
- Surface: Lighter Gray (#1E1E1E)
- Accent: Teal (#00BFA5)

## 📊 Chart Functionality

The app includes a bar chart that visualizes expenses by day of the week:
- Shows spending patterns across the week
- Dynamically adjusts to display data
- Color-coded bars for better visualization

## 🔧 Dependencies

All dependencies are managed through `pubspec.yaml`:
- `flutter`: Core Flutter SDK
- `intl`: Date formatting
- `fl_chart`: Chart visualization
- `flutter_slidable`: Swipeable list items
- `shared_preferences`: Local data storage

## 🤝 Contributing

Contributions are welcome! Feel free to fork the repository and submit pull requests.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a pull request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Thanks to the Flutter community for the amazing widgets and packages
- Inspired by personal finance management best practices