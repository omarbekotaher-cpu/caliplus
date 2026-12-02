INSERT INTO exercises(name,category,cues,progression) VALUES
('Pull-ups','Strength','Use controlled motion; avoid swinging.','Assisted pull-up → strict pull-up → weighted pull-up'),
('Dips','Strength','Use a comfortable range; keep shoulders controlled.','Assisted dip → strict dip → weighted dip'),
('Push-ups','Strength','Keep torso aligned.','Wall → incline → floor → weighted'),
('Muscle-ups','Skill','Practice transitions with assistance.','High pull-up → assisted transition → muscle-up'),
('Plank','Core','Keep neutral spine and breathe.','Short hold → longer hold'),
('Handstand','Skill','Practice near a wall with clear space.','Pike hold → wall handstand → freestanding'),
('Front lever','Skill','Maintain controlled shoulder engagement.','Tuck → advanced tuck → full lever'),
('Squats','Strength','Keep feet stable and use comfortable depth.','Bodyweight → split squat → weighted') ON CONFLICT(name) DO NOTHING;
