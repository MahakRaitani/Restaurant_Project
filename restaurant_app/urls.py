from django.urls import path
from . import views

urlpatterns = [
    path('', views.index, name='home'),
    path('home/', views.index, name='home_alt'),

    # Existing pages
    path('about-details/', views.about_details, name='about_details'),
    path('menu/', views.menu, name='menu'),
    path('contact/', views.contact, name='contact'),
    path('booking/', views.booking, name='booking'),
    path('checkout/', views.checkout, name='checkout'),

    # User authentication
    path('signup/', views.signup, name='signup'),

     path('feedback/', views.feedback, name='feedback'),

    # Booking submission
    path('submit/', views.reservation_submit, name='reservation_submit'),
]
