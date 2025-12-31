| Topic           | Summary                                                                |
| --------------- | ---------------------------------------------------------------------- |
| HTML            | HTML is used to structure the content of a web page.                   |
| Role in Project | Used to create pages like Home, Menu, Contact, Booking, Signup, Login. |
| Elements        | HTML elements consist of tags like `<div>`, `<form>`, `<input>`.       |
| Forms           | HTML forms collect user input for booking, signup, and contact.        |
| Links           | `<a>` tag is used for page navigation.                                 |
| Images          | `<img>` tag is used to display images from static folder.              |
| Tables          | Used to display structured data if required.                           |
| Semantic Tags   | `<header>`, `<footer>`, `<section>` improve readability and SEO.       |


CSS	CSS is used to style and design HTML pages.
Role in Project	Used for colors, fonts, layouts, and animations.
Bootstrap	Bootstrap is a frontend framework for responsive design.
Role in Project	Used for layout, forms, buttons, navbar, and cards.

| Topic           | Summary                                                    |
| --------------- | ---------------------------------------------------------- |
| JavaScript      | JavaScript adds interactivity to web pages.                |
| Role in Project | Used for cart count, form validation, and dynamic updates. |
| DOM             | JavaScript manipulates HTML elements using DOM.            |
| Events          | Handles click, submit, and load events.                    |
| Validation      | Prevents empty or incorrect form submission.               |
| Fetch API       | Used to send data asynchronously to backend.               |
| Client Side     | JavaScript runs on the browser side.                       |
| Advantage       | Improves user experience without page reload.              |




| Topic          | Summary (Short & Clear Answer)                                                                            |
| -------------- | --------------------------------------------------------------------------------------------------------- |
| Django         | Django is a high-level Python web framework used to develop secure and scalable web applications quickly. |
| Project        | A Django project is the complete website containing settings, URLs, and configurations.                   |
| App            | An app is a module inside a project that performs a specific function like menu, booking, or feedback.    |
| Why Apps       | Apps help divide the project into reusable, manageable components.                                        |
| Architecture   | Django follows MVT (Model-View-Template) architecture.                                                    |
| Model          | Models define the database structure using Python classes.                                                |
| View           | Views contain business logic and handle requests and responses.                                           |
| Template       | Templates are HTML files used to display data to users.                                                   |
| ORM            | Django ORM allows database operations using Python instead of SQL queries.                                |
| Database       | MySQL is used to store user, menu, booking, and feedback data.                                            |
| Static Files   | CSS, JS, and images are stored in the static folder and loaded using `{% static %}`.                      |
| Admin Panel    | Django admin allows managing database records easily through a web interface.                             |
| Security       | Django provides CSRF protection, authentication, and validation by default.                               |
| Responsiveness | Bootstrap is used to make the website responsive on all devices.                                          |
| Offline Demo   | Images are stored locally, so the project works without internet.                                         |


| File Name     | Purpose                             |
| ------------- | ----------------------------------- |
| `views.py`    | Handles logic and returns responses |
| `models.py`   | Defines database tables             |
| `urls.py`     | Maps URLs to views                  |
| `admin.py`    | Registers models for admin panel    |
| `apps.py`     | App configuration                   |
| `settings.py` | Project configuration               |
| `manage.py`   | Executes Django commands            |


| Command                            | Purpose             |
| ---------------------------------- | ------------------- |
| `python manage.py runserver`       | Runs the project    |
| `django-admin startproject`        | Creates project     |
| `python manage.py startapp`        | Creates app         |
| `python manage.py makemigrations`  | Prepares DB changes |
| `python manage.py migrate`         | Applies DB changes  |
| `python manage.py createsuperuser` | Creates admin user  |
| `python manage.py shell`           | Opens Django shell  |


| Step | Description                     |
| ---- | ------------------------------- |
| 1    | User sends request from browser |
| 2    | URL matched in `urls.py`        |
| 3    | View executes logic             |
| 4    | Model interacts with database   |
| 5    | Template returned as response   |
