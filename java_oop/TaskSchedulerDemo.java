import java.util.Comparator;
import java.util.PriorityQueue;

/**
 * Demonstrates core OOP concepts (abstraction, interfaces, encapsulation, polymorphism)
 * through a priority-based compute task scheduler.
 */
public class TaskSchedulerDemo {

    interface ExecutableTask {
        String getName();
        int getPriority(); // lower value = higher priority
        String execute();
    }

    static abstract class BaseTask implements ExecutableTask {
        private final String name;
        private final int priority;

        protected BaseTask(String name, int priority) {
            this.name = name;
            this.priority = priority;
        }

        @Override
        public String getName() {
            return name;
        }

        @Override
        public int getPriority() {
            return priority;
        }
    }

    static final class InferenceTask extends BaseTask {
        private final String modelName;

        InferenceTask(String name, int priority, String modelName) {
            super(name, priority);
            this.modelName = modelName;
        }

        @Override
        public String execute() {
            return "Running LLM/ML inference on model: " + modelName;
        }
    }

    static final class BackupTask extends BaseTask {
        private final String targetBucket;

        BackupTask(String name, int priority, String targetBucket) {
            super(name, priority);
            this.targetBucket = targetBucket;
        }

        @Override
        public String execute() {
            return "Syncing encrypted snapshot to S3 bucket: " + targetBucket;
        }
    }

    public static void main(String[] args) {
        PriorityQueue<ExecutableTask> queue =
                new PriorityQueue<>(Comparator.comparingInt(ExecutableTask::getPriority));

        queue.add(new BackupTask("NightlySnapshot", 3, "aws-s3-archive"));
        queue.add(new InferenceTask("CodeReviewLLM", 1, "transformer-review-v1"));
        queue.add(new InferenceTask("RiskClassifier", 2, "tabular-gbdt"));

        while (!queue.isEmpty()) {
            ExecutableTask task = queue.poll();
            System.out.printf("[P%d] %s -> %s%n", task.getPriority(), task.getName(), task.execute());
        }
    }
}
