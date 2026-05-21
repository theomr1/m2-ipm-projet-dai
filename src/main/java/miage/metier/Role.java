package miage.metier;

public enum Role {
	ELEVEFI(0, "ELEVEFI"),
    ELEVEFA(1, "ELEVEFA"),
    ENSEIGNANT(2, "ENSEIGNANT"),
    SCOLARITE(3, "SCOLARITE"),
    ADMIN(4, "ADMIN");
	
	private int id;
	private String name;
	
	Role(int id, String name) {
		this.id = id;
        this.name = name;
    }
	
	public int getId() {
		return id;
	}
	
	public String getName() {
        return name;
    }
}