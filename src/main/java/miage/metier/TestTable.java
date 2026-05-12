package miage.metier;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name = "testTable")
public class TestTable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String testAttribute;

    public TestTable() {}

    public TestTable(String testAttribute) {
        this.testAttribute = testAttribute;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTestAttribute() { return testAttribute; }
    public void setTestAttribute(String testAttribute) { this.testAttribute = testAttribute; }

    @Override
    public String toString() {
        return "TestTable{id=" + id + ", testAttribute='" + testAttribute + "'}";
    }
}
