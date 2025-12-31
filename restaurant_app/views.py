from django.contrib.auth.models import User
from django.contrib.auth import login
from django.shortcuts import redirect, render
from django.http import JsonResponse
from .models import ContactMessage, Customer, MenuItem, Reservation, Testimonial  

def index(request):
    return render(request, 'restaurant_app/home.html')

# About page
def about(request):
    return render(request, 'restaurant_app/about.html')

def about_details(request):
    return render(request, 'restaurant_app/about_details.html')

# Booking page
def booking(request):
    return render(request, 'restaurant_app/booking.html')

def checkout(request):
    return render(request, 'restaurant_app/checkout.html')

# Menu page view
def menu(request):    
    menu_items = MenuItem.objects.all()  # get all menu items from MySQL
    return render(request, 'restaurant_app/menu.html', {'menu_items': menu_items})

def reservation_submit(request):
    if request.method == "POST":
        Reservation.objects.create(
            name=request.POST.get("name"),
            phone=request.POST.get("phone"),
            email=request.POST.get("email"),
            person=request.POST.get("person"),
            reservation_date=request.POST.get("reservation_date"),
            reservation_time=request.POST.get("reservation_time"),
            special_request=request.POST.get("special_request"),
        )
        return JsonResponse({'status': 'success'})
    return JsonResponse({'status': 'error'})

def feedback(request):
    if request.method == 'POST':
        name = request.POST.get('name')
        comment = request.POST.get('comment')
        photo = request.FILES.get('photo')

        Testimonial.objects.create(
            name=name,
            comment=comment,
            photo=photo
        )
        return JsonResponse({'status': 'success'})

    return JsonResponse({'status': 'invalid'})

def contact(request):
    if request.method == "POST":
        name = request.POST.get("name")
        email = request.POST.get("email")
        message = request.POST.get("message")
        
        # Save to database
        ContactMessage.objects.create(name=name, email=email, message=message)
        
        return JsonResponse({'status': 'success'})

    return render(request, 'restaurant_app/contact.html')



def signup(request):
    if request.method == 'POST':
        name = request.POST.get('name')
        email = request.POST.get('email')
        password = request.POST.get('password')

        # Check email exists
        if Customer.objects.filter(email=email).exists():
            return JsonResponse({
                'status': 'error',
                'message': '❌ Email already exists!'
            })

        # Save customer
        Customer.objects.create(
            name=name,
            email=email,
            password=password   # ⚠ plain text (see note below)
        )

        return JsonResponse({
            'status': 'success',
            'message':f'🎉 Welcome {name}! 🍽️ You are now part of Golden Bites!'
        })

    return JsonResponse({
        'status': 'error',
        'message': 'Invalid request'
    })






def add_to_cart(request):
    if request.method == 'POST':
        item_id = str(request.POST.get('item_id'))
        quantity = int(request.POST.get('quantity', 1))

        # Get current cart from session
        cart = request.session.get('cart', {})

        # Add or update quantity
        if item_id in cart:
            cart[item_id] += quantity
        else:
            cart[item_id] = quantity

        # Save back to session
        request.session['cart'] = cart

        # Total items count
        cart_count = sum(cart.values())

        # Optional: get item name for toast
        try:
            item = MenuItem.objects.get(id=item_id)
            item_name = item.name
        except MenuItem.DoesNotExist:
            item_name = "Item"

        return JsonResponse({
            "status": "success",
            "cart_count": cart_count,
            "item_name": item_name
        })

    return JsonResponse({"status": "error"})


