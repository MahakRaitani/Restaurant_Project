# Register your models here.
from django.contrib import admin
from .models import ContactMessage, Customer, MenuItem, Reservation, Testimonial



admin.site.site_header = "Restaurant Management Admin"
admin.site.site_title = "Restaurant Admin Portal"
admin.site.index_title = "Welcome to Restaurant Admin"



admin.site.register(MenuItem)
admin.site.register(Testimonial)
admin.site.register(Reservation)
admin.site.register(Customer)
admin.site.register(ContactMessage)