package com.webProject.photo_management.service;

import com.webProject.photo_management.model.Event;
import com.webProject.photo_management.repository.EventRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;
import java.util.Optional;

@Service
public class EventService {

	private final EventRepository eventRepository;

	public EventService(EventRepository eventRepository) {
		this.eventRepository = eventRepository;
	}

	public List<Event> getAllEvents() {
		return eventRepository.findAll();
	}

	public List<Event> getActiveEvents() {
		return eventRepository.findByStatus("ACTIVE");
	}

	public Optional<Event> getEventById(Long id) {
		return eventRepository.findById(id);
	}

	@Transactional
	public Event createEvent(String name, String description, LocalDate eventDate, LocalTime eventTime, String location) {
		Event event = new Event(name, description, eventDate, eventTime, location);
		return eventRepository.save(event);
	}

	@Transactional
	public Event updateEvent(Long id, String name, String description, LocalDate eventDate, LocalTime eventTime, String location) {
		Event event = eventRepository.findById(id)
			.orElseThrow(() -> new IllegalArgumentException("Event not found"));
		
		event.setName(name);
		event.setDescription(description);
		event.setEventDate(eventDate);
		event.setEventTime(eventTime);
		event.setLocation(location);
		event.setUpdatedAt(LocalDateTime.now());
		
		return eventRepository.save(event);
	}

	@Transactional
	public void deleteEvent(Long id) {
		eventRepository.deleteById(id);
	}
}