Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013327;
	b=1Z6X4Ybf+p+OUwPKuhKfVN6nVeNARG4SR4OUeYIuYJTfb6EKsUC4mQRSnCbPZN9RRtve
	 X8NaM32GV5uyIbm/zqFvG8tq1lJ5G3kIhQLhX7Y1gjiUv7Cf0PERDJwISbGGmxS9ioC8N
	 mjbB6LvtnVGjW6Sp0grijRpSp/6H3Gwp+AON46p5wvXfk2iI0WP5ktvNt1JktCdDdoxkc
	 GCIvn/UyKt9jWIFQ0s5JXd7/DPxhxCbohjYV2hXTjCtu7AvEDaCyGyIUiNz9XFUMXQAHo
	 sjKoFnC6ViaHKJVHj5imC5LtPhpD/9owVAZ2GpjSUmA1ITu5LbLgNtckJNQK8IO2iwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013327;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ws4h2xDsklJOomaxPbq4OyNX7Oz/u9I1rTjETiDCLj4=;
	b=O2rjPqT6rMa/KklT/M2eHO4mKJnxL4tF9sN8uYdms5xaGJQ3P8xwTu3ZF+dckOV9WNTW
	 ETm4hxcC81ys0EmijZAaLIurpO8nUWlYw4uZQfh5P46kfIr9LGT23NAsiYjBCdAJW9nt/
	 VjIGvwlkmrLERoZBrb/JfaZvJqyOr4c6ZEyuiydp2fgd4CtO2hMuxTxAdbUWtZQceZkf5
	 8maY7ygJoKBnONEOW0wqFVEX1nPs3+hyGwl/QNM3SzVg0P+PqpkzO5j07+WIkdGnQcFOj
	 hEGeTpiVtyrxxxg9/vg3yIYBtlLVm2lpJB4nXsqabuyLyjAUKxxyzBsCSq9z2Z4WxuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LOR/KWHD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38AF606A31A;
	Fri, 11 Dec 2026 18:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOR/KWHD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F16A01F01562;
	Fri, 11 Dec 2026 18:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013327;
	bh=ws4h2xDsklJOomaxPbq4OyNX7Oz/u9I1rTjETiDCLj4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LOR/KWHDt3R+k2Ixb7MY62onsbJJBGFBP9+l+DgV0Zb7lCqjfD32t5iFM1K2rKVAx
	 W0XKJWPE1a598z1VdHUudnRhgyPMMVpmwig+9usEsH2GLsiBeHF2Ocl5bK/3TWJn0B
	 4sLAeT3qwZ0ut3rFw7kXrz0SPf0Hv4ETnUajKU6sVGd/worADEV5q1fNYOVwo/SNAv
	 WdaGkrHcfq9S3dMJXnvI6sZc6is8oryESWyAkkZR0gR9vJkm2bNAhYbq1GPTLC6gMy
	 67jk8ZqDopE4I0XdVSbRx3I381MsZv7DqeSiw+9Ms+pTE1UgWvGWry0A6zXDivrFWm
	 mm1mBeVOCrqsA==
Message-ID: <sashiko-outbox-264279@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 53/58] sched/deadline: Keep a reaped deadline task
 in a rebuild
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <84f62eb7704b6177be655a0af0599bc056f3028b.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <84f62eb7704b6177be655a0af0599bc056f3028b.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 18:22:06 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] sched/deadline: dl_task_unhash() recounts dropped zombie
  bandwidth
- [Medium] sched/deadline: dl_task_depart() drops recount mark during
  rebuild
- [Medium] sched/deadline: dl_clear_root_domains() uses stale dl_bw_cpu
  on skip_gen mark
- [Medium] sched/deadline: live boosted task misses dl_bw_skip_gen mark
  on depart
- [Medium] sched/deadline: unconditional dl_task_unhash() call under
  tasklist_lock
- [Medium] sched/deadline: dl_task_depart() drops stale-gen bandwidth
  during rebuild
- [Low] sched/deadline: unmarked data race on p->exit_state in
  dl_task_undepart()
--

commit 1c3e625a16be24f72e467ae73c6dc6a06fa78c8c
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Keep a reaped deadline task in a rebuild

This commit adds dl_task_unhash() to release_task() so a reaped deadline ta=
sk
is placed on dl_departed_list before being removed from the task list, and
takes tasklist_lock for reading during deadline admission.  It also keeps
exited tasks on dl_departed_list across PI boosts and updates
dl_clear_root_domains() and dl_task_depart() to account for listed tasks th=
at
still run in the deadline class.

> diff --git a/kernel/exit.c b/kernel/exit.c
> index d5e7bc2af804a..1656b4d1b6616 100644
> --- a/kernel/exit.c
> +++ b/kernel/exit.c
> @@ -264,6 +265,7 @@ void release_task(struct task_struct *p)
> =20
>  	write_lock_irq(&tasklist_lock);
>  	ptrace_release_task(p);
> +	dl_task_unhash(p);
>  	__exit_signal(&post, p);

[Severity: Medium]
Does calling dl_task_unhash() unconditionally on every task reap add an
out-of-line call and a cold cacheline miss under write_lock_irq(&tasklist_l=
ock)?

On non-deadline tasks, p->dl.dl_bw sits on a cacheline untouched since fork,
disjoint from the fields used during exit and reaping.  Every process or
thread exit now loads that cacheline while holding the globally contended
tasklist_lock, even when no SCHED_DEADLINE task exists on the system.

Exporting dl_nr_bw_tasks and gating the call inline with
unlikely(atomic_read(&dl_nr_bw_tasks)) would avoid both the out-of-line call
and the cacheline load when no task holds deadline bandwidth.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 75bdc36ed6d38..b3b8d9323022c 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c

[ ... ]

> @@ -454,8 +459,25 @@ static void dl_task_depart(struct task_struct *p)
> =20
>  	lockdep_assert_irqs_disabled();
>  	guard(raw_spinlock)(&dl_departed_lock);
> -	if (!list_empty(&dl_se->dl_departed_node) || dl_se->dl_bw_cpu < 0)
> +	if (dl_se->dl_bw_cpu < 0)
> +		return;
> +	if (!list_empty(&dl_se->dl_departed_node)) {
> +		/*
> +		 * dl_clear_root_domains() reads a task on the list without its
> +		 * locks. It can find @p just dead, or out of the class. It can
> +		 * then leave @p out: if an earlier rebuild dropped the
> +		 * bandwidth of @p, or if its recorded CPU is inactive. @p keeps
> +		 * its bandwidth until its 0-lag time, so count it now.
> +		 */
> +		if (dl_se->dl_bw_gen !=3D dl_bw_gen &&
> +		    READ_ONCE(dl_se->dl_bw_skip_gen) =3D=3D dl_bw_gen &&
> +		    !dl_bw_rebuilding()) {
> +			cpu =3D dl_task_count_cpu(p);
> +			if (cpu < nr_cpu_ids)
> +				dl_task_count_bw(p, cpu);
> +		}
>  		return;
> +	}

[Severity: Medium]
Can returning without advancing dl_bw_skip_gen when dl_bw_rebuilding() is
true drop a listed task's bandwidth across a second rebuild?

CPU0 (listed task p)              CPU1 (rebuilds)
do_task_dead()
  p->__state =3D TASK_DEAD
                                  dl_clear_root_domains()  (gen =3D G)
                                    sees TASK_DEAD, older dl_bw_gen
                                    dl_bw_skip_gen =3D G
                                  dl_bw_rebuild_begin()    (rebuild G + 1)
  dequeue_task_dl()
    task_non_contending()
      dl_task_depart(p)
        dl_bw_rebuilding() true
        returns, skip_gen stays G
                                  dl_clear_root_domains()  (gen =3D G + 1)
                                    dl_bw_gen !=3D G && skip_gen !=3D G + 1
                                    goto left_out  <-- bandwidth dropped

Because dl_task_depart() does not advance dl_bw_skip_gen to dl_bw_gen + 1,
rebuild G + 1 drops the task's 0-lag bandwidth until inactive_task_timer()
fires, allowing sched_setattr() to over-admit tasks.  Commit "sched/deadlin=
e:
Count a task that departs as its CPU goes offline" does not catch this eith=
er
because its rebuild check requires dl_se->dl_bw_gen =3D=3D dl_bw_gen.

> @@ -474,10 +496,40 @@ static void dl_task_depart(struct task_struct *p)
>  }
> =20
>  /*
> - * Take @p off dl_departed_list, if it is on it. @p comes back to the
> - * deadline class. It keeps the CPU recorded with its bandwidth, and
> - * releases that bandwidth when it leaves the class again. The caller ho=
lds
> - * the rq lock of @p.
> + * Put @p on dl_departed_list if it is a deadline task with a bandwidth.
> + * release_task() calls this before it takes @p off the task list, so
> + * that a rebuild still counts @p until its last schedule. That schedule,
> + * or the inactive timer after it, takes @p off the list. The caller hol=
ds
> + * tasklist_lock for writing: no walk of the task list runs meanwhile.
> + */
> +void dl_task_unhash(struct task_struct *p)
> +{
> +	struct rq_flags rf;
> +	struct rq *rq;
> +
> +	lockdep_assert_held_write(&tasklist_lock);
> +	/*
> +	 * release_task() calls this for every task. So skip the locks for
> +	 * a task without a bandwidth. No admission can set dl_bw from here
> +	 * on: __sched_setscheduler() admits under tasklist_lock for reading,
> +	 * and refuses a task whose exit_state is set. exit_notify() set it
> +	 * under tasklist_lock for writing, before this.
> +	 */
> +	if (!READ_ONCE(p->dl.dl_bw))
> +		return;
> +
> +	/* The release of the bandwidth can still clear dl_bw: test again. */
> +	rq =3D task_rq_lock(p, &rf);
> +	if (dl_task(p) && dl_task_holds_bw(p))
> +		dl_task_depart(p);
> +	task_rq_unlock(rq, p, &rf);
> +}

[Severity: Medium]
Can dl_task_unhash() resurrect a dead zombie's dropped bandwidth onto an
unrelated root domain when wait4() reaps it?

A non-autoreaping SCHED_DEADLINE thread group leader sets TASK_DEAD and joi=
ns
dl_departed_list in do_task_dead() -> dequeue_task_dl() ->
task_non_contending() with inactive_timer pending.  If a root-domain rebuild
then intentionally drops its bandwidth (setting dl_bw_skip_gen =3D dl_bw_ge=
n)
because its root domain has no active CPU left, and the parent calls wait4()
before inactive_timer fires, release_task() -> dl_task_unhash() still sees
dl_task(p) && dl_task_holds_bw(p) and calls dl_task_depart().

The already-listed branch in dl_task_depart() mistakes that for a lockless
read race and calls dl_task_count_cpu(p), which falls back through
guarantee_active_cpus() to an ancestor cpuset and charges an unrelated acti=
ve
root domain without admission checks until inactive_task_timer() fires.
Skipping dl_task_depart() when p is already TASK_DEAD (or already on
dl_departed_list) would prevent this.

[ ... ]

> @@ -494,7 +546,23 @@ static void dl_task_undepart(struct task_struct *p)
>  	if (list_empty(&dl_se->dl_departed_node))
>  		return;
>  	guard(raw_spinlock)(&dl_departed_lock);
> -	list_del_init(&dl_se->dl_departed_node);
> +	/*
> +	 * Keep a task that has exited on the list. It may be off the task list
> +	 * already (dl_task_unhash()), and a rebuild must still count it.
> +	 */
> +	if (!p->exit_state) {

[Severity: Low]
Is this plain read of p->exit_state an unmarked data race with writers in
kernel/exit.c?

dl_task_undepart() holds p->pi_lock, rq->__lock, and dl_departed_lock witho=
ut
tasklist_lock, while exit_notify(), release_task(), and wait_task_zombie()
write p->exit_state with plain stores under write_lock_irq(&tasklist_lock).
On CONFIG_PREEMPT_RT, tasklist_lock is backed by an rt_mutex, so a contendi=
ng
SCHED_DEADLINE task can PI-boost the exiting task into switched_to_dl() ->
dl_task_undepart() concurrently with those stores.  Using READ_ONCE() paired
with WRITE_ONCE() (or data_race()) would avoid KCSAN reports.

> +		list_del_init(&dl_se->dl_departed_node);
> +	} else if (dl_se->dl_bw_gen !=3D dl_bw_gen && dl_bw_rebuilding()) {
> +		/*
> +		 * A boost brought back an exited task whose bandwidth an
> +		 * earlier rebuild dropped. A deboost can take @p out of the
> +		 * class, or @p can die, before dl_clear_root_domains() ends
> +		 * this rebuild of the sched domains. The clear then skips that
> +		 * bandwidth, and the walk skips @p too. So mark @p one rebuild
> +		 * ahead: the clear increments dl_bw_gen, then counts @p.
> +		 */
> +		WRITE_ONCE(dl_se->dl_bw_skip_gen, dl_bw_gen + 1);
> +	}

[Severity: Medium]
What happens if a non-exited departed task whose bandwidth was dropped by an
earlier rebuild is PI-boosted and then deboosted during dl_bw_rebuilding()?

Because p->exit_state is 0, dl_task_undepart() takes the first branch,
unlinks p without setting dl_bw_skip_gen =3D dl_bw_gen + 1, and skips count=
ing
because dl_bw_move_blocked(p) is true during dl_bw_rebuilding().  If p is
then deboosted or dies before dl_clear_root_domains(), dl_task_depart()
re-adds it to dl_departed_list without marking dl_bw_skip_gen, so
dl_clear_root_domains() drops its bandwidth until its 0-lag time.  Commit
"sched/deadline: Count a task that departs as its CPU goes offline" also
misses this because its new mark requires dl_se->dl_bw_gen =3D=3D dl_bw_gen.

[Severity: Medium]
Can a task racing with exit_notify() or release_task() during
dl_bw_rebuilding() similarly lose its stale-generation bandwidth?

If a departed task with dl_se->dl_bw_gen < dl_bw_gen is PI-boosted during
dl_bw_rebuilding() while dl_task_undepart() still observes p->exit_state =
=3D=3D 0,
it is unlinked without setting dl_bw_skip_gen =3D dl_bw_gen + 1.  When
release_task() -> dl_task_unhash() -> dl_task_depart() re-adds it during the
same rebuild and the task is deboosted or reaches TASK_DEAD before
dl_clear_root_domains(), neither dl_bw_gen nor dl_bw_skip_gen matches and
the bandwidth is dropped until its 0-lag time.  Marking
dl_bw_skip_gen =3D dl_bw_gen + 1 in dl_task_depart() whenever
dl_bw_rebuilding() is true and dl_se->dl_bw_gen !=3D dl_bw_gen would close
this gap.

[ ... ]

> @@ -4846,23 +4910,60 @@ static void dl_clear_root_domains(void)
>  		/*
>  		 * Skip bandwidth that an earlier rebuild dropped. It is not
>  		 * counted now, and its release removes nothing
> -		 * (dl_task_release_bw()).
> +		 * (dl_task_release_bw()). Count it anyway if
> +		 * dl_task_undepart() asked for it through dl_bw_skip_gen: a
> +		 * boost brought an exited task back into the class.
>  		 */
> -		if (dl_se->dl_bw_gen !=3D dl_bw_gen - 1)
> +		if (dl_se->dl_bw_gen !=3D dl_bw_gen - 1 &&
> +		    dl_se->dl_bw_skip_gen !=3D dl_bw_gen)
>  			goto left_out;
>  		/*
> -		 * Drop the bandwidth of a task whose CPU is inactive.
> +		 * Drop the bandwidth of a departed task whose CPU is inactive.
>  		 * dl_bw_rebuild_begin() recorded another CPU if the root
>  		 * domain that counted the task had an active one left. The
>  		 * release then removes nothing. A boost of the task back into
>  		 * the class counts it again (dl_task_undepart()).
>  		 */
> -		if (cpu < 0 || !cpu_active(cpu))
> +		if (!cpu_active(cpu))
>  			goto left_out;
> +count:
>  		dl_b =3D dl_bw_of(cpu);

[Severity: Medium]
Does honoring dl_bw_skip_gen =3D=3D dl_bw_gen here charge the stale dl_bw_c=
pu
instead of the root domain where the boosted task actually ran?

Suppose a task departed in root domain A (dl_bw_cpu =3D 0), moved to root
domain B (CPU 1) while SCHED_OTHER, had its bandwidth dropped when CPU 0
went offline, and CPU 0 later came back online into root domain A.  If the
exited task is PI-boosted and deboosted on CPU 1 during dl_bw_rebuilding(),
dl_task_undepart() sets dl_bw_skip_gen =3D dl_bw_gen + 1 while leaving
dl_bw_cpu at 0.  In dl_clear_root_domains(), !dl_task(p) skips the live-task
branch and cpu_active(0) is true, so it falls through to count: with cpu =
=3D 0,
over-accounting root domain A while under-accounting root domain B until
inactive_task_timer() fires.

Commit "sched/deadline: Count a task that departs as its CPU goes offline"
only calls dl_task_count_cpu(p) inside if (!cpu_active(cpu)), so an active
stale dl_bw_cpu still bypasses it.  Resolving cpu via dl_task_count_cpu(p)
whenever dl_se->dl_bw_skip_gen =3D=3D dl_bw_gen before testing cpu_active(c=
pu)
would charge the right root domain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D53
