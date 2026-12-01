from django.urls import path
from . import views
from .views import *

urlpatterns = [
    path("schedules", FlightScheduleView.as_view(), name="flight-schedules"),
    path("home", views.home, name="home"),
    path("", views.redir, name="redirect")
]

app_name = "schedule"
