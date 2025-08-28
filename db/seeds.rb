User.create!([
  { name: 'Admin', email: 'admin@example.com', admin: true },
  { name: 'Alice', email: 'alice@example.com', admin: false },
  { name: 'Bob', email: 'bob@example.com', admin: false },
  { name: 'Charlie', email: 'charlie@example.com', admin: false }
])

IndividualConfig.create!
GroupConfig.create!