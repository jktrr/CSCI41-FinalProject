# This is an auto-generated Django model module.
# You'll have to do the following manually to clean this up:
#   * Rearrange models' order
#   * Make sure each model has one field with primary_key=True
#   * Make sure each ForeignKey and OneToOneField has `on_delete` set to the desired behavior
#   * Remove `managed = False` lines if you wish to allow Django to create, modify, and delete the table
# Feel free to rename the models, but don't rename db_table values or field names.
from django.db import models


class AdditionalItem(models.Model):
    additionalitemid = models.AutoField(primary_key=True)
    description = models.CharField(unique=True, max_length=100)
    unitprice = models.DecimalField(max_digits=10, decimal_places=2)

    class Meta:
        managed = False
        db_table = 'additional_item'


class Booking(models.Model):
    bookingid = models.AutoField(primary_key=True)
    bookingdate = models.DateField()
    passengerid = models.ForeignKey('Passenger', models.DO_NOTHING, db_column='passengerid')

    class Meta:
        managed = False
        db_table = 'booking'


class BookingItem(models.Model):
    bookingitemid = models.AutoField(primary_key=True)
    quantity = models.IntegerField()
    cost = models.DecimalField(max_digits=10, decimal_places=2)
    bookingid = models.ForeignKey(Booking, models.DO_NOTHING, db_column='bookingid')
    additionalitemid = models.ForeignKey(AdditionalItem, models.DO_NOTHING, db_column='additionalitemid')

    class Meta:
        managed = False
        db_table = 'booking_item'
        unique_together = (('bookingid', 'additionalitemid'),)


class City(models.Model):
    citycode = models.CharField(primary_key=True, max_length=3)
    cityname = models.CharField(max_length=100)

    class Meta:
        managed = False
        db_table = 'city'


class Crew(models.Model):
    crewid = models.AutoField(primary_key=True)
    lastname = models.CharField(max_length=50)
    firstname = models.CharField(max_length=50)

    class Meta:
        managed = False
        db_table = 'crew'


class CrewAssignment(models.Model):
    pk = models.CompositePrimaryKey('flightid', 'crewid')
    flightid = models.ForeignKey('Flight', models.DO_NOTHING, db_column='flightid')
    crewid = models.ForeignKey(Crew, models.DO_NOTHING, db_column='crewid')
    role = models.CharField(max_length=20)

    class Meta:
        managed = False
        db_table = 'crew_assignment'


class Flight(models.Model):
    flightid = models.AutoField(primary_key=True)
    flightnumber = models.CharField(max_length=5)
    departure = models.DateTimeField()
    arrival = models.DateTimeField()
    routeid = models.ForeignKey('Route', models.DO_NOTHING, db_column='routeid')

    class Meta:
        managed = False
        db_table = 'flight'
        unique_together = (('flightnumber', 'departure'),)


class Itinerary(models.Model):
    itineraryid = models.AutoField(primary_key=True)
    costofflight = models.DecimalField(max_digits=10, decimal_places=2)
    bookingid = models.ForeignKey(Booking, models.DO_NOTHING, db_column='bookingid')
    flightid = models.ForeignKey(Flight, models.DO_NOTHING, db_column='flightid')

    class Meta:
        managed = False
        db_table = 'itinerary'
        unique_together = (('bookingid', 'flightid'),)


class Passenger(models.Model):
    passengerid = models.AutoField(primary_key=True)
    lastname = models.CharField(max_length=50)
    firstname = models.CharField(max_length=50)
    middleinitial = models.CharField(max_length=1, blank=True, null=True)
    birthdate = models.DateField()
    gender = models.CharField(max_length=20)

    class Meta:
        managed = False
        db_table = 'passenger'


class Route(models.Model):
    routeid = models.CharField(primary_key=True, max_length=4)
    origin = models.ForeignKey(City, models.DO_NOTHING, db_column='origin')
    destination = models.ForeignKey(City, models.DO_NOTHING, db_column='destination', related_name='route_destination_set')

    class Meta:
        managed = False
        db_table = 'route'
        unique_together = (('origin', 'destination'),)
