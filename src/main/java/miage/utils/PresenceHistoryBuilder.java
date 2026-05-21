package miage.utils;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import miage.metier.Presence;
import miage.metier.PresenceHistory;
import miage.metier.StatutPresence;

public final class PresenceHistoryBuilder {

    private PresenceHistoryBuilder() {}

    public static Map<Integer, PresenceHistory> buildHistoryMap(List<Presence> presences) {
        Map<Integer, long[]> countersByStudent = new HashMap<>();
        for (Presence presence : presences) {
            if (presence == null || presence.getEtudiant() == null || presence.getStatut() == null) {
                continue;
            }
            if (presence.getStatut() != StatutPresence.ABSENT && presence.getStatut() != StatutPresence.EN_RETARD) {
                continue;
            }
            long[] counters = countersByStudent.computeIfAbsent(presence.getEtudiant().getId(), key -> new long[2]);
            if (presence.getStatut() == StatutPresence.ABSENT) {
                counters[0]++;
            } else {
                counters[1]++;
            }
        }

        Map<Integer, PresenceHistory> historyByStudent = new HashMap<>();
        for (Map.Entry<Integer, long[]> entry : countersByStudent.entrySet()) {
            long[] counters = entry.getValue();
            historyByStudent.put(entry.getKey(), new PresenceHistory(counters[0], counters[1]));
        }
        return historyByStudent;
    }
}