Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012535;
	b=dttgOYsYfKTffUL9gOaIgdN8RjAuywF1bATTMYIORBUBf8rZThowBh0ew6jtQD8jd29O
	 /2IdpWsksidqz+zzpMnzR4OS0YnlfDrYEkA4OC+/WT2Q2mPp8+qa+k4MWVRke7eDFjSmn
	 1aSMS4WvhywFqs7gVKrKHImM+ae9TWTaInSnlhAypH8j8pnnBv1NfsbGIbAIozH5/sD0g
	 kYh7P1fS/PKeWSqV1LB+QvYWBvrJ2EtV4xmeNAGNoCtOl3p9538vyobRwhrqDvl9EXLS/
	 FP406lhJUBbpyrC4ggpKv9i3hKOEGdPV/kCqx8YXG68rm/mZn1E+4ZAq7+7VADY41Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012535;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fhkoreWw5DNoW649/3GQGskFZ9JXchLTMJ85mkaK7SI=;
	b=znHq4FV+0Y50CbaHQbBeeGvvRY4IYvw0ynliynHhHz0/2UuxwMjGLJD3WwrAq3/LOtcn
	 Sx7eTfpwAoASVRWjd21APsLxRQkvk/9Ry+7TBuwVjt5L0FGFgNY6xfaXefWgpoA9zEi4S
	 //r+FhSX80P7vTm1rfcnAjfu35ySd2XeA92+IJBSaAN38liiiLfUlk7kq1EE2Yv5xKUJ3
	 zEMiXGD1117Ed1RDksMCYMNCJb2G+VIB4dw+Qiqt+N8iXLFGd0JJxiQhZyDOmYFxEq+lI
	 afslM6eWsKWfhqFhgcRo5sQ5V9H38UAV5H2oAVWkEC1zFW6Kyza1p/J9HKnLB0R8s0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgTIR0v9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F329E606A31A;
	Fri, 11 Dec 2026 18:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgTIR0v9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 330C01F01562;
	Fri, 11 Dec 2026 18:08:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012534;
	bh=fhkoreWw5DNoW649/3GQGskFZ9JXchLTMJ85mkaK7SI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GgTIR0v9IFZuFWz9+sw8BOr9y9HeeucXykI7fNxAXNPPeMN3NFTAVajVHnsgFS8UT
	 AVTr/zcr43JUttgHs+zGoCb4krhj/ME5kZe3MDKKFMjSjzm7jRmNlKRoud5zXmfoAq
	 CIcLQ5NZ7+X0bSv3PpwnpDd4HitRwycTFqHmjyBri/5uWhvLCG7wacxfetOdBI2AbZ
	 QnCh9JZgBgJXV4Fi6t918fX7AIgMSsnllqZ1TdFH4UQsBEeUFfo3vMIdhjdtn1oCag
	 kw79/ItKMWLT4hFWNubuHyrXBlDbxylydjh8+7rcc9N8Do2caM7yUq3dyr6sC52g0s
	 jT/0lUuVN9DqA==
Message-ID: <sashiko-outbox-264220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 34/58] cgroup/cpuset: Add the helpers of a deadline
 check at CPU offline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <9fd4cc9cde110a126b44213af34872171de1bc41.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <9fd4cc9cde110a126b44213af34872171de1bc41.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 18:08:53 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] cgroup/cpuset: cpuset_cpus_allowed_without() mishandles
  top_cpuset tasks
- [Medium] cgroup/cpuset: cpuset_offline_moves_dl() misses cgroup v1
  domain splits
- [Medium] cgroup/cpuset: cpuset_cpus_allowed_without() mishandles
  unpopulated partitions
- [Medium] cgroup/cpuset: data race in dl_task_in_cpuset() calling
  dl_task_holds_bw()
- [Medium] cgroup/cpuset: cpuset_offline_moves_dl() misses
  invalid-to-valid partitions
- [Medium] cpuset: O(depth^2) ancestor walk in effective_cpus_below()
- [Medium] cgroup/cpuset: repeated subtree walks under IRQ-disabled
  pi_lock
- [Low] cgroup/cpuset: cpuset_cpus_allowed_without() races with
  cpuset_bind()
--

commit 77e778976f6f976d8ec9064052afd3e6e4a0deec
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

cgroup/cpuset: Add the helpers of a deadline check at CPU offline

This commit adds cpuset_cpus_allowed_without(), cpuset_offline_moves_dl(),
and dl_task_holds_bw() to predict how a CPU offline changes task cpumasks
and cgroup v2 partitions for deadline bandwidth checks.

> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 2aa388b593f00..242b33ef31571 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -1142,6 +1142,28 @@ static void update_partition_sd_lb(struct cpuset *=
cs, int old_prs)
>  		cpuset_force_rebuild();
>  }
> =20
> +/*
> + * Set @new_cpus to the effective CPUs that @cp gets. On entry, @new_cpus
> + * holds those that @from gets. @from is @cp or one of its ancestors. Wo=
rk
> + * down from the child of @from to @cp, as compute_effective_cpumask() d=
oes
> + * for a cpuset that is not a valid partition root.
> + */
> +static void effective_cpus_below(struct cpuset *cp, struct cpuset *from,
> +				 struct cpumask *new_cpus)
> +{
> +	struct cpuset *a;
> +	int depth =3D 0, i;
> +
> +	for (a =3D cp; a !=3D from; a =3D parent_cs(a))
> +		depth++;
> +	while (depth--) {
> +		for (a =3D cp, i =3D 0; i < depth; i++)
> +			a =3D parent_cs(a);
> +		if (cpumask_intersects(new_cpus, a->cpus_allowed) || !is_in_v2_mode())
> +			cpumask_and(new_cpus, new_cpus, a->cpus_allowed);
> +	}
> +}

[Severity: Medium]
Can effective_cpus_below() cause soft lockups or RCU stalls on deep cgroup
hierarchies?

Restarting from cp on every iteration makes this an O(depth^2) pointer chas=
e,
and it keeps walking even when new_cpus is already empty.  In commit
"sched/deadline: Refuse an offline that moves a task to another root domain=
",
cpuset_cpus_allowed_without() runs this under raw_spinlock_irqsave(&p->pi_l=
ock).

Later in the series, commits "cgroup/cpuset: Refuse to take a deadline task
out of its root domain" and "cgroup/cpuset: Refuse a partition change that
moves a deadline task" call effective_cpus_below() for every descendant on
cpuset.cpus writes.  On a delegated deep hierarchy, that turns an unprivile=
ged
write into O(depth^3) pointer chasing inside a single rcu_read_lock() secti=
on
even with no deadline tasks on the system.

Walking top-down via cgroup_ancestor() and cgroup_css(), and returning early
when new_cpus is empty, keeps this O(depth).

[ ... ]

> +static bool partition_populated_offline(struct cpuset *cs)
> +{
> +	struct cgroup_subsys_state *pos_css;
> +	struct cpuset *cp;
> +
> +	if (cgroup_has_tasks(cs->css.cgroup))
> +		return true;
> +	cpuset_for_each_descendant_pre(cp, pos_css, cs) {
> +		if (cp =3D=3D cs)
> +			continue;
> +		if (is_partition_valid(cp)) {
> +			pos_css =3D css_rightmost_descendant(pos_css);
> +			continue;
> +		}
> +		if (cgroup_is_populated(cp->css.cgroup))
> +			return true;
> +	}
> +	return false;
> +}

[Severity: Medium]
Does partition_populated_offline() miss tasks in child cgroups where +cpuset
is not enabled in cgroup.subtree_control?

cgroup_has_tasks(cs->css.cgroup) checks cs->css.cgroup->self.nr_populated_c=
sets,
which stays zero when tasks live in a child cgroup /p/app without its own
cpuset (p->css.nr_populated_csets is incremented instead), and
cpuset_for_each_descendant_pre() sees no child cpusets.

When partition_populated_offline(from) then returns false in
cpuset_cpus_allowed_without() for a valid partition losing its last active
CPU, the loop leaves gone NULL and climbs to parent_cs(from).  In reality,
cpuset_hotplug_update_tasks() keeps an unpopulated valid partition valid wi=
th
empty effective_cpus, so hotplug_update_tasks() does not copy
parent_cs(cs)->effective_cpus and select_fallback_rq() runs instead.

Predicting ancestor CPUs and returning true can let dl_bw_deactivate() allow
an offline that moves a deadline task into an unadmitted root domain, or
spuriously refuse a valid offline.

> +static struct cpuset *partition_child_lost(struct cpuset *p, int cpu,
> +					   struct cpumask *new_cpus)
> +{
> +	bool populated =3D partition_populated_offline(p);
> +	struct cgroup_subsys_state *css;
> +	struct cpuset *child, *lost =3D NULL;
> +
> +	cpumask_and(new_cpus, p->effective_xcpus, cpu_active_mask);
> +	cpumask_clear_cpu(cpu, new_cpus);
> +	if (cpumask_empty(new_cpus))
> +		return NULL;
> +	cpuset_for_each_child(child, css, p) {
> +		if (!is_partition_valid(child))
> +			continue;
> +		if (populated && cpumask_subset(new_cpus, child->effective_xcpus)) {
> +			lost =3D child;
> +			continue;
> +		}
> +		cpumask_andnot(new_cpus, new_cpus, child->effective_xcpus);
> +	}
> +	return lost;
> +}

[Severity: Medium]
Should partition_child_lost() avoid walking the descendant subtree before
checking whether new_cpus is empty or any valid child partition exists?

In commit "sched/deadline: Refuse an offline that moves a task to another
root domain", dl_cpu_last_of_task() calls dl_task_leaves_span() under
rcu_read_lock(), which calls cpuset_cpus_allowed_without() while holding
raw_spinlock_irqsave(&p->pi_lock).  For a leaf partition losing its last CP=
U,
partition_child_lost() runs an O(M) partition_populated_offline() walk befo=
re
seeing new_cpus is empty, and cpuset_cpus_allowed_without() then calls
partition_populated_offline(from) a second time when it returns NULL.

When an isolated child partition sits under an isolated parent (or
isolcpus=3Ddomain) that keeps another active CPU in def_root_domain,
dl_cpu_last_of_task() repeats both walks for every deadline task in the
partition, causing O(T * M) cgroup traversals with hard IRQs disabled and
p->pi_lock held (even on PREEMPT_RT) and risking deadline misses.

[ ... ]

> +bool cpuset_cpus_allowed_without(struct task_struct *tsk, int cpu,
> +				 struct cpumask *pmask)
> +{
> +	const struct cpumask *possible =3D task_cpu_possible_mask(tsk);
> +	struct cpuset *cs =3D task_cs(tsk), *from, *gone =3D NULL;
> +
> +	guard(rcu)();
> +	if (!is_in_v2_mode()) {
> +		/*
> +		 * cgroup v1 moves the tasks of a cpuset left with no CPU to
> +		 * the nearest ancestor that keeps one.
> +		 */
> +		for (from =3D cs; from; from =3D parent_cs(from)) {
> +			cpumask_and(pmask, from->effective_cpus, cpu_active_mask);
> +			cpumask_clear_cpu(cpu, pmask);
> +			if (!cpumask_empty(pmask))
> +				break;
> +		}
> +	} else {

[ ... ]

> +		for (from =3D cs; ; from =3D parent_cs(from)) {
> +			if (from !=3D &top_cpuset && !is_partition_valid(from))
> +				continue;
> +			cpumask_and(pmask, from->effective_cpus, cpu_active_mask);
> +			cpumask_clear_cpu(cpu, pmask);
> +			if (cpumask_empty(pmask) && from !=3D &top_cpuset && !gone &&
> +			    !partition_child_lost(from, cpu, pmask))
> +				cpumask_clear(pmask);
> +			if (!cpumask_empty(pmask) || from =3D=3D &top_cpuset || gone)
> +				break;
> +			if (partition_populated_offline(from))
> +				gone =3D from;
> +		}
> +		effective_cpus_below(cs, from, pmask);
> +	}
> +	if (!cpumask_and(pmask, pmask, possible)) {
> +		if (is_in_v2_mode() && cpumask_subset(cs->cpus_allowed, possible)) {
> +			cpumask_and(pmask, cs->cpus_allowed, cpu_active_mask);
> +			cpumask_clear_cpu(cpu, pmask);
> +			if (!cpumask_empty(pmask))
> +				return false;
> +		}
> +		cpumask_and(pmask, task_cpu_fallback_mask(tsk), cpu_active_mask);
> +		cpumask_clear_cpu(cpu, pmask);
> +		return false;
> +	}

[Severity: Low]
Can cpuset_cpus_allowed_without() race with cpuset_bind() on is_in_v2_mode()
and top_cpuset.cpus_allowed?

rebind_subsystems() invokes cpuset_bind() after static_branch_disable() has
released cpus_read_lock(), and cpuset_bind() writes cpuset_v2_mode and
top_cpuset.cpus_allowed under cpuset_mutex and callback_lock without holding
cpus_read_lock().  Meanwhile cpuset_cpus_allowed_without() runs under
cpu_hotplug_lock (write), p->pi_lock, and RCU without either cpuset lock:

CPU0                              CPU1
_cpu_down() [cpus_write_lock]     rebind_subsystems() [cgroup_mutex]
  dl_bw_deactivate()                static_branch_disable()
    dl_task_leaves_span()           cpuset_bind()
      cpuset_cpus_allowed_without()   WRITE_ONCE(cpuset_v2_mode, 1)
        is_in_v2_mode() -> false      cpumask_copy(top_cpuset.cpus_allowed,
        ...                             cpu_possible_mask)  <-- data race
        is_in_v2_mode() -> true
        cpumask_subset(cs->cpus_allowed,
                       possible)  <-- data race

On an arm64 system with allow_mismatched_32bit_el0 where a 32-bit deadline
task in top_cpuset loses its last active 32-bit CPU while another 32-bit CPU
is offline, this triggers a KCSAN data race on top_cpuset.cpus_allowed and
can observe is_in_v2_mode() flip between the two reads.  Caching
is_in_v2_mode() once and skipping the cs->cpus_allowed fallback for
top_cpuset (or holding cpus_read_lock() in cpuset_bind()) avoids the race.

> +	if (tsk->user_cpus_ptr && cpumask_intersects(pmask, tsk->user_cpus_ptr))
> +		cpumask_and(pmask, pmask, tsk->user_cpus_ptr);
> +	return true;
> +}

[Severity: Medium]
Does cpuset_cpus_allowed_without() predict the wrong cpumask for tasks in
top_cpuset?

cpuset_handle_hotplug() skips top_cpuset when updating task cpumasks during
CPU offline, leaving a top_cpuset task that loses its last active CPU to
__select_fallback_rq().  That path widens the mask to top_cpuset.cpus_allow=
ed
(including subpartitions_cpus) on cgroup v2 when it is a subset of
task_cpu_possible_mask(p), or falls back to dl_task_bw_span_copy() and
task_cpu_fallback_mask(p), dropping user_cpus_ptr.

Here, cs =3D=3D &top_cpuset is treated like a child cpuset: pmask is taken =
from
top_cpuset.effective_cpus (excluding subpartitions_cpus), intersected with
user_cpus_ptr, and returned as true.  On arm64 with allow_mismatched_32bit_=
el0
and isolcpus=3Ddomain, a 32-bit deadline task in top_cpuset can pass the ch=
eck
while __select_fallback_rq() actually migrates it into the housekeeping root
domain without admission control; conversely, with isolcpus=3Ddomain and a
PRS_ISOLATED partition, excluding subpartitions_cpus can spuriously refuse a
valid offline with -EBUSY.

[ ... ]

> +static bool dl_task_in_cpuset(struct cpuset *cs)
> +{
> +	struct css_task_iter it;
> +	struct task_struct *task;
> +	bool found =3D false;
> +
> +	css_task_iter_start(&cs->css, 0, &it);
> +	while (!found && (task =3D css_task_iter_next(&it)))
> +		found =3D task->policy =3D=3D SCHED_DEADLINE && dl_task_holds_bw(task)=
 &&
> +			READ_ONCE(task->__state) !=3D TASK_DEAD;
> +	css_task_iter_end(&it);
> +	return found;
> +}

[Severity: Medium]
Can dl_task_in_cpuset() race with scheduler updates when reading task->poli=
cy
and calling dl_task_holds_bw(task) without task_rq_lock()?

dl_task_in_cpuset() holds only cpu_hotplug_lock (write), not task->pi_lock,
rq->__lock, or cpuset_mutex.  dl_task_holds_bw() performs plain reads of
dl_se->dl_bw, dl_se->flags, and the dl_se->dl_server bitfield, which shares
an unsigned int word with dl_throttled, dl_yielded, dl_non_contending, and
dl_bw_oncpu updated under rq->__lock:

CPU0                              CPU1
_cpu_down() [cpus_write_lock]     __sched_setscheduler()
  cpuset_offline_moves_dl()         task_rq_lock(p, &rf)
    dl_task_in_cpuset()               __setscheduler_params()
      task->policy =3D=3D SCHED_DEADLINE    p->policy =3D SCHED_DEADLINE
      dl_task_holds_bw(task)            __setparam_dl()
        dl_se->dl_bw  <-- data race       dl_se->flags =3D ...
        dl_se->dl_server                  dl_se->dl_bw =3D to_ratio(...)

Even without concurrent sched_setattr(), any running deadline task mutating
sibling bitfields in struct sched_dl_entity triggers a KCSAN data race on
dl_se->dl_server, and racing with __setscheduler_params() can observe
SCHED_DEADLINE before dl_se->dl_bw is populated.  In addition, the newly
exported dl_task_holds_bw() in kernel/sched/deadline.c does not document its
locking requirements.

[ ... ]

> +bool cpuset_offline_moves_dl(int cpu)
> +{
> +	struct cgroup_subsys_state *pos_css;
> +	struct cpuset *cp, *a, *p =3D &top_cpuset, *lost =3D NULL;
> +	bool found =3D false;
> +
> +	if (!is_in_v2_mode())
> +		return false;

[Severity: Medium]
Does returning false here miss cgroup v1 root domain splits when offlining a
shared CPU?

Under cgroup v1 (both standard v1 and v1 with cpuset_v2_mode, where
!cpuset_v2() still uses cpuset1_generate_sched_domains()), when
top_cpuset.sched_load_balance is 0, two load-balanced cpusets whose
effective_cpus overlap on a single CPU are merged into one root domain.

If csA has CPUs {0, 1} with 1.2 deadline bandwidth and csB has CPUs {1, 2},
offlining CPU 1 passes dl_bw_manage() against the 3-CPU merged domain,
returns false here, and leaves csA's tasks on CPU 0.  cpuset_handle_hotplug=
()
then removes CPU 1 and splits them into two 1-CPU domains {0} and {2},
leaving domain {0} overcommitted with 1.2 bandwidth and risking deadline
misses.

[ ... ]

> +	} else {
> +		cpumask_and(&dl_offline_cpus, top_cpuset.effective_cpus, cpu_active_ma=
sk);
> +		cpumask_clear_cpu(cpu, &dl_offline_cpus);
> +		if (cpumask_empty(&dl_offline_cpus) && !cpumask_empty(subpartitions_cp=
us))
> +			lost =3D &top_cpuset;
> +	}
> +	if (!lost) {
> +		rcu_read_unlock();
> +		return false;
> +	}

[Severity: Medium]
Does cpuset_offline_moves_dl() miss invalid cgroup v2 partitions that
transition back to valid during the offline?

In cpuset_hotplug_update_tasks(), an invalid local partition whose parent is
valid and whose effective_xcpus intersect cpu_active_mask is re-evaluated v=
ia
update_parent_effective_cpumask(cs, partcmd_update, NULL, tmp).

For example, if a child partition C under a valid root partition P ({1, 2})
failed to become isolated due to a temporary task in P (PERR_NOCPUS, keeping
C->effective_xcpus =3D {1, 2}), and that task later exits while a deadline =
task
is placed in C, offlining an unrelated CPU in top_cpuset returns false here.
cpuset_handle_hotplug() then transitions C to PRS_ISOLATED, moving the
deadline task into def_root_domain without admission control; the same
transition can also shrink a parent root domain below its admitted bandwidt=
h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D34
