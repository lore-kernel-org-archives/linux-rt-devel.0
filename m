Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318284;
	b=wZvfCDZzOHkpC47rapF8kPlLG/pX06hdu4UAIokq4BC0MI6zKKxD1SkmHg5Qd90rJhZs
	 H2NO9tcebQJ1mYxr6abML9yRtl1qEd08adbDNnwu1l3njkyqCG6ilS0GnrGFo9tlWlzWW
	 hL7lMlp7+gmV28GKyRf9eNPNHJHSkYfjzGPe30L/BOzIu24+mSvPnjmY4ShrsVwY7Zzl0
	 RtkGpCSzhLRfvKYla0GuYxM0ZSR6r9DCvj2ox8kXhVhGnPMpEDcP8OxS1hWp1qlzbgcQY
	 TTPQShAhWHR1U9QDZ3dFvm701FRUi3roXVTwuzSOkB12yN67Psa+hj54m4nOaV+Gi5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318284;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DZsMXfm0NXzkn4JspsjyI7OEz0DyXOUOBIbuWNpRuYA=;
	b=4gfFrNEUvWWvlsJ78U6eaKhuo6MUR3SF5sACik3lyL6lv5B/LIxp4NDz08t4X8pbHjzA
	 bzAQM6tNO6/KZ4i9VnAzZBQ1r70PDnpu8O7IysytflYnu6Hhgjf9blP4Feg9xyHFEPEAH
	 qZLcQjMeOtuOMZBkKGCcqvgiAEmX12msA9A9wEILshFpV0O2dZRoq5vS891t1oHi1Zne3
	 9y1R4w9eCxrISQIQCRGUUVw92u11VgbIVvxp0nJiKqwk7B3v6KU9PedG3wJcC7uBW/TGz
	 3Mavk8JDlIjg2+RjlkngvDKHdwZZqjV8Rar7FEKJ0/vA2q+hAooLwoUN2bnrlCXT0Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LI2v4mTh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F04E606A31D;
	Tue, 15 Dec 2026 07:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LI2v4mTh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7979C1F00936;
	Tue, 15 Dec 2026 07:04:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797318283;
	bh=DZsMXfm0NXzkn4JspsjyI7OEz0DyXOUOBIbuWNpRuYA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LI2v4mThBPHkGQbh71TwpXzb9VlN6Mppx6V6Hy7PhxCbvpL++Ux7+9fN2wsI7e/8X
	 TlrKlUO2qE/p1dsGRp5oaOnfZfWD2jHGyZ2UR1UEFRd5OE+S54pgIrS0GOpc+B7YKR
	 GGBVpw6UNv8SfJcrmicf67YcPJ82khubRempCR7ovmDtm/EpgOoBBYtVVYcCKtfdqW
	 jsIZr5OLmG5+AJ/RZtS0ffe2bx1JGq1OPKyZXz57I8KHvx54AqUShmuZX8EDAos9NK
	 M09u1s6uV+0iAK43V84230HDiDjj5eZD5rcvu1Vc7GVQtDXKefZ2vgQoXNQD4+Bu8W
	 cYfQ5HgGaYvUg==
Message-ID: <sashiko-outbox-270098@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: PREEMPT_RT: packets from RT tasks wait for a preempted qdisc
 runner
Reply-To: sashiko-reviews@lists.linux.dev
To: "Austin Schuh" <austin.linux@gmail.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261214070425.3558039-1-austin.linux@gmail.com>
References: <20261214070425.3558039-1-austin.linux@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 07:04:43 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [Critical] net: self-deadlock and AB-BA deadlock on q->seqlock across
  ndo_start_xmit()
- [High] net: sched: missing mandatory Signed-off-by trailer in commit
  message
- [High] net: sched: stale txq passed to sch_direct_xmit() after skb
  substitution
- [High] net: sched: blocking seqlock in qdisc_run_begin() deadlocks
  cyclic xmit
- [High] net: sched: qdisc_rt_waiter() matches RT IRQ threads and stalls
  RX-TX
- [Medium] net: sched: RT senders enqueue before seqlock on contended
  NOLOCK qdiscs
- [Medium] net: sched: RT waiters append behind SCHED_OTHER skbs on
  defer_list
- [Medium] net: sched: RT waiters burst-drop own skb without draining
  defer_list
- [Medium] net: sched: shared seqlock lockdep class splats on
  stacked/mirrored devs
- [Medium] net: sched: false sharing between seqlock and defer_list in
  struct Qdisc
- [Medium] net: misattributed xmit return status across senders in
  __dev_xmit_skb()
- [Medium] net: holding seqlock across qdisc_run() blocks enqueuers and
  bulk dequeue
- [Medium] net: blocking on seqlock in net_tx_action() stalls softirqs
  and qdiscs
--

commit 5f7c44faff8ccbd0089080127c205b3a6e194c98
Author: Austin Schuh <austin.linux@gmail.com>

> PREEMPT_RT: packets from RT tasks wait for a preempted qdisc runner
>
> Hi Sebastian,
>
> On PREEMPT_RT, a packet sent by an RT task can wait for a preempted
> SCHED_OTHER task that is running the same qdisc. The RT task queues the
> packet, sees that the qdisc is running and returns. Nothing boosts the
> runner, so the packet goes out only when the runner gets its CPU back,
> even with other CPUs idle.
>
> We hit this on arm64 robot controllers with a prio qdisc: control
> traffic from SCHED_FIFO tasks was held for as long as RT work on another
> CPU kept a background sender off its CPU.
>
> As far as I can tell, this is RT specific. Without PREEMPT_RT the runner
> has BH disabled for the whole transmit, so it can't be preempted while
> it owns the qdisc. The same test on a non-RT net-next kernel with
> full preemption had no probes over 5 ms; the worst was about 1 ms.
>
> History, as far as I can reconstruct it:
>   - 64445dda9d83 ("net: dev: Always serialize on Qdisc::busylock in
>     __dev_xmit_skb() on PREEMPT_RT.") looks like it was meant to cover
>     this. But the runner releases busylock once it owns the qdisc, so a
>     runner preempted during the transmit still holds up everyone queued
>     behind it. v6.18 stalls in the test below.
>   - 100dfa74cad9 ("net: dev_queue_xmit() llist adoption") removed
>     busylock in v6.19, along with the RT special case. The behaviour on
>     net-next is about the same as on v6.18.
>   - NOLOCK qdiscs (pfifo_fast) have the same problem through the
>     seqlock trylock.
>
> Reproducer
> ----------
>
> The attached qdisc_rt.c needs no kernel changes. It uses a veth pair
> into a netns, with prio or pfifo_fast on the sending side:
>   - SCHED_OTHER bulk UDP sender on CPU 1, usually the qdisc runner
>   - SCHED_FIFO 6 hog on CPU 1, 10 ms bursts every 5-40 ms
>   - SCHED_FIFO 20 probe on CPU 0, UDP ping every 200 us through the
>     same qdisc, to an echo server on CPU 3
>
> Setup:
>   ip netns add peer
>   ip link add v0 type veth peer name v1 netns peer
>   ip addr add 10.68.0.1/24 dev v0; ip link set v0 up
>   ip -n peer addr add 10.68.0.2/24 dev v1; ip -n peer link set v1 up
>   tc qdisc replace dev v0 root prio
>   ip netns exec peer ./qdisc_rt echo 10.68.0.2 &
>   ./qdisc_rt run 20 10.68.0.2
>
> x86_64 VM, 4 CPUs, 20 s runs. Probes with an RTT over 5 ms, three runs
> each:
>
>   kernel                          prio            pfifo_fast
>   v6.18.67, PREEMPT_RT            101, 119,  97   -
>   net-next a53bed0517b2, RT       127, 116, 131    53, 56, 70
>   net-next a53bed0517b2, PREEMPT    0,   0,   0     0,  0,  0
>
> Each stall is a probe waiting out a whole hog burst.
>
> To help understand the mechanism, I had Claude write a prototype. It is
> below, against net-next. It is there to illustrate the problem rather
> than as a proposed fix.
>
> The idea is to give RT senders something to block on, so that priority
> inheritance boosts a preempted runner:
>
>   - On PREEMPT_RT, whoever runs the qdisc also holds q->seqlock, which
>     is an rt_mutex there. That covers __dev_xmit_skb() and
>     net_tx_action() for locked qdiscs, and already holds for NOLOCK
>     ones.
>
>   - RT and DL senders (rt_or_dl_task(current)) take seqlock before they
>     queue their packet. If the runner was preempted, they block, boost
>     it, and once it finishes they run the qdisc and send their own
>     packet. For NOLOCK qdiscs, they take seqlock in qdisc_run_begin()
>     instead of trying it.
>
>   - Everybody else keeps Eric's defer_list path: queue and leave if
>     someone else is already there. Only the task that queues the first
>     packet waits for seqlock.
>
> With the prototype, the same runs give 0 stalls on both qdiscs, and
> lockdep is clean.
>
> Two things came up along the way:
>
>   - The RT sender has to take the lock before it queues its packet. In
>     a first attempt it queued first and then waited. The boosted runner
>     then sent the RT packet itself, which on veth put it in the runner's
>     own CPU backlog. The runner lost its boost and was preempted before
>     that backlog was processed, so about 12 stalls per run remained.
>
>   - Making every sender take the lock, which is roughly what
>     64445dda9d83 intended, also fixes the stalls, but throughput
>     collapses with several senders. 64-byte UDP, N SCHED_OTHER senders
>     one per CPU, no hog, prio, one 10 s run each, kpps:
>
>       kernel                  1 sender   2 senders   4 senders
>       net-next                  1721       2849        3780
>       + prototype               1766       2933        6211
>       every sender locks        1748       3048         507
>
>     pfifo_fast with 4 senders: 3798, 3818 and 597 kpps. These are
>     single runs; I wouldn't read the 6211 as a gain.
>
> Things I'm not sure about in the prototype:
>   - Whether rt_or_dl_task(current) is an acceptable way to decide who
>     waits.
>   - On NOLOCK qdiscs, an RT sender still queues before it blocks in
>     qdisc_run_begin(), so the runner can carry its packet. That didn't
>     show up in these tests.
>   - The runner now holds seqlock across ndo_start_xmit(). A device that
>     transmits back into its own qdisc from there would deadlock on RT.
>     I don't know of one that does.
>
> Where would you like to take this from here? Is boosting the runner the
> right direction, or would you rather solve it another way? I'm happy to
> turn this into a proper patch, or to test whatever you prefer, on the VM
> and on our arm64 boards.
>
> The reproducer and the tests were also done with Claude, and I
> reviewed all of it.
>
> Thanks,
> Austin

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required for all
Linux kernel patches.

> diff --git a/include/net/sch_generic.h b/include/net/sch_generic.h
> index 1acaadb3e2cf0..8578c889ce8df 100644
> --- a/include/net/sch_generic.h
> +++ b/include/net/sch_generic.h

[ ... ]

> @@ -197,12 +198,28 @@ static inline bool qdisc_is_empty(const struct Qdis=
c *qdisc)
>  	return !READ_ONCE(qdisc->q.qlen);
>  }
> =20
> +/* On PREEMPT_RT the task running a qdisc can be preempted, and nothing
> + * queued behind it is sent until it runs again.  The runner therefore h=
olds
> + * q->seqlock, and RT and DL senders that would otherwise leave their pa=
ckets
> + * behind wait for it there instead, so that priority inheritance boosts=
 it.
> + * Other senders keep the lockless paths.
> + */
> +static inline bool qdisc_rt_waiter(void)
> +{
> +	return IS_ENABLED(CONFIG_PREEMPT_RT) && rt_or_dl_task(current);
> +}

[Severity: High]
Does qdisc_rt_waiter() match every forced-threaded IRQ kthread on
CONFIG_PREEMPT_RT?

irq_thread() sets SCHED_FIFO on forced-threaded IRQ handlers, and
irq_forced_thread_fn() runs softirqs (including NET_RX_SOFTIRQ / NAPI
poll) via local_bh_enable() -> __do_softirq() in that thread context.
Every RX-driven transmit (forwarding, NAT, TCP ACKs) therefore takes the
blocking seqlock path, serializing multi-queue RX threads on q->seqlock
and stalling NAPI RX polling while waiting for another CPU's qdisc_run().

>  /* For !TCQ_F_NOLOCK qdisc, qdisc_run_begin/end() must be invoked with
>   * the qdisc root lock acquired.
>   */
>  static inline bool qdisc_run_begin(struct Qdisc *qdisc)
>  {
>  	if (qdisc->flags & TCQ_F_NOLOCK) {
> +		if (qdisc_rt_waiter()) {
> +			spin_lock(&qdisc->seqlock);
> +			return true;
> +		}
> +
>  		if (spin_trylock(&qdisc->seqlock))
>  			return true;

[Severity: High]
Can replacing spin_trylock() with a blocking spin_lock(&qdisc->seqlock)
here self-deadlock on cyclic TCQ_F_NOLOCK transmit paths?

ip_tunnel_xmit() only rejects 1-hop loops (rt->dst.dev =3D=3D dev), so a
2-hop tunnel cycle (tunA -> tunB -> tunA) with pfifo_fast re-enters tunA
synchronously via iptunnel_xmit() -> ip_local_out() -> dev_queue_xmit():

__dev_xmit_skb(tunA)
  qdisc_run_begin(qA)
    spin_lock(&qA->seqlock)
  ...
    iptunnel_xmit() -> dev_queue_xmit(tunB) -> ... -> dev_queue_xmit(tunA)
      qdisc_run_begin(qA)
        spin_lock(&qA->seqlock)  <-- self-deadlock in TASK_RTLOCK_WAIT

Previously spin_trylock() returned false and set __QDISC_STATE_MISSED.
With blocking spin_lock(), any RT task or forced-threaded NIC RX IRQ
thread sleeps forever in rtlock_slowlock_locked() while holding
rcu_read_lock_bh(), stalling RCU globally.

[Severity: Medium]
On a contended TCQ_F_NOLOCK qdisc, does an RT sender still enqueue its
packet before blocking on q->seqlock?

In __dev_xmit_skb(), the TCQ_F_NOLOCK branch only calls qdisc_run_begin()
before enqueueing when TCQ_F_CAN_BYPASS and nolock_qdisc_is_empty() both
hold.  When the qdisc is already non-empty, dev_qdisc_enqueue() runs
first and qdisc_run() -> qdisc_run_begin() blocks on q->seqlock
afterward, allowing the boosted SCHED_OTHER runner to dequeue the RT
packet onto its own CPU's backlog (for example via veth_forward_skb() ->
__netif_rx()) where it can still stall once the runner loses PI boost.

> diff --git a/net/core/dev.c b/net/core/dev.c
> index 9d08c3a33600e..2adb46a8e44ca 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c

[ ... ]

> @@ -4444,6 +4445,16 @@ static inline int __dev_xmit_skb(struct sk_buff *s=
kb, struct Qdisc *q,
>  		goto free_skbs;
>  	}
> =20
> +	/* On PREEMPT_RT whoever runs the qdisc holds seqlock, see
> +	 * qdisc_rt_waiter().  RT senders take it before queueing, so that
> +	 * they wait for (and boost) a preempted runner and then send their
> +	 * own skb.  Left to the runner, it could end up in that CPU's
> +	 * backlog, e.g. on veth, until the runner gets the CPU back.
> +	 */
> +	rt_waiter =3D qdisc_rt_waiter();
> +	if (rt_waiter)
> +		spin_lock(&q->seqlock);

[Severity: Medium]
Does using q->seqlock on !TCQ_F_NOLOCK qdiscs introduce cacheline false
sharing with q->defer_count and q->defer_list?

In struct Qdisc, defer_count is ____cacheline_aligned_in_smp, followed
immediately by defer_list and seqlock.  On 64-bit CONFIG_PREEMPT_RT, all
three fit within the first 48 bytes of the same 64-byte cacheline, so
lockless SCHED_OTHER producers updating defer_list and defer_count bounce
that cacheline against runners and RT waiters acquiring or releasing
q->seqlock.

[ ... ]

> @@ -4455,6 +4466,8 @@ static inline int __dev_xmit_skb(struct sk_buff *sk=
b, struct Qdisc *q,
>  		if (first_n && !defer_count) {
>  			defer_count =3D atomic_long_inc_return(&q->defer_count);
>  			if (unlikely(defer_count > READ_ONCE(net_hotdata.qdisc_max_burst))) {
> +				if (rt_waiter)
> +					spin_unlock(&q->seqlock);
>  				kfree_skb_reason(skb, SKB_DROP_REASON_QDISC_BURST_DROP);
>  				return NET_XMIT_DROP;
>  			}

[Severity: Medium]
Should an RT waiter that already holds q->seqlock drop its own packet on
qdisc_max_burst without draining q->defer_list?

If a non-RT first-enqueuer is preempted before acquiring q->seqlock while
other SCHED_OTHER senders push q->defer_count past qdisc_max_burst, an RT
sender takes q->seqlock, drops its own skb with
SKB_DROP_REASON_QDISC_BURST_DROP, and unlocks without draining defer_list
or resetting defer_count.  Nothing boosts the preempted non-RT
first-enqueuer, so every subsequent RT packet keeps hitting the same drop
until that SCHED_OTHER task runs again.

[ ... ]

> @@ -4465,9 +4478,14 @@ static inline int __dev_xmit_skb(struct sk_buff *s=
kb, struct Qdisc *q,
>  	/* If defer_list was not empty, we know the cpu which queued
>  	 * the first skb will process the whole list for us.
>  	 */
> -	if (first_n)
> +	if (first_n && !rt_waiter)
>  		return NET_XMIT_SUCCESS;

[Severity: Medium]
Why does an RT waiter still append its skb behind queued SCHED_OTHER
packets on q->defer_list when it already owns q->seqlock?

After llist_reverse_order(), up to qdisc_max_burst (1000) SCHED_OTHER
packets precede the RT skb, so the RT task enqueues all of them in RT
context first; on a bounded qdisc they can tail-drop the RT skb while
count !=3D 1 masks the drop as NET_XMIT_SUCCESS.  If __qdisc_run() then
exhausts its dev_tx_weight (64) quota before reaching the RT skb and a
concurrent SCHED_OTHER sender has pushed to defer_list, __netif_schedule()
returns early, leaving the RT skb stranded behind a preemptible
SCHED_OTHER task.

> +	/* An RT sender may take the list before the task that queued its
> +	 * first skb gets here; that task then finds defer_list empty.
> +	 */
> +	if (IS_ENABLED(CONFIG_PREEMPT_RT) && !rt_waiter)
> +		spin_lock(&q->seqlock);
>  	spin_lock(root_lock);

[Severity: Critical]
Can holding q->seqlock across sch_direct_xmit() and qdisc_run() ->
ndo_start_xmit() cause a self-deadlock or ABBA deadlock on
CONFIG_PREEMPT_RT?

Previously sch_direct_xmit() dropped root_lock before ndo_start_xmit().
With q->seqlock held across transmit in __dev_xmit_skb() and
net_tx_action(), any synchronous cyclic topology=E2=80=94such as two ipip/g=
re
tunnels routed over each other (tunA -> tunB -> tunA, allowed up to
IP_TUNNEL_RECURSION_LIMIT) with a !TCQ_F_NOLOCK qdisc=E2=80=94self-deadlocks
when a single SCHED_OTHER packet re-enters tunA and hits
spin_lock(&qA->seqlock), and deadlocks across two CPUs on concurrent
opposite traffic:

CPU0                              CPU1
----                              ----
lock(&qA->seqlock)
                                  lock(&qB->seqlock)
lock(&qB->seqlock)
                                  lock(&qA->seqlock)

 *** DEADLOCK ***

CPU0: __dev_xmit_skb(tunA) -> iptunnel_xmit() -> __dev_xmit_skb(tunB)
CPU1: __dev_xmit_skb(tunB) -> iptunnel_xmit() -> __dev_xmit_skb(tunA)

On PREEMPT_RT, rtlock_slowlock_locked() sleeps permanently in unkillable
TASK_RTLOCK_WAIT while holding rcu_read_lock_bh(), stalling RCU
host-wide.  Because an unprivileged user can create this topology inside
a user and network namespace, this is triggerable without host
privileges.

[Severity: Medium]
Will holding blocking spin_lock(&q->seqlock) across q->enqueue() and
ndo_start_xmit() trigger lockdep splats on legitimate stacked or mirrored
devices?

qdisc_alloc() assigns sch->seqlock to dev->qdisc_tx_busylock ?:
&qdisc_tx_busylock rather than a per-qdisc dynamic key like
sch->root_lock_key.  Drivers that do not call
netdev_lockdep_set_classes() (such as DSA user ports calling
dev_queue_xmit() on their conduit NIC in dsa_enqueue_skb(), or two NICs
linked via TC act_mirred in tcf_mirred_forward()) share
&qdisc_tx_busylock, and same-driver stacks like QinQ vlan-over-vlan share
one static per-driver key, triggering false recursive-locking splats
under CONFIG_PROVE_LOCKING.

[ ... ]

> @@ -4477,6 +4495,16 @@ static inline int __dev_xmit_skb(struct sk_buff *s=
kb, struct Qdisc *q,
>  	 */
>  	atomic_long_set(&q->defer_count, 0);
> =20
> +	if (unlikely(!ll_list)) {
> +		/* PREEMPT_RT only: an RT sender took our skb.  It may have
> +		 * stopped early, see __qdisc_run(), so run what is left.
> +		 */
> +		rc =3D NET_XMIT_SUCCESS;
> +		if (!test_bit(__QDISC_STATE_DEACTIVATED, &q->state))
> +			to_free2 =3D qdisc_run(q);
> +		goto unlock;
> +	}

[Severity: Medium]
Can __dev_xmit_skb() now return another sender's NET_XMIT_DROP or
NET_XMIT_CN status to the wrong caller on CONFIG_PREEMPT_RT?

Once an RT sender can drain defer_list ahead of a waiting non-RT task,
ll_list may contain only a third sender's single skb (count =3D=3D 1).  If
dev_qdisc_enqueue() returns NET_XMIT_DROP or NET_XMIT_CN for that skb (or
the qdisc is deactivated), the waiting task returns that error to its own
caller=E2=80=94triggering spurious tcp_enter_cwr() in __tcp_transmit_skb() =
or
-ENOBUFS in ip_send_skb()=E2=80=94while the sender whose skb was actually d=
ropped
hits !ll_list here and receives NET_XMIT_SUCCESS.

[ ... ]

> @@ -4493,9 +4521,12 @@ static inline int __dev_xmit_skb(struct sk_buff *s=
kb, struct Qdisc *q,
>  		 * xmit the skb directly.
>  		 */
> =20
> -		DEBUG_NET_WARN_ON_ONCE(skb !=3D llist_entry(ll_list,
> +		/* On PREEMPT_RT this can be another sender's skb. */
> +		DEBUG_NET_WARN_ON_ONCE(!IS_ENABLED(CONFIG_PREEMPT_RT) &&
> +				       skb !=3D llist_entry(ll_list,
>  							  struct sk_buff,
>  							  ll_node));
> +		skb =3D llist_entry(ll_list, struct sk_buff, ll_node);
>  		qdisc_bstats_update(q, skb);
>  		if (sch_direct_xmit(skb, q, dev, txq, root_lock, true))
>  			__qdisc_run(q);

[Severity: High]
Does substituting skb here pass a stale txq to sch_direct_xmit() on
multiqueue devices sharing a TCQ_F_CAN_BYPASS root qdisc?

When a single root qdisc (such as fq_codel or pfifo) is attached across
all TX queues of a multiqueue device, callers on different queues share
q->defer_list:

CPU0 (non-RT, txq0)       CPU1 (RT)                 CPU2 (non-RT, txq1)
push skbA (first_n=3DNULL)
spin_lock(&q->seqlock)    [holds q->seqlock]
                          drain [skbA], unlock
                                                    push skbC (first_n=3DNU=
LL)
lock(&q->seqlock)
ll_list =3D [skbC]
skb =3D skbC
sch_direct_xmit(skbC, ..., txq0)  <-- locks txq0, transmits on txq1

sch_direct_xmit() then acquires HARD_TX_LOCK and checks stopped/frozen
state on txq0 while ndo_start_xmit() accesses txq1 via
skb_get_queue_mapping(skbC) without txq1's lock or queue_mapping capping,
risking TX ring corruption.  Recomputing txq with skb_get_tx_queue(dev,
skb) (and capping queue_mapping) before sch_direct_xmit() avoids this.

[ ... ]

> @@ -4519,6 +4550,8 @@ static inline int __dev_xmit_skb(struct sk_buff *sk=
b, struct Qdisc *q,
>  	}
>  unlock:
>  	spin_unlock(root_lock);
> +	if (IS_ENABLED(CONFIG_PREEMPT_RT))
> +		spin_unlock(&q->seqlock);

[Severity: Medium]
Does holding q->seqlock across the entire sch_direct_xmit() and
qdisc_run() loop serialize defer_list draining behind packet
transmission?

Previously, sch_direct_xmit() released root_lock during skb validation
and ndo_start_xmit() so the next first-enqueuer could drain defer_list
into q, reset defer_count, and feed try_bulk_dequeue_skb() concurrently.
With q->seqlock held until unlock, that first-enqueuer sleeps for up to a
full dev_tx_weight (64-packet) TX burst, starving bulk dequeue batching
and letting defer_count hit qdisc_max_burst for spurious
SKB_DROP_REASON_QDISC_BURST_DROP drops.

[ ... ]

> @@ -6124,6 +6157,9 @@ static __latent_entropy void net_tx_action(void)
> =20
>  			if (!(q->flags & TCQ_F_NOLOCK)) {
>  				root_lock =3D qdisc_lock(q);
> +				/* See qdisc_rt_waiter(). */
> +				if (IS_ENABLED(CONFIG_PREEMPT_RT))
> +					spin_lock(&q->seqlock);
>  				spin_lock(root_lock);

[Severity: Medium]
Can blocking unconditionally on q->seqlock in net_tx_action() stall
unrelated qdiscs and NET_RX_SOFTIRQ on that CPU?

net_tx_action() has already detached the entire per-CPU sd->output_queue
into head, and NET_TX_SOFTIRQ runs before NET_RX_SOFTIRQ in
__do_softirq().  Sleeping on a contended q->seqlock across another CPU's
full qdisc_run() therefore head-of-line stalls every remaining qdisc in
head, xfrm_dev_backlog(), and subsequent RX softirq processing on that
CPU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214070425.3558=
039-1-austin.linux@gmail.com?part=3D1
