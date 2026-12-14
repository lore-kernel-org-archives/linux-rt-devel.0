Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266187;
	b=yJnto3jO01Lp9QNPTxDnUmNCxkZeM/xJPDvmMFje3+8kIaS8Ju4SanJOdNsjcClE1QMX
	 e/OPQcCh2q4r/kThVBvQ71LBMygPByy7Dvt/qv8elyraUoPoxv76oatcSsPh/oTB7aU6c
	 MzaO888hVW8sETvBAs1g+LbGV/bkeqeaZN/PirOwN5P6w6r3gf9dXWrGzQ4ZfSVzHMh4o
	 RRuhZl9+c6Tevw5SxQskJWLH7Kpdxe0PX/0qcKAEu75v0TBBXeEt1UNrcML/WkRjAk4MI
	 Jbn/MQCR65KWuO1EWXw2p2KVp5oHlh2oYIsvG7F7ex4B9ENMx/b+AqwOtgE0XTkoASA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266187;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8KMuUn5Giqf/TlPnoc6ujAP4OWfEWYm7j94TChAl8WE=;
	b=DmpYhGAqK8cCV2yXcw4bg1iK1gjnZEudSab4T5MvJIGiSrrr6Z2fmSz00Ohi4Zh1dCuc
	 Gzv7EYw/xPs8VA3qSiZ35kiCmNPjCJhiSIMGyRAKYgBkJSjm33Twp0OYYGokdYFI1TmET
	 YUSS26yxtLTZnMGRB4XKYBj4eL1hWs7+iDnILUDXQ4JwPTqQQCH3L8q8G2WYuxPtjN/Q4
	 /dy4DAiT4ZMVqOW1l7PHivLau9lkAczEU7GBg+V/+Vq/jyn/NO/JDWXwl4cyWXcR18NnX
	 YswpQVnSU56u9EeGbB54iXzldr/Rr3YBI7YEqeIiQXpkZNTatX+MGSpKdVGFFkpFD3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ywrjgztz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FFC606A6AA;
	Mon, 14 Dec 2026 16:36:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ywrjgztz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6B621F01567;
	Mon, 14 Dec 2026 16:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266187;
	bh=8KMuUn5Giqf/TlPnoc6ujAP4OWfEWYm7j94TChAl8WE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ywrjgztz1olSHhKVM+KgHLWELAZUjCBCEIYtepZibqYpNn14c8GxRN5+5gDdcDG5J
	 iAcvN3l4Yal51Z8c622G/sNUiBSwPIXAh4aG3smWqPfCKJSeA6eLXhdABDGAJ6f5Z3
	 ayI9NYOhQtENxCK9elBwVP3H64pFc7FsI/QwsDGPQK1E7YIx7KlRQ856NzXqLs5rWX
	 XQgMf58VBqI1NP/2rgsJCK75z3bXhoAlSjGPDIIz4oZp8iZ/UcYmbggImMTHqY7U6C
	 N0kCmbBvWXWl4VBpRCFsJxcmNx4g1ytQSY6rUKj7S6SfROsdvpy3zKD7gu/cAeneNg
	 mLBLtUEaVenww==
Message-ID: <sashiko-outbox-269024@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 34/58] cgroup/cpuset: Add the helpers of a deadline
 check at CPU offline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <e01a2684ca3056f83da57cbcf48c72f880e5aec8.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <e01a2684ca3056f83da57cbcf48c72f880e5aec8.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 16:36:26 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] cgroup/cpuset: cpuset_offline_moves_dl() misses
  invalid-to-valid partitions
- [Medium] cgroup/cpuset: dl_task_in_cpuset() misses departing and
  PI-boosted DL tasks
- [Medium] cgroup/cpuset: cpuset_cpus_allowed_without() climbs past
  unpopulated partition
- [Medium] cgroup/cpuset: data race in dl_task_in_cpuset() calling
  dl_task_holds_bw()
- [Medium] cgroup/cpuset: unpruned hierarchy and task walks in
  cpuset_offline_moves_dl()
- [Medium] cgroup/cpuset: repeated subtree walks under IRQ-disabled
  pi_lock
- [Medium] cpuset: cpuset_cpus_allowed_without() mishandles top_cpuset
  tasks
- [Low] cgroup/cpuset: cpuset_cpus_allowed_without() races with
  cpuset_bind()
--

commit e33483a47fd54d4cd168f826d1c36d4ccf5f765f
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

cgroup/cpuset: Add the helpers of a deadline check at CPU offline

This commit adds cpuset_cpus_allowed_without(), cpuset_offline_moves_dl(),
and dl_task_holds_bw() to predict how CPU offline changes task cpumasks and
cgroup v2 cpuset partitions for deadline bandwidth checks.

> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 2aa388b593f00..1722c4864fbef 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c

[ ... ]

> @@ -4320,6 +4350,313 @@ void cpuset_cpus_allowed(struct task_struct *tsk,=
 struct cpumask *pmask)
>  	spin_unlock_irqrestore(&callback_lock, flags);
>  }
> =20
> +/*
> + * Return true if @cs or one of its descendants holds a task. Skip the
> + * valid partition roots under @cs, with all their descendants. This is
> + * partition_is_populated() for the offline path, which holds the CPU
> + * hotplug lock for writing instead of cpuset_mutex. That lock keeps tas=
ks
> + * from moving to another cgroup: cgroup_attach_lock() takes it. The
> + * caller holds rcu_read_lock().
> + */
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
> +
> +/*
> + * Return the child partition of the valid partition root @p that the
> + * offline of @cpu makes invalid, or NULL. Set @new_cpus to the active C=
PUs
> + * that @p then has. This follows compute_partition_effective_cpumask().=
 It
> + * takes the CPUs of each child partition out of those of @p, in turn. If
> + * @p has tasks and all the CPUs left are in the child it reaches, it do=
es
> + * not take them out. cpuset makes that child invalid, and @p keeps its
> + * CPUs. The caller holds rcu_read_lock().
> + */
> +static struct cpuset *partition_child_lost(struct cpuset *p, int cpu,
> +					   struct cpumask *new_cpus)
> +{
> +	struct cgroup_subsys_state *css;
> +	struct cpuset *child, *lost =3D NULL;
> +	bool populated;
> +
> +	cpumask_and(new_cpus, p->effective_xcpus, cpu_active_mask);
> +	cpumask_clear_cpu(cpu, new_cpus);
> +	if (cpumask_empty(new_cpus))
> +		return NULL;
> +	populated =3D partition_populated_offline(p);
> +	cpuset_for_each_child(child, css, p) {

[ ... ]

[Severity: Medium]
Can partition_populated_offline() cause unbounded hard-IRQ-off latency when
called from cpuset_cpus_allowed_without()?

In commit "sched/deadline: Refuse an offline that moves a task to another
root domain", dl_cpu_last_of_task() -> dl_task_leaves_span() calls
cpuset_cpus_allowed_without() while holding raw_spinlock_irqsave(&p->pi_loc=
k).
For an isolated partition losing its last CPU under an isolated parent, that
runs a full pre-order descendant walk over all empty or dying cgroups for
every affected deadline task, risking latency spikes and deadline misses.

partition_child_lost() also calls partition_populated_offline(p) before
checking whether p has any valid child partitions.  Checking only immediate
children with cpuset_for_each_child() (no remote partition can exist under a
valid partition) and deferring the check in partition_child_lost() until a
valid child is seen would avoid these subtree walks.

[ ... ]

> +		for (from =3D cs; ; from =3D parent_cs(from)) {
> +			if (from !=3D &top_cpuset && !is_partition_valid(from))
> +				continue;
> +			cpumask_and(pmask, from->effective_cpus, cpu_active_mask);
> +			cpumask_clear_cpu(cpu, pmask);

[Severity: Medium]
Does cpuset_cpus_allowed_without() mispredict top_cpuset tasks by computing
pmask from top_cpuset.effective_cpus and returning true?

cpuset_handle_hotplug() skips updating cpumasks of tasks in top_cpuset,
leaving them to __select_fallback_rq().  On cgroup v2,
cpuset_cpus_allowed_fallback() then widens the task mask to
top_cpuset.cpus_allowed, which includes subpartitions_cpus.

With isolcpus=3Ddomain,1, a deadline task in top_cpuset pinned to CPU 1, an=
d an
isolated partition on CPU 2 (def_root_domain->span =3D {1, 2}), offlining C=
PU 1
makes cpuset_cpus_allowed_without() return true with {0, 3}.
dl_task_leaves_span() then spuriously rejects the offline with -EBUSY even
though __select_fallback_rq() would keep the task on CPU 2 inside
def_root_domain.  Falling straight through to the fallback path (returning
false) when cs =3D=3D &top_cpuset would match cpuset_handle_hotplug().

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

[Severity: Medium]
When partition_populated_offline(from) returns false for a valid partition
root losing its last active CPU, should this loop break with an empty pmask
instead of climbing to parent_cs(from)?

If a valid partition root does not enable +cpuset in cgroup.subtree_control,
tasks in child cgroups have task_cs(tsk) =3D=3D from and increment
from->css.nr_populated_csets while from->css.cgroup->self.nr_populated_csets
remains 0.  partition_populated_offline(from) then returns false, leaving
gone NULL so the loop climbs to parent_cs(from) and returns true with
ancestor CPUs.

During offline, hotplug_update_tasks() leaves an unpopulated valid partition
root with empty effective_cpus rather than inheriting its parent's CPUs, so
select_fallback_rq() runs instead.  Predicting ancestor CPUs causes
dl_bw_deactivate() to spuriously reject valid offlines with -EBUSY.

> +	if (!cpumask_and(pmask, pmask, possible)) {
> +		if (is_in_v2_mode() && cpumask_subset(cs->cpus_allowed, possible)) {
> +			cpumask_and(pmask, cs->cpus_allowed, cpu_active_mask);
> +			cpumask_clear_cpu(cpu, pmask);
> +			if (!cpumask_empty(pmask))
> +				return false;
> +		}

[Severity: Low]
Can the second is_in_v2_mode() check and the unmarked read of
top_cpuset.cpus_allowed race with cpuset_bind()?

rebind_subsystems() calls ss->bind() after static_branch_enable/disable() h=
as
released cpus_read_lock(), so cpuset_bind() updates cpuset_v2_mode and
top_cpuset.cpus_allowed without cpu_hotplug_lock:

CPU0                                  CPU1
dl_bw_deactivate() [cpus_write_lock]  rebind_subsystems() [cgroup_mutex]
  cpuset_cpus_allowed_without()         static_branch_enable/disable()
    if (!is_in_v2_mode())               cpuset_bind() [cpuset_mutex]
      ...                                 WRITE_ONCE(cpuset_v2_mode, ...)
    if (is_in_v2_mode() &&                cpumask_copy(
        cpumask_subset(                     top_cpuset.cpus_allowed,
          cs->cpus_allowed, possible))      ...)  <-- data race

On arm64 with allow_mismatched_32bit_el0, a 32-bit deadline task in
top_cpuset losing its last active 32-bit CPU can observe is_in_v2_mode() fl=
ip
mid-call and trigger a KCSAN data race on top_cpuset.cpus_allowed.  Caching
is_in_v2_mode() once and skipping the cs->cpus_allowed fallback for
top_cpuset (or holding cpus_read_lock() in cpuset_bind()) avoids the race.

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
Does dl_task_in_cpuset() miss departing, dead, and PI-boosted former-deadli=
ne
tasks whose bandwidth is still charged across root domain rebuilds?

Tasks that left SCHED_DEADLINE or exited before their 0-lag timer expired
remain on dl_departed_list, and during the rebuild dl_clear_root_domains()
charges each entry's dl_bw into the new root domain owning dl_se->dl_bw_cpu.
A former-deadline task before 0-lag time can also be PI-boosted back into t=
he
deadline class while task->policy !=3D SCHED_DEADLINE.

If an isolated child partition holding such tasks is absorbed into a smaller
parent root domain on CPU offline, dl_task_in_cpuset() returns false and the
rebuild can overcommit the parent root domain beyond its bandwidth capacity.

[ ... ]

> +bool cpuset_offline_moves_dl(int cpu)
> +{
> +	struct cgroup_subsys_state *pos_css;
> +	struct cpuset *cp, *a, *p =3D &top_cpuset, *lost =3D NULL;
> +	bool found =3D false;
> +
> +	if (!is_in_v2_mode())
> +		return false;
> +	rcu_read_lock();
> +	cpuset_for_each_descendant_pre(cp, pos_css, &top_cpuset) {
> +		if (cp !=3D &top_cpuset && is_partition_valid(cp) &&
> +		    cpumask_test_cpu(cpu, cp->effective_cpus)) {
> +			p =3D cp;
> +			break;
> +		}
> +	}

[ ... ]

> +	if (!lost) {
> +		rcu_read_unlock();
> +		return false;
> +	}

[Severity: Medium]
Does cpuset_offline_moves_dl() miss invalid local partitions that
cpuset_hotplug_update_tasks() will transition back to valid during CPU
offline?

When no valid partition is invalidated, cpuset_offline_moves_dl() returns
false.  However, on any CPU offline, cpuset_handle_hotplug() walks all
descendants and cpuset_hotplug_update_tasks() re-evaluates any invalid local
partition whose effective_xcpus intersects cpu_active_mask:

kernel/cgroup/cpuset.c:cpuset_hotplug_update_tasks() {
	...
	else if (is_partition_valid(parent) && is_partition_invalid(cs) &&
		 cpumask_intersects(cs->effective_xcpus, cpu_active_mask))
		partcmd =3D partcmd_update;

	if (partcmd >=3D 0) {
		update_parent_effective_cpumask(cs, partcmd, NULL, tmp);
	...
}

If an invalid isolated child partition under a valid partition P had its
failure condition clear (for instance, a temporary task in P exited),
offlining an unrelated CPU in top_cpuset passes dl_bw_deactivate() and
re-validates that child, moving its deadline tasks into def_root_domain
without admission control or shrinking P's root domain below its admitted
bandwidth.

> +	cpuset_for_each_descendant_pre(cp, pos_css, lost) {
> +		/* The partition that gives @cp its CPUs. */
> +		for (a =3D cp; a !=3D lost && !is_partition_valid(a); a =3D parent_cs(=
a))
> +			;
> +		if (lost !=3D &top_cpuset &&
> +		    ((a->partition_root_state =3D=3D PRS_ISOLATED &&
> +		      p->partition_root_state =3D=3D PRS_ISOLATED) ||
> +		     (a =3D=3D lost && a->partition_root_state !=3D PRS_ISOLATED &&
> +		      p->partition_root_state !=3D PRS_ISOLATED)))
> +			continue;
> +		if (!css_tryget_online(&cp->css))
> +			continue;
> +		rcu_read_unlock();
> +		found =3D dl_task_in_cpuset(cp);
> +		rcu_read_lock();
> +		css_put(&cp->css);
> +		if (found)
> +			break;
> +	}

[Severity: Medium]
Can cpuset_offline_moves_dl() and dl_offline_order_dependent() avoid full
hierarchy and task walks when no sub-partitions exist or subtrees are empty?

cpuset_offline_moves_dl() walks the entire cpuset tree on every cgroup v2
CPU offline even when subpartitions_cpus is empty or does not contain cpu.
When a partition is invalidated (including lost =3D=3D &top_cpuset), both l=
oops
also call dl_task_in_cpuset() on every empty cpuset without pruning
unpopulated subtrees, taking global IRQ-disabled css_set_lock per empty
cpuset and refcounting every non-deadline task while holding global
cpus_write_lock.

Checking cpumask_empty(subpartitions_cpus) and
cpumask_test_cpu(cpu, subpartitions_cpus) upfront, and skipping unpopulated
subtrees or cpusets with zero nr_populated_csets, would avoid stalling forks
and exits on large container hosts.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index a456f83885852..3ddaa5733f8dd 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
> @@ -412,6 +412,12 @@ static inline bool dl_se_holds_bw(struct sched_dl_en=
tity *dl_se)
>  	       !(dl_se->flags & SCHED_FLAG_SUGOV);
>  }
> =20
> +/* Return true if a root domain counts the bandwidth of @p. */
> +bool dl_task_holds_bw(struct task_struct *p)
> +{
> +	return dl_se_holds_bw(&p->dl);
> +}

[Severity: Medium]
Is calling dl_task_holds_bw() from dl_task_in_cpuset() without task_rq_lock=
()
or pi_lock a data race?

dl_task_in_cpuset() holds only cpu_hotplug_lock while reading task->policy
and calling dl_task_holds_bw(task), which reads dl_se->dl_bw, dl_se->flags,
and the 1-bit bitfield dl_se->dl_server:

CPU0                                  CPU1
dl_bw_deactivate() [cpus_write_lock]  __sched_setscheduler()
  cpuset_offline_moves_dl()             task_rq_lock(p, &rf)
    dl_task_in_cpuset()                   __setscheduler_params()
      task->policy =3D=3D SCHED_DEADLINE        p->policy =3D SCHED_DEADLIN=
E;
      dl_task_holds_bw(task)                __setparam_dl(p, attr);  <-- ra=
ce

Because dl_se->dl_server shares its bitfield word with scheduler flags
mutated under rq->__lock (such as dl_throttled and dl_bw_oncpu), this causes
KCSAN data races whenever a checked partition has an active deadline task.
Against __sched_setscheduler(), it can also observe policy =3D=3D SCHED_DEA=
DLINE
before __setparam_dl() populates dl_se->dl_bw (or read a torn 64-bit dl_bw =
on
32-bit architectures), missing the task.

Should dl_task_holds_bw() also document its locking requirements?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D34
