public class AccessingInnterClassesDemo {
    c1 c1 = new c1();
    class c1 { c2 c2; }
    class c2 { Account a; }
}
/*
Then the following expressions are all legal:
c.c1.c2.a.name
c.c1.c2.a.owner.lastName.toLowerCase()
c.c1.c2.a.tasks
c.c1.c2.a.contacts.size() */