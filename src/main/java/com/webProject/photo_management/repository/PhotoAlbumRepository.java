package com.webProject.photo_management.repository;

import com.webProject.photo_management.model.PhotoAlbum;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface PhotoAlbumRepository extends JpaRepository<PhotoAlbum, Long> {
	
	List<PhotoAlbum> findByBookingId(Long bookingId);
	
	@Query("SELECT a FROM PhotoAlbum a WHERE a.booking.id = :bookingId ORDER BY a.createdDate DESC")
	List<PhotoAlbum> findByBookingIdOrderByCreatedDateDesc(@Param("bookingId") Long bookingId);
	
	@Query("SELECT a FROM PhotoAlbum a JOIN a.booking b WHERE b.client.id = :clientId ORDER BY a.createdDate DESC")
	List<PhotoAlbum> findByClientIdOrderByCreatedDateDesc(@Param("clientId") Long clientId);
	
	@Query("SELECT a FROM PhotoAlbum a JOIN a.booking b WHERE b.photographer.id = :photographerId ORDER BY a.createdDate DESC")
	List<PhotoAlbum> findByPhotographerIdOrderByCreatedDateDesc(@Param("photographerId") Long photographerId);
	
	@Query("SELECT COUNT(a) FROM PhotoAlbum a WHERE a.booking.id = :bookingId")
	Long countByBookingId(@Param("bookingId") Long bookingId);
	
	@Query("SELECT DISTINCT a FROM PhotoAlbum a JOIN a.photos p WHERE a.booking IS NOT NULL ORDER BY a.createdDate DESC")
	List<PhotoAlbum> findRecentAlbumsWithPhotos();
}