## Questions


1. Imagine that your application will need to run two always-on `f1.2xlarge` instances (which come with instance storage and won't require any EBS volumes). To meet seasonal demand, you can expect to require as many as four more instances for a total of 100 hours through the course of a single year. What combination of instance types should you use? Calculate your total estimated monthly and annual costs.

Ans:- Region, F1 isn’t in us-west-1. using us-east-1 / us-west-2 where f1.2xlarge exists, price = $1.65/hr.
2 always-on f1.2xlarge: 2 × 730 × $1.65 ≈ $2,409/mo and 2 × 8,760 × $1.65 = $28,908/yr.
Seasonal extra (100 total hours/yr): 100 × $1.65 = $165/yr (≈ $13.75/mo averaged).
Total (all On-Demand): = $2,409/mo and $29,073/yr.
If I use a 1-yr Savings Plan/RI for the 2 always-on, the annual baseline drops a lot  by 25–35%.

2. What are some benefits to using an Elastic Load Balancer and an Auto Scaling Group? What are some cons?
Ans:-
Pros:
Spreads traffic across instances and  automatic health checks and only sends to healthy ones.
Auto Scaling Group can add/remove instances with load, saves money when quiet, keeps site responsive when busy.
Easier rollouts (replace instances gradualy), and we can span multiple AZs for high availability.
Cons:
Extra cost for the load balancer, plus more EC2 hours when scaling out.
More moving parts to configure (target groups, health checks, listeners).
If our app is stateful (keeps files on the instance), scaling/replace can be tricky without shared storage.

3. What's the difference between a launch template and a launch configuration?
Ans:- 
Launch Template (LT):- newer, versioned, supports way more features (mixed instances, T-Unlimited, Spot options, tags on launch, multiple network interfaces, etc.).
This is the recommended way.
whereas
Launch Configuration (LC): oldr, more limited, no versioning, basically legacy. AWS steers people to Launch Templates now.

4. What's the purpose of a security group?
Ans:-
A security group is a stateful virtual firewall on your instance/ENI. We  allow certain inbound ports (like TCP 80 for HTTP) and outbound rules. Replies are auto-allowed back because it’s stateful.
We use SGs to make sure only the right traffic can reach your app.

5. What's the method to convert an existing unencrypted EBS volume to an encrypted EBS volume? 
1. create a  snapshot from the unencrypted volume.
2. Check for volume not encrypted and Create snapshot.
3. Copy that snapshot and check “Encrypt” (use default aws/ebs KMS key or your CMK).
4. Create a new volume from the encrypted snapshot (same AZ as the instance).
5. Detach the old volume, attach the new encrypted one (same device name).
6. Mount/verify update /etc/fstab if needed, then delete old unencrypted bits once you’re sure.