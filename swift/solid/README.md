# 🧠 SOLID Principles in Programming

This project demonstrates the principles of SOLID Programming, including:

- Single Responsibility Principle (SRP)
- Open/Closed Principle (OCP)
- Liskov’s Substitution Principle (LSP)
- Interface Segregation Principle (ISP)
- Dependency Inversion Principle (DIP)


## Single Responsibility Principle (SRP)

`
A class should have only one reason to change. In other words, every class should have only one responsibility.
`
- If a Class has many responsibilities, it increases the possibility of bugs because making changes to one of its responsibilities, could affect the other ones without you knowing.
- This principle aims to separate behaviours so that if bugs arise as a result of your change, it won’t affect other unrelated behaviours.

## Open/Closed Principle (OCP)

`
Software should be open for extension, but closed for modification.
`

- This means that you should be able to add new functionality to a class or module without changing its existing code. Adhering to this principle helps in building a system that is robust, maintainable, and scalable.
- Changing the current behaviour of a Class will affect all the systems using that Class.
- Decorator design pattern in run time.


## Liskov’s Substitution Principle (LSP)
`
Derived or child classes must be substitutable for their base or parent classes.
In other words, if S is a subtype of T, then objects of type T in a program may be replaced with objects of type S without altering any of the desirable properties of that program.
`

- When a child Class cannot perform the same actions as its parent Class, this can cause bugs.
- Base Class (Parent): Defines a set of behaviors or properties.
- Subclass (Child): Inherits from the base class and should ideally provide similar or enhanced behavior without breaking the original contract.
- Substitution: The ability to replace an object of the base class with an object of the subclass without causing any unexpected issues. 
- If you have a Class and create another Class from it, it becomes a parent and the new Class becomes a child. The child Class should be able to do everything the parent Class can do. This process is called Inheritance.
- Ensure Substitutability: Subclasses should be substitutable for their base classes without altering the desirable properties of the program.
- Promote Polymorphism: Encourages the use of polymorphism to create flexible and reusable code.
- Enhance Code Reliability: Increases the reliability of code by guaranteeing that derived classes extend the behavior of base classes without introducing errors.
- Facilitate Maintenance: Makes code easier to maintain by adhering to predictable class hierarchies.
- This principle aims to enforce consistency so that the parent Class or its child Class can be used in the same way without any errors.

 

## Interface Segregation Principle (ISP)
`
Clients should not be forced to depend on methods that they do not use.In other words, instead of having one large interface, it's better to have multiple smaller, more specific interfaces.
`

- When a Class is required to perform actions that are not useful, it is wasteful and may produce unexpected bugs if the Class does not have the ability to perform those actions.
- A Class should perform only actions that are needed to fulfil its role. Any other action should be removed completely or moved somewhere else if it might be used by another Class in the future.
- This principle ensures that classes only need to implement methods that are relevant to them, promoting loose coupling and reducing the impact of changes.
- Goal: This principle aims at splitting a set of actions into smaller sets so that a Class executes ONLY the set of actions it requires.
- Repository design pattern.

## Dependency Inversion Principle (DIP)
`
Depend upon abstractions, [not] concretes. In other words, high-level modules should not depend on low-level modules. Both should depend on the abstraction.
Abstractions should not depend on details. Details should depend on abstractions.
`
- High-level Module(or Class): Class that executes an action with a tool.
- Low-level Module (or Class): The tool that is needed to execute the action
- Abstraction: Represents an interface that connects the two Classes.
- Details: How the tool works.
- This principle says a Class should not be fused with the tool it uses to execute an action. Rather, it should be fused to the interface that will allow the tool to connect to the Class.
- It also says that both the Class and the interface should not know how the tool works. However, the tool needs to meet the specification of the interface.
- Goal: This principle aims at reducing the dependency of a high-level Class on the low-level Class by introducing an interface.

### Resources:
- The S.O.L.I.D Principles in Pictures: https://medium.com/backticks-tildes/the-s-o-l-i-d-principles-in-pictures-b34ce2f1e898

- Liskov Substitution Principle (LSP): https://tusharghosh09006.medium.com/liskov-substitution-principle-lsp-744eceb29e8