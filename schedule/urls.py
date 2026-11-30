from django.urls import path
from .views import FlightScheduleView

urlpatterns = [path("schedules", FlightScheduleView.as_view(), name="flight-schedules"),]

app_name = "schedule"