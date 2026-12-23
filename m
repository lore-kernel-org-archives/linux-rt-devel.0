Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045392;
	b=mZLmhvb2gNgIpRstmo4IVJMeeyM+O/HVkGRwR/iuJr8t145sxGAN9xFxjivIV0BJgtrr
	 A4qNif4ihYdSsC5Tj3UC5ZFdBWuSI94A6a42IqE03xWtPwSJn6HcjT+Tgx4sUCn4uY2dH
	 yonlu8gs7QQ9Vl+k/B++QH1y6R5FqQPTvDlycWKPvxSh61lsVfUakJdU/oQd0mJ3YlW4N
	 doZwjGd19mIvayJjTCT7fp1ujuhGRF/YFIaKcBJ1q1PNP6FSbse0qB5nUfzZ7sHWETGbW
	 LxDup+43p/R8rBLWEVUpqVILbQgN+DsA6t4RwpoVJxw27RalPWdeScorSJpSZdabdbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045392;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ITn4YLuGwYchq02++JZvJWW/8yw9hdybUKfadOoqUMM=;
	b=pb8AAnhlNcTyI3naAHFPnjl92KThZ3jvKKjcFp3SnNbxd0G2ZfHhXU4V4Br6TT82vsi1
	 4kst/bNUwzxYKOQJM/1+pglRYeiFXnqSmPm5erq9zJaoXkDwQQHUYiAnzZA7jFw9Yyskh
	 ERqjAm6ApBqK0WzorZDg3V9+xTOHzz9Z4N7CK5C/EUutbhOhuvlTBOsKvSbA+sl+PZiS5
	 SRhy0Vr1ixq/ceS6KIFsRK/rYs1j/U5qQlD/w5rKhfedCfL7Pu+ZoHOvVu5qs5QRgH9ZJ
	 L8MdjR19cCEYvJ/PZkpUl1M0hahAJiuCC0StjlmWppviM1q1/aotY+mgI2bzGMjB1qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FLfmic29;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4FD606A31A;
	Wed, 23 Dec 2026 17:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FLfmic29
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58D6C1F000D9;
	Wed, 23 Dec 2026 17:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045392;
	bh=ITn4YLuGwYchq02++JZvJWW/8yw9hdybUKfadOoqUMM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FLfmic29Lckvjt0msKA4rjTpBW/G+MmGLl6aDgYp5jetP5Tn/WpLTIcfmr3upG0vK
	 GqN5yeWGHORQffMfzzWw6oSJpB102Wg3Y5FTJ7CYG7MbzIPcdvxtfGLKEgK+K/Ee1G
	 U9R/6ii49Jm3SnWYHR890LICD8Z57Eyak6aPjFBFZqBL0hEILEafMl0DjH3K8ddxA2
	 7vqDLj7H3YXPNZ/2eb8yEPi5q53BgHBvU2Zp6GPSRjhn8K2CDihy2Xnh8RdAOQN4U8
	 9k5lGb1taN1ziXspgSltW11d5oXs4Drj9qzvK4+NRSf3b9xoWMxfJx7T98YF8tPt17
	 9lNBpHTES/rug==
Message-ID: <sashiko-outbox-286447@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/1] mm/vmstat: decay pcp->high of isolated CPUs from
 vmstat_shepherd
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SW9udXQgTmVjaGl0YSAoV2luZCBSaXZlcik=?= <ionut.nechita@windriver.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Vlastimil Babka" <vbabka@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Suren Baghdasaryan" <surenb@google.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, "David
 Hildenbrand" <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Huang Ying" <ying.huang@linux.alibaba.com>, "Marcelo
 Tosatti" <mtosatti@redhat.com>, "Frederic Weisbecker" <frederic@kernel.org>, "Sebastian
 Andrzej Siewior" <bigeasy@linutronix.de>, "Clark Williams" <clrkwllms@kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, linux-rt-devel@lists.linux.dev, ionut_n2001@yahoo.com, sunlightlinux@gmail.com, linux-kernel@vger.kernel.org
In-Reply-To: <20261222170112.32786-2-ionut.nechita@windriver.com>
References: <20261222170112.32786-1-ionut.nechita@windriver.com>
 <20261222170112.32786-2-ionut.nechita@windriver.com>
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
Date: Wed, 23 Dec 2026 17:03:10 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] mm: unbounded drain loop in decay_pcp_high() allows remote
  livelock
- [Medium] mm: decay_pcp_high() stalls below 8 and defeats remote
  lockless skip
- [Medium] mm: remote decay_pcp_high_cpu() causes zone->lock contention
  on isolated CPUs
- [Medium] mm/vmstat: vmstat_shepherd() drains isolated PCPs under
  cpus_read_lock()
- [Low] mm: decay_pcp_high() unconditionally locks pcp->lock on local
  vmstat updates
--

commit cd455720acb40aed1852361c8fd58adc071e280c
Author: Ionut Nechita <ionut.nechita@windriver.com>

mm/vmstat: decay pcp->high of isolated CPUs from vmstat_shepherd

This commit makes vmstat_shepherd() remotely decay pcp->high and drain
excess per-CPU pages for isolated CPUs via a new decay_pcp_high_cpu()
helper, and updates decay_pcp_high() to take pcp->lock around the
pcp->high adjustment and batch draining.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index eb64be8f8848e..833533de742f3 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -2604,11 +2604,18 @@ static int rmqueue_bulk(struct zone *zone, unsign=
ed int order,
>   */
>  bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
>  {
> -	int high_min, to_drain, to_drain_batched, batch;
> +	int high_min, to_drain, batch;
>  	bool todo =3D false;
> =20
> +	/* pageset_update() changes these without taking pcp->lock */
>  	high_min =3D READ_ONCE(pcp->high_min);
>  	batch =3D READ_ONCE(pcp->batch);
> +
> +	/*
> +	 * pcp->lock is taken because the pageset may belong to a remote CPU,
> +	 * see decay_pcp_high_cpu().
> +	 */
> +	pcp_spin_lock_nopin(pcp);

[Severity: Low]
Should the lockless early-return check from decay_pcp_high_cpu() live in
decay_pcp_high() instead?

refresh_cpu_vm_stats() calls decay_pcp_high() for every populated zone on
local vmstat updates without that check, so this now takes pcp->lock even
on idle zones where nothing needs decaying or draining.  Because
pcp_spin_lock_nopin() leaves interrupts enabled, that also lets local IRQ
or softirq allocations fail pcp_spin_trylock() and fall back to
zone->lock.

[ ... ]

> +	while ((to_drain =3D pcp->count - pcp->high) > 0) {
> +		free_pcppages_bulk(zone, min(to_drain, batch), pcp, 0);
>  		todo =3D true;
> -
> -		to_drain -=3D to_drain_batched;
> +		if (pcp->count <=3D pcp->high)
> +			break;
> +		pcp_spin_unlock_nopin(pcp);
> +		pcp_spin_lock_nopin(pcp);
>  	}
> +	pcp_spin_unlock_nopin(pcp);

[Severity: High]
Can this loop livelock when called remotely on an active isolated CPU?

Because to_drain is recomputed from pcp->count - pcp->high on every
iteration with no upper bound and no cond_resched(), the isolated CPU can
win pcp_spin_trylock() between unlock and relock and replenish pcp->count
faster than one batch is drained.  For example, refilling an empty THP
list in __rmqueue_pcplist() -> nr_pcp_alloc() allocates 2 order-9 pages
(a net +512 pages) while each iteration here drains at most batch (<=3D 63)
pages.

Since vmstat_shepherd() calls decay_pcp_high_cpu() under cpus_read_lock(),
a livelock here stalls vmstat_shepherd(), can trigger soft lockups on
non-preemptible kernels, and blocks CPU hotplug and other
cpus_write_lock() callers.  Keeping a monotonic remaining-page budget
(draining min3(remaining, to_drain, batch)) and calling cond_resched()
between batches would bound the loop without draining below pcp->high.

[ ... ]

> +void decay_pcp_high_cpu(unsigned int cpu)
> +{
> +	struct zone *zone;
> +
> +	for_each_populated_zone(zone) {
> +		struct per_cpu_pages *pcp =3D per_cpu_ptr(zone->per_cpu_pageset, cpu);
> +
> +		/*
> +		 * Lockless peek to avoid taking the remote pcp->lock when
> +		 * there is nothing to decay; a stale value only delays the
> +		 * decay until the next vmstat_shepherd() run.
> +		 */
> +		if (data_race(pcp->high <=3D pcp->high_min &&
> +			      pcp->count <=3D pcp->high))
> +			continue;

[Severity: Medium]
Does this lockless skip stop working on small populated zones such as
x86_64 ZONE_DMA?

When zone_batchsize() returns 1, zone_highsize() floors high_min at 4.
Once auto-tuning raises pcp->high above 4, decay_pcp_high() reduces it by
pcp->high >> 3, which truncates to 0 below 8 and leaves pcp->high stuck
at 5..7.

The check here then stays false and vmstat_shepherd() acquires the remote
pcp->lock on every interval forever even with pcp->count =3D=3D 0.
Subtracting max(pcp->high >> 3, 1) in decay_pcp_high() avoids the stall.

> +		decay_pcp_high(zone, pcp);
> +		cond_resched();
> +	}
> +}

[Severity: Medium]
Can remote decay_pcp_high() still cause the isolated CPU to contend on
zone->lock and see periodic cacheline bouncing?

The commit message notes that an isolated CPU racing with decay does not
spin on pcp->lock because pcp_spin_trylock() falls back to zone->lock.
However, free_pcppages_bulk() holds zone->lock for almost the entire time
decay_pcp_high() holds pcp->lock, so the isolated CPU's fallback in
rmqueue_buddy() or free_one_page() spins with IRQs disabled (or blocks on
PREEMPT_RT) on that same zone->lock, and alloc_pages_bulk_noprof() falls
back to a single-page allocation.

Even when nothing needs draining, the lockless peek reads fields in the
same cacheline as pcp->lock and lists[], downgrading the isolated CPU's
hot per_cpu_pages cacheline on every vmstat_shepherd() run.

> diff --git a/mm/vmstat.c b/mm/vmstat.c
> index c6beac6be2bc7..e3257d8eaad90 100644
> --- a/mm/vmstat.c
> +++ b/mm/vmstat.c

[ ... ]

> @@ -2161,13 +2162,18 @@ static void vmstat_shepherd(struct work_struct *w)
>  		 * for all isolated CPUs to avoid interference with the isolated workl=
oad.
>  		 */
>  		scoped_guard(rcu) {
> -			if (cpu_is_isolated(cpu))
> -				continue;
> -
> -			if (!work_busy(&dw->work) && need_update(cpu))
> +			isolated =3D cpu_is_isolated(cpu);
> +			if (!isolated && !work_busy(&dw->work) && need_update(cpu))
>  				queue_delayed_work_on(cpu, mm_percpu_wq, dw, 0);
>  		}
> =20
> +		/*
> +		 * Isolated CPUs never run vmstat_update(), so the pcp->high
> +		 * decay it performs has to be done remotely from here.
> +		 */
> +		if (isolated)
> +			decay_pcp_high_cpu(cpu);
> +
>  		cond_resched();
>  	}
>  	cpus_read_unlock();

[Severity: Medium]
Can running decay_pcp_high_cpu() synchronously under cpus_read_lock()
stall CPU hotplug and delay vmstat updates for other CPUs?

Previously vmstat_shepherd() only did lockless need_update() checks and
queued work under cpus_read_lock().  On large multi-node systems with many
isolated CPUs, this now serially drains pages across all isolated CPUs and
populated zones on one worker, holding cpus_read_lock() across cross-NUMA
free_pcppages_bulk() calls and cond_resched() points.

That stalls concurrent cpus_write_lock() callers (CPU hotplug, suspend)
and readers queued behind them, and delays vmstat_work queuing for
higher-numbered housekeeping CPUs.  Since zone->per_cpu_pageset persists
for all possible CPUs, the isolated CPUs could be drained after
cpus_read_unlock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222170112.3278=
6-1-ionut.nechita@windriver.com?part=3D1
