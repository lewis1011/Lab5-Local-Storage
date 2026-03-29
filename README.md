# Lab 5 Report: Local Storage in Flutter

## Student Information

- **Course / Module:** Mobile Application Development
- **Lab Title:** Lab 5 - Local Storage in Flutter
- **Application Name:** Posts Manager with SQLite
- **Student Name:** `Nelson RUTWAZA`
- **Student ID:** `223026976`
- **Repository:** [Lab-5-Local-Storage-in-Flutter](https://github.com/Rutwaza/Lab-5-Local-Storage-in-Flutter.git)

## 1. Introduction

This lab focused on storing and managing application data locally in Flutter using SQLite. The task was to build a mobile application that allows users to create, read, update, and delete posts even when there is no internet connection. The completed application, called **Posts Manager with SQLite**, demonstrates how Flutter can work with a local database to persist data on the device.

The application allows a user to:

- View all posts stored locally
- Read the details of a single post
- Add a new post
- Edit an existing post
- Delete a post

This lab helped strengthen practical knowledge of local storage, SQLite database design, CRUD operations, and asynchronous state updates in Flutter.

## 2. Problem Statement

A small media company wants staff members to manage posts even when they do not have internet access. Instead of depending on an online API, the application must store and retrieve data locally on the device. The solution for this lab was to use SQLite as the local database engine and build a Flutter interface that interacts with it.

## 3. Objectives

The objectives of this lab were to:

- Understand how SQLite is used in Flutter for local storage
- Build a local database and a table for storing posts
- Perform CRUD operations on locally stored data
- Update the user interface whenever database changes occur
- Practice handling common database exceptions in Flutter

## 4. Tools, Packages, and Technologies Used

- **Flutter SDK:** Used to build the mobile application
- **Dart:** Programming language used to write the logic and UI
- **`sqflite` package:** Used to create and manage the SQLite database in Flutter
- **`path` package:** Used to build the correct path for the database file on the device
- **Material 3 widgets:** Used to build the user interface
- **SQLite:** Used as the local relational database for storing posts

## 5. System Design and Implementation

The application was organized into the following main parts:

- **Model (`Post`)**: Represents the structure of a post stored in the database
- **Database service (`PostsDatabase`)**: Handles database initialization and CRUD operations
- **Main screen (`PostsPage`)**: Displays all saved posts from SQLite
- **Form screen (`PostFormPage`)**: Used to add or edit a post
- **Details screen (`PostDetailsPage`)**: Shows full information about one post

### Database Design

The application uses a SQLite table called `posts` with the following fields:

- `id`: Primary key, auto-incremented
- `title`: Title of the post
- `body`: Full content of the post
- `author`: Name of the author
- `created_at`: Date and time when the post was saved

### CRUD Operations Implemented

- **Create:** A new post is inserted into the SQLite database
- **Read:** All posts are fetched from the database and displayed in the list
- **Update:** A selected post is edited and updated in the database
- **Delete:** A selected post is removed from the database after confirmation

## 6. Explanation of SQLite in Flutter

SQLite is a lightweight relational database that runs directly on the device. In Flutter, SQLite is commonly accessed using the `sqflite` package. This allows the application to store structured data persistently without requiring internet access.

### Database vs Table

- A **database** is the overall storage file that contains data and structure
- A **table** is a collection of related records inside the database

In this project:

- The database file stores the app's local data
- The `posts` table stores the actual post records

### CRUD in SQLite

- **Create:** `INSERT`
- **Read:** `SELECT`
- **Update:** `UPDATE`
- **Delete:** `DELETE`

Flutter interacts with SQLite asynchronously. This means database operations return `Future` values, allowing the app to stay responsive while the database work happens in the background.

## 7. How Database Exceptions Were Handled

Database errors may happen when:

- The database is not initialized correctly
- An insert, update, or delete operation fails
- The app tries to access missing or invalid data
- The database file becomes corrupted or unreadable

In this lab, exception handling was done by:

- Wrapping database operations in `try-catch` blocks
- Throwing clear exception messages when loading or updating fails
- Checking the number of affected rows for update and delete operations
- Showing feedback to the user using `SnackBar` messages
- Displaying an error state in the UI when posts cannot be loaded

This approach makes the application safer and easier to debug.

## 8. Key Features of the Completed Application

- Stores posts locally using SQLite
- Works without internet access
- Displays saved posts in a user-friendly list
- Allows viewing full post details
- Uses a reusable form for create and edit operations
- Confirms delete actions before removing data
- Refreshes the interface after each database change
- Provides feedback when an operation succeeds or fails

## 9. How to Run the Application

1. Open the project folder in Flutter.
2. Run `flutter pub get`.
3. Start an emulator or connect a real device.
4. Run `flutter run`.
5. Test add, edit, view, and delete operations.
6. Take screenshots for the report.

## 10. Screenshots Section

### Home Screen

![Home Screen](documentation/screenshots/home-screen.png)

### Post Details Screen

![Post Details Screen](documentation/screenshots/post-details.png)

### Add Post Screen

![Add Post Screen](documentation/screenshots/add-post.png)

### Edit Post Screen

![Edit Post Screen](documentation/screenshots/edit-post.png)

### Delete Post Result

![Delete Post Result](documentation/screenshots/delete-post.png) ![Delete Post Result](documentation/screenshots/delete-success.png)

## 11. Handwritten Notes

The handwritten section discusses :

1. Which dependencies were used and why
2. Why SQLite is necessary for local storage
3. How database exceptions are handled
4. Explanation of SQLite in Flutter
5. Difference between a database and a table
6. CRUD operations in the database
7. How Flutter interacts with SQLite asynchronously


![Handwritten Scanned](documentation/scanned_notes/handwritten-notes.png)

## 12. Conclusion

This lab successfully demonstrated how Flutter can use SQLite for persistent local storage. By building the Posts Manager with SQLite application, the lab covered the core database operations needed in a mobile app: creating, reading, updating, and deleting records. It also improved understanding of local data persistence, asynchronous programming, user feedback, and database exception handling in Flutter.

## 13. Project Structure

```text
lib/
|-- main.dart
|-- models/
|   `-- post.dart
|-- screens/
|   `-- post_form_page.dart
`-- services/
    `-- posts_database.dart
```

## 14. Submission Checklist

- [x] Flutter project created
- [x] SQLite local storage integrated
- [x] CRUD operations implemented
- [x] Report-style README prepared
- [x] Screenshots captured and inserted
- [ ] Handwritten notes scanned and added
- [ ] Final push to GitHub completed
