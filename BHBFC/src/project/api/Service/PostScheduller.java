package project.api.Service;

import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.Semaphore;
import java.util.concurrent.TimeUnit;

class Scheduller extends Thread {
	Semaphore semaphore;
	String threadName;

	public Scheduller(Semaphore semaphore, String threadName) {
		super(threadName);
		this.semaphore = semaphore;
		this.threadName = threadName;
	}

	@Override
	public void run() {
		if (this.getName().equals("scheduleJobs")) {
			try {
				semaphore.acquire();
				System.out.println(threadName + " gets a permit.");
				for (int i = 0; i < 5; i++) {
					Thread.sleep(10);
				}
			} catch (InterruptedException exc) {
				System.out.println(exc);
			}
			System.out.println(threadName + " releases the permit.");
			semaphore.release();
		}
	}

}

public class PostScheduller {
	public static ScheduledExecutorService scheduledExecutorService;
	public static int Threadschedulled = 1;
	public static String startScheduller() {
		if (Threadschedulled == 1 || Threadschedulled == 2) {
			Semaphore semaphore = new Semaphore(1);
			Scheduller scheduleJobs = new Scheduller(semaphore, "scheduleJobs");
			scheduledExecutorService = Executors.newSingleThreadScheduledExecutor();
			scheduledExecutorService.scheduleAtFixedRate(scheduleJobs, 0, 60, TimeUnit.SECONDS);
			Threadschedulled = 0;
			return "S";
		} else {
			return "R";
		}
	}
	public static String endScheduller() {
		System.out.print("Posting Has stopped!!!");
		if (Threadschedulled == 0) {
			scheduledExecutorService.shutdown();
			Threadschedulled = 2;
			return "E";
		}
		else {
			return "D";
		}					
	}
}