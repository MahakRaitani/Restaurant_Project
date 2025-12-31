from django.db import models


# ==============================
# MENU ITEM MODEL
# ==============================
class MenuItem(models.Model):
    name = models.CharField(max_length=100)
    description = models.TextField()
    price = models.DecimalField(max_digits=6, decimal_places=2)

    # Image options
    # image = models.ImageField(upload_to='menu_images/')
    image_url = models.CharField(max_length=255, blank=True)

    # Tags
    is_seasonal = models.BooleanField(default=False)
    is_new = models.BooleanField(default=False)

    def __str__(self):
        return self.name


# ==============================
# CUSTOMER TESTIMONIAL MODEL
# ==============================
class Testimonial(models.Model):
    name = models.CharField(max_length=100)
    photo = models.ImageField(upload_to='testimonials/')
    comment = models.TextField()
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return self.name


# ==============================
# RESERVATION MODEL
# ==============================
class Reservation(models.Model):
    name = models.CharField(max_length=100)
    phone = models.CharField(max_length=15)
    email = models.EmailField()

    person = models.CharField(max_length=20, blank=True, null=True)
    reservation_date = models.DateField()
    reservation_time = models.CharField(max_length=20, blank=True, null=True)

    special_request = models.TextField(blank=True, null=True)
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f"{self.name} - {self.reservation_date} {self.reservation_time}"


# ==============================
# CUSTOMER ACCOUNT MODEL
# ==============================
class Customer(models.Model):
    name = models.CharField(max_length=100)
    email = models.EmailField(unique=True)
    password = models.CharField(max_length=255)
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return self.email


# ==============================
# CONTACT MESSAGE MODEL
# ==============================
class ContactMessage(models.Model):
    name = models.CharField(max_length=100)
    email = models.EmailField()
    message = models.TextField()
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f"{self.name} - {self.email}"

