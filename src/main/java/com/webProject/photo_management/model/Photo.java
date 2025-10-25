package com.webProject.photo_management.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import java.time.LocalDateTime;

@Entity
@Table(name = "photos")
public class Photo {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;

	@ManyToOne(optional = false)
	@JoinColumn(name = "album_id", nullable = false)
	private PhotoAlbum album;

	@Column(name = "file_path", nullable = false, length = 500)
	private String filePath;

	@Column(length = 500)
	private String tags;

	@Column(nullable = false)
	private Boolean watermark = false;

	@Column(name = "uploaded_date", nullable = false)
	private LocalDateTime uploadedDate = LocalDateTime.now();

	// Constructors
	public Photo() {}

	public Photo(PhotoAlbum album, String filePath, String tags, Boolean watermark) {
		this.album = album;
		this.filePath = filePath;
		this.tags = tags;
		this.watermark = watermark;
	}

	// Getters and Setters
	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public PhotoAlbum getAlbum() {
		return album;
	}

	public void setAlbum(PhotoAlbum album) {
		this.album = album;
	}

	public String getFilePath() {
		return filePath;
	}

	public void setFilePath(String filePath) {
		this.filePath = filePath;
	}

	public String getTags() {
		return tags;
	}

	public void setTags(String tags) {
		this.tags = tags;
	}

	public Boolean getWatermark() {
		return watermark;
	}

	public void setWatermark(Boolean watermark) {
		this.watermark = watermark;
	}

	public LocalDateTime getUploadedDate() {
		return uploadedDate;
	}

	public void setUploadedDate(LocalDateTime uploadedDate) {
		this.uploadedDate = uploadedDate;
	}

	// Helper methods
	public String getFileName() {
		if (filePath != null && filePath.contains("/")) {
			return filePath.substring(filePath.lastIndexOf("/") + 1);
		}
		return filePath;
	}

	public String getFileExtension() {
		if (filePath != null && filePath.contains(".")) {
			return filePath.substring(filePath.lastIndexOf(".") + 1).toLowerCase();
		}
		return "";
	}

	public boolean isImage() {
		String extension = getFileExtension();
		return extension.equals("jpg") || extension.equals("jpeg") || 
			   extension.equals("png") || extension.equals("gif") || 
			   extension.equals("bmp") || extension.equals("webp");
	}
}