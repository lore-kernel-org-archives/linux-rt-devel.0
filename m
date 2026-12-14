Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266702;
	b=Arf/XyorBqYAiWG9dZE1shwQokNU3bQS7+oGEQD7fgoXPXhp4Yg+wMKktjjWyKu1Z35j
	 iw0AsomvNuqeGVWV/rgOyEg/3ba2sPAdxBwNpwMPZQN5Em+gFmGiUngKxeKml3hNuDzmb
	 i8r/wQE/anUSjd9nCC/93AkFSv3EgjXLlnGnrYQOCQJx1EsyYBiUFCiYqHoqaZbIg0nZI
	 D/pQsDrlcjorIE2si0/hJc71qBSaZixGdGP5taB30kvELR0BxSAHYHmodAgv1rOOyQmYH
	 qjRjJa0p5sIbi+fynuIV7/eZBLvcNu09bWvGmY9xotjx+yo6f4Y1l0AJCmFv+J8dUjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266702;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a/sF4M698rpD43uZeXvLXRivcjf19FN+M0qEGzSxW2g=;
	b=i9OrUHMm40GQDUUdkYdZ8nm2x/knY+hAZk5SwrU/bdmJeg7h9mAZkRHd7SmVHMRUHlxl
	 VmG/I/poNIFfj4sGOwF7qBbMBF+hjTD4YTVkAsOx0pRjbwe0EgBoLAB3M7iXpB8XzFmh1
	 3UVw9dTLhvyPqdwhTcVBnI7YYq1hi4ktlxHL2tx7F2LDnacj5u2BvNAMYVxqPvCkr8hLM
	 M647oYUKzQvx17hB5SVCP8DPkGO/deKbLZZvpjIGHIHtxFbzS4CDsQ+JvD/zqfh0ESzys
	 kyrPWGZO+HRL6U1R4IxeR0HTdt52aaENSUUYgRf0mLxgy/8FVaqT3GsMKhN829PvDkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuILfJLj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3584606A682;
	Mon, 14 Dec 2026 16:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuILfJLj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 354401F00936;
	Mon, 14 Dec 2026 16:45:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266702;
	bh=a/sF4M698rpD43uZeXvLXRivcjf19FN+M0qEGzSxW2g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EuILfJLjc7OTf5p6Jl3huCPudXKai7sFE9Z1wMvpXo3LF22igtSMazXiDRknJO6tX
	 /bvYAjPNA5EZBqxJDhXn9hZb2I2bh9V08tNikQdTB1PEJDRqhF1l0Nyno8vSMydUZf
	 cSu5vam2YSdFZkCCNOVjsdc6czqRBfcxS/qC7m/7fbPnevdlnzIlNB3MX6l5V4X6rY
	 qE5mexe19pxMng1YnmIiiMSjcysQo6dnLSmcOt/GqwBuVimvpbvyEuQtCxds/AgeXF
	 /GKKPyE3lsypaElqCMRG4XFI26WyhanuOPPyeUM2iVXlGSXt0fCh3jVWgid17oJuCx
	 0C1EiIig33rNA==
Message-ID: <sashiko-outbox-269038@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 37/58] cgroup/cpuset: Refuse to take a deadline task
 out of its root domain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <21b9ada1929da80dfb07bd786b40e66c215ca973.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <21b9ada1929da80dfb07bd786b40e66c215ca973.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 16:45:01 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] cgroup/cpuset: O(N*D) walk and unbroken RCU in
  dl_tasks_keep_root_domain()
- [Medium] cgroup/cpuset: missing fast-path guards in
  dl_tasks_keep_root_domain()
- [Medium] cgroup/cpuset: dl_tasks_keep_cpus() omits
  task_cpu_possible_mask() masking
- [Medium] cgroup/cpuset: offline CPU mismatch in dl_tasks_keep_cpus()
  for top_cpuset
- [Medium] sched/deadline: dl_task_keeps_root_domain() skips PI-boosted
  departed tasks
- [Low] cgroup/cpuset: dl_tasks_keep_root_domain() mishandles invalid
  partition roots
--

commit e02312001d09dbb6204f2dd205b0fd97f2474f27
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

cgroup/cpuset: Refuse to take a deadline task out of its root domain

This commit adds dl_tasks_keep_cpus() and dl_tasks_keep_root_domain() so
update_cpumask() rejects cpuset.cpus writes with EBUSY when a deadline
task in the cpuset or its non-partition descendants would lose all CPUs
of the root domain accounting its bandwidth.

> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 1722c4864fbef..3ec698360fa60 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -1142,6 +1142,41 @@ static void update_partition_sd_lb(struct cpuset *=
cs, int old_prs)
[ ... ]
> +static bool dl_tasks_keep_cpus(struct cpuset *cp, const struct cpumask *=
new_cpus,
> +			       const struct cpumask *pending,
> +			       const struct cpumask *leaving)
> +{
[ ... ]
> +	css_task_iter_start(&cp->css, 0, &it);
> +	while (keep && (task =3D css_task_iter_next(&it))) {
> +		/* The top cpuset leaves the mask of these tasks alone. */
> +		if (cp =3D=3D &top_cpuset &&
> +		    (task->flags & (PF_KTHREAD | PF_NO_SETAFFINITY)))
> +			continue;
> +		keep =3D dl_task_keeps_root_domain(task, new_cpus, pending,
> +						 leaving);
> +	}
> +	css_task_iter_end(&it);

[Severity: Medium]
Should dl_tasks_keep_cpus() intersect new_cpus with
task_cpu_possible_mask(task) before calling dl_task_keeps_root_domain()?

On asymmetric systems such as arm64 with arm64_mismatched_32bit_el0,
cpuset_update_tasks_cpumask() masks cs->effective_cpus with
task_cpu_possible_mask(task) before calling set_cpus_allowed_ptr().  If a
32-bit compat deadline task's new_cpus overlaps its admitting root domain
only on 64-bit-only CPUs, dl_task_keeps_root_domain() allows the write,
and cpuset_update_tasks_cpumask() then strips those CPUs and moves the
task and its bandwidth into another root domain without admission control.

Passing the unmasked cpumask can also match p->user_cpus_ptr on
64-bit-only CPUs, or reject writes with EBUSY when the intersection with
task_cpu_possible_mask(task) is empty and set_cpus_allowed_ptr() would
leave the task's mask unchanged.

[Severity: Medium]
For tasks in top_cpuset, can passing an active-only new_cpus mask to
dl_task_keeps_root_domain() miss offline CPUs that
cpuset_update_tasks_cpumask() includes?

cpuset_update_tasks_cpumask() builds the mask for top_cpuset tasks as
possible_mask & ~subpartitions_cpus, which includes offline possible CPUs,
and ignores any -EINVAL returned by set_cpus_allowed_ptr().  If a
top_cpuset deadline task has user_cpus_ptr containing both an active CPU
moving to a new partition and an offline CPU left in top_cpuset,
dl_task_keeps_root_domain() misses the offline overlap and allows the
change.

__set_cpus_allowed_ptr() then intersects with user_cpus_ptr down to the
offline CPU alone, fails with -EINVAL, and leaves the task on the
partition's CPU so its bandwidth moves into the new partition's root
domain without admission control.

[Severity: Medium]
Can dl_task_keeps_root_domain() skip PI-boosted departed deadline tasks
here?

dl_task_keeps_root_domain() returns true early on !task_has_dl_policy(p)
before taking p->pi_lock.  When a deadline task leaves SCHED_DEADLINE
before its 0-lag time and is PI-boosted back into dl_sched_class,
switched_to_dl() cancels its inactive timer and keeps its residual dl_bw
counted in the original root domain while p->policy stays non-deadline.
A cpuset.cpus write can then move it to another root domain where
dl_task_move_bw() adds its bandwidth without admission control.

An unboosted departed task still holding residual dl_bw can also be
PI-boosted concurrently via rt_mutex_setprio() without cpuset_mutex after
this check, cancelling its inactive timer and relocating its bandwidth on
the next migration or wakeup.

[ ... ]

> @@ -2509,6 +2544,72 @@ static void partition_cpus_change(struct cpuset *c=
s, struct cpuset *trialcs,
[ ... ]
> +static bool dl_tasks_keep_root_domain(struct cpuset *cs, struct cpuset *=
trialcs,
> +				      struct cpumask *new_cpus)
> +{
> +	struct cgroup_subsys_state *pos_css;
> +	struct cpuset *cp;
> +	bool keep =3D true;
> +
> +	if (is_partition_valid(cs) || !dl_tasks_hold_bw())
> +		return true;

[Severity: Medium]
Can dl_tasks_keep_root_domain() avoid the extra subtree walk and
css_task_iter pass on single-root-domain v2 hosts and unpopulated
subtrees?

On cgroup v2 without isolcpus=3Ddomain (cpuset_v2() &&
!housekeeping_enabled(HK_TYPE_DOMAIN_BOOT)), a non-partition cpuset cannot
span multiple root domains, so the check always succeeds.  Yet whenever
any deadline task exists on the host, every non-partition cpuset.cpus
write walks the subtree under cpuset_top_mutex, cpus_read_lock(), and
cpuset_mutex.

Neither dl_tasks_keep_root_domain() nor dl_tasks_keep_cpus() checks
css_is_populated(&cp->css) or nr_populated_csets, so css_task_iter_start()
and css_task_iter_next() still acquire the global IRQ-disabled
css_set_lock twice on every empty cpuset and M + 2 times per populated
cpuset, adding system-wide css_set_lock contention and task_struct
refcount traffic.

> +	rcu_read_lock();
> +	cpuset_for_each_descendant_pre(cp, pos_css, cs) {
> +		if (is_partition_valid(cp)) {
> +			pos_css =3D css_rightmost_descendant(pos_css);
> +			continue;
> +		}
> +		trial_effective_cpus(cp, cs, trialcs, new_cpus);
[ ... ]
> +		if (cpumask_equal(cp->effective_cpus, new_cpus)) {
> +			if (!cp->partition_root_state)
> +				pos_css =3D css_rightmost_descendant(pos_css);
> +			continue;
> +		}
> +		keep =3D dl_tasks_keep_cpus(cp, new_cpus, NULL, NULL);
> +		if (!keep)
> +			break;
> +	}
> +	rcu_read_unlock();
> +	return keep;
> +}

[Severity: High]
Can this loop do O(N * D) cpumask recomputation inside an unbroken
rcu_read_lock() critical section?

trial_effective_cpus() -> effective_cpus_below() walks every ancestor
level from cs down to cp for each visited descendant, taking O(D^2) time
on a nested chain of depth D while holding cpuset_top_mutex,
cpus_read_lock(), and cpuset_mutex.  This stalls CPU hotplug, concurrent
cpuset updates, and SCHED_DEADLINE sched_setattr() calls.

When descendants are invalid partition roots (cp->partition_root_state <
0) whose effective_cpus stay unchanged, the loop neither skips the subtree
with css_rightmost_descendant() nor calls dl_tasks_keep_cpus() to drop
rcu_read_lock().  On a delegated cgroup v2 subtree where cgroup.max.depth
defaults to INT_MAX, an unprivileged user can mark a deep chain of empty
cgroups PRS_INVALID_ROOT by writing "root" to cpuset.cpus.partition and
trigger an unbroken quadratic RCU read-side walk whenever any deadline
task exists on the host, risking RCU CPU stalls and softlockups on
!CONFIG_PREEMPT_RCU kernels.

[ ... ]

> @@ -2541,6 +2642,11 @@ static int update_cpumask(struct cpuset *cs, struc=
t cpuset *trialcs,
>  	if (alloc_tmpmasks(&tmp))
>  		return -ENOMEM;
> =20
> +	if (!dl_tasks_keep_root_domain(cs, trialcs, tmp.new_cpus)) {
> +		free_tmpmasks(&tmp);
> +		return -EBUSY;
> +	}
> +
>  	/*
>  	 * Check all the descendants in update_cpumasks_hier() if
>  	 * effective_xcpus is to be changed.

[Severity: Low]
Can calling dl_tasks_keep_root_domain() before partition_cpus_change()
spuriously reject a valid cpuset.cpus write on an invalid partition root?

dl_tasks_keep_root_domain() only skips valid partition roots
(is_partition_valid(cs)).  For an invalid partition root
(PRS_INVALID_ROOT or PRS_INVALID_ISOLATED) with explicit exclusive_cpus
set, trial_effective_cpus() tests trialcs->cpus_allowed instead of the
effective_xcpus mask that compute_partition_effective_cpumask() would
assign once partition_cpus_change() revalidates the partition.  Writing a
CPU outside exclusive_cpus to cpuset.cpus when the partition can become
valid again can therefore fail with -EBUSY even though all deadline tasks
would stay in their admitting root domain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D37
