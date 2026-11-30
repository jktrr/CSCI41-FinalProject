-- CSCI 41 Project Deliverable 2 
-- Group 18: Sahur / Magis Air
-- Matthew Raphael De Villa, Michelle Gillaine Guzman, Edward Francis Ibera, Francis Dave Montesa, John Kyrk Terrobias

CREATE TABLE city(
    CityCode CHAR(3)      PRIMARY KEY,
    CityName VARCHAR(100) NOT NULL
);

CREATE TABLE route(
    RouteID     CHAR(4) PRIMARY KEY,
    Origin      CHAR(3) NOT NULL,
    Destination CHAR(3) NOT NULL,
    FOREIGN KEY (Origin) REFERENCES city(CityCode) ON DELETE RESTRICT,
    FOREIGN KEY (Destination) REFERENCES city(CityCode) ON DELETE RESTRICT,
    UNIQUE (Origin, Destination),
    CHECK (Origin <> Destination)
);

CREATE TABLE flight(
    FlightID     SERIAL    PRIMARY KEY,
    FlightNumber CHAR(5)   NOT NULL CHECK (FlightNumber ~ '^MA[0-9]{3}$'),
    Departure    TIMESTAMP NOT NULL,
    Arrival      TIMESTAMP NOT NULL,
    RouteID      CHAR(4)   NOT NULL,
    FOREIGN KEY (RouteID) REFERENCES route(RouteID) ON DELETE RESTRICT,
    UNIQUE (FlightNumber, Departure),
    CHECK (Arrival > Departure)
);

CREATE TABLE crew(
    CrewID    SERIAL      PRIMARY KEY,
    LastName  VARCHAR(50) NOT NULL,
    FirstName VARCHAR(50) NOT NULL
);

CREATE TABLE crew_assignment(
    FlightID INT         NOT NULL,
    CrewID   INT         NOT NULL,
    Role     VARCHAR(20) NOT NULL CHECK (Role IN ('Pilot', 'First Officer', 'Flight Attendant')),
    PRIMARY KEY (FlightID, CrewID),
    FOREIGN KEY (FlightID) REFERENCES flight(FlightID) ON DELETE RESTRICT,
    FOREIGN KEY (CrewID) REFERENCES crew(CrewID) ON DELETE RESTRICT
);

CREATE TABLE passenger(
    PassengerID   SERIAL      PRIMARY KEY,
    LastName      VARCHAR(50) NOT NULL,
    FirstName     VARCHAR(50) NOT NULL,
    MiddleInitial CHAR(1),
    BirthDate     DATE        NOT NULL,
    Gender        VARCHAR(20) NOT NULL
);

CREATE TABLE booking(
    BookingID   SERIAL PRIMARY KEY,
    BookingDate DATE   NOT NULL DEFAULT CURRENT_DATE,
    PassengerID INT    NOT NULL,
    FOREIGN KEY (PassengerID) REFERENCES passenger(PassengerID) ON DELETE RESTRICT
);

CREATE TABLE itinerary(
    ItineraryID  SERIAL        PRIMARY KEY,
    CostOfFlight NUMERIC(10,2) NOT NULL CHECK (CostOfFlight > 0),
    BookingID    INT           NOT NULL,
    FlightID     INT           NOT NULL,
    FOREIGN KEY (BookingID) REFERENCES booking(BookingID) ON DELETE RESTRICT,
    FOREIGN KEY (FlightID) REFERENCES flight(FlightID) ON DELETE RESTRICT,
    UNIQUE (BookingID, FlightID)
);

CREATE TABLE additional_item(
    AdditionalItemID SERIAL        PRIMARY KEY,
    Description      VARCHAR(100)  NOT NULL UNIQUE,
    UnitPrice        NUMERIC(10,2) NOT NULL CHECK (UnitPrice >= 0)
);

CREATE TABLE booking_item(
    BookingItemID    SERIAL        PRIMARY KEY,
    Quantity         INT           NOT NULL CHECK (Quantity > 0),
    Cost             NUMERIC(10,2) NOT NULL CHECK (Cost >= 0),
    BookingID        INT           NOT NULL,
    AdditionalItemID INT           NOT NULL,
    FOREIGN KEY (BookingID) REFERENCES booking(BookingID) ON DELETE RESTRICT,
    FOREIGN KEY (AdditionalItemID) REFERENCES additional_item(AdditionalItemID) ON DELETE RESTRICT,
    UNIQUE (BookingID, AdditionalItemID)
);

