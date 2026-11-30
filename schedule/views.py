from django.shortcuts import render, redirect
from .models import Flight, Route, City

from django.views.generic.list import ListView

# Create your views here.

class FlightScheduleView(ListView):
    model = Flight
    template_name = "schedules.html"
    context_object_name = "flights"
    
    
    def get_queryset(self):  
        flightNumber = self.request.GET.get('flightnumber')
        Origin = self.request.GET.get('origin')
        Destination = self.request.GET.get('destination')
        date = self.request.GET.get('date')
        
        if (flightNumber and Origin and Destination and date):
        
            foundFlight = Flight.objects.filter(flightnumber=flightNumber)
            foundOrigin = foundFlight.filter(routeid__origin__cityname=Origin)
            foundDestination = foundOrigin.filter(routeid__destination__cityname=Destination)
            foundDate = foundDestination.filter(departure__date=date)
            
            for date in foundDate:
                duration = date.arrival - date.departure
                hours = duration.seconds // 3600
                minutes = (duration.seconds % 3600) // 60
                date.hours = hours
                date.minutes = minutes
      
            return foundDate
        
        else:
            return Flight.objects.none()
        