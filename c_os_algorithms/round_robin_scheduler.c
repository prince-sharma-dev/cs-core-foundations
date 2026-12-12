#include <stdio.h>

typedef struct {
    int pid;
    int burst_time;
    int remaining_time;
    int waiting_time;
    int turnaround_time;
} Process;

void simulate_round_robin(Process procs[], int n, int quantum) {
    int elapsed = 0;
    int completed = 0;

    while (completed < n) {
        int progressed = 0;
        for (int i = 0; i < n; i++) {
            if (procs[i].remaining_time > 0) {
                progressed = 1;
                if (procs[i].remaining_time > quantum) {
                    elapsed += quantum;
                    procs[i].remaining_time -= quantum;
                } else {
                    elapsed += procs[i].remaining_time;
                    procs[i].turnaround_time = elapsed;
                    procs[i].waiting_time = elapsed - procs[i].burst_time;
                    procs[i].remaining_time = 0;
                    completed++;
                }
            }
        }
        if (!progressed) {
            break;
        }
    }

    double total_wait = 0.0;
    double total_tat = 0.0;
    printf("PID\tBurst\tWaiting\tTurnaround\n");
    for (int i = 0; i < n; i++) {
        total_wait += procs[i].waiting_time;
        total_tat += procs[i].turnaround_time;
        printf("P%d\t%d\t%d\t%d\n",
               procs[i].pid,
               procs[i].burst_time,
               procs[i].waiting_time,
               procs[i].turnaround_time);
    }
    printf("Avg Waiting Time: %.2f | Avg Turnaround Time: %.2f\n",
           total_wait / n, total_tat / n);
}

int main(void) {
    Process procs[] = {
        {1, 10, 10, 0, 0},
        {2, 4, 4, 0, 0},
        {3, 6, 6, 0, 0}
    };
    simulate_round_robin(procs, 3, 3);
    return 0;
}
