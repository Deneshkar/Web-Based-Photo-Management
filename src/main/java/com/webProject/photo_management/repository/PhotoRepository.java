package com.webProject.photo_management.repository;

import com.webProject.photo_management.model.Photo;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface PhotoRepository extends JpaRepository<Photo, Long> {
	
	List<Photo> findByAlbumId(Long albumId);
	
	@Query("SELECT p FROM Photo p WHERE p.album.id = :albumId ORDER BY p.uploadedDate DESC")
	List<Photo> findByAlbumIdOrderByUploadedDateDesc(@Param("albumId") Long albumId);
	
	@Query("SELECT p FROM Photo p WHERE p.tags LIKE %:tag% ORDER BY p.uploadedDate DESC")
	List<Photo> findByTagsContaining(@Param("tag") String tag);
	
	@Query("SELECT p FROM Photo p WHERE p.watermark = :watermark ORDER BY p.uploadedDate DESC")
	List<Photo> findByWatermark(@Param("watermark") Boolean watermark);
	
	@Query("SELECT COUNT(p) FROM Photo p WHERE p.album.id = :albumId")
	Long countByAlbumId(@Param("albumId") Long albumId);
	
	@Query("SELECT p FROM Photo p JOIN p.album a JOIN a.booking b WHERE b.client.id = :clientId ORDER BY p.uploadedDate DESC")
	List<Photo> findByClientIdOrderByUploadedDateDesc(@Param("clientId") Long clientId);
	
	@Query("SELECT p FROM Photo p JOIN p.album a JOIN a.booking b WHERE b.photographer.id = :photographerId ORDER BY p.uploadedDate DESC")
	List<Photo> findByPhotographerIdOrderByUploadedDateDesc(@Param("photographerId") Long photographerId);
	
	@Query("SELECT p FROM Photo p WHERE p.watermark = true ORDER BY p.uploadedDate DESC")
	List<Photo> findFeaturedPhotos();
}