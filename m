Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155043;
	b=fgYKvESRFVf9BG4Nttr0sMZOjzxpjeOXM1vka93lxP78CnrU5u1mJib2rHH/r2nrjc4Q
	 D0Se1NsZtuQtpuaLBY/Ihvsjbmvk27q+OcPE34JxJnP7MbMMKGnpl0UAxMtKfSxLGF6P1
	 1IeknapGeEPc+nciB/GpJsXBk+Gyd/61a9sYgw1YA3S25E+TEFSHQaqOD9zr7YQKcnKA8
	 IIY9SCFlmCS7+BTPTi8pa3XDUSJAncKEPw0wBTW63WbMn9CBlXQPtT4UXI3Sj3A1GqCD1
	 uJGxpuL/fNi2epOJjGXGXP0RVC9xYrQSMFc6hhRtrz208ASUHYkS9rI24iB0VYCatLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155043;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=1D+2YBNi3MulC3a7Dj53/MwPGlDR4Md7+IvUiV1AHd4=;
	b=tbxgYvpt7KhIPnwoW3kgC6L+ZWQ+dxT21Kpmvt5BdIX9kSuqZIwFgTVp/wyFBsJQ2Qxw
	 LOTJkbAM0bmeDGAOJxXWY/8XjVIZ4abMf+s596Bh3th/kSa6+RmDA/zMz9bRQB+k3oH1l
	 koLLCwiYKPp6M5XsG3ArbtDLU3s3XhXQG1x7JHYXKTeSmhRnESoV8yYhQf3AskTDsc7Qb
	 dUD7nRgEHZ/cvXNmZiQNQTTVaVYqXvSJtx6S11IYC+8mQDvtmQ9+YKQ8QPxg2fIeLvuas
	 uyteOe1g0oJrynyUXIaWsYLMbLCio0NqxOLbit38A7cXc4aHrIRql17xMHPlgYzp0vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+Siypi4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9FC606A31A;
	Tue,  1 Dec 2026 19:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+Siypi4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13DA01F000C1;
	Tue,  1 Dec 2026 19:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796155043;
	bh=1D+2YBNi3MulC3a7Dj53/MwPGlDR4Md7+IvUiV1AHd4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a+Siypi4ZS0RTJTCeODJlpI6vNurAR+gk0eMNsEeWUdo/tqaeHXsrABsnO2Ic1Gj9
	 8e6k8fGrqHCPqEl7RhP6O1z8lKrQYCQ8F/CPFSWY8Bn2ucgCz6n4FEmGOIuBDIxTzF
	 kg6JDG7Yq1EgYtyMGhkj8byeuT30l/fN5h0qdAEPrK+sLRHr4wiCPiuqZsvRWb5tTZ
	 n2JNmo1n6M8+RK5VOHZqfw4o1BHN9RHxkiSWN68XsfWF4Q69Bggjjmb1G6OL5Zkybq
	 0RCc4HRpKa//HV722dpEEOk3Zp+zeYykYZkXm78ERtV2fUpOYqZDwVA0pctfy5/WOl
	 DIpLcrIF/BrIA==
Message-ID: <sashiko-outbox-244136@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 33/36] sched/deadline: Keep a reaped deadline task
 in a rebuild
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <3edb25262589e32cd881312999f521f9bab9d910.1796146461.git.mathieu.desnoyers@efficios.com>
References: <cover.1796146461.git.mathieu.desnoyers@efficios.com>
 <3edb25262589e32cd881312999f521f9bab9d910.1796146461.git.mathieu.desnoyers@efficios.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 19:57:22 +0000
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] sched/deadline: stale dl_bw_cpu when dl_task_depart() skips
  queued task
- [Medium] sched/deadline: rebuild drops bandwidth of active task on
  dl_departed_list
- [Medium] sched/deadline: lockless dl_bw check in dl_task_unhash()
  races with setattr
--

commit 4c28f4a343df6c19b2f8f610ef54bf2893d243f4
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Keep a reaped deadline task in a rebuild

This commit adds dl_task_unhash() to place a deadline task on
dl_departed_list in release_task() before unhashing it, and keeps exited
tasks on dl_departed_list in dl_task_undepart().

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index d84a459e7a640..e759e4f27cc7a 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
[ ... ]
> @@ -442,6 +443,27 @@ static void dl_task_depart(struct task_struct *p)
>  	list_add(&dl_se->dl_departed_node, &dl_departed_list);
>  }
> =20
> +/*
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
> +	if (!READ_ONCE(p->dl.dl_bw))
> +		return;

[Severity: Medium]
Can the lockless check of p->dl.dl_bw race with __sched_setscheduler()
admitting p to SCHED_DEADLINE?

__sched_setscheduler() checks p->exit_state under task_rq_lock() without
holding tasklist_lock, and only assigns p->dl.dl_bw later in
__setparam_dl():

CPU0                                  CPU1
__sched_setscheduler(p)
  task_rq_lock(p)
  if (p->exit_state) // 0
  sched_dl_overflow()
                                      do_exit()
                                        exit_notify()
                                          write_lock_irq(&tasklist_lock)
                                          p->exit_state =3D EXIT_DEAD
                                          release_task(p)
                                            dl_task_unhash(p)
                                              !READ_ONCE(p->dl.dl_bw)
                                                --> returns early
                                            __exit_signal()
                                              __unhash_process()
  __setparam_dl()
    dl_se->dl_bw =3D ...
  task_rq_unlock(p)

p is then off the task list and not on dl_departed_list while holding
deadline bandwidth, so a root domain rebuild before p's final schedule
drops its bandwidth from total_bw.

> +	rq =3D task_rq_lock(p, &rf);
> +	if (dl_task(p) && dl_task_holds_bw(p))
> +		dl_task_depart(p);
> +	task_rq_unlock(rq, p, &rf);
> +}

[Severity: Medium]
If p migrates to another active CPU in the same root domain between
release_task() and its final schedule in do_task_dead(), does
dl_task_depart() leave a stale p->dl.dl_bw_cpu?

Because the migration stays within the same root domain,
dl_task_bw_elsewhere() is false and dl_task_move_bw() does not update
dl_bw_cpu.  When p later reaches do_task_dead() and task_non_contending()
calls dl_task_depart(p), p is already on dl_departed_list from
dl_task_unhash(), so dl_task_depart() returns early before reaching
dl_record_bw_cpu():

kernel/sched/deadline.c:dl_task_depart() {
	...
	if (!list_empty(&dl_se->dl_departed_node) || dl_se->dl_bw_cpu < 0)
		return;
	...
	if (dl_se->dl_bw_gen =3D=3D dl_bw_gen && !dl_bw_rebuilding() && cpu_active=
(cpu) &&
	    cpu_rq(cpu)->rd =3D=3D cpu_rq(dl_se->dl_bw_cpu)->rd)
		dl_record_bw_cpu(dl_se, cpu);

If the old dl_bw_cpu goes offline before p's 0-lag time while the CPU p
actually departed from remains active, dl_clear_root_domains() sees an
inactive dl_bw_cpu and drops p's bandwidth.

> @@ -462,7 +484,12 @@ static void dl_task_undepart(struct task_struct *p, =
int cpu)
>  	if (list_empty(&dl_se->dl_departed_node))
>  		return;
>  	guard(raw_spinlock)(&dl_departed_lock);
> -	list_del_init(&dl_se->dl_departed_node);
> +	/*
> +	 * Keep a task that has exited on the list. It may be off the task list
> +	 * already (dl_task_unhash()), and a rebuild must still count it.
> +	 */
> +	if (!p->exit_state)
> +		list_del_init(&dl_se->dl_departed_node);
>  	if (dl_se->dl_bw_gen !=3D dl_bw_gen && !dl_bw_move_blocked(p) &&
>  	    cpu_active(cpu))
>  		dl_task_count_bw(p, cpu);

[Severity: Medium]
Can keeping an active exited task on dl_departed_list cause a rebuild to
drop its bandwidth while it is still running in SCHED_DEADLINE?

Both dl_clear_root_domains() and dl_add_task_root_domain() treat any task
with !list_empty(&dl_se->dl_departed_node) as a departed task: they
require dl_se->dl_bw_gen =3D=3D dl_bw_gen - 1 and cpu_active(dl_se->dl_bw_c=
pu)
instead of picking an active CPU via dl_task_rebuild_cpu(p).

This drops the bandwidth of an in-class task in two cases:
1. If an earlier rebuild dropped an exited task's departed bandwidth
   (dl_se->dl_bw_gen !=3D dl_bw_gen) and the task is PI-boosted back into
   SCHED_DEADLINE while dl_bw_rebuilding() is true, dl_bw_move_blocked(p)
   prevents dl_task_undepart() from calling dl_task_count_bw().  When
   dl_clear_root_domains() and dl_add_task_root_domain() run next, both
   see !list_empty(&dl_se->dl_departed_node) with
   dl_se->dl_bw_gen !=3D dl_bw_gen - 1 and skip the task.
2. If an exited task on dl_departed_list (via dl_task_unhash() or kept
   there by dl_task_undepart()) is running on an active CPU when its
   recorded dl_bw_cpu goes offline, dl_clear_root_domains() and
   dl_add_task_root_domain() check !cpu_active(dl_se->dl_bw_cpu) and drop
   its bandwidth even though the task is still running in the root domain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796146461.gi=
t.mathieu.desnoyers@efficios.com?part=3D33
