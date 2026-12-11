Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012015;
	b=Ovrv2i0ljZbILz2c5TpAuhWgMPEjNzSL41cDzS8G54suwquJdSG3/A8oPvJ7gk9Tzs05
	 xH4xC2SBWFmtZyJ4Y+PiCGRjVE3GpnoMwVmBz5ei/gkOoxJLTDLPtBx3Nx+TQ0AKBZpSj
	 h1/bWQbPVDd6wLoNha2va5uvIMRGY9mWLqec98I7DqHdD67+8zIE+0MtLASuKOLh9yXJo
	 HL5JhtDJu1wf4Ngqb1z7eAFmCgdlel2vHiqQtFSVaZ2n3az6esWbt9sm2hPEZkxyEycFU
	 xtKlauZcrlpG79gSqK0nrD4AjZcMweCDpAhxuHDRDi13X6T34p8eD8rpMoKQe7vsMkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012015;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yCmrCMFH2tUfV8S2OKjPM7wsWzEq69ubwt+54g516k8=;
	b=iW9ECr3qurmOkA+OqqEmA8wHz5NVqkTu7AFyZYxoCp0jTkK6tbpEa+vGd983aJW2JLmc
	 jn1idZMKNZJOnm6Ts/ShK07Z05fLuTlZljRg7igKfkbQKRnA5vtXzfwa0HX8bzlWatInv
	 7L7TTfEJx+YrIrmEIwcTgoNCsLmymAG1XfQF/kVSFnXayU3DuL4yw+5vH9xLQ2kSjV71h
	 myXJEgOQmYzPgqcTytlTTaqDO77XPMaisKCQYXKcUqi4M8BRojNDGNyHHOjCjTVcMKn5D
	 FDjvZqsj3BzqiStAV3274HFA18HtZAmd8yOR3sKXUfYFcX0y9hwC1w4nz9f3sOLwP4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbTtgguW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4812606A327;
	Fri, 11 Dec 2026 18:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbTtgguW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E638A1F01562;
	Fri, 11 Dec 2026 18:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012015;
	bh=yCmrCMFH2tUfV8S2OKjPM7wsWzEq69ubwt+54g516k8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BbTtgguWb+v1HkNhcdWpAgbeV7PN5nZpgVBI5tuQsXVQKHLC8Dz30f6ArYWcG7adK
	 8djYWZImAJ/I8a+VVbTVLDyJUPIjnWjd1ZrYTJVMT3xFHybg/xNkxCRKkFaGKgn4rV
	 jsu8LQ3fM9FseSuxdcN3MGQyk9goJaCtDx8tKgGyH79TQ+8ygdIReu0d6ONhdFXtlQ
	 bynTK7NfswbxDKew/Dy0czlQfY5WOryDotpxToxfjG1e3Ii+hG1jIW/ZIDi48W+DJq
	 J2UYjB/7R7dj6kqU/vk+R7Iee84i6WT7qnXU9dorMZSGy9ntwopiG6saK4JquVUy5E
	 WOMRxTGK+J4gw==
Message-ID: <sashiko-outbox-264202@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 37/58] cgroup/cpuset: Refuse to take a deadline task
 out of its root domain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <5b48b4f41fe551e006ec6526592aef3081daae35.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <5b48b4f41fe551e006ec6526592aef3081daae35.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 18:00:14 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] cgroup/cpuset: O(D^3) unpruned RCU walk in
  dl_tasks_keep_root_domain()
- [Medium] cgroup/cpuset: dl_tasks_keep_cpus() omits
  task_cpu_possible_mask() masking
- [Medium] cgroup/cpuset: offline CPU mismatch in dl_tasks_keep_cpus()
  for top_cpuset
- [Low] cgroup/cpuset: dl_tasks_keep_root_domain() mispredicts
  revalidating partition
--

commit f1cc388d134e5805105de47b16305ce911011c37
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

cgroup/cpuset: Refuse to take a deadline task out of its root domain

This commit adds dl_tasks_keep_cpus() and dl_tasks_keep_root_domain()
and calls them from update_cpumask() to reject cpuset.cpus writes with
-EBUSY when they would leave a SCHED_DEADLINE task with no CPU in the
root domain that accounts its bandwidth.

> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 242b33ef31571..1a19b39530f2b 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -1142,6 +1142,41 @@ static void update_partition_sd_lb(struct cpuset *=
cs, int old_prs)
>  		cpuset_force_rebuild();
>  }
> =20
> +/*
> + * Return false if @new_cpus as the CPUs of @cp would take a deadline
> + * task of @cp out of the root domain that counts its bandwidth.
> + * @pending and @leaving are NULL, or describe the rebuild at the end
> + * of the change, as for dl_task_keeps_root_domain(). The caller must
> + * hold rcu_read_lock(). This function drops it and takes it again.
> + */
> +static bool dl_tasks_keep_cpus(struct cpuset *cp, const struct cpumask *=
new_cpus,
> +			       const struct cpumask *pending,
> +			       const struct cpumask *leaving)
> +{
> +	struct css_task_iter it;
> +	struct task_struct *task;
> +	bool keep =3D true;
> +
> +	if (!dl_tasks_hold_bw() || !css_tryget_online(&cp->css))
> +		return true;
> +	rcu_read_unlock();
> +
> +	css_task_iter_start(&cp->css, 0, &it);
> +	while (keep && (task =3D css_task_iter_next(&it))) {
> +		/* The top cpuset leaves the mask of these tasks alone. */
> +		if (cp =3D=3D &top_cpuset &&
> +		    (task->flags & (PF_KTHREAD | PF_NO_SETAFFINITY)))
> +			continue;
> +		keep =3D dl_task_keeps_root_domain(task, new_cpus, pending,
> +						 leaving);

[Severity: Medium]
Should dl_tasks_keep_cpus() intersect new_cpus with
task_cpu_possible_mask(task) before calling dl_task_keeps_root_domain()?

cpuset_update_tasks_cpumask() masks cs->effective_cpus with
task_cpu_possible_mask(task) before set_cpus_allowed_ptr().  On asymmetric
arm64 (CPU 0 64-bit-only, CPUs 1-2 32-bit-capable, isolcpus=3Ddomain,2), a
32-bit SCHED_DEADLINE task in root domain {0, 1} bypasses a "0,2" write.

dl_task_keeps_root_domain() sees CPU 0 in both span and new_cpus and
returns true, but cpuset_update_tasks_cpumask() then restricts the task to
CPU 2.  That moves the task's bandwidth into def_root_domain without
admission checks and can overcommit it.

The missing mask also breaks the p->user_cpus_ptr check when it only
overlaps non-possible CPUs, and can spuriously return -EBUSY when
new_cpus & task_cpu_possible_mask(task) is empty (where
set_cpus_allowed_ptr() fails with -EINVAL and leaves the task unchanged).

[Severity: Medium]
Can passing an active-only new_cpus for top_cpuset allow a partition
change to bypass admission control when a task's user_cpus_ptr includes
an offline CPU?

cpuset_update_tasks_cpumask() updates top_cpuset tasks with
possible_mask & ~subpartitions_cpus (including offline CPUs), whereas
callers such as dl_tasks_keep_without() in commit "cgroup/cpuset: Refuse a
partition change that moves a deadline task" derive new_cpus from active
top_cpuset.effective_cpus.

If a top_cpuset SCHED_DEADLINE task has user_cpus_ptr {0, 1} with CPU 1
offline while its root domain spans {0, 2}, creating a partition on CPU 0
passes new_cpus =3D {2} here.  dl_task_keeps_root_domain() sees no overlap
with user_cpus_ptr, falls back to cpu_possible_mask, and allows it.

cpuset_update_tasks_cpumask() then passes {1, 2} to
set_cpus_allowed_ptr(), which intersects it with user_cpus_ptr to {1} and
fails with -EINVAL.  The ignored error leaves the task on CPU 0, moving
its bandwidth into the new partition's root domain without admission.

Separately, dl_task_keeps_root_domain() checks
cpumask_intersects(span, &p->cpus_mask) without cpu_active_mask, so a
sleeping top_cpuset deadline task that already left def_root_domain still
matches on offline CPUs and triggers spurious PERR_DLTASK refusals.

[ ... ]

> +static bool dl_tasks_keep_root_domain(struct cpuset *cs, struct cpuset *=
trialcs,
> +				      struct cpumask *new_cpus)
> +{
> +	struct cgroup_subsys_state *pos_css;
> +	struct cpuset *cp;
> +	bool keep =3D true;
> +
> +	if (is_partition_valid(cs))
> +		return true;

[Severity: Low]
Can skipping only is_partition_valid(cs) here spuriously return -EBUSY
when a cpuset.cpus write revalidates an invalid partition root?

update_cpumask() calls dl_tasks_keep_root_domain() before
partition_cpus_change().  When cs is an invalid partition root with
explicit exclusive_cpus that partition_cpus_change() will revalidate, its
effective_cpus comes from effective_xcpus rather than cpus_allowed.

Writing a cpuset.cpus value disjoint from exclusive_cpus then makes
trial_effective_cpus() check trialcs->cpus_allowed and reject a write that
would keep the deadline tasks in their root domain.

> +	rcu_read_lock();
> +	cpuset_for_each_descendant_pre(cp, pos_css, cs) {
> +		if (is_partition_valid(cp)) {
> +			pos_css =3D css_rightmost_descendant(pos_css);
> +			continue;
> +		}
> +		trial_effective_cpus(cp, cs, trialcs, new_cpus);
> +		/*
> +		 * Test a mask that grows too. A task whose user affinity
> +		 * holds some new CPUs and none of the old ones gets only
> +		 * the new ones.
> +		 */
> +		if (cpumask_equal(cp->effective_cpus, new_cpus))
> +			continue;
> +		keep =3D dl_tasks_keep_cpus(cp, new_cpus, NULL, NULL);
> +		if (!keep)
> +			break;
> +	}
> +	rcu_read_unlock();

[Severity: High]
Can this loop perform O(D^3) work inside a single unbroken
rcu_read_lock() critical section on a deep cgroup hierarchy?

Three issues compound here.  First, !dl_tasks_hold_bw() is only checked
inside dl_tasks_keep_cpus() before rcu_read_unlock(), so when no deadline
tasks exist the entire traversal runs without dropping RCU.

Second, when cpumask_equal(cp->effective_cpus, new_cpus) holds, the loop
does a plain continue instead of pruning the unchanged subtree with
css_rightmost_descendant(pos_css).

Third, trial_effective_cpus() -> effective_cpus_below() does O(d^2)
parent_cs() pointer chases per descendant at depth d.  On a chain of depth
D (cgroup.max.depth defaults to INT_MAX), this yields O(D^3) pointer
chases while holding cpuset_top_mutex, cpus_read_lock(), and cpuset_mutex.

An unprivileged user in a delegated cgroup v2 subtree can nest a few
thousand cgroups and write to cpuset.cpus to trigger RCU CPU stalls,
softlockups on !CONFIG_PREEMPT_RCU kernels, and prolonged CPU hotplug
stalls even with no SCHED_DEADLINE tasks present.

Checking !dl_tasks_hold_bw() before rcu_read_lock(), pruning unchanged
subtrees with css_rightmost_descendant(pos_css), and avoiding the
quadratic per-node walk in effective_cpus_below() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D37
