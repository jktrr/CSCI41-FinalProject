from django.contrib import admin

from .models import Flight, Route


class RouteAdmin(admin.ModelAdmin):
    model = Route
    search_fields = ('routeid', 'origin', 'destination',)
    list_display = ('routeid', 'origin', 'destination',)
    list_filter = ('origin', 'destination',)


class FlightAdmin(admin.ModelAdmin):
    model = Flight
    search_fields = ('flightnumber', 'departure', 'arrival',)
    list_display = ('flightid', 'flightnumber', 'departure', 'arrival', 'routeid',)
    list_filter = ('departure', 'arrival',)


admin.site.register(Route, RouteAdmin)
admin.site.register(Flight, FlightAdmin)
