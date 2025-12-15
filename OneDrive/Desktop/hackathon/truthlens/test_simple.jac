node Person {
    has name: str;
    has age: int;
}

walker CreatePerson {
    can start with entry {
        p = Person(name="Alice", age=30);
        report "Created: " + p.name + " " + str(p.age);
    }
}

with entry {
    root spawn CreatePerson();
}