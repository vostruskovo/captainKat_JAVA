package com.securechat.repository;

import com.securechat.model.Room;
import com.securechat.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface RoomRepository extends JpaRepository<Room, String> {
    
    @Query("SELECT r FROM Room r WHERE r.isPrivate = false AND r.id NOT IN " +
           "(SELECT rm.room.id FROM RoomMember rm WHERE rm.user = :user AND rm.banned = true)")
    List<Room> findPublicRoomsForUser(@Param("user") User user);
    
    @Query("SELECT r FROM Room r JOIN r.members m WHERE m.user = :user")
    List<Room> findUserRooms(@Param("user") User user);
    
    @Query("SELECT r FROM Room r WHERE r.isPrivate = true AND r.name LIKE %:searchTerm%")
    List<Room> searchPrivateRooms(@Param("searchTerm") String searchTerm);
}