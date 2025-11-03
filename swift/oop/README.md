# 🧠 Object-Oriented Programming

This project demonstrates the principles of Object-Oriented Programming (OOP), including:

- ✅ Class
- ✅ Object
- ✅ Encapsulation  
- ✅ Abstraction
- ✅ Inheritance  
- ✅ Polymorphism  

- ✅ Association
- ✅ Aggregation
- ✅ Composition

### Class
``
It defines the structure and behavior that the objects created from the class will have.
It represents the set of properties or methods that are common to all objects of one type.
A class is like a blueprint for an object.
``

### Object
``
An object is an instance of a class.
An object is the actual house built from that blueprint.
Each object has its own copy of the class’s properties and can act independently.
``
### Encapsulation
``
The meaning of Encapsulation, is to make sure that "sensitive" data is hidden from users.
Hides internal data by restricting direct access and bundling with methods.
Protect data and ensure controlled access.
Hides data, protects internal state.
Encapsulation = Data hiding + Controlled access.
``
### Abstraction
``
Hides implementation details, showing only essential features.
Abstraction means displaying only essential information and ignoring the other details. 
Hides complexity, shows only behavior.
``
### Inheritance
``
Inheritance allows a class (child class) to inherit properties and methods from another class (parent class), 
promoting code reusability and reducing redundancy.
``
#### Types Of Inheritance
- Multiple Inheritance
- Multilevel Inheritance
- Hierarchical Inheritance
- Hybrid Inheritance

### Polymorphism
``
Polymorphism means having many forms. 
In simple words, we can define polymorphism as the ability of an entity to behave different in different scenarios.
``

#### Types Of Polymorphism
- Compile-Time Polymorphism (Static Polymorphism).
    - Function / Method Overloading
    - Operator Overloading
- Run-Time Polymorphism (Dynamic Polymorphism).
    - Inheritance, Protocols, Overriding

### Abstraction Vs Encapsulation

|          Feature        |                 Abstraction             |                       Encapsulation                |
|-------------------------|-----------------------------------------|----------------------------------------------------|
| Definition | Hides implementation details, showing only essential features. | Hides internal data by restricting direct access and bundling with methods. |
| Focus | Focuses on what an object does. |  Focuses on how to protect the object’s state/data. |
| Purpose | Simplify complexity by exposing only relevant operations. | Protect data and ensure controlled access. |
| Achieved By | Using abstract classes, interfaces, or protocols (in Swift). | Using private/internal access modifiers, getters/setters, and methods. |
| User Concern | User doesn’t need to know how it works, only how to use it. | User cannot directly change internal state; must go through methods. |
| Example | You use a .print() function but don’t know how it works internally. | A BankAccount hides balance and uses deposit() to update it.|

---

### Association, Aggregation and Composition
- Inheritance: Object B is a type of object A (B inherits from A); expresses an "is-a" relationship.
- Association: Object A is linked to object B; they interact, but neither owns the other; both A and B can live independently.
- Aggregation: Object A contains objects B; B can live without A.
- Composition: Object A consists of objects B; A manages life cycle of B; B can’t live without A.

## Key behaviors
- Aggregation/composition is the key principle behind many design patterns.

---
## Relationship Types

| Relationship Type  | Association (✓) |  Aggregation(✓) | Composition (✓/✗) | Notes                  |
|--------------------|-----------------|-------------------|-----------------|------------------------|
| One-to-One         | ✅              | ✅                | ✅              | Common                 |
| One-to-Many        | ✅              | ✅                | ✅              | Typical use            |
| Many-to-One        | ✅              | ✅                | ✅              | With care              |
| Many-to-Many       | ✅              | ✅                |  ⚠️ Rarely used  | Association / Aggregation preferred  |


--- 

| Type        | Unidirectional | Bidirectional | Ownership        | Lifespan Link |
|-------------|----------------|---------------|------------------|---------------|
| Association | ✅              | ✅           | No               | Independent   |
| Aggregation | ✅              | ❌           | Shared ownership | Independent   |
| Composition | ✅              | ❌           | Full ownership   | Dependent     |


## 🔍 Association vs Aggregation – Core Differences

| Feature              | Association                               | Aggregation                                      |
|----------------------|-------------------------------------------|--------------------------------------------------|
| Relationship Type    | Generic relationship (just connected)     | Special type of association ("has-a", shared)    |
| Ownership            | ❌ No ownership                           | ⚠️ Weak/shared ownership                         |
| Lifecycle Dependency | ❌ Independent                            | ✅ Child can live without parent                 |
| Direction            | Can be uni- or bidirectional              | Can be uni- or bidirectional                     |
| Example              | A Doctor works in a Hospital              | A Library has Books (books not owned exclusively)|


---

## 📁 Project Structure

```plaintext
my-oop-project/
├── src/                        # Source code files
│   ├── main.swift              # Entry point for the application
│   ├── models/                 # Contains the main business logic and models
│   │   ├── BankAccount.swift   # Model for the BankAccount class
│   │   ├── Customer.swift      # Model for the Customer class
│   ├── services/               # Logic for services like bank transactions
│   │   ├── Transaction.swift   # Transaction processing logic
│   └── utils/                  # Utility helpers
│       ├── Formatter.swift     # Helper to format outputs
├── tests/                      # Unit tests for different components
│   ├── BankAccountTests.swift  # Tests for the BankAccount model
│   ├── CustomerTests.swift     # Tests for the Customer model
├── docs/                       # Documentation files (if any)
│   ├── README.md               # Project overview and instructions
│   ├── design.md               # Architecture and design notes
├── .gitignore                  # Git ignore rules
└── LICENSE                     # Project license
```
