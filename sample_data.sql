-- CSCI 41 Project Deliverable 2 
-- Group 18: Sahur / Magis Air
-- Matthew Raphael De Villa, Michelle Gillaine Guzman, Edward Francis Ibera, Francis Dave Montesa, John Kyrk Terrobias

-- CITY (BKK has no routes yet: a city can exist without routes)
INSERT INTO city (CityCode, CityName)
VALUES ('MNL', 'Manila');
INSERT INTO city (CityCode, CityName)
VALUES ('SIN', 'Singapore');
INSERT INTO city (CityCode, CityName)
VALUES ('HKG', 'Hong Kong');
INSERT INTO city (CityCode, CityName)
VALUES ('TPE', 'Taipei');
INSERT INTO city (CityCode, CityName)
VALUES ('BKK', 'Bangkok');

-- ROUTE (directional)
INSERT INTO route (RouteID, Origin, Destination)
VALUES ('R001', 'MNL', 'SIN');
INSERT INTO route (RouteID, Origin, Destination)
VALUES ('R002', 'SIN', 'MNL');
INSERT INTO route (RouteID, Origin, Destination)
VALUES ('R003', 'MNL', 'HKG');
INSERT INTO route (RouteID, Origin, Destination)
VALUES ('R004', 'HKG', 'MNL');
INSERT INTO route (RouteID, Origin, Destination)
VALUES ('R005', 'MNL', 'TPE');
INSERT INTO route (RouteID, Origin, Destination)
VALUES ('R006', 'TPE', 'MNL');

-- FLIGHT (FlightID 1-6; MA800 takes 3 hr 30 min, MA801 3 hr 15 min, MA820 arrives the next day)
INSERT INTO flight (FlightNumber, Departure, Arrival, RouteID)
VALUES ('MA800', '2026-12-10 08:00', '2026-12-10 11:30', 'R001');
INSERT INTO flight (FlightNumber, Departure, Arrival, RouteID)
VALUES ('MA801', '2026-12-17 13:00', '2026-12-17 16:15', 'R002');
INSERT INTO flight (FlightNumber, Departure, Arrival, RouteID)
VALUES ('MA810', '2026-12-10 09:30', '2026-12-10 12:00', 'R003');
INSERT INTO flight (FlightNumber, Departure, Arrival, RouteID)
VALUES ('MA811', '2026-12-12 14:00', '2026-12-12 16:30', 'R004');
INSERT INTO flight (FlightNumber, Departure, Arrival, RouteID)
VALUES ('MA820', '2026-12-11 23:30', '2026-12-12 02:05', 'R005');
INSERT INTO flight (FlightNumber, Departure, Arrival, RouteID)
VALUES ('MA821', '2026-12-14 10:00', '2026-12-14 12:35', 'R006');

-- CREW (CrewID 1-7; crew 7 is newly hired and has no assignment yet)
INSERT INTO crew (LastName, FirstName)
VALUES ('De Villa', 'Matthew Raphael');
INSERT INTO crew (LastName, FirstName)
VALUES ('Guzman', 'Michelle Gillaine');
INSERT INTO crew (LastName, FirstName)
VALUES ('Ibera', 'Edward Francis');
INSERT INTO crew (LastName, FirstName)
VALUES ('Montesa', 'Francis Dave');
INSERT INTO crew (LastName, FirstName)
VALUES ('Terrobias', 'John Kryk');
INSERT INTO crew (LastName, FirstName)
VALUES ('Erivo', 'Cynthia');
INSERT INTO crew (LastName, FirstName)
VALUES ('Grande', 'Ariana');     

-- CREW_ASSIGNMENT (flights 5 and 6 have no crew yet)
INSERT INTO crew_assignment (FlightID, CrewID, Role)
VALUES (1, 1, 'Pilot');
INSERT INTO crew_assignment (FlightID, CrewID, Role)
VALUES (1, 2, 'First Officer');
INSERT INTO crew_assignment (FlightID, CrewID, Role)
VALUES (1, 3, 'Flight Attendant');
INSERT INTO crew_assignment (FlightID, CrewID, Role)
VALUES (2, 1, 'Pilot');
INSERT INTO crew_assignment (FlightID, CrewID, Role)
VALUES (2, 2, 'First Officer');
INSERT INTO crew_assignment (FlightID, CrewID, Role)
VALUES (2, 3, 'Flight Attendant');
INSERT INTO crew_assignment (FlightID, CrewID, Role)
VALUES (3, 4, 'Pilot');
INSERT INTO crew_assignment (FlightID, CrewID, Role)
VALUES (3, 5, 'First Officer');
INSERT INTO crew_assignment (FlightID, CrewID, Role)
VALUES (3, 6, 'Flight Attendant');
INSERT INTO crew_assignment (FlightID, CrewID, Role)
VALUES (4, 4, 'Pilot');
INSERT INTO crew_assignment (FlightID, CrewID, Role)
VALUES (4, 5, 'First Officer');

-- PASSENGER (PassengerID 1-5; every passenger has at least one booking)
INSERT INTO passenger (LastName, FirstName, MiddleInitial, BirthDate, Gender)
VALUES ('Thropp',  'Elphaba',  'C',  '1993-06-26', 'Female');
INSERT INTO passenger (LastName, FirstName, MiddleInitial, BirthDate, Gender)
VALUES ('Upland',   'Galinda', 'L',  '1987-01-08', 'Female');
INSERT INTO passenger (LastName, FirstName, MiddleInitial, BirthDate, Gender)
VALUES ('Tigelaar', 'Fiyero',   NULL, '1988-04-25', 'Male');
INSERT INTO passenger (LastName, FirstName, MiddleInitial, BirthDate, Gender)
VALUES ('Thropp', 'Nessarose',  'P',  '2000-08-28', 'Female');
INSERT INTO passenger (LastName, FirstName, MiddleInitial, BirthDate, Gender)
VALUES ('Woodsman', 'Boq', 'D',  '1992-06-02', 'Male');

-- BOOKING (BookingID 1-6)
INSERT INTO booking (BookingDate, PassengerID)
VALUES ('2026-11-02', 1);
INSERT INTO booking (BookingDate, PassengerID)
VALUES ('2026-11-05', 2);
INSERT INTO booking (BookingDate, PassengerID)
VALUES ('2026-11-08', 3);
INSERT INTO booking (BookingDate, PassengerID)
VALUES ('2026-11-12', 4);
INSERT INTO booking (BookingDate, PassengerID)
VALUES ('2026-11-15', 5);
INSERT INTO booking (BookingDate, PassengerID)
VALUES ('2026-11-20', 1);

-- ITINERARY (CostOfFlight is the price charged at the time of booking:
-- flight 4 cost 3100.00 on booking 3 and 3250.00 on booking 6)
INSERT INTO itinerary (CostOfFlight, BookingID, FlightID)
VALUES (4276.00, 1, 1);
INSERT INTO itinerary (CostOfFlight, BookingID, FlightID)
VALUES (2088.00, 1, 2);
INSERT INTO itinerary (CostOfFlight, BookingID, FlightID)
VALUES (3150.00, 2, 3);
INSERT INTO itinerary (CostOfFlight, BookingID, FlightID)
VALUES (3150.00, 3, 3);
INSERT INTO itinerary (CostOfFlight, BookingID, FlightID)
VALUES (3100.00, 3, 4);
INSERT INTO itinerary (CostOfFlight, BookingID, FlightID)
VALUES (3480.00, 4, 5);
INSERT INTO itinerary (CostOfFlight, BookingID, FlightID)
VALUES (3395.00, 5, 6);
INSERT INTO itinerary (CostOfFlight, BookingID, FlightID)
VALUES (3250.00, 6, 4);

-- ADDITIONAL_ITEM (AdditionalItemID 1-5)
INSERT INTO additional_item (Description, UnitPrice)
VALUES ('Extra baggage allowance', 500.00);
INSERT INTO additional_item (Description, UnitPrice)
VALUES ('Travel insurance', 600.00);
INSERT INTO additional_item (Description, UnitPrice)
VALUES ('Terminal fee', 550.00);
INSERT INTO additional_item (Description, UnitPrice)
VALUES ('Priority boarding', 200.00);
INSERT INTO additional_item (Description, UnitPrice)
VALUES ('Seat selection', 300.00);

-- BOOKING_ITEM (Cost = Quantity x UnitPrice)
INSERT INTO booking_item (Quantity, Cost, BookingID, AdditionalItemID)
VALUES (2, 1000.00, 1, 1);
INSERT INTO booking_item (Quantity, Cost, BookingID, AdditionalItemID)
VALUES (1, 600.00, 1, 2);
INSERT INTO booking_item (Quantity, Cost, BookingID, AdditionalItemID)
VALUES (1, 550.00, 2, 3);
INSERT INTO booking_item (Quantity, Cost, BookingID, AdditionalItemID)
VALUES (1, 500.00, 4, 1);
INSERT INTO booking_item (Quantity, Cost, BookingID, AdditionalItemID)
VALUES (1, 600.00, 5, 2);
INSERT INTO booking_item (Quantity, Cost, BookingID, AdditionalItemID)
VALUES (1, 300.00, 6, 5);

