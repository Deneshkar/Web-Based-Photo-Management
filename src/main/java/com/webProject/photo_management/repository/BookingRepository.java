package com.webProject.photo_management.repository;

import com.webProject.photo_management.model.Booking;
import com.webProject.photo_management.model.BookingStatus;
import com.webProject.photo_management.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface BookingRepository extends JpaRepository<Booking, Long> {
	
	List<Booking> findByClientId(Long clientId);
	
	List<Booking> findByPhotographerId(Long photographerId);
	
	List<Booking> findByEventId(Long eventId);
	
	List<Booking> findByStatus(BookingStatus status);
	
	List<Booking> findByClient(User client);
	
	List<Booking> findByPhotographer(User photographer);
}