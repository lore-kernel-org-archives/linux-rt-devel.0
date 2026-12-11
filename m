Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012618;
	b=vf1dqlwlYlkvMG5l5blonnwUSURTpuN/o1BgnKPnSc8jeCdaePPgh1r+Y7nJn5EceGk4
	 V4wrKX2WdiFfJISYzPiV5TXEAQLCrow137nVE1Km/wYKUXcuNsXDhFypgEkhIYGeUGIiO
	 EwgxlazJ5h7ounwnRDM8bmV/LeskUvLrWBaU/3h5aKIHgrOv5ZASGwvspVdJVQOJfSr81
	 NLT6ASG3+U+AUp/xhHocJD0dTLQgMmM2P5Sk8iUNj12ue61IkXBXPWnA9qGBlpUIEm3+s
	 H61KuO07TMsTGB1HgmAsCWPDGVyZnGLlQma5sr8S4PqncWtfqYFDpzKe9bezbQ4hwDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012618;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=POjdzBO/7vquMJ82DCtOIdQV7gUF9sQSGnM3ABK/utg=;
	b=qaJ0CmiX3cehu7WpfjWXqE7kPfeQMoGASeacOLAWlWnxBfmyqqSuS7AY3VD5oGMYYoie
	 uLH/IUZELxQJGm+BNKD0TTIlnlwrlqM3NiY1UMh4JLnhgmcin+xD6RrAUNN9SDOHuCe58
	 VBvE0jBltWsO6BglKeh8Ev3F5cYrSJo+flrZAq97ZJp83DDKmLB7X09p0cT5Xg9GlcHkg
	 AmgNwM8ofr1kqkgthuCW3mUGS7lcr3epFUYBEAdSZusWe8pw0RVLv7KOhLAgFfVjYvNQr
	 jZ/0XzoicreUuuu1ZU+UHJ8ImI/CS7EsjhoiSXKyQ54e4NtemhhPBs2Wg3nDUfJfqRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDLEd6cL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A11606A325;
	Fri, 11 Dec 2026 18:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDLEd6cL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 665FE1F01563;
	Fri, 11 Dec 2026 18:10:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012617;
	bh=POjdzBO/7vquMJ82DCtOIdQV7gUF9sQSGnM3ABK/utg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lDLEd6cLXJyHr7lElLQ6MrgAn5sdKrgjdyXXemK+5Snl5imgFQVk29bf+BalZCfcr
	 JgSZtEzQKDmOLAMqYi/3XLM4f3j84hy/qiMGTimvaKbP3czZy4heQZpp433gYbSxKe
	 lb9Zn2/5E6VeZfpBmWRe5OUTzbucuru23RmcwLorR/TKGmRcxbrPe3Yrt/hq4dDoaB
	 NamzvM4DUomHC43NKO4CbGYD/5nIN3euOHJ2ZNXOG1DCm/7jehISiuhwosWUSiUe4V
	 tpc20FKW6Ak0Ql4EYNpOLjvWRoY5lcmqaor20MQEqNKlk94Jk2EtiNag8CiMy9S455
	 jqSRdSF9s/g+g==
Message-ID: <sashiko-outbox-264225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 50/58] cgroup/cpuset: Add cpuset_cpus_allowed_rcu()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <9fa9ee441612acb6392ce078592ab3b4fac093cf.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <9fa9ee441612acb6392ce078592ab3b4fac093cf.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 18:10:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] cgroup/cpuset: TOCTOU race in guarantee_active_cpus() under
  RCU
- [Low] cgroup/cpuset: missing data_race() in cpuset_cpus_allowed_rcu()
--

commit db82bd30ae1291026e816b13d6b3134b60cde5de
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

cgroup/cpuset: Add cpuset_cpus_allowed_rcu()

This commit adds cpuset_cpus_allowed_rcu() to read a task's allowed
cpuset CPUs under RCU without taking cpuset_mutex or callback_lock, and
updates guarantee_active_cpus()'s comment to allow RCU-only callers.

> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 7cc8577179958..3154667258675 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -511,7 +511,8 @@ static inline bool partition_is_populated(struct cpus=
et *cs,
>   * One way or another, we guarantee to return some non-empty subset
>   * of cpu_active_mask.
>   *
> - * Call with callback_lock or cpuset_mutex held.
> + * Call with callback_lock or cpuset_mutex held. Or call it under RCU
> + * alone, and accept a stale mask, as cpuset_cpus_allowed_rcu() does.
>   */
>  static void guarantee_active_cpus(struct cpuset *cs, struct task_struct =
*tsk,
>  				  struct cpumask *pmask)

[Severity: Medium]
Can guarantee_active_cpus() return an empty pmask when called under RCU
alone?

guarantee_active_cpus() reads cs->effective_cpus twice without
callback_lock or cpuset_mutex: first in cpumask_intersects(), then in
cpumask_and().  On cgroup v2, update_cpumasks_hier() calls
reset_partition_data() on non-partition updates, which transiently writes
an all-zero mask into cs->effective_cpus before copying
parent->effective_cpus whenever cs->cpus_allowed is empty or disjoint
from parent->effective_cpus:

CPU0                                CPU1
cpuset_cpus_allowed_rcu()
  guarantee_active_cpus()
    cpumask_intersects(
      cs->effective_cpus, pmask)
      -> true
                                    update_cpumasks_hier()
                                      spin_lock_irq(&callback_lock)
                                      reset_partition_data(cs)
                                        cpumask_and(cs->effective_cpus,
                                          parent->effective_cpus,
                                          cs->cpus_allowed) -> 0
    cpumask_and(pmask, pmask,
      cs->effective_cpus)
      <-- pmask becomes empty
                                        cpumask_copy(cs->effective_cpus,
                                          parent->effective_cpus)
                                      spin_unlock_irq(&callback_lock)

When pmask comes back empty, __cpuset_cpus_allowed_locked() takes the
top_cpuset fallback and masks out subpartitions_cpus instead of walking
up to parent_cs(cs).  For a task in a member cpuset under a valid
subpartition, this returns CPUs from top_cpuset's root domain rather than
the task's partition.

In the later deadline callers that reach cpuset_cpus_allowed_rcu()
outside a rebuild (commits "sched/deadline: Count again a departed task
that a boost brings back" and "sched/deadline: Keep a reaped deadline
task in a rebuild"), this misaccounts the task's deadline bandwidth into
top_cpuset's root domain until migration, release, or a later rebuild.
Could guarantee_active_cpus() check the result of cpumask_and() and retry
or walk up to parent_cs(cs) instead of returning an empty mask?

[ ... ]

> @@ -4861,6 +4862,23 @@ void cpuset_cpus_allowed(struct task_struct *tsk, =
struct cpumask *pmask)
>  	spin_unlock_irqrestore(&callback_lock, flags);
>  }
> =20
> +/**
> + * cpuset_cpus_allowed_rcu - return cpus_allowed mask from a task's cpus=
et.
> + * @tsk: pointer to task_struct from which to obtain cpuset->cpus_allowe=
d.
> + * @pmask: pointer to struct cpumask variable to receive cpus_allowed se=
t.
> + *
> + * Similar to cpuset_cpus_allowed(), but read the cpusets under RCU
> + * alone, so that a caller can hold a raw spinlock. RCU keeps the cpusets
> + * from being freed. Without cpuset_mutex or callback_lock, a change of
> + * the cpusets in progress can make the mask stale. The caller must
> + * accept a stale mask.
> + */
> +void cpuset_cpus_allowed_rcu(struct task_struct *tsk, struct cpumask *pm=
ask)
> +{
> +	guard(rcu)();
> +	__cpuset_cpus_allowed_locked(tsk, pmask);
> +}

[Severity: Low]
Will this trigger KCSAN data-race warnings on cs->effective_cpus and
subpartitions_cpus?

__cpuset_cpus_allowed_locked() and guarantee_active_cpus() perform plain
bitmap reads of cs->effective_cpus and subpartitions_cpus, while writers
such as update_cpumasks_hier() and partition_xcpus_add() mutate those
masks in place under callback_lock.  Callers outside a rebuild
(dl_task_undepart() and dl_task_depart() added later in this series)
invoke cpuset_cpus_allowed_rcu() without cpuset_mutex, callback_lock, or
data_race().

Wrapping the lockless read with kcsan_disable_current() and
kcsan_enable_current() (or data_race()) would prevent KCSAN from
reporting these expected concurrent reads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D50
