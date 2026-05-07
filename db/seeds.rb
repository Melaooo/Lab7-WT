owner1 = Owner.create!(
  first_name: "Tomás",
  last_name: "Melin",
  email: "tomas@miuandes.cl",
  phone: "123456789",
  address: "Santiago, Chile"
)

owner2 = Owner.create!(
  first_name: "María",
  last_name: "González",
  email: "maria@miuandes.cl",
  phone: "987654321",
  address: "Valparaíso, Chile"
)

owner3 = Owner.create!(
  first_name: "Juan",
  last_name: "Pérez",
  email: "juan@miuandes.cl",
  phone: "555555555",
  address: "Concepción, Chile"
)


vet1 = Vet.create!(
  first_name: "Juan",
  last_name: "López",
  email: "lopez@vet.com",
  phone: "111111111",
  specialization: "General Practice"
)

vet2 = Vet.create!(
  first_name: "Ana",
  last_name: "Martínez",
  email: "martinez@vet.com",
  phone: "222222222",
  specialization: "Surgery"
)


pet1 = owner1.pets.create!(
  name: "Firulais",
  species: "dog",
  breed: "Labrador",
  date_of_birth: Date.new(2018, 5, 20),
  weight: 30.5
)

pet1.photo.attach(
  io: File.open(Rails.root.join("db/pets/Firulais.png")),
  filename: "Firulais.png",
  content_type: "image/png"
)

pet2 = owner1.pets.create!(
  name: "Michi",
  species: "cat",
  breed: "Siamese",
  date_of_birth: Date.new(2020, 8, 15),
  weight: 4.2
)

pet2.photo.attach(
  io: File.open(Rails.root.join("db/pets/Michi.png")),
  filename: "Michi.png",
  content_type: "image/png"
)

pet3 = owner2.pets.create!(
  name: "Bad Bunny",
  species: "rabbit",
  breed: "Mini Lop",
  date_of_birth: Date.new(2019, 3, 10),
  weight: 2.5
)

pet3.photo.attach(
  io: File.open(Rails.root.join("db/pets/Conejo.png")),
  filename: "Conejo.png",
  content_type: "image/png"
)

pet4 = owner3.pets.create!(
  name: "Rocky",
  species: "dog",
  breed: "Bulldog",
  date_of_birth: Date.new(2017, 11, 5),
  weight: 25.0
)

pet5 = owner3.pets.create!(
  name: "Luna",
  species: "cat",
  breed: "Persian",
  date_of_birth: Date.new(2021, 1, 30),
  weight: 3.8
)


appt1 = Appointment.create!(
  date: Time.now + 1.day,
  reason: "Annual check-up",
  status: 0,
  pet: pet1,
  vet: vet1
)

appt2 = Appointment.create!(
  date: Time.now,
  reason: "Vaccination",
  status: 1,
  pet: pet2,
  vet: vet1
)

appt3 = Appointment.create!(
  date: Time.now - 1.day,
  reason: "Surgery follow-up",
  status: 2,
  pet: pet3,
  vet: vet2
)

appt4 = Appointment.create!(
  date: Time.now - 2.days,
  reason: "Skin treatment",
  status: 3,
  pet: pet4,
  vet: vet2
)

appt5 = Appointment.create!(
  date: Time.now,
  reason: "General check-up",
  status: 2,
  pet: pet5,
  vet: vet1
)


Treatment.create!(
  name: "Vaccination",
  medication: "Rabies Vaccine",
  clinical_notes: <<~HTML,
    <h3>Vaccination Summary</h3>
    <p><strong>Patient responded well</strong> during the procedure.</p>

    <ul>
      <li>No allergic reactions observed</li>
      <li>Normal temperature and heart rate</li>
      <li>Owner advised to monitor for fatigue</li>
    </ul>
  HTML
  dosages: "2ml",
  administered_at: Time.now,
  appointment: appt2
)

Treatment.create!(
  name: "Deworming",
  medication: "Antiparasitic",
  clinical_notes: <<~HTML,
    <h3>Deworming Treatment</h3>

    <p>The pet was calm and cooperative.</p>

    <ul>
      <li><strong>Antiparasitic tablet</strong> administered successfully</li>
      <li>No vomiting after medication</li>
      <li>Follow-up recommended in 6 months</li>
    </ul>
  HTML
  dosages: "1 tablet",
  administered_at: Time.now,
  appointment: appt2
)

Treatment.create!(
  name: "Surgery follow-up",
  medication: "Painkillers",
  clinical_notes: <<~HTML,
    <h3>Post-Surgery Follow-up</h3>

    <p><strong>Healing process is progressing correctly.</strong></p>

    <ul>
      <li>Incision clean and dry</li>
      <li>No signs of infection</li>
      <li>Continue medication for 5 more days</li>
    </ul>
  HTML
  dosages: "5mg daily",
  administered_at: Time.now,
  appointment: appt3
)

Treatment.create!(
  name: "Skin treatment",
  medication: "Dermatological cream",
  clinical_notes: <<~HTML,
    <h3>Dermatology Notes</h3>

    <p>Skin irritation detected on the back area.</p>

    <ul>
      <li>Apply cream twice daily</li>
      <li>Avoid excessive scratching</li>
      <li><strong>Improvement expected within 2 weeks</strong></li>
    </ul>
  HTML
  dosages: "Topical",
  administered_at: Time.now,
  appointment: appt5
)

Treatment.create!(
  name: "General check-up",
  medication: "Vitamins",
  clinical_notes: <<~HTML,
    <h3>Routine Check-up</h3>

    <p>The pet is in <strong>good general condition</strong>.</p>

    <ul>
      <li>Healthy coat and teeth</li>
      <li>Weight within expected range</li>
      <li>Recommended balanced diet and exercise</li>
    </ul>
  HTML
  dosages: "10ml",
  administered_at: Time.now,
  appointment: appt5
)
