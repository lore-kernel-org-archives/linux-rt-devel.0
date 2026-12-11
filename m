Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013031;
	b=xnxF5kMAxDv1ohMPTN6mIi1jlFTQLe7NyuQLK35s0lOuoq6tkJ/8HY4xthtaxvEP92GC
	 ZxOUs1hJumU7qIYEQdySs2gfcRUuDlUEpRnHssEleHWms0XwySdbNHcZB21xBaB/x6AEv
	 48vO497ot8FSV53INWf+zVLjFBGsK5IJDCE3koo568d/nIS6jsDxlLkufk9Nnrw93vBXU
	 1zqdo1pA3eLZNuWtKE7uNa2yoq7t2LsBpldWGrK88moJaHAOW4nYxuQUoo094qIP+chfW
	 hxxD1i/bnEl6RlNLFCVPYWS317rvkVVZQRdH74hi03mEVs54L/q87CvWkLpJgVNVY4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013031;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dzEr8VbXSeaRZ6YG3sI2s7jukX6V0aOpDDkQxh/rK7Y=;
	b=LYLvEw3Zyn6lQNnhPwRVU0o8iKF7XVESuuH5z1tjLMBICnVsPc6uL+XJHnqATVctt7rg
	 Pv8gNre466u8LX9rZ3wYJoyTrRr6Pnx31N9mucQnqb+7CowkXTJ1LJBqTiYupbykBS+hD
	 Wp+fVFKLG0b3GU0+/InXP+qfj1Syw7cltOMRCsCJJKxeVcw0F/QzCCyfm2a1B7z46jMhD
	 WPGQrWNLk9ZYWi7/6rgthpaScJYgyhn3X2LP9lz+CQqHaexYWZ4z45tXQ121i0LGiJjII
	 ptFF5/BEGdv2BdSziykKMCUHoH5FO2UrvYtAY+rDGGLAvhzDjpzSJtokgsupHAW18Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8UfCykk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736BD606A31A;
	Fri, 11 Dec 2026 18:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8UfCykk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF5A61F01562;
	Fri, 11 Dec 2026 18:17:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013031;
	bh=dzEr8VbXSeaRZ6YG3sI2s7jukX6V0aOpDDkQxh/rK7Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n8UfCykkS27oEGBCLVD8eOBRiuUo6PRh7igYoLt0w0DzeNNHPUAa9Vf9jGoy4bKXN
	 hvwiQKwXtWb3MyAkcUQBfLU/XGs/Dwd06DAovAlXvg39i74qbE41usUhDX70M1u9T1
	 EavaLUc0yf9gpnO5Jer8AMDJRhLsqzsG89jN1K6ipAyU19vgIGctErHeUlvt8LcSvv
	 oxSdIAlu/KxHVdv4CJoH//k9kbcK7JfkRqUFWCW+J6riM0tZgXEbynZNfx10MVxwrw
	 PjPKZvTmKri8jFbNWfOTSTnuhJTuAn3ABpc4ATUROQUzkFQaR/xQgSjanbdOLiW18X
	 n2l99GJ3TAz3A==
Message-ID: <sashiko-outbox-264254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 54/58] sched/deadline: Count a task that departs as
 its CPU goes offline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <1cad0b0a371d5ccbcd668a1d8134ab5e20137e4f.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <1cad0b0a371d5ccbcd668a1d8134ab5e20137e4f.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 18:17:10 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] sched/deadline: dl_task_depart() drops bw when dl_bw_gen is
  stale in rebuild
- [Medium] sched/deadline: !cpu_active() gate misattributes bw on active
  dl_bw_cpu move
- [Medium] sched/deadline: dl_clear_root_domains() uses stale active CPU
  for marked task
- [Medium] sched/deadline: dl_task_depart() skips mark when active
  dl_bw_cpu splits
--

commit 4de5d219048a3f03ca56181860c388861cd3e65e
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Count a task that departs as its CPU goes offline

This commit marks a task in dl_task_depart() via dl_bw_skip_gen when it
leaves SCHED_DEADLINE during a sched domain rebuild while its recorded
CPU is inactive, so dl_clear_root_domains() counts its bandwidth on the
CPU the task-list walk would pick instead of dropping it.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index b3b8d9323022c..f0c169ff7e09e 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c

[ ... ]

> @@ -461,6 +466,25 @@ static void dl_task_depart(struct task_struct *p)
>  	guard(raw_spinlock)(&dl_departed_lock);
>  	if (dl_se->dl_bw_cpu < 0)
>  		return;

[ ... ]

> +	if (dl_bw_rebuilding() && dl_se->dl_bw_gen =3D=3D dl_bw_gen &&
> +	    !cpu_active(dl_se->dl_bw_cpu))
> +		WRITE_ONCE(dl_se->dl_bw_skip_gen, dl_bw_gen + 1);

[Severity: Medium]
Can the dl_se->dl_bw_gen =3D=3D dl_bw_gen check drop the bandwidth of a task
that ran in SCHED_DEADLINE during a rebuild with a stale dl_bw_gen?

Suppose a non-exited task (!p->exit_state) on dl_departed_list had its
bandwidth dropped by an earlier rebuild, leaving dl_se->dl_bw_gen older
than dl_bw_gen.  During the next rebuild, PI boosts it back via
rt_mutex_setprio() -> switched_to_dl() -> dl_task_undepart().

Because !p->exit_state is true, dl_task_undepart() unlinks the task
without setting dl_bw_skip_gen, and dl_bw_move_blocked() skips counting
it.  If the task is then deboosted or dies before dl_clear_root_domains(),
dl_task_depart() skips marking dl_bw_skip_gen because dl_se->dl_bw_gen !=3D
dl_bw_gen.

dl_clear_root_domains() then jumps to left_out and drops the task's
bandwidth until its 0-lag time, allowing sched_setattr() to admit
deadline tasks beyond root-domain capacity.  Marking dl_bw_skip_gen =3D
dl_bw_gen + 1 whenever dl_bw_rebuilding() is true would avoid dropping
it.

[Severity: Medium]
Does the !cpu_active(dl_se->dl_bw_cpu) check miss a task that departs
during a cpuset partition split?

Suppose a deadline task in a parent cpuset spanning active CPUs 0 and 1
has dl_bw_cpu =3D=3D 1.  Creating a child partition on CPU 1 via
update_prstate() -> update_cpumasks_hier() -> cpuset_update_tasks_cpumask()
shrinks the task's mask to CPU 0 and migrates it there, while leaving
dl_bw_cpu =3D=3D 1 because both CPUs still share the old root domain before
partition_sched_domains_locked() runs.

During the rebuild, CPU 1 moves to the new partition's root domain while
CPU 0 stays in the parent's.  If the task exits or leaves SCHED_DEADLINE
between dl_bw_rebuild_begin() and dl_clear_root_domains(), cpu_active(1)
is still true, so dl_task_depart() skips marking dl_bw_skip_gen.

dl_clear_root_domains() then charges the bandwidth to the new partition's
root domain instead of the parent's until 0-lag time, under-counting the
parent (allowing over-admission) and over-counting the new partition
(spurious -EBUSY).

[ ... ]

> @@ -4960,9 +4992,21 @@ static void dl_clear_root_domains(void)

[ ... ]

> -		if (!cpu_active(cpu))
> -			goto left_out;
> +		if (!cpu_active(cpu)) {
> +			if (dl_se->dl_bw_skip_gen !=3D dl_bw_gen)
> +				goto left_out;
> +			cpu =3D data_race(dl_task_count_cpu(p));
> +			if (cpu >=3D nr_cpu_ids)
> +				goto left_out;
> +		}

[Severity: Medium]
Should the dl_bw_skip_gen =3D=3D dl_bw_gen lookup via dl_task_count_cpu(p)
run even when cpu_active(cpu) is true?

When a cpuset partition split via update_prstate() ->
update_parent_effective_cpumask() moves an active recorded dl_bw_cpu into
a new root domain while the task stays in the parent root domain and
departs during the rebuild, cpu_active(cpu) remains true.

Even if dl_task_depart() marks dl_bw_skip_gen, nesting the
dl_task_count_cpu(p) lookup inside if (!cpu_active(cpu)) bypasses it and
charges dl_bw_of(cpu) in the wrong root domain until 0-lag time,
under-counting the parent and over-counting the new partition.  Resolving
cpu =3D data_race(dl_task_count_cpu(p)) whenever dl_se->dl_bw_skip_gen =3D=
=3D
dl_bw_gen, before checking !cpu_active(cpu), handles active recorded CPUs
that moved across root domains.

[Severity: Medium]
Can nesting dl_task_count_cpu(p) under if (!cpu_active(cpu)) also
misattribute bandwidth for an exited task marked by dl_task_undepart()?

If an earlier rebuild dropped an exited task's bandwidth when its
recorded dl_bw_cpu went offline, and that CPU later comes back online in
a different root domain, sched_cpu_activate() marks it active before the
next rebuild.  If a PI boost brings the exited task back during
dl_bw_rebuilding(), dl_task_undepart() sets dl_bw_skip_gen =3D dl_bw_gen + 1
without updating the stale dl_bw_cpu.

If the task is then deboosted or reaches TASK_DEAD before
dl_clear_root_domains(), the dl_bw_skip_gen =3D=3D dl_bw_gen check lets it
through, but cpu_active(cpu) is true.  dl_clear_root_domains() then skips
dl_task_count_cpu(p) and charges the stale CPU's new root domain instead
of the one where the task ran until its 0-lag time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D54
