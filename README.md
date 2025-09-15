# Maverick Rail Ticketing System Documentation

## Team Members:

1. Chandana Mallu - cmallu@ncsu.edu
2. Chirag Bheemaiah Palanganda Karumbaiah - cpalang@ncsu.edu
3. Saikrishna Rajaraman - srajara4@ncsu.edu

## Hosted Site: Maverick Rail Ticketing System - http://152.7.179.58:8080/

## Introduction

Welcome to the Maverick Rail Ticketing System documentation! This document provides an overview of our web-based ticket booking platform built on Ruby on Rails, designed to streamline the process of booking train tickets. Our system is user-friendly and offers a range of features for both administrators and users.

## System Overview

The Maverick Rail Ticketing System is a web application that simplifies the process of booking train tickets. Here are the key components and functionalities of the system:

### User Roles

1. **Admin**: There is only one administrator who has exclusive access to perform CRUD (Create, Read, Update, Delete) operations on various aspects of the system, including train data, user profiles, bookings, and reviews.

   - email id: admin@gmail.com
   - password: 123456

2. **User**: Multiple users can sign up and log in to the system. Users can view available trains, book tickets, provide feedback and ratings for their journeys, edit their profiles, and even book tickets on behalf of friends.

### Core Features

#### Train Booking

- **View Trains**: Users can browse and view a list of all available trains, with options to filter by arrival and departure stations as well as the train's rating.

- **Book Tickets**: Users can book tickets for their desired train journeys. The booking process is user-friendly and efficient. The price is simultaneously determined after entering the required number of tickets. 

- **Book for a Friend**: Users have the option to book tickets for friends or family members, making it convenient for group travel.

#### View Booking

- **My Bookings**: All the tickets booked by the user are displayed here along with an option to review them respectively. This button is activated only after the particular trip is completed. 

#### User Management

- **User Registration and Login**: Users can sign up for an account and log in securely. Session management ensures that login credentials are remembered while the session is active.

- **Edit Profile**: Users can edit their profile information and details whenever necessary, ensuring their information is up to date.

#### Feedback and Reviews

- **Provide Feedback and Ratings**: Only after completing a journey, users have the ability to give feedback and ratings for the train services. This feedback helps improve the quality of the service.

- **View Reviews**: Users can view reviews provided by other passengers, helping them make informed decisions when booking tickets. The reviews can be filtered based on the username or the train number to get targetted results. 

- **Edit Reviews**: A user always has the option to edit only their own review.

#### Admin Privileges

- **Admin Dashboard**: The admin has access to a dashboard where they can manage all aspects of the system, including users, train data, bookings, and reviews.

- **CRUD Operations**: The admin can create, read, update, and delete records related to trains, user profiles, bookings, and reviews.

### Technology Stack

Our project is built on the Ruby on Rails framework and makes extensive use of the Devise gem for authentication and session management and Cancancan gem for authorization. The UI implementation is done using CSS and Bootstrap.

## Getting Started

To get started with the Maverick Rail Ticketing System, follow these steps:

1. **User Registration**: If you are a new user, sign up for an account to access the system.

2. **User Login**: Log in to your account using your credentials. The system will remember your login session.

3. **Explore Trains**: Browse the list of available trains, filter by date and time, and select your desired journey.

4. **Book Tickets**: Book your tickets and, if needed, book tickets for friends through the "Book for a Friend" feature.

5. **Provide Feedback**: After your journey is complete, share your feedback and ratings.

6. **Profile Management**: Edit your profile information whenever necessary to keep it up to date.

7. **Admin Access**: If you are an admin, access the admin dashboard to manage the system.

8. **Bonus questions**:
   - **Bonus question 1: Users traveling in a train ** - You can get the users travelling on the train from the View Users page and entering the train number in the filter. If there are no users it will list all the users.
   - **Bonus question 2: Booking for other users ** - You can book for other registered users only in View Trains and clicking Friend Booking. 

Note : For getting the original list back, please clear all the filter values and search again. Also you can cascade filters for all the queries. Navigation through the website is easily configured using the Bootstrap navbar. 

## Screenshots

![image](https://media.github.ncsu.edu/user/30677/files/7161a14f-887a-4a66-9be2-2e026865ffcf)
![image](https://media.github.ncsu.edu/user/30677/files/06d5a7da-e570-4367-a577-64c281f8f909)
![image](https://media.github.ncsu.edu/user/30677/files/609c9a6c-a5ee-4fd0-869a-4d2ec7ddcaf7)
![image](https://media.github.ncsu.edu/user/30677/files/c89fafca-0a93-4129-af60-2aab68166876)
![image](https://media.github.ncsu.edu/user/30677/files/9db73ae2-fa4d-4f8d-9c70-241ed3787026)
![image](https://media.github.ncsu.edu/user/30677/files/45be799c-493c-46e2-8201-e27ff81cd45c)
![image](https://media.github.ncsu.edu/user/30677/files/5fb2acf0-38e4-401d-a025-e05b3829d89e)
![image](https://media.github.ncsu.edu/user/30677/files/264a6544-b2bb-4a35-ad20-e95c4bbd0088)
![image](https://media.github.ncsu.edu/user/30677/files/cb6b227a-3c3f-4db7-bca0-627377d53a1d)
![image](https://media.github.ncsu.edu/user/30677/files/227e64fe-4138-4d5d-92ef-0d47111194c0)

### Credentials configured in the hosted site.

![image](https://media.github.ncsu.edu/user/30677/files/c98b0dba-9866-4b6f-a1ff-89588c9a33de)
![image](https://media.github.ncsu.edu/user/30677/files/c2acdb87-37fd-45d2-8682-357fbf9bc0e4)


## Conclusion

The Maverick Rail Ticketing System simplifies the process of booking train tickets while providing a user-friendly experience. Whether you are a passenger looking to book tickets or an admin managing the system, our platform offers the tools and features you need. Enjoy your journey with Maverick Rail!
