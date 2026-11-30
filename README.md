🎵 Music Library Management System

A Database Management System (DBMS) Project Using MySQL
Developed by Sarthak Gupta
Roll Number: 2501420068

📌 Project Overview

The Music Library Management System is a MySQL-based academic database project designed to organize music tracks, albums, artists, genres, playlists, users, and listening history.

The project demonstrates relational database design, CRUD operations, song searching, playlist management, indexing, SQL views, and window-function analysis. It explores how SQL can support music discovery and analyze playback activity while preserving relationships among music-library records.

🎯 Project Objectives

- Design a relational database to store tracks, albums, artists, and genres.
- Manage music-library content and artist information using CRUD operations.
- Search for songs by title, artist, or genre.
- Store user playlists and the ordered tracks included in each playlist.
- Analyze listening preferences using user history and music genres.
- Implement FULLTEXT indexes on track titles and artist names.
- Create a composite index on playlist tracks (playlist_id, position).
- Compare leading-wildcard, prefix, and FULLTEXT searches using EXPLAIN.
- Create reusable track-details and top-artists views.
- Analyze play counts and listening sequences using SQL window functions.

✨ Key Features

Feature	Description
Artist Management	Stores artist names, countries, and biographies
Album Management	Links albums with artists
Track Management	Stores song titles, durations, genres, and play counts
Genre Categorization	Organizes songs by music genre
User Management	Stores user accounts
Playlist Management	Stores user playlists and track positions
Listening History	Records which tracks users played and when
Song Search	Searches titles, artists, and genres
Music Preference Analysis	Summarizes user listening activity by genre
Indexing and Optimization	Uses FULLTEXT and composite indexes and reviews EXPLAIN plans
Views	Simplifies multi-table song queries and summarizes artist popularity
Window Functions	Performs ranking, next-track analysis, cumulative totals, and album-play percentages


🛠️ Technologies Used

Technology	Purpose

MySQL 8.0+	Relational database management
MySQL Workbench	Writing, executing, and inspecting SQL queries
SQL	Database definition, record management, and analysis
EXPLAIN	Examining MySQL query execution plans


🗄️ Database Architecture

Database name: music_library_db

The database contains 8 related tables:
Table	Description
artists	Artist information and biographies
albums	Albums associated with artists
genres	Music genre categories
tracks	Songs and their album, artist, and genre associations
users	Music-library users
playlists	Playlists created by users
playlist_tracks	Songs in playlists and their ordering positions
listening_history	Records of tracks played by users


Database Relationships

- One artist can have multiple albums and tracks.
- One album can contain multiple tracks.
- One genre can classify multiple tracks.
- One user can create multiple playlists.
- A playlist can contain multiple tracks through playlist_tracks.
- One user can have multiple listening-history entries.
- Each listening-history entry refers to a track.
Primary and foreign keys maintain relationships and referential integrity.

🧠 SQL Concepts Implemented

1. Database Design and CRUD
The implementation uses CREATE DATABASE, CREATE TABLE, INSERT, SELECT, UPDATE, and DELETE, together with primary keys, foreign keys, NOT NULL, UNIQUE, and auto-incrementing IDs where appropriate.

3. Song Search and Music Preferences
- Searches song titles, artist names, and genres using LIKE.
- Combines related tables using JOIN.
- Groups listening-history records by user and genre to count plays.
- Maintains playlist order through the position field in playlist_tracks.

3. Indexing and Query Optimization

The project defines these indexes:

Index	Table	Column(s)
idx_track_title	tracks	title (FULLTEXT)
idx_artist_name	artists	artist_name (FULLTEXT)
idx_playlist_position	playlist_tracks	playlist_id, position (composite)


The queries compare three search approaches using EXPLAIN:

- Leading wildcard: LIKE '%love%'
- Prefix search: LIKE 'love%'
- FULLTEXT search: MATCH(title) AGAINST('love' IN NATURAL LANGUAGE MODE)

A leading wildcard prevents a normal B-tree index from supporting a straightforward prefix-range lookup. A prefix search can use a suitable B-tree index, although the project's FULLTEXT index on title is not a B-tree prefix index. Actual optimizer choices should be read from the EXPLAIN output; small sample datasets may still be scanned.

4. SQL Views
track_details_view joins tracks, albums, artists, and genres, allowing song details to be searched without repeating multiple JOIN clauses.

top_artists_view summarizes each artist's total track play counts using SUM() and GROUP BY.

Views store SQL definitions over underlying tables. If a required table or column is removed or renamed, a dependent view can become invalid and may need to be recreated.

5. Window Functions

Function	Application

DENSE_RANK()	Identifies the top five play-count ranks in each genre
LEAD()	Finds the next track in a user's listening history
SUM() OVER (ORDER BY ...)	Calculates running total of daily listening events
SUM() OVER (PARTITION BY album_id)	Calculates each track's share of total album plays


Note: DENSE_RANK() can return more than five songs for a genre when multiple tracks are tied at the fifth rank.

⚙️ Installation and Setup

Prerequisites

- MySQL Server 8.0 or newer, with support for CTEs and window functions
- MySQL Workbench
- A local MySQL connection

Step 1: Download the SQL file

Download Music_Library_Management_System.sql from this repository, or clone the repository:
git clone https://github.com/YOUR-USERNAME/YOUR-REPOSITORY.git

Step 2: Open the SQL script

Open MySQL Workbench, connect to your MySQL server, and select File → Open SQL Script. Choose Music_Library_Management_System.sql.

Step 3: Execute in order

If the SQL file contains the complete 44-query implementation, execute its statements in order, starting with database creation/selection, followed by table creation, sample-data insertion, CRUD operations, searches, indexes, views, and analytical queries.

Important: Run the complete script on a fresh database. Re-executing CREATE TABLE, CREATE VIEW, CREATE INDEX, or sample INSERT commands against an already populated database may result in duplicate-object or duplicate-data errors.

If the shared file is instead a Workbench Data Export dump, it recreates the exported database structure and data, but it does not necessarily include the standalone SELECT, EXPLAIN, or window-function queries used during the project. Those must be included in the SQL script separately if they are to be reproduced.

📊 Query Implementation Summary

Query range	Work completed

1–10	Database selection and table creation
11	Display database tables
12–19	Insert sample records
20–27	Retrieve and verify stored records
28–29	Update artist information and remove a playlist-track association
30–31	Search for songs and analyze genre preferences
32–34	Create FULLTEXT and composite indexes
35–37	Compare search execution plans with EXPLAIN
38–40	Create views and demonstrate simplified song searching
41–44	Apply the four required window-function analyses


The implementation consists of 44 numbered query sections. Sample record totals and measured speed improvements are not claimed here because they depend on the actual executed database and its query outputs.

📈 Expected Analysis Outputs

- Song-search results combining titles, artist names, and genre names.
- Genre preference counts based on each user's listening history.
- Execution plans showing how MySQL evaluates different search patterns.
- Track details and artist play-count summaries from views.
- Top track ranks by genre, including tied ranks.
- Listening sequences with the next track for each user.
- Daily play counts and their cumulative totals.
- Each track's percentage contribution to its album's total play count.
- 
📚 Learning Outcomes

The project illustrates how relational databases support structured music data management and how joins, indexing, views, grouping, and window functions can turn music-playback records into searchable and analyzable information.

👨‍💻 Developer

Sarthak Gupta
Roll Number: 2501420068
Program: B.Tech – Computer Science and Engineering (Data Science)
University: K.R. Mangalam University
Project: Music Library Management System
Domain: Database Management Systems (DBMS)

📖 References

- MySQL Documentation
- MySQL Workbench Manual
- DBMS Capstone Projects — Project 9: Music Library Management System (course assignment)
