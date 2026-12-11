Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011666;
	b=g5UMX3P0sSnDnL9aRIGHAvijWhqTS+Vh77kA13N4AawYpEkr3Y1HLN42wPalJCh4bh/b
	 3nAXCpQCWMK5rFPzybmxIXPa6ezr87x3vxXfDjnOwtgV0zE63qJBmA2wUaMZ1h/JiP7D9
	 xVmMQkX+CWrZk8wnrI7MUxLjidpeW1oEMXDj746/dLKmMSKx4RbSIaqm/0WlEp9ya2E6k
	 BW3TG9dv/p9gr19Ci1iiwN7lMmVn5nNkUsY6kSA7t+JX9JhC1vq9AufQXs+LvJEK06p3r
	 WvBPvXo381/5rxY/lmVunV5wkH/Ol3Vo7SrDBcaTTaaVViba0fzS5fs8aBRYeHkwmLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011666;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W5aT03YVQIIdvM8Z5NmX9Sb1X4Yea4/QD6vE3QRG0TA=;
	b=A7zt2ICru/VkD8mKreincNon1ybS7btdzhU1rS3rdIXRaCTspJbhyLVxfxTZ/Rbza9LU
	 IbqAVqqTsH9fgfAqX7LuqY4ZPffNP2PQZgtbysBaE2PWad+YUz/CHsFIdJZXjqlH3z49F
	 WWSt9LpnfDRU0je9fuFORKZaNPM5IzCBugpvn5Qytb/qjdCJgKaqk18MVJWU8+KEsCozF
	 3lt1so35mwUGdr4EagzvDCLTCyXPYjKi64aJQCORjNB3a2hDo4zTS3RGA5cdWTyZKfkJS
	 S30wZy7c/A+HSiie9tb1iAYTkFwYpjJF339dsl93zDh80ex+BhyCfFghl13tEYqh31w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZs0iBk4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC593606A31A;
	Fri, 11 Dec 2026 17:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZs0iBk4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31A4E1F01563;
	Fri, 11 Dec 2026 17:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011666;
	bh=W5aT03YVQIIdvM8Z5NmX9Sb1X4Yea4/QD6vE3QRG0TA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BZs0iBk4i1HSAbcE0JI+iheqfqryXwYeXKU5zMMFxtwhk+gLu22aC3O8ALcOTBi03
	 QhISVD+zQoDHpFkeF90pFBVlU4JAr8Pf3vR3zHbSSAihCmDVvEN2hIMi0uCpaoQTUJ
	 UtjC+Tm7hhOkhDRxI0FBvD9wiU5AonFgVC6iQXQ6OswkVCtzr6+PQkzOqj/oGabCII
	 4KNppBLcC4iqimUi7gUdWqNZ2Wd5bcRIA3DpgJRB389oOzegGqiPCFjY90SSwnYYw6
	 roJx9CP4IfyTBCW7DmfX+qt3V1C1bgbco1D1SVk4lyjPtGJOfuMe3gDWa1R0yFvnOc
	 wtinssy0WrPuw==
Message-ID: <sashiko-outbox-264185@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 36/58] sched/deadline: Add
 dl_task_keeps_root_domain()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <b6069acb61593bfe22793fe558ca8f977f78f7a3.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <b6069acb61593bfe22793fe558ca8f977f78f7a3.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:54:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] sched/deadline: dl_task_keeps_root_domain() omits
  cpu_active_mask check
- [Low] sched/deadline: TASK_DEAD check before pi_lock in
  dl_task_keeps_root_domain()
--

commit 8e9af53d5cedcfccd8bf8420b26dcba0f35821b8
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Add dl_task_keeps_root_domain()

This commit adds dl_task_keeps_root_domain() and dl_tasks_hold_bw() so
cpuset changes can check whether a new CPU mask or domain rebuild would
take a deadline task out of the root domain counting its bandwidth.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 6493a6b52ed70..7659666848aa6 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
> @@ -5522,6 +5522,75 @@ int dl_bw_deactivate(int cpu)

[ ... ]

> +bool dl_task_keeps_root_domain(struct task_struct *p,
> +			       const struct cpumask *new_mask,
> +			       const struct cpumask *pending,
> +			       const struct cpumask *leaving)
> +{
> +	const struct cpumask *span, *user =3D cpu_possible_mask;
> +
> +	if (!dl_bandwidth_enabled() || !task_has_dl_policy(p))
> +		return true;
> +	/* A dead task does not run again, so its mask does not matter. */
> +	if (READ_ONCE(p->__state) =3D=3D TASK_DEAD)
> +		return true;
> +	/* pi_lock also protects p->user_cpus_ptr. */
> +	guard(raw_spinlock_irqsave)(&p->pi_lock);
> +	guard(rcu)();
> +	span =3D dl_task_bw_span(p);

[Severity: Low]
Can checking TASK_DEAD before taking p->pi_lock race with an exiting
deadline task clearing its parameters?

do_task_dead() sets TASK_DEAD under p->pi_lock, then __schedule() runs
dequeue_task_dl() -> task_non_contending() -> __dl_clear_params() under
rq->__lock without p->pi_lock:

CPU0                                CPU1
dl_task_keeps_root_domain(p)
  READ_ONCE(p->__state) !=3D TASK_DEAD
                                    do_task_dead()
                                      set_special_state(TASK_DEAD)
                                      __schedule()
                                        lock(rq->__lock)
                                        ... -> task_non_contending()
                                          __dl_clear_params()
                                            dl_se->flags =3D 0
                                            WRITE_ONCE(dl_se->dl_bw, 0)
  lock(&p->pi_lock)
  dl_task_bw_span(p)
    dl_task_bw_rd(p)
      read p->dl.flags, dl_bw       <-- data race

This causes a data race on p->dl.flags (via dl_entity_is_special()) and
p->dl.dl_bw, and can spuriously fail a concurrent cpuset write with
-EBUSY.  Moving the TASK_DEAD check under p->pi_lock, as
dl_task_leaves_span() does, serializes against set_special_state().

> +	/*
> +	 * Already out of that root domain, or counted nowhere: this change
> +	 * takes nothing out. Test cpus_mask: in a migrate_disable() section,
> +	 * cpus_ptr holds one CPU.
> +	 */
> +	if (!span || !cpumask_intersects(span, &p->cpus_mask))
> +		return true;

[Severity: Medium]
Should this intersection also mask with cpu_active_mask?

Offline CPUs stay in def_root_domain.span (via rq_attach_root()) and in
p->cpus_mask for top_cpuset tasks.  If a sleeping deadline task counted
in def_root_domain was already moved off its active CPUs (e.g. via
sched_setaffinity() with admission control off), an offline CPU matches.

Because cpuset callers pass active-only masks for new_mask and pending,
dl_task_keeps_root_domain() then returns false and spuriously rejects
cpuset partition or cpuset.cpus changes until the task wakes up.

Using cpumask_intersects_and(span, &p->cpus_mask, cpu_active_mask), as
__dl_task_bw_move_cpu() does, avoids matching offline CPUs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D36
