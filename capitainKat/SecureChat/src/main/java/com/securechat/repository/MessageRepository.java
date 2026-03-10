package com.securechat.repository;

import com.securechat.model.Message;
import com.securechat.model.Room;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface MessageRepository extends JpaRepository<Message, String> {
    
    List<Message> findByRoomOrderByTimestampAsc(Room room);
    
    @Query("SELECT m FROM Message m WHERE m.room = :room ORDER BY m.timestamp DESC LIMIT 50")
    List<Message> findRecentMessages(@Param("room") Room room);
}