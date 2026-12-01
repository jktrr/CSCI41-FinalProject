from django.shortcuts import render, redirect
from .models import Flight, Route, City

from django.views.generic.list import ListView

# Create your views here.


def redir(request):
    return redirect('/home')


def home(request):
    return render(request, 'home.html')


class FlightScheduleView(ListView):
    model = Flight
    template_name = "schedules.html"
    context_object_name = "flights"

    def get_queryset(self):
        flightNumber = self.request.GET.get('flightnumber')
        Origin = self.request.GET.get('origin')
        Destination = self.request.GET.get('destination')
        date = self.request.GET.get('date')

        foundFlights = Flight.objects.all()

        if (flightNumber):
            foundFlights = foundFlights.filter(flightnumber=flightNumber)

        if (Origin):
            foundFlights = foundFlights.filter(
                routeid__origin__cityname=Origin)

        if (Destination):
            foundFlights = foundFlights.filter(
                routeid__destination__cityname=Destination)

        if (date):
            foundFlights = foundFlights.filter(departure__date=date)

        for date in foundFlights:
            duration = date.arrival - date.departure
            hours = duration.seconds // 3600
            minutes = (duration.seconds % 3600) // 60
            date.hours = hours
            date.minutes = minutes

        return foundFlights
