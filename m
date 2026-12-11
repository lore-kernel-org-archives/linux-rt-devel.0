Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959815;
	b=p6Pe0jl+znd3CoNRYdewq3fr87il1OxW7k31H5bplG16CpscNja8YfRxCAhv1lBvoXax
	 worfCeezDBflDtzjJjFCFE/qLo90EHMYDkS9cLTwtZMJVG8a865Em4w7riOvxCDXX36RR
	 abWbw45SuDEp4Co3isxvz2OMzm0sEH9moQ21C51oQeOi8r/9ms/yzQyANTDVebZ0NC4+1
	 ANog21D3hEAdasn//lLQP2AW7L27oJwush/r5WXC6zLYiHCyBBBWmJb6FzvE/GTIrYLjH
	 tBvbRsS40Y0EQteL39/goY1FkyD0BqrmEh6bc3E1M7D280gIlp4kyuLtRrD388+kMVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yEk9gYCSQMk7MhCcEKERrDMxvCY9l7MEU3gCrm5sKx0=;
	b=cg2B/O35G4L4JOBhQk2StMkW+Rz6szQm7LrMErt031eXw99L9ci7DB5eKSh8lOgDhMFH
	 CiqET9dMVF9Nl6QTH7P+bhAVZHmDhHzIOHO+hiZJqjQhCDOxEwbEWNBbDnVQB49e9b2pX
	 BZW9m90BdXqXYSp//Kq5vGRKqPJnJn/rj+03rEhfBdWBDvHHt9Of4Mu2D5grjkL5gniQ3
	 NuH2NjCtJ/KHeaAulWUy2eo0DKDAn76CQoONhS45Ik2+e6k4qWj8TDQaohXUNMNGJol/l
	 frElIbW8ImtXVJQLJg73AlT/Uu4qS4iESZStw2ztElR/nA8NKwvbMhOlbhVgUBia0jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jc6ajwfr;
	arc=none smtp.remote-ip=74.125.229.131
Received: from mail-dl2-f3.google.com (mail-dl2-f3.google.com [74.125.229.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F04606A327
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 03:30:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49F04606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jc6ajwfr
Received: by mail-dl2-f3.google.com with SMTP id a92af1059eb24-1b345449fcbso9719c88.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 19:30:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796959814; x=1797564614; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yEk9gYCSQMk7MhCcEKERrDMxvCY9l7MEU3gCrm5sKx0=;
        b=jc6ajwfrEKZ1A6DSm1CHDIo4WeFwc9zMUzK7OCeWH9/zaSfLstlsoHV1AdZGv4mwQ4
         GMCq75lyr4A8kTQrLB/DkQrLr8GMnI6WC3dMxgnXUbNfNGDO8FonWlI+c4eiB+fD11se
         xA+pm2RwGB84m5oqVaUaid89kEPHBywteWUmVKHrPR2DkyeqH6wfzFYvi2sGWSIbvChJ
         5CQNDTWw+SIO3hJgwrIWhapiEkSHOQN0zncDy9gcvREJZzvU10Y1kCljbXJbHua7nrKA
         3Wuufp1BP+56i8B1pTDiqlkkMkd7rRMGwk8MCW9lDAC6zDX1/UChByHT6O7RP/UHx+DU
         rAvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796959814; x=1797564614;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yEk9gYCSQMk7MhCcEKERrDMxvCY9l7MEU3gCrm5sKx0=;
        b=aVw1/GcXMIODwuXUhagVktgQ/IR50ehCj6rU9o4h6P0Y4HjnDSbnB9N19JZeD5wBmH
         IbVcx8HDxyuBo60pfT3LeFe9uSgpf0JX8JMGnldOJMm1mMdJmOIVagFOE9Cqb94BGRwJ
         5RQv2N73bdXk2zF3gRd0lEggw+OE7Tt+dxPv66rh25MkdYRBi3qECAtHlYU+GjiJn6B3
         YeR/s5fibe12lBUfVQKYcCwcGxfcGzn8Q0P963sbB3boQioO4rvMkbiA05EUJbwuokk8
         a2TuwKperE/28MqCfl/hKcwDqAo6ygUPgVyrO4I6T+rfgA5wf4RKHgzF6Rp3tRJzU22J
         3Qtw==
X-Forwarded-Encrypted: i=1; AL+hErFjSIZj3lxHseNSGOeARhoxfuDNzO2nPXYLwObKtJCb5n1gF+kkd8G9q8Rx1amY0hMI6Bz57584u9sf+b5WSQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z//mTHQxPqkg6zxmcJgIIn/ucXDDeDgWW0GshtbCnp+Joz9Jes3
	hiHlzFZYIW8/CHyUAYixI42SYEYgwDpZJcoJdDWiOfc/Dx0GqZH0OkPO
X-Gm-Gg: AZFdTZduPhpn77kP1KkmL3hwRbgMIVaagj3J5dW5TnI/YOc/XLA0j+QG2KfPLPceh9W
	d2hJCtBqFauEfwXSK2o6A4qJghCWffuah4AHQ1+xncxy4OrPObe579Kr0Yv6obOjN4l/Rz/qSCD
	dZghWeW1dpcntHPMwIDoriLb0Yh3441WIa0kJgatDAwLi+4OzvEIXFwmoPJLMOZ0yIKjYDkW1PV
	c1cqM10lPAZBzTxiz607bTGt4x2zofLqfR10wUzMQG9EpEJX1qLKDpCjI0J4gugs1AfryNd/ZkF
	Xl30K2XffM8IF0pdIBsIjA+JTw7UIcmJmX9L5SjYXz+u9aevuohvquBb+vUXD1rGROWYYXDKDMM
	As8RnJJEwhJbKePb/WmrLss2Dyap14vPFMudwIDigZRoIL+4uR9e4171+wUwH5YQQr/0LOhrMtW
	5ZTLciq0+WTNA9c0r5EsD+fNeQjJ1vNKqQNKNXly2wLYAV0hY7fHRkoRgOsd8AzjZhZcFiylozl
	/0s6o80VfGx1eqyJYvjzEtYVO+ivw9+bXrUiLNnAocMUIFSGQw64j7xCTiocxqYDK03tHqBX1nh
	bb6GjZ1FJ9SNriodgfa26nJOuXHrW7CWygA8zu2828sxxj6IQE3/WyHtzg==
X-Received: by 2002:a05:7022:b182:10b0:1b5:5a81:d388 with SMTP id a92af1059eb24-1b614d5315emr1238506c88.4.1796959813813;
        Thu, 10 Dec 2026 19:30:13 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c276c1sm1059484c88.9.2026.12.10.19.30.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:30:13 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Thomas Gleixner <tglx@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	linux-rt-devel@lists.linux.dev,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] lib/irq_poll: Fix list corruption with preemptible softirqs on PREEMPT_RT
Date: Fri, 11 Dec 2026 03:29:56 +0000
Message-ID: <20261211032956.1256337-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Since commit 3253cb49cbad ("softirq: Allow to drop the softirq-BKL lock
on PREEMPT_RT"), PREEMPT_RT kernels without
CONFIG_PREEMPT_RT_NEEDS_BH_LOCK no longer serialize softirq processing
on a CPU. irq_poll_softirq() runs with interrupts enabled while it reads
the head of the per-CPU list and calls ->poll(), and it can be preempted
there. If IRQ_POLL_SOFTIRQ is raised again in the meantime, for example
by irq_poll_sched() from a completion handler, another task on the same
CPU can run irq_poll_softirq() from local_bh_enable().

irq_poll_softirq() assumes that nothing else works on the head of the
list in that window. The second run finds the same irq_poll at the head
with IRQ_POLL_F_SCHED still set and calls ->poll() on it as well. When
both ->poll() calls finish below their weight, both call
irq_poll_complete(), and the second list_del() finds the entry already
deleted. With NVMe over RDMA on rxe this happens right after the first
connection:

  list_del corruption, ...->next is LIST_POISON1 (dead000000000100)
  kernel BUG at lib/list_debug.c:58!
  Call Trace:
   __irq_poll_complete lib/irq_poll.c:53 [inline]
   irq_poll_complete+0x57/0x190 lib/irq_poll.c:73
   ib_poll_handler+0x90/0x310 drivers/infiniband/core/cq.c:159
   irq_poll_softirq+0x21b/0x580 lib/irq_poll.c:110
   handle_softirqs+0x1d9/0x6c0 kernel/softirq.c:669
   __local_bh_enable_ip+0x16f/0x2b0 kernel/softirq.c:325
   __alloc_skb+0x1ae/0x7d0 net/core/skbuff.c:700
   rxe_init_packet+0x235/0x7c0 drivers/infiniband/sw/rxe/rxe_net.c:599
   rxe_requester+0x1109/0x42d0 drivers/infiniband/sw/rxe/rxe_req.c:805
   ...

For an RDMA CQ the list is not the only casualty: the two ->poll() calls
share cq->wc in ib_poll_handler(), so the second __ib_process_cq() can
overwrite work completions that the first one has not handled yet.

Serialize irq_poll_softirq() on a CPU with a per-CPU local_lock_t, taken
with local_lock_nested_bh() around the whole function. The head entry
stays on the per-CPU list while ->poll() runs, so the lock has to cover
->poll() as well; on PREEMPT_RT, tasklet_action_common() also holds a
per-CPU lock across the tasklet callbacks. A second run on the same CPU
then waits until the first one leaves irq_poll_softirq(), and the first
run is boosted to the waiter's priority if that is higher. The time
window of a run starts after the lock is taken, so a run that waited
for the lock still gets its full time. Without PREEMPT_RT the lock only
adds lockdep annotations, and with CONFIG_PREEMPT_RT_NEEDS_BH_LOCK it is
never contended.

Fixes: 3253cb49cbad ("softirq: Allow to drop the softirq-BKL lock on PREEMPT_RT")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Found with a test that runs NVMe over RDMA on rxe in one guest (nvmet
with an rdma port, the host connected to it, four I/O threads, and a
thread that deletes and reconnects the controller every 7 s), on
syzbot's PREEMPT_RT config with KASAN and lockdep. Unpatched mainline
(292ac9b693fa), QEMU:
  PREEMPT_RT (no BH lock):              3 of 3 runs crash as above
                                        at the start of I/O
  PREEMPT_RT + PREEMPT_RT_NEEDS_BH_LOCK: 0 of 3, 150 s each
  !PREEMPT_RT (PREEMPT=y):              0 of 2, 150 s each
A test-only check in irq_poll_softirq(), which WARNs when a second task
enters it on a CPU while another task is still in it, showed the two
runs directly: ksoftirqd/0 was still in irq_poll_softirq() when an rxe
work item entered it on the same CPU from local_bh_enable() in
__alloc_skb().

With this patch on the same PREEMPT_RT config, a QEMU run of 300 s
(259k I/Os, 35 reconnects), and three more runs with the previous form
of this patch, which read start_time before taking the lock (170k to
260k I/Os each): no crash and no lockdep or KASAN report. The same test in kGym (a QEMU test platform built on syzkaller's
tools, 5 instances of 10 minutes per job): unpatched 2 of 5 crash; with the
lock taken before start_time was read (the previous form of this
patch) 0 of 20.

AI tools assisted with the analysis, the code and the changelog.

 lib/irq_poll.c |   16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/lib/irq_poll.c b/lib/irq_poll.c
index 08b242b..a3ddb90 100644
--- a/lib/irq_poll.c
+++ b/lib/irq_poll.c
@@ -11,10 +11,18 @@
 #include <linux/cpu.h>
 #include <linux/irq_poll.h>
 #include <linux/delay.h>
+#include <linux/local_lock.h>
 
 static unsigned int irq_poll_budget __read_mostly = 256;
 
 static DEFINE_PER_CPU(struct list_head, blk_cpu_iopoll);
+/*
+ * On PREEMPT_RT without CONFIG_PREEMPT_RT_NEEDS_BH_LOCK, softirq
+ * processing is preemptible and two tasks on one CPU could otherwise
+ * run irq_poll_softirq at the same time and both poll the head entry.
+ */
+static DEFINE_PER_CPU(local_lock_t, blk_cpu_iopoll_lock) =
+	INIT_LOCAL_LOCK(blk_cpu_iopoll_lock);
 
 /**
  * irq_poll_sched - Schedule a run of the iopoll handler
@@ -77,10 +85,13 @@ EXPORT_SYMBOL(irq_poll_complete);
 
 static void __latent_entropy irq_poll_softirq(void)
 {
-	struct list_head *list = this_cpu_ptr(&blk_cpu_iopoll);
+	struct list_head *list;
 	int rearm = 0, budget = irq_poll_budget;
-	unsigned long start_time = jiffies;
+	unsigned long start_time;
 
+	local_lock_nested_bh(&blk_cpu_iopoll_lock);
+	start_time = jiffies;
+	list = this_cpu_ptr(&blk_cpu_iopoll);
 	local_irq_disable();
 
 	while (!list_empty(list)) {
@@ -133,6 +144,7 @@ static void __latent_entropy irq_poll_softirq(void)
 		__raise_softirq_irqoff(IRQ_POLL_SOFTIRQ);
 
 	local_irq_enable();
+	local_unlock_nested_bh(&blk_cpu_iopoll_lock);
 }
 
 /**
-- 
2.53.0

