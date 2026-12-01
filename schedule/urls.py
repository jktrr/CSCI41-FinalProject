from django.urls import path
from . import views
from .views import *

urlpatterns = [
    path("schedules", FlightScheduleView.as_view(), name="flight-schedules"),
    path("", views.redir, name="redirect")
]

app_name = "schedule"
