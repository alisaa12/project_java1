package com.library;

import com.mongodb.client.MongoClient;
import com.mongodb.client.MongoClients;
import com.mongodb.client.MongoDatabase;

public class MongoConnection {
    private static MongoClient mongoClient;
    private static MongoDatabase database;
    private static final String MONGO_URI = "mongodb://localhost:27017";
    private static final String DATABASE_NAME = "library-management";

    public static synchronized MongoDatabase getDatabase() {
        if (database == null) {
            mongoClient = MongoClients.create(MONGO_URI);
            database = mongoClient.getDatabase(DATABASE_NAME);
        }
        return database;
    }

    public static synchronized void closeConnection() {
        if (mongoClient != null) {
            mongoClient.close();
        }
    }
}
