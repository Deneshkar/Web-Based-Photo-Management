package com.webProject.photo_management.service;

import com.webProject.photo_management.model.Role;
import com.webProject.photo_management.model.User;
import com.webProject.photo_management.model.UserStatus;
import com.webProject.photo_management.repository.UserRepository;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.time.LocalDateTime;
import java.util.Base64;
import java.util.List;
import java.util.Optional;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class UserService {

	private final UserRepository userRepository;
	private final SecureRandom secureRandom = new SecureRandom();

	public UserService(UserRepository userRepository) {
		this.userRepository = userRepository;
	}

	@Transactional
	public User registerUser(String name, String email, String rawPassword, Role role) {
		Optional<User> existing = userRepository.findByEmail(email);
		if (existing.isPresent()) {
			throw new IllegalArgumentException("Email already registered");
		}
		User user = new User();
		user.setName(name);
		user.setEmail(email);
		user.setPassword(hashPassword(rawPassword));
		user.setRole(role == null ? Role.CLIENT : role);
		user.setStatus(UserStatus.ACTIVE);
		user.setCreatedAt(LocalDateTime.now());
		user.setUpdatedAt(LocalDateTime.now());
		return userRepository.save(user);
	}

	public Optional<User> authenticate(String email, String rawPassword) {
		return userRepository.findByEmail(email)
			.filter(u -> u.getStatus() == UserStatus.ACTIVE)
			.filter(u -> verifyPassword(rawPassword, u.getPassword()));
	}

	public Optional<User> findByEmail(String email) {
		return userRepository.findByEmail(email);
	}

	public Optional<User> findById(Long id) {
		return userRepository.findById(id);
	}

	public List<User> findByRole(Role role) {
		return userRepository.findAll().stream()
			.filter(user -> user.getRole() == role)
			.toList();
	}

	public List<User> getAllUsers() {
		return userRepository.findAll();
	}

	@Transactional
	public User updateUserRole(Long id, Role role) {
		User user = userRepository.findById(id).orElseThrow(() -> new IllegalArgumentException("User not found"));
		user.setRole(role);
		user.setUpdatedAt(LocalDateTime.now());
		return userRepository.save(user);
	}

	@Transactional
	public User updateUserStatus(Long id, UserStatus status) {
		User user = userRepository.findById(id).orElseThrow(() -> new IllegalArgumentException("User not found"));
		user.setStatus(status);
		user.setUpdatedAt(LocalDateTime.now());
		return userRepository.save(user);
	}

	@Transactional
	public User updateUser(Long id, String name, String email) {
		User user = userRepository.findById(id).orElseThrow(() -> new IllegalArgumentException("User not found"));
		if (name != null && !name.isBlank()) user.setName(name);
		if (email != null && !email.isBlank()) user.setEmail(email);
		user.setUpdatedAt(java.time.LocalDateTime.now());
		return userRepository.save(user);
	}

	@Transactional
	public void deleteUser(Long id) {
		userRepository.deleteById(id);
	}

	private String hashPassword(String password) {
		try {
			// Generate a random salt
			byte[] salt = new byte[16];
			secureRandom.nextBytes(salt);
			
			// Hash password with salt
			MessageDigest md = MessageDigest.getInstance("SHA-256");
			md.update(salt);
			byte[] hashedPassword = md.digest(password.getBytes());
			
			// Combine salt and hash, then encode as Base64
			byte[] combined = new byte[salt.length + hashedPassword.length];
			System.arraycopy(salt, 0, combined, 0, salt.length);
			System.arraycopy(hashedPassword, 0, combined, salt.length, hashedPassword.length);
			
			return Base64.getEncoder().encodeToString(combined);
		} catch (NoSuchAlgorithmException e) {
			throw new RuntimeException("Password hashing failed", e);
		}
	}

	private boolean verifyPassword(String rawPassword, String storedPassword) {
		try {
			// Decode the stored password
			byte[] combined = Base64.getDecoder().decode(storedPassword);
			
			// Extract salt (first 16 bytes)
			byte[] salt = new byte[16];
			System.arraycopy(combined, 0, salt, 0, 16);
			
			// Hash the input password with the same salt
			MessageDigest md = MessageDigest.getInstance("SHA-256");
			md.update(salt);
			byte[] hashedPassword = md.digest(rawPassword.getBytes());
			
			// Compare with stored hash
			byte[] storedHash = new byte[combined.length - 16];
			System.arraycopy(combined, 16, storedHash, 0, storedHash.length);
			
			return MessageDigest.isEqual(hashedPassword, storedHash);
		} catch (NoSuchAlgorithmException e) {
			throw new RuntimeException("Password verification failed", e);
		}
	}
}


