-- Demo data so the app has something to show on first start.
-- Every demo account's password is: password

INSERT INTO member (name, email, password, address, contactNumber, adminFlag) VALUES
('Admin',        'admin@example.com', 'password', '1 Demo Street, Example City',  10000001, '1'),
('Alice Tan',    'alice@example.com', 'password', '2 Demo Street, Example City',  10000002, '0'),
('Ben Lim',      'ben@example.com',   'password', '3 Demo Street, Example City',  10000003, '0'),
('Chloe Wong',   'chloe@example.com', 'password', '4 Demo Street, Example City',  10000004, '0'),
('Daniel Koh',   'daniel@example.com','password', '5 Demo Street, Example City',  10000005, '0');

INSERT INTO item (email, type, itemID, feeFlag, itemName, pickupLocation, returnLocation, availableDate, description, availabilityFlag) VALUES
('alice@example.com',  'tools',      1001, '1', 'Cordless Power Drill',      'Clementi MRT',         'Clementi MRT',         CURRENT_DATE,     '18V Bosch drill with two batteries and a bit set', '1'),
('alice@example.com',  'books',      1002, '0', 'Database System Concepts', 'NUS Central Library',  'NUS Central Library',  CURRENT_DATE,     'Silberschatz, 7th edition. Light highlighting.', '1'),
('alice@example.com',  'appliances', 1003, '1', 'Stand Mixer',               'Clementi Mall',        'Clementi Mall',        CURRENT_DATE + 2, '5-quart stand mixer with whisk and dough hook', '1'),
('ben@example.com',    'tools',      1004, '0', 'Ladder (6 ft)',             'Jurong East MRT',      'Jurong East MRT',      CURRENT_DATE,     'Aluminium step ladder, folds flat', '1'),
('ben@example.com',    'furnitures', 1005, '1', 'Folding Table',             'Jurong Point',         'Jurong Point',         CURRENT_DATE + 1, 'Seats six. Good for parties and events', '1'),
('ben@example.com',    'appliances', 1006, '1', 'Pressure Washer',           'Boon Lay Bus Interchange', 'Boon Lay Bus Interchange', CURRENT_DATE, '1800W pressure washer with a patio cleaner', '1'),
('chloe@example.com',  'books',      1007, '0', 'Clean Code',                'Tampines Library',     'Tampines Library',     CURRENT_DATE,     'Robert C. Martin. Paperback', '1'),
('chloe@example.com',  'furnitures', 1008, '0', 'Camping Chairs (x4)',       'Tampines MRT',         'Tampines MRT',         CURRENT_DATE + 3, 'Four foldable chairs with cup holders', '1'),
('chloe@example.com',  'tools',      1009, '1', 'Tile Cutter',               'Tampines Hub',         'Tampines Hub',         CURRENT_DATE,     'Manual tile cutter, cuts up to 60cm', '1'),
('daniel@example.com', 'appliances', 1010, '0', 'Projector',                 'Bishan MRT',           'Bishan MRT',           CURRENT_DATE,     '1080p projector with HDMI cable', '1'),
('daniel@example.com', 'books',      1011, '1', 'Introduction to Algorithms','Bishan Library',       'Bishan Library',       CURRENT_DATE + 1, 'CLRS, 3rd edition hardcover', '1'),
('daniel@example.com', 'furnitures', 1012, '1', 'Baby Cot',                  'Junction 8',           'Junction 8',           CURRENT_DATE,     'Wooden cot with mattress, cleaned', '0'),
('alice@example.com',  'tools',      1013, '0', 'Camping Tent (4-person)',   'Clementi MRT',         'Clementi MRT',         CURRENT_DATE - 5, 'Dome tent with rain fly and pegs', '0'),
('alice@example.com',  'appliances', 1014, '1', 'Steam Iron',                'Clementi Mall',        'Clementi Mall',        CURRENT_DATE - 3, 'Steam iron with ironing board', '0');

-- Open bids waiting for the owner to pick a winner.
INSERT INTO bidding (name, email, feeAmount, itemID, itemName, dateTime, successbid, pendingstatus) VALUES
('Ben Lim',    'ben@example.com',    8.00,  1001, 'Cordless Power Drill',     now() - interval '2 hours', '0', '1'),
('Chloe Wong', 'chloe@example.com',  10.50, 1001, 'Cordless Power Drill',     now() - interval '1 hour',  '0', '1'),
('Daniel Koh', 'daniel@example.com', 0.00,  1002, 'Database System Concepts', now() - interval '3 hours', '0', '1'),
('Ben Lim',    'ben@example.com',    12.00, 1003, 'Stand Mixer',              now() - interval '30 minutes', '0', '1'),
('Alice Tan',  'alice@example.com',  15.00, 1006, 'Pressure Washer',          now() - interval '5 hours', '0', '1'),
('Alice Tan',  'alice@example.com',  0.00,  1007, 'Clean Code',               now() - interval '1 day',   '0', '1'),
('Alice Tan',  'alice@example.com',  6.00,  1011, 'Introduction to Algorithms', now() - interval '4 hours', '0', '1'),
-- A finished auction: Alice won the cot.
('Alice Tan',  'alice@example.com',  20.00, 1012, 'Baby Cot',                 now() - interval '3 days',  '1', '0'),
('Ben Lim',    'ben@example.com',    18.00, 1012, 'Baby Cot',                 now() - interval '3 days',  '0', '0');

INSERT INTO loan (borrower, lender, itemID, borrowDate, returnDate) VALUES
('alice@example.com', 'daniel@example.com', 1012, CURRENT_DATE - 2, CURRENT_DATE + 12);

-- Items Alice has already lent out (shown on her home page).
INSERT INTO bidding (name, email, feeAmount, itemID, itemName, dateTime, successbid, pendingstatus) VALUES
('Ben Lim',    'ben@example.com',   0.00, 1013, 'Camping Tent (4-person)', now() - interval '6 days', '1', '0'),
('Chloe Wong', 'chloe@example.com', 5.00, 1014, 'Steam Iron',              now() - interval '4 days', '1', '0');

INSERT INTO loan (borrower, lender, itemID, borrowDate, returnDate) VALUES
('ben@example.com',   'alice@example.com', 1013, CURRENT_DATE - 4, CURRENT_DATE + 10),
('chloe@example.com', 'alice@example.com', 1014, CURRENT_DATE - 2, CURRENT_DATE + 12);
