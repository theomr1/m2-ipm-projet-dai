package miage.metier;

public class PresenceHistory {

    private final long absences;
    private final long retards;
    private final long total;
    private final int level;
    private final String label;

    public PresenceHistory(long absences, long retards) {
        this.absences = absences;
        this.retards = retards;
        this.total = absences + retards;

        if (this.total <= 0) {
            this.level = 0;
            this.label = "Aucun antécédent";
        } else if (this.total <= 2) {
            this.level = 1;
            this.label = "Vigilance";
        } else if (this.total <= 4) {
            this.level = 2;
            this.label = "Surveillance";
        } else {
            this.level = 3;
            this.label = "Alerte";
        }
    }

    public long getAbsences() {
        return absences;
    }

    public long getRetards() {
        return retards;
    }

    public long getTotal() {
        return total;
    }

    public int getLevel() {
        return level;
    }

    public String getLabel() {
        return label;
    }

    public String getLevelCss() {
        return "history-level-" + level;
    }
}