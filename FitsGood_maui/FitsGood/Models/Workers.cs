using Newtonsoft.Json;

namespace FitsGood.Models
{
    public class WorkerData
    {
        public int id { get; set; }
        [JsonProperty("worker_name")]
        public string worker_name { get; set; }
        public int worker_age { get; set; }
        public string worker_gender { get; set; }
    }

    public class WorkerContact
    {
        public int id { get; set; }
        public string worker_email { get; set; }
        public string worker_phone_num { get; set; }
    }

    public class WorkerJobTitle
    {
        public int id { get; set; }
        public string title { get; set; }
    }

    public class WorkerSchedule
    {
        public int id { get; set; }
        public string shift { get; set; }
    }

    public class Worker
    {
        public int id { get; set; }

        [JsonProperty("worker_data")]
        public WorkerData workerData { get; set; }

        [JsonProperty("worker_contact")]
        public WorkerContact workerContact { get; set; }

        [JsonProperty("worker_job_title")]
        public WorkerJobTitle workerJobTitle { get; set; }

        [JsonProperty("worker_schedule")]
        public WorkerSchedule workerSchedule { get; set; }

        public string FullDisplayName => workerData?.worker_name ?? "Ismeretlen dolgozó";

    }
}
