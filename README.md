# Operating Systems Laboratory (BIT26PC02)

T.Y. B.Tech Information Technology, PCCoE Pune (Batch 2024-28)

## Detailed Syllabus

### Suggested List of Assignments (Any 6)

| Assignment No. | Title & Problem Statement | Status / Folder |
| --- | --- | --- |
| **1** | **Application of Basic Linux Commands and Bash Scripting**<br>`echo`, `ls`, `read`, `cat`, `touch`, `test`, loops, arithmetic comparison, conditional loops, `grep`, `sed`, `find`, `diff`, `tac` and Bash scripting. | [Assignment-1](./Assignment-1/) (Completed & Verified) |
| **2** | **Process Creation, Demonstration of Zombie and Orphan States**<br>Implement a C program in which the main function accepts the integers to be sorted. Main function uses the `FORK` system call to create a new process called a child process. Parent process sorts the integers using a sorting algorithm and waits for the child process using `WAIT` system call to sort the integers using any sorting algorithm. Also demonstrate zombie and orphan states. | Pending |
| **3** | **Simulate any 2 CPU Scheduling Algorithms (1 preemptive and 1 non-preemptive) with different arrival times.**<br>A system receives processes at different times. Simulate and compare the performance of:<br>- Round Robin (Preemptive)<br>- Shortest Job Remaining First (Preemptive)<br>- Priority (Preemptive)<br>- Shortest Job First (Non-Preemptive)<br>- First Come First Serve (Non-Preemptive)<br>- Priority (Non-Preemptive) | Pending |
| **4** | **Implement synchronization using semaphores.**<br>Multiple producer and consumer threads must coordinate access to a shared buffer using counting semaphores and mutex/binary semaphore to avoid race conditions. | Pending |
| **5** | **Manage concurrent access to shared data with writer preference.**<br>Multiple reader and writer threads attempt to access a shared database. Writers must be given priority over readers. | Pending |
| **6** | **Implement Banker's Algorithm to avoid deadlocks.**<br>A system has 3 resource types and 5 processes. Each process declares maximum resources and holds some currently. Based on a resource request, determine if the system is in a safe state. | Pending |
| **7** | **Solve a classic synchronization problem using semaphores.**<br>Five philosophers are sitting around a table doing one of three things: eating, thinking, or trying to pick up chopsticks. Ensure no deadlocks and prevent starvation. | Pending |
| **8** | **Simulate any one memory management technique using page replacement.**<br>Simulate any one page replacement with a minimum of 3 page frames and a reference string of at least 15 pages:<br>- Least Recently Used (LRU)<br>- First In First Out (FIFO)<br>- Optimal algorithm | Pending |
| **9** | **Implement and analyze any one disk scheduling technique.**<br>Simulate any one disk scheduling with a given request queue (at least 15 requests) and initial disk head position:<br>- FCFS (First Come First Serve)<br>- SSTF (Shortest Seek Time First)<br>- SCAN<br>- C-SCAN<br>- LOOK<br>- C-LOOK | Pending |
| **10** | **Implement Full duplex communication between two independent processes.**<br>First process accepts sentences and writes on first pipe to be read by second process. Second process counts number of characters, number of words and number of lines in accepted sentences, and writes the contents on second pipe to be read by first process and displays on standard output. | Pending |
| **11** | **Study Assignment:**<br>a. Demonstrate Linux Compilation process<br>b. Implement a new system call in the kernel space, add this new system call in the Linux kernel by the compilation of this kernel (any kernel source, any architecture and any Linux kernel distribution) and demonstrate the use of this embedded system call using C program in user space. | Pending |