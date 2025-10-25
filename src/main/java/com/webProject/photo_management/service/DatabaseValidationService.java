package com.webProject.photo_management.service;

import com.webProject.photo_management.model.PhotoAlbum;
import com.webProject.photo_management.repository.PhotoAlbumRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class DatabaseValidationService {

    @Autowired
    private PhotoAlbumRepository photoAlbumRepository;

    /**
     * Validates that the albums table exists and has data
     * @return true if albums table exists and is accessible
     */
    public boolean validateAlbumsTableExists() {
        try {
            // Try to query the albums table
            List<PhotoAlbum> albums = photoAlbumRepository.findAll();
            return true;
        } catch (Exception e) {
            System.err.println("Albums table validation failed: " + e.getMessage());
            return false;
        }
    }

    /**
     * Checks if there are any albums in the database
     * @return true if albums exist, false otherwise
     */
    public boolean hasAlbums() {
        try {
            return photoAlbumRepository.count() > 0;
        } catch (Exception e) {
            System.err.println("Error checking albums count: " + e.getMessage());
            return false;
        }
    }

    /**
     * Gets the count of albums in the database
     * @return number of albums
     */
    public long getAlbumsCount() {
        try {
            return photoAlbumRepository.count();
        } catch (Exception e) {
            System.err.println("Error getting albums count: " + e.getMessage());
            return 0;
        }
    }
}
