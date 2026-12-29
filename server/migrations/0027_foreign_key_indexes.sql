-- An index under each foreign key that had none. Without one, removing the
-- row it points at reads the whole table for those that point at it, once
-- per row removed: removing a radio that had heard a lot, which takes its
-- channels and packets with it, went from instant to minutes.
CREATE INDEX request_answer ON request (answer) WHERE answer IS NOT NULL;
CREATE INDEX packet_seen_channel ON packet_seen (channel_id) WHERE channel_id IS NOT NULL;
CREATE INDEX auto_reply_place_channel ON auto_reply_place (channel_id);
CREATE INDEX notification_place_channel ON notification_place (channel_id);
CREATE INDEX waypoint_crossing_by_waypoint ON waypoint_crossing (waypoint_id);
CREATE INDEX notification_target_radio_radio ON notification_target_radio (radio_id);
