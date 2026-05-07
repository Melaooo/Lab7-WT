# VetClinic

VetClinic is a Ruby on Rails application for managing veterinary clinic operations, including owners, pets, veterinarians, appointments, treatments, pet photos, and rich-text clinical notes.

---

## Requirements

Before running the application, make sure you have installed:

- Ruby
- Rails
- PostgreSQL
- Node.js and npm
- libvips (required for Active Storage image variants)

---

## Installation

Clone the repository and install dependencies:

```bash
bundle install
npm install

---

## Database setup
rails db:create db:migrate db:seed

---

## Running the Application
bin/dev

## Application
Open yout browser and go to : http://localhost:3000

## Activate storage

# Mac
brew install vips

#Ubunto/Debian
sudo apt install libvips

## Features
CRUD Functionality
The application includes full CRUD operations for:
-Owners
-Pets
-Veterinarians
-Appointments
Treatments are implemented as nested resources under appointments.


## Pet Photos
Pets can upload photos using Active Storage.
Features include:
-Optional photo attachment
-File type validation (JPEG, PNG, WEBP)
-Maximum size validation (5 MB)
-Thumbnail variants on the pets index page
-Full-size photo display on the pet show page


## Rich Clinical Notes
Treatments use Action Text and the Trix editor for rich-text clinical notes.

Supported formatting includes:
-Bold text
-Headings
-Bullet lists
-Rich HTML content



#Testing
The project includes:
-Model tests
-Controller tests
-Fixtures
-Validation tests

Run the full test suite with:
rails test

Sanitization Check
Action Text sanitization was verified manually by inserting:
<script>alert(1)</script>
into the Trix editor.

After saving the treatment, no JavaScript executed and the script tag was removed from the rendered HTML.
