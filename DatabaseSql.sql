CREATE DATABASE restaurant_db;

use restaurant_db;
SHOW TABLES FROM restaurant_db ;
SELECT username, is_superuser, is_staff FROM auth_user;

SHOW TABLES FROM restaurant_db ;
Select * from restaurant_app_menuitem ;


ALTER TABLE restaurant_app_menuitem
MODIFY COLUMN image VARCHAR(500);



INSERT INTO restaurant_app_menuitem
(name, description, price, is_new, is_seasonal, image_url)
VALUES
('Butter Chicken', 'Rich and creamy tomato-based curry with tender chicken pieces.', 350, 1, 0, 'https://images.immediate.co.uk/production/volatile/sites/30/2021/02/butter-chicken-ac2ff98.jpg?quality=90&resize=440,400'),
('Paneer Tikka', 'Marinated paneer cubes grilled to perfection with spices.', 250, 1, 0, 'https://www.indianveggiedelight.com/wp-content/uploads/2021/08/air-fryer-paneer-tikka.jpg');

INSERT INTO restaurant_app_menuitem
(name, description, price, is_new, is_seasonal, image_url)
VALUES
('Gulab Jamun', 'Soft milk-solid dumplings soaked in sugar syrup.', 120, 0, 1, 'https://aartimadan.com/wp-content/uploads/2020/11/milk-powder-gulab-jamuns.jpg'),
('Rasgulla', 'Spongy cottage cheese balls in light sugar syrup.', 100, 0, 1, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTseOTMOPjrpmrEfq-eCo7lw09-vpvMxRHrpg&s'),
('Jalebi', 'Crispy, syrupy coils made from fermented batter.', 90, 0, 1, 'https://static.toiimg.com/photo/53099699.cms'),
('Kaju Katli', 'Delicate diamond-shaped cashew fudge.', 200, 1, 0, 'https://static.toiimg.com/thumb/55048826.cms?imgsize=392932&width=800&height=800'),
('Ladoo', 'Sweet round balls made with gram flour and sugar.', 80, 0, 1, 'https://sangamsweets.in/cdn/shop/files/BesanLadduNew.webp?v=1745229887&width=416'),
('Barfi', 'Fudgy sweet made from condensed milk and sugar.', 150, 1, 0, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT0IwGiWGVciJaLh2k8FiF7TInV4kJyJvJ_cQ&s'),
('Ras Malai', 'Soft cheese patties soaked in cardamom-flavored milk.', 180, 1, 1, 'https://instamart-media-assets.swiggy.com/swiggy/image/upload/fl_lossy,f_auto,q_auto,h_960,w_960//InstamartAssets/rasmalai%20(1).webp?updatedAt=1727156174218'),
('Mysore Pak', 'Rich, buttery sweet made from gram flour and ghee.', 170, 0, 0, 'https://www.shreemithai.com/cdn/shop/products/spl-mysore-pak-206182.jpg?v=1707820107&width=800'),
('Peda', 'Sweet milk fudge flavored with cardamom.', 130, 0, 0, 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEiBxVIkf7n4qD6_qnFgQWuoFjVOdf9XaSpmlLTTEjZok9v5T4wihzS-9joh8N0-itZsFSDPkLTtnSjkSUEU16R6JultnUcdNkXlyf5TD-ofJbrr6QuRvT3b_DAWIut0BLs-Kj4Pl8fo6S_g/w1200-h630-p-k-no-nu/Malai_Peda_2.jpg'),
('Balushahi', 'Flaky deep-fried sweet soaked in sugar syrup.', 140, 0, 0, 'https://i.ytimg.com/vi/AjOsi6AKXJ0/maxresdefault.jpg');

INSERT INTO restaurant_app_menuitem
(name, description, price, is_new, is_seasonal, image_url)
VALUES
('Mango Lassi', 'Refreshing yogurt-based mango drink.', 100, 1, 1, 'https://lentillovingfamily.com/wp-content/uploads/2025/05/mango-lassi-2.jpg'),
('Masala Chai', 'Traditional Indian spiced tea.', 50, 0, 1, 'https://masalaandchai.com/wp-content/uploads/2021/07/Masala-Chai-Featured.jpg'),
('Coconut Water', 'Fresh coconut water served chilled.', 60, 0, 1, 'https://www.mycocomama.com/cdn/shop/articles/The_Ultimate_Summer_Drink_How_to_Make_the_Perfect_Coconut_Water_Lemonade_1500_x_1000_pxl_4dfff81e-3d21-4fdf-8b5e-fc56f3965183.png?v=1684214188'),
('Cold Coffee', 'Iced coffee with milk and sugar.', 90, 1, 0, 'https://mytastycurry.com/wp-content/uploads/2020/04/Cafe-style-cold-coffee-with-icecream.jpg'),
('Nimbu Pani', 'Indian style lemonade with fresh lime and mint.', 40, 0, 1, 'https://www.cookwithmanali.com/wp-content/uploads/2022/06/Nimbu-Paani.jpg');

INSERT INTO restaurant_app_menuitem
(name, description, price, is_new, is_seasonal, image_url)
VALUES
('Chocolate Fudge Cake', 'Rich chocolate cake topped with fudge.', 250, 1, 0, 'https://liliyum.com/cdn/shop/files/chocolatefudgecake_2400x.jpg?v=1687780285'),
('Vanilla Ice Cream', 'Classic creamy vanilla ice cream.', 120, 0, 1, 'https://www.smalltownwoman.com/wp-content/uploads/2020/06/Vanilla-Ice-Cream-Recipe-Card.jpg'),
('Strawberry Cheesecake', 'Soft cheesecake with strawberry topping.', 300, 1, 0, 'https://wishesndishes.com/images/2021/04/New-York-Style-Strawberery-Cheesecake-Recipe-5TEST-545x819.jpg'),
('Mango Sorbet', 'Refreshing mango-flavored ice cream.', 150, 0, 1, 'https://www.connoisseurusveg.com/wp-content/uploads/2025/07/mango-sorbet-6.jpg'),
('Black Forest Cake', 'Chocolate sponge cake with cherries and cream.', 280, 1, 0, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSfASxaR5yaImnEtXIMMCdFamnl1oZiK6MVGg&s');




INSERT INTO restaurant_app_menuitem
(name, description, price, is_new, is_seasonal, image_url)
VALUES
('Veg Spring Roll', 'Crispy rolls stuffed with vegetables.', 150, 0, 1, 'https://media.istockphoto.com/id/486940812/photo/baked-spring-rolls-with-deep-vegetables-and-rice.jpg?s=612x612&w=0&k=20&c=rQ5NCxvLHt8zhO3oXFCU8QCfoVG_94jKTMWjti05Bso='),
('Chicken 65', 'Spicy deep-fried chicken bites.', 300, 1, 0, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQfE36sXgx0UurC8aGJP0ACTDrdR7akqoEXTQ&s'),
('Hara Bhara Kabab', 'Spinach and peas patties lightly fried.', 180, 0, 1, 'https://www.cookclickndevour.com/wp-content/uploads/2016/05/hara-bhara-kabab-recipe-1.jpg'),
('Aloo Tikki', 'Pan-fried potato patties served with chutney.', 100, 0, 1, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRjmVGYs6uuPoMwod2QaWaT8kCQqMaDZGym9w&s');

INSERT INTO restaurant_app_menuitem
(name, description, price, is_new, is_seasonal, image_url)
VALUES

('Chicken Manchurian', 'Spicy fried chicken in tangy Manchurian sauce.', 300, 1, 0, 'https://www.chilitochoc.com/wp-content/uploads/2024/11/chicken-manchurian-with-bell-peppers.jpg'),
('Veg Fried Rice', 'Stir-fried rice with vegetables and soy sauce.', 180, 0, 1, 'https://media.istockphoto.com/id/507155407/photo/healthy-homemade-fried-rice.jpg?s=612x612&w=0&k=20&c=WvNGk-7iwrBmsXH1QrrT7vaCTuB2Nij57mQey0VMohU='),
('Chicken Fried Rice', 'Fried rice with tender chicken pieces.', 220, 1, 0, 'https://www.averiecooks.com/wp-content/uploads/2025/03/chickenfriedrice-9-640x853.jpg'),
('Hakka Noodles', 'Soft noodles stir-fried with vegetables and sauces.', 200, 0, 1, 'https://www.ohmyveg.co.uk/wp-content/webp-express/webp-images/uploads/2024/08/hakka-noodles-2-2-900x1200.jpg.webp'),
('Chili Paneer', 'Fried paneer cubes tossed in spicy chili sauce.', 250, 1, 0, 'https://www.cookclickndevour.com/wp-content/uploads/2016/05/chilli-paneer-recipe-1.jpg'),
('Gobi Manchurian', 'Crispy cauliflower in tangy Manchurian sauce.', 200, 0, 1, 'https://images.immediate.co.uk/production/volatile/sites/30/2024/09/GobiManchurian-ad8498d.jpg?quality=90&resize=708,643'),
('Schezwan Chicken', 'Spicy chicken cooked in Schezwan sauce.', 320, 1, 0, 'https://www.sharmispassions.com/wp-content/uploads/2023/06/SchezwanChicken1-500x500.jpg'),
('Corn Chilli', 'Sweet corn tossed with bell peppers in chili sauce.', 180, 0, 1, 'https://www.kuchpakrahahai.in/wp-content/uploads/2021/09/Crispy-Corn-Recipe.jpg'),
('Veg Spring Bowl', 'Mixed vegetables sautéed with soy and garlic.', 160, 0, 1, 'https://www.crowdedkitchen.com/wp-content/uploads/2020/08/spring-roll-bowls.jpg');


-- 10 Indian Main/Course Items
INSERT INTO restaurant_app_menuitem
(name, description, price, is_new, is_seasonal, image_url)
VALUES
('Dal Tadka', 'Lentils cooked with spices and tempered with ghee and garlic.', 180, 0, 0, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR4kLMn_YJz4DEPNat_gUTF_QWOxqKiIRWMQw&s'),
('Chawal (Steamed Rice)', 'Soft and fluffy steamed basmati rice.', 80, 0, 0, 'https://www.indianhealthyrecipes.com/wp-content/uploads/2023/07/basmati-rice-recipe.webp'),
('Mixed Vegetable Curry', 'Seasonal vegetables cooked in aromatic spices.', 200, 0, 1, 'https://savoryspin.com/wp-content/uploads/2023/10/Creamy-Vegetable-Curry-With-Frozen-Vegetables.jpg'),
('Rajma Masala', 'Kidney beans simmered in a rich tomato gravy.', 220, 0, 0, 'https://binjalsvegkitchen.com/wp-content/uploads/2015/05/Rajma-Masala-H1.jpg'),
('Chole', 'Spicy chickpeas curry with onion-tomato base.', 200, 0, 0, 'https://www.solara.in/cdn/shop/articles/Chole_curry.jpg?v=1711521756&width=2048'),
('Butter Naan', 'Soft Indian flatbread with butter.', 50, 1, 0, 'https://foodess.com/wp-content/uploads/2023/02/Butter-Naan-2.jpg'),
('Tandoori Roti', 'Whole wheat flatbread cooked in tandoor.', 40, 1, 0, 'https://www.shutterstock.com/image-photo/tandoori-roti-traditional-indian-flatbread-260nw-2280405307.jpg'),
('Paneer Butter Masala', 'Soft paneer cubes in rich and creamy tomato sauce.', 250, 1, 0, 'https://www.indianhealthyrecipes.com/wp-content/uploads/2023/07/paneer-butter-masala-recipe.jpg'),
('Jeera Rice', 'Basmati rice tempered with cumin seeds.', 100, 0, 0, 'https://www.indianhealthyrecipes.com/wp-content/uploads/2022/12/jeera-rice-recipe.webp'),
('Aloo Gobi', 'Potato and cauliflower cooked with Indian spices.', 180, 0, 1, 'https://www.chilipeppermadness.com/wp-content/uploads/2022/04/Aloo-Gobi-Recipe1.jpg');




















INSERT INTO restaurant_app_menuitem 
(name, description, price, is_new, is_seasonal, image_url)
VALUES
('Pav Bhaji', 'Spicy mashed vegetable curry served with buttered pav.', 120, 1, 0, 'https://www.cookwithmanali.com/wp-content/uploads/2018/05/Best-Pav-Bhaji-Recipe-500x375.jpg '),
('Idli Sambhar', 'Soft steamed idlis served with hot sambhar and coconut chutney.', 100, 1, 0, ' https://bluenilekitchen.com/wp-content/uploads/2024/06/IdliSambarWebsite.jpg'),
('Creamy Pasta', 'Delicious pasta cooked in creamy white sauce.', 180, 1, 0, ' https://www.sharmispassions.com/wp-content/uploads/2020/03/WhiteSaucePasta7.jpg'),
('Vegetable Soup', 'Light and healthy soup prepared with fresh vegetables.', 90, 1, 0, ' https://www.inspiredtaste.net/wp-content/uploads/2018/10/Homemade-Vegetable-Soup-Recipe-2-1200.jpg'),
('Dhokla', 'Soft and fluffy Gujarati dhokla tempered with mustard and curry leaves.', 80, 1, 0, ' https://images.news18.com/ibnlive/uploads/2025/08/image-2025-07-305a7d67cd755b293afd523d8bce287c.jpg-2025-08-ca06c24d9debaf4a9db5d8b7ce08bd16.png');



-- Insert testimonials with created_at
INSERT INTO restaurant_app_testimonial
(name, photo, comment, created_at)
VALUES
('Rahul Sharma', 'https://randomuser.me/api/portraits/men/1.jpg', 'Amazing food and cozy ambience! Loved it.', NOW()),
('Anita Verma', 'https://randomuser.me/api/portraits/women/2.jpg', 'The service was excellent and the desserts were heavenly.', NOW()),
('Siddharth Singh', 'https://randomuser.me/api/portraits/men/3.jpg', 'Great experience! Will visit again with friends.', NOW());




-- Insert reservations with created_at
INSERT INTO restaurant_app_reservation
(name, phone, email, person, reservation_date, reservation_time, special_request, created_at)
VALUES
('Rahul Sharma', '+911234567890', 'rahul@example.com', '2 Person', '2025-12-15', '07:00 pm', 'Window seat preferred', NOW()),
('Anita Verma', '+919876543210', 'anita@example.com', '4 Person', '2025-12-16', '08:00 pm', 'Birthday celebration', NOW()),
('Siddharth Singh', '+911122334455', 'siddharth@example.com', NULL, '2025-12-17', NULL, NULL, NOW());



INSERT INTO restaurant_app_customer(name, email, password,created_at)
VALUES 
('Mahak Raitani', 'mahak@gmail.com', '123456',NOW()),
('Aditi Sharma', 'aditi@gmail.com', 'password123',NOW());



-- Insert testing
INSERT INTO restaurant_app_menuitem
(name, description, price, is_new, is_seasonal, image_url)
VALUES
('Full English Breakfast', 'Traditional English breakfast with eggs, bacon, sausage, beans, mushrooms, and toast.', 350, 1, 0, 'https://th.bing.com/th/id/OIP.366JI0LUop0agThuBj4jaQHaE8?w=274&h=183&c=7&r=0&o=7&dpr=1.1&pid=1.7&rm=3.jpg'),
('Eggs Benedict', 'Poached eggs served on toasted English muffins with ham and hollandaise sauce.', 300, 0, 0, 'https://th.bing.com/th/id/OIP._s6LSG-7okHfXKvGc9XqmgHaJQ?w=202&h=253&c=7&r=0&o=7&dpr=1.1&pid=1.7&rm=3.jpg'),
('Pancakes with Maple Syrup', 'Fluffy pancakes served with maple syrup and fresh berries.', 250, 1, 1, 'https://iowagirleats.com/wp-content/uploads/2020/04/Perfect-Gluten-Free-Pancakes-NEW-iowagirleats-01.jpg'),
('Avocado Toast', 'Sourdough toast topped with mashed avocado, cherry tomatoes, and poached egg.', 280, 0, 1, 'https://tse3.mm.bing.net/th/id/OIP.tq_10MZG4nq-nn6tvH_umQHaLL?rs=1&pid=ImgDetMain&o=7&rm=3.jpg');

INSERT INTO restaurant_app_menuitem
(name, description, price, is_new, is_seasonal, image_url)
VALUES
('Bibimbap', 'Korean mixed rice with vegetables, beef, and a fried egg on top.', 400, 1, 0, 'https://th.bing.com/th/id/OIP.1RKxUFzlkTUK5Duzc2T4JAHaHa?w=193&h=194&c=7&r=0&o=7&dpr=1.1&pid=1.7&rm=3.jpg');

SELECT * FROM restaurant_app_customer;
SELECT * FROM restaurant_app_contactmessage;
SELECT * FROM restaurant_app_testimonial;
SELECT * FROM restaurant_app_reservation;
SELECT * FROM restaurant_app_menuitem;

DELETE FROM restaurant_app_testimonial
WHERE id = 2;

SELECT * FROM restaurant_app_customer WHERE name='Mahak';
DELETE FROM restaurant_app_reservation
WHERE id IN (2, 3);

DELETE FROM restaurant_app_contactmessage WHERE id > 0;

SELECT COUNT(*) FROM restaurant_app_customer;



DELETE FROM restaurant_app_contactmessage WHERE id > 0;
DELETE FROM restaurant_app_reservation WHERE id > 0;
DELETE FROM restaurant_app_customer WHERE id > 0;
DELETE FROM restaurant_app_testimonial WHERE id > 0;
