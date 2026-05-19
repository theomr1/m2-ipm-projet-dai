package miage.metier;

public enum Role {
	ELEVEFI("ELEVEFI"),
	ELEVEFA("ELEVEFA"),
	ENSEIGNANT("ENSEIGNANT"),
	SCOLARITE("SCOLARITE"),
	ADMIN("ADMIN");
	
	private String name;
	
	Role(String name) {
        this.name = name;
    }
	
	public String getName() {
        return name;
    }
}