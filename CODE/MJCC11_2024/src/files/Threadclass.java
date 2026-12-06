package files;

public class Threadclass implements Runnable{
	
	public void run() {
		// TODO Auto-generated method stub
		System.out.println("Current working thread is :"+Thread.currentThread());
	}
	
	
	
	
	
	
	
	public static void main(String[] args) throws InterruptedException{
		
		Threadclass obj1=new Threadclass();
		Thread t1=new Thread(obj1);
		t1.start();
		t1.setPriority(5);
		/*try {
			Thread.sleep(30000);
		} catch (InterruptedException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}*/
		
		
		
		Threadclass obj2=new Threadclass();
		Thread t2=new Thread(obj2);
		t2.start();
		t2.setPriority(10);
		t2.join();
		
		Threadclass obj3=new Threadclass();
		Thread t3=new Thread(obj3);
		t3.start();
		t3.setPriority(1);
		
		boolean value1=t2.isAlive();
		boolean value2=t3.isAlive();
		
		System.out.println(value1);
		System.out.println(value2);
		Threadclass obj4=new Threadclass();
		Thread t4=new Thread(obj4);
		t4.start();
		t4.setPriority(6);
		
		
		
	}

	

}
