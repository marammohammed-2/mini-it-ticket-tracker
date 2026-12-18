CREATE TABLE tickets (
    ticket_id INT PRIMARY KEY AUTO_INCREMENT,
    requester_name VARCHAR(100) NOT NULL,
    issue_title VARCHAR(200) NOT NULL,
    priority VARCHAR(20) CHECK (priority IN ('Low', 'Medium', 'High')),
    status VARCHAR(20) DEFAULT 'Open' CHECK (status IN ('Open', 'In Progress', 'Resolved')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO tickets (requester_name, issue_title, priority, status)
VALUES 
('أحمد العتيبي', 'انقطاع الاتصال بالشبكة في الدور الثاني', 'High', 'Open'),
('سارة محمد', 'نسيان كلمة المرور للبريد الإلكتروني', 'Medium', 'In Progress'),
('خالد الحربي', 'طلب تثبيت برنامج Microsoft Teams', 'Low', 'Resolved');
