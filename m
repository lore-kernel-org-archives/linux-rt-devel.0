Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231872;
	b=mrSeMIckzVAnmiG5dMpYaa38EIB5RiZhlbmurRsxAup5drOnXt8UBcmPbo3S+tNZg0Ch
	 oIwOu9MQlsa8avTR3DDhgUf9X/GqtDwVT4U6mrPObgkeL+7O/mgw7JfZCjBz5TmuiObJS
	 RIgrhg28J5FnMsvLdCXq4TcECUYOjZKdpTtu8A3y/pcHF3skLcm5tZOWSpiPV18csHiL+
	 8G5zWrY0/Th3rIYc2XqDN1a+kkUqKRQvfeKuaxOJjWItDXgIGio1E8YQ2dRYil+FJFOzX
	 perDrNFWQUevUMCZ+1A9L/EpTDIw9T/ekzvO+sveRdZFjXz6kd+o0bgKtF18/qcE/kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Rx2aL5/CYeb1w625vc+IesoaJOuEW19ce8vqlP8Jh7s=;
	b=vuwqzsABh/4MtPdwEjUsw1UyHXyZlFf+ZC6+k++g8iOpM2yclkYGz0Dl3RUQuAr1pS4P
	 lwOMy4d5cWPXoXg7c+stPDX6nvZ68kXcMvdyO9GybqaLmg5m0gi7AititTrfteyqD/0A9
	 aydRotR9AfNWKUUwe60GDQT4Fx3VcX6jpwIu25TKM79nLDnFV38u9UQI+4DVxC5eOa25w
	 NNwl0LSH3JfvSR/N/beh38Mx9pQGb4/sHLKTTvlC3c3XLG1cFWQOMYiJQ55zJ6Ga/Kamv
	 Ob+9rZs4dGkbomKl9shszld+raKppKbjDNwVfDuT/JSRcPwFMvLNsUP4jpssew79ULw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tyuMVKV8;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82D0606A31D
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 07:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C82D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tyuMVKV8
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3692214c88.1
        for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 23:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231870; x=1797836670; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rx2aL5/CYeb1w625vc+IesoaJOuEW19ce8vqlP8Jh7s=;
        b=tyuMVKV8ffL+iRIEZ1dvf3+NB4s76BGqQ5xGEdHBYg1TIowSpUh7ph+6Ai3//pDwx7
         +xjoloEWNd8nb38k/eFbPSL9uidO+M666SsECLpDdJihIOT3MRfLrzw+NE/Q9Pyot8zy
         uknqBAcadvi+jcy+YU/DYJI/sS9iI5blc1BohX7jCZO/uXeviowriw67Ig37Ao4G8XVD
         +LtH4/MuY6zvtWsb/lSZ4rFlw9e1hC1iXvewn/QAVlkRqymSdeCEVer6hDO+CI1DGNw/
         S0bkzqLN5DHeG5VbNQW5MoEuv6Q0/jXcpNWoI7Ilrt4lyW8XbRAzpRwvdZpQ7a+5auQQ
         9org==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231870; x=1797836670;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rx2aL5/CYeb1w625vc+IesoaJOuEW19ce8vqlP8Jh7s=;
        b=UpKbg7jzRd+jBg0NUdilPBOIVJ6VZ5vHMeG6cRWeFAWg84qTO4w5YClOK471HXp/yw
         Ofjurttbfrn8AIjWsKgi2npB4AY/gsWaDCxh1Qq1xir3W9sslujxMAnNBcEBpGht6Mw6
         OniKYpx1jenixi2QhC5qP/6jukshCM2JXze/+WRlHbgOgoQ5WQDXTu6ng00+hZMGWBZc
         D6S7y2GtkV/7usdNy712dBLncpEMqzEi+TNDIARTP5Be9Zfj4ArNKSVU7EmnVAWsQDpt
         nhgOi7O5MRSYhKVdU/zuaia6Mzcn573Sn2ib3G4FIeS95dTrpGrUCXYsWHmwn33YhdtK
         Xtdw==
X-Forwarded-Encrypted: i=1; AL+hErF45HKfrXFhzQ+H7i66+xAk9r/bOhGRS++LGtXm/2/sQcXrqlGzuF5ui+tFYGjFS6+5MILxWjzUyPMYJyVI7g==@lists.linux.dev
X-Gm-Message-State: APuU4Z/pLXx5ibe9ATOBaCJzHkzwvcRr33D1KrOUGPSalZnnbGge29sI
	fAi58rk4LdOKCCgKfS7149S6EfwARIgagciGM0eEFu3SbU0mGYT/KCLU
X-Gm-Gg: AZFdTZc82/FpAycNwZh3kGcAOFbaN8pLCC5aU1KHRBY4WnELlTJIi2BN2sO57EM29CG
	XxO9OwC9fHYEwJwvsPNyJj42OByqDXixFP9pO4erHyLSK3Ia8fOk9DVrrYjw6ZHfXbW4KRTteDr
	Vf30EYXdQ8es24+SEGsltAYM3P8oSnmbzpab3HC8bY2Vj/XAAPhNFpS3enZrjyB/GEL30uJ1XIG
	zybLU67fIVga6KOP+OJRKHF8x4hST+pm6Jb1sIxhAj6yi4/Gi5qqaZzaZA4Bcgm1YvwW8A3eqkM
	a/mLaavGh43IKnmXfk5Bkbt8/50sVND+oveXIRjPBysriCcSKKacX3os9WNSY/DhoDK/k24DHTj
	8gMcOmUz3uNH6+jE0nMI6Z13gtsS85QsKn1mGc0vH10gE3fVBV/nhZ1CAqwZ8/i0grrTlF+6NKA
	WMPsgC9ali4FirzTN0gIkBGTxtj0SjbvSfg08MN9vFUFPLD+1Fwh23hW4sL++bufeM3vAJFqIkZ
	eP8exbzxXxIlslFdLuNIq2dl/o2Qkv+xyz5BZMxnPjAA+e4aBchBkUyXbD90JgIYNmb2x1TNRTH
	2ux8VWWgIF22Mtm90eDQ21lMRPCiCUJ49zcMl1FeZcvkzF0Hr+mExz8bQiBGv70jVjeYa1myP5L
	xiDWKHaFEwDoFToq898Lzqt+7o/H6or85dE8xK0f+2zO5ujxAPzGQtLrb
X-Received: by 2002:a05:701a:c973:b0:1b7:75d0:ef30 with SMTP id a92af1059eb24-1b775d0f600mr806228c88.30.1797231869522;
        Sun, 13 Dec 2026 23:04:29 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62212396esm21801732c88.5.2026.12.13.23.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:04:28 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Austin Schuh <austin.linux@gmail.com>,
	linux-rt-devel@lists.linux.dev,
	netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: PREEMPT_RT: packets from RT tasks wait for a preempted qdisc runner
Date: Sun, 13 Dec 2026 23:04:24 -0800
Message-ID: <20261214070425.3558039-1-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="===============0564124069221279053=="
Content-Transfer-Encoding: 8bit

--===============0564124069221279053==
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hi Sebastian,

On PREEMPT_RT, a packet sent by an RT task can wait for a preempted
SCHED_OTHER task that is running the same qdisc. The RT task queues the
packet, sees that the qdisc is running and returns. Nothing boosts the
runner, so the packet goes out only when the runner gets its CPU back,
even with other CPUs idle.

We hit this on arm64 robot controllers with a prio qdisc: control
traffic from SCHED_FIFO tasks was held for as long as RT work on another
CPU kept a background sender off its CPU.

As far as I can tell, this is RT specific. Without PREEMPT_RT the runner
has BH disabled for the whole transmit, so it can't be preempted while
it owns the qdisc. The same test on a non-RT net-next kernel with
full preemption had no probes over 5 ms; the worst was about 1 ms.

History, as far as I can reconstruct it:
  - 64445dda9d83 ("net: dev: Always serialize on Qdisc::busylock in
    __dev_xmit_skb() on PREEMPT_RT.") looks like it was meant to cover
    this. But the runner releases busylock once it owns the qdisc, so a
    runner preempted during the transmit still holds up everyone queued
    behind it. v6.18 stalls in the test below.
  - 100dfa74cad9 ("net: dev_queue_xmit() llist adoption") removed
    busylock in v6.19, along with the RT special case. The behaviour on
    net-next is about the same as on v6.18.
  - NOLOCK qdiscs (pfifo_fast) have the same problem through the
    seqlock trylock.

Reproducer
----------

The attached qdisc_rt.c needs no kernel changes. It uses a veth pair
into a netns, with prio or pfifo_fast on the sending side:
  - SCHED_OTHER bulk UDP sender on CPU 1, usually the qdisc runner
  - SCHED_FIFO 6 hog on CPU 1, 10 ms bursts every 5-40 ms
  - SCHED_FIFO 20 probe on CPU 0, UDP ping every 200 us through the
    same qdisc, to an echo server on CPU 3

Setup:
  ip netns add peer
  ip link add v0 type veth peer name v1 netns peer
  ip addr add 10.68.0.1/24 dev v0; ip link set v0 up
  ip -n peer addr add 10.68.0.2/24 dev v1; ip -n peer link set v1 up
  tc qdisc replace dev v0 root prio
  ip netns exec peer ./qdisc_rt echo 10.68.0.2 &
  ./qdisc_rt run 20 10.68.0.2

x86_64 VM, 4 CPUs, 20 s runs. Probes with an RTT over 5 ms, three runs
each:

  kernel                          prio            pfifo_fast
  v6.18.67, PREEMPT_RT            101, 119,  97   -
  net-next a53bed0517b2, RT       127, 116, 131    53, 56, 70
  net-next a53bed0517b2, PREEMPT    0,   0,   0     0,  0,  0

Each stall is a probe waiting out a whole hog burst.

To help understand the mechanism, I had Claude write a prototype. It is
below, against net-next. It is there to illustrate the problem rather
than as a proposed fix.

The idea is to give RT senders something to block on, so that priority
inheritance boosts a preempted runner:

  - On PREEMPT_RT, whoever runs the qdisc also holds q->seqlock, which
    is an rt_mutex there. That covers __dev_xmit_skb() and
    net_tx_action() for locked qdiscs, and already holds for NOLOCK
    ones.

  - RT and DL senders (rt_or_dl_task(current)) take seqlock before they
    queue their packet. If the runner was preempted, they block, boost
    it, and once it finishes they run the qdisc and send their own
    packet. For NOLOCK qdiscs, they take seqlock in qdisc_run_begin()
    instead of trying it.

  - Everybody else keeps Eric's defer_list path: queue and leave if
    someone else is already there. Only the task that queues the first
    packet waits for seqlock.

With the prototype, the same runs give 0 stalls on both qdiscs, and
lockdep is clean.

Two things came up along the way:

  - The RT sender has to take the lock before it queues its packet. In
    a first attempt it queued first and then waited. The boosted runner
    then sent the RT packet itself, which on veth put it in the runner's
    own CPU backlog. The runner lost its boost and was preempted before
    that backlog was processed, so about 12 stalls per run remained.

  - Making every sender take the lock, which is roughly what
    64445dda9d83 intended, also fixes the stalls, but throughput
    collapses with several senders. 64-byte UDP, N SCHED_OTHER senders
    one per CPU, no hog, prio, one 10 s run each, kpps:

      kernel                  1 sender   2 senders   4 senders
      net-next                  1721       2849        3780
      + prototype               1766       2933        6211
      every sender locks        1748       3048         507

    pfifo_fast with 4 senders: 3798, 3818 and 597 kpps. These are
    single runs; I wouldn't read the 6211 as a gain.

Things I'm not sure about in the prototype:
  - Whether rt_or_dl_task(current) is an acceptable way to decide who
    waits.
  - On NOLOCK qdiscs, an RT sender still queues before it blocks in
    qdisc_run_begin(), so the runner can carry its packet. That didn't
    show up in these tests.
  - The runner now holds seqlock across ndo_start_xmit(). A device that
    transmits back into its own qdisc from there would deadlock on RT.
    I don't know of one that does.

Where would you like to take this from here? Is boosting the runner the
right direction, or would you rather solve it another way? I'm happy to
turn this into a proper patch, or to test whatever you prefer, on the VM
and on our arm64 boards.

The reproducer and the tests were also done with Claude, and I
reviewed all of it.

Thanks,
Austin

---
 include/net/sch_generic.h | 17 +++++++++++++++++
 net/core/dev.c            | 45 ++++++++++++++++++++++++++++++++++++++++++---
 net/sched/sch_generic.c   |  1 +
 3 files changed, 60 insertions(+), 3 deletions(-)

diff --git a/include/net/sch_generic.h b/include/net/sch_generic.h
index 1acaadb3e2cf..8578c889ce8d 100644
--- a/include/net/sch_generic.h
+++ b/include/net/sch_generic.h
@@ -14,6 +14,7 @@
 #include <linux/workqueue.h>
 #include <linux/mutex.h>
 #include <linux/rwsem.h>
+#include <linux/sched/rt.h>
 #include <linux/atomic.h>
 #include <linux/hashtable.h>
 #include <net/gen_stats.h>
@@ -197,12 +198,28 @@ static inline bool qdisc_is_empty(const struct Qdisc *qdisc)
 	return !READ_ONCE(qdisc->q.qlen);
 }
 
+/* On PREEMPT_RT the task running a qdisc can be preempted, and nothing
+ * queued behind it is sent until it runs again.  The runner therefore holds
+ * q->seqlock, and RT and DL senders that would otherwise leave their packets
+ * behind wait for it there instead, so that priority inheritance boosts it.
+ * Other senders keep the lockless paths.
+ */
+static inline bool qdisc_rt_waiter(void)
+{
+	return IS_ENABLED(CONFIG_PREEMPT_RT) && rt_or_dl_task(current);
+}
+
 /* For !TCQ_F_NOLOCK qdisc, qdisc_run_begin/end() must be invoked with
  * the qdisc root lock acquired.
  */
 static inline bool qdisc_run_begin(struct Qdisc *qdisc)
 {
 	if (qdisc->flags & TCQ_F_NOLOCK) {
+		if (qdisc_rt_waiter()) {
+			spin_lock(&qdisc->seqlock);
+			return true;
+		}
+
 		if (spin_trylock(&qdisc->seqlock))
 			return true;
 
diff --git a/net/core/dev.c b/net/core/dev.c
index 9d08c3a33600..2adb46a8e44c 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -4409,6 +4409,7 @@ static inline int __dev_xmit_skb(struct sk_buff *skb, struct Qdisc *q,
 	spinlock_t *root_lock = qdisc_lock(q);
 	struct llist_node *ll_list, *first_n;
 	unsigned long defer_count = 0;
+	bool rt_waiter;
 	int rc;
 
 	qdisc_calculate_pkt_len(skb, q);
@@ -4444,6 +4445,16 @@ static inline int __dev_xmit_skb(struct sk_buff *skb, struct Qdisc *q,
 		goto free_skbs;
 	}
 
+	/* On PREEMPT_RT whoever runs the qdisc holds seqlock, see
+	 * qdisc_rt_waiter().  RT senders take it before queueing, so that
+	 * they wait for (and boost) a preempted runner and then send their
+	 * own skb.  Left to the runner, it could end up in that CPU's
+	 * backlog, e.g. on veth, until the runner gets the CPU back.
+	 */
+	rt_waiter = qdisc_rt_waiter();
+	if (rt_waiter)
+		spin_lock(&q->seqlock);
+
 	/* Open code llist_add(&skb->ll_node, &q->defer_list) + queue limit.
 	 * In the try_cmpxchg() loop, we want to increment q->defer_count
 	 * at most once to limit the number of skbs in defer_list.
@@ -4455,6 +4466,8 @@ static inline int __dev_xmit_skb(struct sk_buff *skb, struct Qdisc *q,
 		if (first_n && !defer_count) {
 			defer_count = atomic_long_inc_return(&q->defer_count);
 			if (unlikely(defer_count > READ_ONCE(net_hotdata.qdisc_max_burst))) {
+				if (rt_waiter)
+					spin_unlock(&q->seqlock);
 				kfree_skb_reason(skb, SKB_DROP_REASON_QDISC_BURST_DROP);
 				return NET_XMIT_DROP;
 			}
@@ -4465,9 +4478,14 @@ static inline int __dev_xmit_skb(struct sk_buff *skb, struct Qdisc *q,
 	/* If defer_list was not empty, we know the cpu which queued
 	 * the first skb will process the whole list for us.
 	 */
-	if (first_n)
+	if (first_n && !rt_waiter)
 		return NET_XMIT_SUCCESS;
 
+	/* An RT sender may take the list before the task that queued its
+	 * first skb gets here; that task then finds defer_list empty.
+	 */
+	if (IS_ENABLED(CONFIG_PREEMPT_RT) && !rt_waiter)
+		spin_lock(&q->seqlock);
 	spin_lock(root_lock);
 
 	ll_list = llist_del_all(&q->defer_list);
@@ -4477,6 +4495,16 @@ static inline int __dev_xmit_skb(struct sk_buff *skb, struct Qdisc *q,
 	 */
 	atomic_long_set(&q->defer_count, 0);
 
+	if (unlikely(!ll_list)) {
+		/* PREEMPT_RT only: an RT sender took our skb.  It may have
+		 * stopped early, see __qdisc_run(), so run what is left.
+		 */
+		rc = NET_XMIT_SUCCESS;
+		if (!test_bit(__QDISC_STATE_DEACTIVATED, &q->state))
+			to_free2 = qdisc_run(q);
+		goto unlock;
+	}
+
 	ll_list = llist_reverse_order(ll_list);
 
 	if (unlikely(test_bit(__QDISC_STATE_DEACTIVATED, &q->state))) {
@@ -4493,9 +4521,12 @@ static inline int __dev_xmit_skb(struct sk_buff *skb, struct Qdisc *q,
 		 * xmit the skb directly.
 		 */
 
-		DEBUG_NET_WARN_ON_ONCE(skb != llist_entry(ll_list,
+		/* On PREEMPT_RT this can be another sender's skb. */
+		DEBUG_NET_WARN_ON_ONCE(!IS_ENABLED(CONFIG_PREEMPT_RT) &&
+				       skb != llist_entry(ll_list,
 							  struct sk_buff,
 							  ll_node));
+		skb = llist_entry(ll_list, struct sk_buff, ll_node);
 		qdisc_bstats_update(q, skb);
 		if (sch_direct_xmit(skb, q, dev, txq, root_lock, true))
 			__qdisc_run(q);
@@ -4519,6 +4550,8 @@ static inline int __dev_xmit_skb(struct sk_buff *skb, struct Qdisc *q,
 	}
 unlock:
 	spin_unlock(root_lock);
+	if (IS_ENABLED(CONFIG_PREEMPT_RT))
+		spin_unlock(&q->seqlock);
 
 free_skbs:
 	tcf_kfree_skb_list(to_free, q, txq, dev);
@@ -6124,6 +6157,9 @@ static __latent_entropy void net_tx_action(void)
 
 			if (!(q->flags & TCQ_F_NOLOCK)) {
 				root_lock = qdisc_lock(q);
+				/* See qdisc_rt_waiter(). */
+				if (IS_ENABLED(CONFIG_PREEMPT_RT))
+					spin_lock(&q->seqlock);
 				spin_lock(root_lock);
 			} else if (unlikely(test_bit(__QDISC_STATE_DEACTIVATED,
 						     &q->state))) {
@@ -6141,8 +6177,11 @@ static __latent_entropy void net_tx_action(void)
 
 			clear_bit(__QDISC_STATE_SCHED, &q->state);
 			to_free = qdisc_run(q);
-			if (root_lock)
+			if (root_lock) {
 				spin_unlock(root_lock);
+				if (IS_ENABLED(CONFIG_PREEMPT_RT))
+					spin_unlock(&q->seqlock);
+			}
 			tcf_kfree_skb_list(to_free, q, NULL, qdisc_dev(q));
 		}
 
diff --git a/net/sched/sch_generic.c b/net/sched/sch_generic.c
index d2e0d20f3ba1..ef8c8075fe3b 100644
--- a/net/sched/sch_generic.c
+++ b/net/sched/sch_generic.c
@@ -754,6 +754,7 @@ struct Qdisc noop_qdisc = {
 	.flags		=	TCQ_F_BUILTIN,
 	.ops		=	&noop_qdisc_ops,
 	.q.lock		=	__SPIN_LOCK_UNLOCKED(noop_qdisc.q.lock),
+	.seqlock	=	__SPIN_LOCK_UNLOCKED(noop_qdisc.seqlock),
 	.dev_queue	=	&noop_netdev_queue,
 	.gso_skb = {
 		.next = (struct sk_buff *)&noop_qdisc.gso_skb,

--===============0564124069221279053==
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="qdisc_rt.c"
MIME-Version: 1.0

// SPDX-License-Identifier: GPL-2.0
/*
 * qdisc_rt: does an RT sender's packet wait for a preempted qdisc owner?
 *
 * A SCHED_OTHER bulk UDP sender on CPU 1 keeps a locked qdisc busy, so it
 * is usually the task running the qdisc.  A SCHED_FIFO 6 hog on CPU 1
 * preempts it in 10 ms bursts.  A SCHED_FIFO 20 probe on CPU 0 pings an
 * echo server through the same qdisc.  If the probe's packet is queued
 * behind the preempted owner it waits for the burst to end, although
 * CPU 0 is free.
 *
 *   qdisc_rt echo <bind ip>                  (in the peer netns)
 *   qdisc_rt run <seconds> <peer ip>         exit 0 pass, 1 fail
 *   qdisc_rt flood <seconds> <peer ip> <n>   n SCHED_OTHER senders, one per
 *                                            CPU, no hog; prints packets/s
 *
 * Needs a veth pair with a locked qdisc (prio) on the sending side and
 * at least 3 CPUs.
 */
#define _GNU_SOURCE
#include <arpa/inet.h>
#include <errno.h>
#include <fcntl.h>
#include <netinet/in.h>
#include <sched.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

#define ECHO_PORT	7001
#define SINK_PORT	7002
#define PROBE_PRIO	20
#define HOG_PRIO	6
#define BURST_US	10000
#define PROBE_GAP_US	200
#define MAX_SAMPLES	(1 << 22)

static uint64_t now_us(void)
{
	struct timespec ts;

	clock_gettime(CLOCK_MONOTONIC, &ts);
	return ts.tv_sec * 1000000ull + ts.tv_nsec / 1000;
}

static void pin(int cpu)
{
	cpu_set_t set;

	CPU_ZERO(&set);
	CPU_SET(cpu, &set);
	if (sched_setaffinity(0, sizeof(set), &set)) {
		perror("sched_setaffinity");
		exit(4);
	}
}

static void fifo(int prio)
{
	struct sched_param sp = { .sched_priority = prio };

	if (sched_setscheduler(0, SCHED_FIFO, &sp)) {
		perror("sched_setscheduler");
		exit(4);
	}
}

static struct sockaddr_in addr(const char *ip, int port)
{
	struct sockaddr_in a = { .sin_family = AF_INET, .sin_port = htons(port) };

	if (inet_pton(AF_INET, ip, &a.sin_addr) != 1) {
		fprintf(stderr, "bad address %s\n", ip);
		exit(4);
	}
	return a;
}

static int echo(const char *ip)
{
	struct sockaddr_in a = addr(ip, ECHO_PORT), s = addr(ip, SINK_PORT);
	int fd = socket(AF_INET, SOCK_DGRAM, 0);
	int sink = socket(AF_INET, SOCK_DGRAM, 0);
	int small = 4096;
	char buf[2048];

	/* The bulk traffic goes to a socket nobody reads. */
	setsockopt(sink, SOL_SOCKET, SO_RCVBUF, &small, sizeof(small));
	if (bind(fd, (void *)&a, sizeof(a)) || bind(sink, (void *)&s, sizeof(s))) {
		perror("bind");
		return 4;
	}
	pin(3);
	fifo(PROBE_PRIO);
	for (;;) {
		struct sockaddr_in from;
		socklen_t fl = sizeof(from);
		ssize_t n = recvfrom(fd, buf, sizeof(buf), 0, (void *)&from, &fl);

		if (n > 0)
			sendto(fd, buf, n, 0, (void *)&from, fl);
	}
}

static void bulk(const char *ip)
{
	struct sockaddr_in a = addr(ip, SINK_PORT);
	int fd = socket(AF_INET, SOCK_DGRAM, 0);
	static char buf[1400];

	pin(1);
	connect(fd, (void *)&a, sizeof(a));
	for (;;)
		send(fd, buf, sizeof(buf), 0);
}

static int flood(int seconds, const char *ip, int n)
{
	struct sockaddr_in a = addr(ip, SINK_PORT);
	long *count = mmap(NULL, 4096, PROT_READ | PROT_WRITE,
			   MAP_SHARED | MAP_ANONYMOUS, -1, 0);
	pid_t pid[64];
	long total = 0;
	int i;

	for (i = 0; i < n && i < 64; i++) {
		pid[i] = fork();
		if (!pid[i]) {
			int fd = socket(AF_INET, SOCK_DGRAM, 0);
			char buf[64] = { 0 };
			long c = 0;

			pin(i % sysconf(_SC_NPROCESSORS_ONLN));
			connect(fd, (void *)&a, sizeof(a));
			for (;;) {
				if (send(fd, buf, sizeof(buf), 0) > 0)
					c++;
				if (!(c & 1023))
					__atomic_store_n(&count[i], c, __ATOMIC_RELAXED);
			}
		}
	}
	sleep(1);
	for (i = 0; i < n; i++)
		total -= __atomic_load_n(&count[i], __ATOMIC_RELAXED);
	sleep(seconds);
	for (i = 0; i < n; i++)
		total += __atomic_load_n(&count[i], __ATOMIC_RELAXED);
	for (i = 0; i < n; i++) {
		kill(pid[i], SIGKILL);
		waitpid(pid[i], NULL, 0);
	}
	printf("flood %d senders: %.0f kpps\n", n, total / 1000.0 / seconds);
	return 0;
}

static void hog(int *bursts)
{
	pin(1);
	fifo(HOG_PRIO);
	srand(getpid());
	for (;;) {
		uint64_t end;

		usleep(5000 + rand() % 35000);
		end = now_us() + BURST_US;
		while (now_us() < end)
			;
		__atomic_add_fetch(bursts, 1, __ATOMIC_RELAXED);
	}
}

/* With QDISC_TRACE set, stop ftrace at the first stall over 5 ms. */
static int trace_on = -1, trace_mark = -1;

static void trace_stall(uint32_t d)
{
	char buf[64];
	int n;

	if (trace_on < 0)
		return;
	n = snprintf(buf, sizeof(buf), "qdisc_rt stall %u us\n", d);
	write(trace_mark, buf, n);
	write(trace_on, "0", 1);
	close(trace_on);
	trace_on = -1;
}

static int cmp(const void *a, const void *b)
{
	uint32_t x = *(const uint32_t *)a, y = *(const uint32_t *)b;

	return x < y ? -1 : x > y;
}

static int run(int seconds, const char *ip)
{
	struct sockaddr_in a = addr(ip, ECHO_PORT);
	struct timeval tv = { .tv_sec = 0, .tv_usec = 100000 };
	uint32_t *rtt = malloc(MAX_SAMPLES * sizeof(*rtt));
	int *bursts = mmap(NULL, 4096, PROT_READ | PROT_WRITE,
			   MAP_SHARED | MAP_ANONYMOUS, -1, 0);
	uint64_t end, next;
	size_t n = 0, lost = 0, over1 = 0, over5 = 0;
	pid_t pb, ph;
	int fd;

	if (sysconf(_SC_NPROCESSORS_ONLN) < 4) {
		fprintf(stderr, "needs 4 CPUs\n");
		return 4;
	}
	if (mlockall(MCL_CURRENT | MCL_FUTURE))
		perror("mlockall");
	pb = fork();
	if (!pb) {
		bulk(ip);
		_exit(0);
	}
	ph = fork();
	if (!ph) {
		hog(bursts);
		_exit(0);
	}

	if (getenv("QDISC_TRACE")) {
		trace_on = open("/sys/kernel/tracing/tracing_on", O_WRONLY);
		trace_mark = open("/sys/kernel/tracing/trace_marker", O_WRONLY);
	}
	fd = socket(AF_INET, SOCK_DGRAM, 0);
	setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &tv, sizeof(tv));
	connect(fd, (void *)&a, sizeof(a));
	pin(0);
	fifo(PROBE_PRIO);
	sleep(1);

	end = now_us() + seconds * 1000000ull;
	next = now_us();
	while (now_us() < end && n < MAX_SAMPLES) {
		uint64_t t0 = now_us(), seq = t0, got;
		struct timespec ts;

		send(fd, &seq, sizeof(seq), 0);
		/* Discard late replies to earlier probes. */
		for (;;) {
			if (recv(fd, &got, sizeof(got), 0) != sizeof(got)) {
				lost++;
				break;
			}
			if (got == seq) {
				uint32_t d = now_us() - t0;

				rtt[n++] = d;
				over1 += d > 1000;
				over5 += d > 5000;
				if (d > 5000)
					trace_stall(d);
				break;
			}
		}
		next += PROBE_GAP_US;
		if (next < now_us())
			next = now_us();
		ts.tv_sec = next / 1000000;
		ts.tv_nsec = next % 1000000 * 1000;
		clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &ts, NULL);
	}
	kill(pb, SIGKILL);
	kill(ph, SIGKILL);
	waitpid(pb, NULL, 0);
	waitpid(ph, NULL, 0);

	if (!n) {
		printf("no replies\n");
		return 4;
	}
	qsort(rtt, n, sizeof(*rtt), cmp);
	printf("%d hog bursts of %d us, %zu probes, %zu lost\n",
	       *bursts, BURST_US, n, lost);
	printf("rtt us: p50 %u p99 %u p99.9 %u max %u; over 1 ms %zu, over 5 ms %zu\n",
	       rtt[n / 2], rtt[n * 99 / 100], rtt[n * 999 / 1000], rtt[n - 1],
	       over1, over5);
	printf("%s\n", over5 || lost ? "FAIL" : "PASS");
	return over5 || lost ? 1 : 0;
}

int main(int argc, char **argv)
{
	if (argc == 3 && !strcmp(argv[1], "echo"))
		return echo(argv[2]);
	if (argc == 5 && !strcmp(argv[1], "flood"))
		return flood(atoi(argv[2]), argv[3], atoi(argv[4]));
	if (argc == 4 && !strcmp(argv[1], "run"))
		return run(atoi(argv[2]), argv[3]);
	fprintf(stderr, "usage: %s echo <ip> | run <seconds> <peer ip>\n", argv[0]);
	return 4;
}

--===============0564124069221279053==--
