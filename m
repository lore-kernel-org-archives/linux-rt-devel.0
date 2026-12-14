Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267526;
	b=prUMwvhJn3x1wMWJqu0T+9IuWUWRBn/gFWYlAJPq4qGYzHy1YZw8V9208Y3w5grXqLYf
	 LZXV4WlTIOsoT57jrSWTrb9EfuI+tuHY6LHnepyypxAHdBK7R5DNm/5kyGhrWj39feUJr
	 V5AG6A7DOMiVZNlZCT0Hyn3XqoVtAMKHVfIKwFvO4uI6+fEZBh9D7/ViLhHggaAuXzy+R
	 IaPrXIDbND0c8y97T2vO5lHUTyxXrCF03ic16uaYGBdCY1M3T5jIWy3C8Smbkn0ULtxFA
	 WiakTI4TxKfJG0O1hpqreS2IXh+DwHgjXr9gqOhYNBVzDIuQiYA92hvGhjJVk5oghkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267526;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HnoKHSNWh+QLinVta9mTyHo6F1HY+rMB8VwYleBukb8=;
	b=5C0qe2m06kDauRRR0XuBfOU/a7wk3zQ3kBFdv0jSy5vLCB2EbdEqG7GmkL6RiosAHzwe
	 EzcDit68QBhsSNvDQfrQHNlX97oCWO1rYmViO6CPgrVQtY+sk5uQQGTCgHTyrKnXwH7CQ
	 tHyB1pYbgvW6+yVqRQblr5apab5ZAbJguZAWzOLSuCdWs7nj1cyd2/Dv+3zMRIQfr+Z2A
	 I0jDzSvOhXciSDN8FIGgZ23HBknhIsedWyD6VE/I76I31bp3wiPO/QM0uiCjwnM+WfKAy
	 1/0RyXKsXyAqAX0UlGkWEcr2ynsl7ncyJFm2bYaLtJob1vDh11Z/URag833kONKfxqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHsRUf7I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E46606A31D;
	Mon, 14 Dec 2026 16:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHsRUf7I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F2131F00936;
	Mon, 14 Dec 2026 16:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267525;
	bh=HnoKHSNWh+QLinVta9mTyHo6F1HY+rMB8VwYleBukb8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CHsRUf7Id99m02U0mj+TZwjfmrFNwQAuWpCvty1JuSkC2FKNGwniczu5D8nkSWnxm
	 flor1s/T5P7dnUqYXQIubG3qDBBjd0H0DHMIVMiMxmonRim+mUoPP83IdvFjhBvvxE
	 AqcigaJKNXpSkWjXrNDTaIxOv2LdG8Ql4fDivSMQKXiCn3cgu4GQjQnim7wdXUD3SB
	 DzRU0S9n3tlxHCiqxLk3whqsGSGVDek+lcB2b7hccxN/NZrZ0gRcYf3HY2+el4PekU
	 UbJSm2aQPN/SvhV3UJmakN14E77kdca7cxkaWYnqscR4kWn9aPgTVNPcIZwIqqidRM
	 jF099HYMoabhA==
Message-ID: <sashiko-outbox-269075@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 38/58] cgroup/cpuset: Refuse a partition change that
 moves a deadline task
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <5372e65af29b05cb706b3f97416500627819b768.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <5372e65af29b05cb706b3f97416500627819b768.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 16:58:45 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Medium] cgroup/cpuset: member exclusive_cpus write skips remote
  partition DL checks
- [Medium] cgroup/cpuset: dl_tasks_keep_parts_below() uses raw
  cpus_allowed for parent
- [Medium] cgroup/cpuset: dl_tasks_keep_given_back() checks unvalidated
  addmask
- [Medium] cgroup/cpuset: dl_tasks_keep_without() keeps xcpus in pending
  for PRS_ROOT
- [Medium] cgroup/cpuset: missing ancestor masks in
  dl_tasks_keep_valid()
- [Medium] cgroup/cpuset: dl_tasks_keep_parts_below() misses remote and
  nested failures
- [Medium] cgroup/cpuset: dl_tasks_keep_without() misses child isolated
  CPUs in gives
- [Medium] cgroup/cpuset: dl_tasks_keep_without() misclassifies newly
  onlined CPUs
- [Low] cgroup/cpuset: redundant dl_tasks_keep_without() scans on
  partition writes
- [Low] cgroup/cpuset: dl_tasks_keep_without() omits unchanged subtree
  pruning
- [Low] cgroup/cpuset: dl_tasks_keep_parts_below() lacks empty/unchanged
  xcpus exit
- [Low] cgroup/cpuset: CPU hotplug repeats deadline scans for
  PERR_DLTASK partitions
--

commit 190889adca5e970948aea6de198df8d04e835193
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

cgroup/cpuset: Refuse a partition change that moves a deadline task

This commit adds deadline bandwidth root-domain checks to cpuset v2
partition changes, rejecting or invalidating partition updates that would
move a SCHED_DEADLINE task out of the root domain accounting its bandwidth.

> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 3ec698360fa60..b8a1dfd5e0fa1 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c

[ ... ]

> @@ -1207,6 +1208,130 @@ static void effective_cpus_below(struct cpuset *c=
p, struct cpuset *from,
>  	}
>  }
> =20
> +/*
> + * Scratch masks for dl_tasks_keep_without() and dl_tasks_keep_invalid().
> + * Their callers still need each mask of their struct tmpmasks after the
> + * call. Protected by cpuset_mutex.
> + */
> +static cpumask_var_t dl_keep_cpus, dl_pending_cpus, dl_leaving_cpus;

[ ... ]

> +	if (root->partition_root_state =3D=3D PRS_ROOT ||
> +	    root->partition_root_state =3D=3D PRS_ISOLATED) {
> +		pending =3D dl_pending_cpus;
> +		cpumask_copy(pending, root->effective_cpus);

[Severity: Medium]
Should xcpus be subtracted from pending when root is PRS_ROOT?

With isolcpus=3Ddomain,1 on CPUs 0-3, suppose top_cpuset has effective_cpus
{0, 1} with a runnable deadline task on CPU 0, and a valid PRS_ROOT
partition holds {2, 3}.  Writing 0,3 to the partition passes xcpus=3D{0} and
gives=3D{2}, so pending keeps stale CPU 0 ({0, 2}) and
dl_task_keeps_root_domain() accepts new_cpus=3D{1, 2}.

Before rebuild_sched_domains_locked() runs, cpuset_update_tasks_cpumask()
updates the task to {1, 2}.  Because its pre-rebuild root domain span {0}
does not intersect {1, 2}, __set_cpus_allowed_ptr_locked() can migrate it
onto CPU 1, moving its bandwidth into def_root_domain without a room check
and leaving it there permanently after the rebuild.

> +		if (gives && part->partition_root_state !=3D PRS_ISOLATED) {
> +			cpumask_or(pending, pending, gives);
> +			cpumask_and(pending, pending, cpu_active_mask);
> +		}
> +		if (root =3D=3D &top_cpuset)
> +			cpumask_and(pending, pending,
> +				    housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT));
> +	}

[Severity: Medium]
Can gives contain isolated CPUs from a PRS_ISOLATED child of a PRS_ROOT
partition?

When a PRS_ROOT partition shrinks and returns CPUs belonging to an isolated
child partition to a non-isolated parent, partition_xcpus_del() clears them
from isolated_cpus so they leave def_root_domain at rebuild.  Because only
part->partition_root_state is checked here, those CPUs are added to pending
and omitted from leaving, allowing a sibling task counted in
def_root_domain to move into the parent's root domain without an admission
check.

Since cpuset_mutex protects isolated_cpus, filtering gives against
isolated_cpus (excluding it from pending and intersecting it with
housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT) for leaving) would cover isolated
descendants too.

> +	if (gives && part->partition_root_state =3D=3D PRS_ISOLATED &&
> +	    root->partition_root_state !=3D PRS_ISOLATED) {
> +		leaving =3D dl_leaving_cpus;
> +		cpumask_and(leaving, gives,
> +			    housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT));
> +	}

[Severity: Medium]
What happens when a housekeeping CPU comes online and an invalid partition
becomes valid again?

Offline CPUs stay in def_root_domain.span until
rebuild_sched_domains_cpuslocked() runs at the end of
cpuset_handle_hotplug(), after cpuset_hotplug_update_tasks() has already
called dl_tasks_keep_without() with gives =3D=3D NULL.  With leaving =3D=3D=
 NULL,
dl_task_keeps_root_domain() sees the newly onlined CPU in
def_root_domain.span and accepts the change, so the subsequent rebuild moves
a deadline task counted in def_root_domain into another root domain with no
room check.

[ ... ]

> +		cpumask_andnot(new_cpus, new_cpus, xcpus);
> +		effective_cpus_below(cp, root, new_cpus);
> +		if (cpumask_equal(cp->effective_cpus, new_cpus))
> +			continue;
> +		keep =3D dl_tasks_keep_cpus(cp, new_cpus, pending, leaving);
> +		if (!keep)
> +			break;
> +	}
> +	if (keep && enable) {
> +		cpuset_for_each_descendant_pre(cp, pos_css, part) {
> +			if (cp !=3D part && is_partition_valid(cp)) {
> +				pos_css =3D css_rightmost_descendant(pos_css);
> +				continue;
> +			}
> +			cpumask_and(new_cpus, xcpus, cpu_active_mask);
> +			effective_cpus_below(cp, part, new_cpus);
> +			if (cpumask_equal(cp->effective_cpus, new_cpus))
> +				continue;

[Severity: Low]
Can both loops prune unchanged non-partition subtrees with
pos_css =3D css_rightmost_descendant(pos_css), matching
dl_tasks_keep_root_domain()?  Doing a bare continue walks every unaffected
descendant and runs effective_cpus_below() on each under rcu_read_lock()
and cpuset_mutex.

[ ... ]

> @@ -1872,6 +1999,10 @@ static void remote_cpus_update(struct cpuset *cs, =
struct cpumask *xcpus,
>  		else if (prstate_housekeeping_conflict(prs, PRS_ROOT,
>  						       excpus, tmp->delmask))
>  			WRITE_ONCE(cs->prs_err, PERR_HKEEPING);
> +		else if (!dl_tasks_keep_without(&top_cpuset, cs, tmp->addmask,
> +						deleting ? tmp->delmask : NULL,
> +						false))
> +			WRITE_ONCE(cs->prs_err, PERR_DLTASK);
>  		if (cs->prs_err)
>  			goto invalidate;
>  	}

[Severity: Medium]
Can a cpuset.cpus.exclusive write on a non-partition member ancestor bypass
deadline checks for a descendant remote partition?

When update_exclusive_cpumask() runs on a member ancestor above a valid
remote partition that keeps at least one active CPU,
dl_tasks_keep_given_back() and dl_tasks_keep_valid() return early and
dl_tasks_keep_parts_below() skips the child.  update_cpumasks_hier() then
calls remote_cpus_update(), which hits two unchecked paths:

- On a pure shrink (adding =3D=3D false, deleting =3D=3D true),
  dl_tasks_keep_without() is skipped and CPUs are returned to top_cpuset,
  which can shrink a sibling deadline task out of def_root_domain with no
  admission check.
- On a failed expansion (adding =3D=3D true and a check such as PERR_DLTASK
  fails), remote_cpus_update() jumps to remote_partition_disable() without
  dl_tasks_keep_invalid() ever running, moving the remote partition's
  deadline tasks out of its root domain without a room check.

[ ... ]

> @@ -2179,10 +2328,13 @@ static int update_parent_effective_cpumask(struct=
 cpuset *cs, int cmd,
>  				}
>  				rcu_read_unlock();
>  			}
> -			if (exclusive)
> -				deleting =3D !cpumask_empty(tmp->delmask);
> -			else
> +			if (!exclusive)
>  				part_error =3D PERR_NOTEXCL;
> +			else if (!dl_tasks_keep_without(parent, cs, tmp->delmask,
> +							NULL, true))
> +				part_error =3D PERR_DLTASK;
> +			else
> +				deleting =3D !cpumask_empty(tmp->delmask);
>  		}
>  	}

[Severity: Low]
Does keeping cs->effective_xcpus populated for an invalid local partition
with exclusive_cpus set cause CPU hotplug to repeat this scan on every
subsequent hotplug event?

When PERR_DLTASK leaves such partitions invalid,
cpuset_hotplug_update_tasks() re-enters partcmd_update for each of them on
every future CPU or memory hotplug, repeating a full parent-hierarchy and
css_task_iter scan under cpu_hotplug_lock for each invalid partition.

[ ... ]

> @@ -2610,6 +2765,271 @@ static bool dl_tasks_keep_root_domain(struct cpus=
et *cs, struct cpuset *trialcs,
>  	return keep;
>  }
> =20
> +static bool dl_tasks_keep_given_back(struct cpuset *cs, struct cpuset *t=
rialcs,
> +				     struct tmpmasks *tmp)
> +{
> +	struct cpuset *parent =3D is_remote_partition(cs) ? &top_cpuset : paren=
t_cs(cs);
> +
> +	if (!is_partition_valid(cs) ||
> +	    !cpumask_andnot(tmp->delmask, cs->effective_xcpus, trialcs->effecti=
ve_xcpus))
> +		return true;
> +	cpumask_andnot(tmp->addmask, trialcs->effective_xcpus, cs->effective_xc=
pus);
> +	return dl_tasks_keep_without(parent, cs, tmp->addmask, tmp->delmask, fa=
lse);
> +}

[Severity: Medium]
Can passing an unvalidated tmp->addmask to dl_tasks_keep_without() cause a
regression returning -EBUSY when the write should simply invalidate cs?

On a standard SMP system (even without isolcpus) with a deadline task in
top_cpuset on {0, 2, 3} and an empty valid PRS_ISOLATED partition on {1},
writing 0,2,3 to the partition's cpuset.cpus evaluates top_cpuset with
xcpus=3D{0, 2, 3} and gives=3D{1}, leaving new_cpus=3D{1} and leaving=3D{1}=
.  That
fails with -EBUSY even though partition_cpus_change() would never take
tmp->addmask and would instead invalidate the partition with PERR_NOCPUS,
keeping the task in top_cpuset's root domain.

When dl_partition_write_invalidates() is true, cs takes no CPUs from
parent, so tmp->addmask should not be subtracted here.

[ ... ]

> +static bool dl_tasks_keep_valid(struct cpuset *cs, struct cpuset *trialc=
s,
> +				struct tmpmasks *tmp)
> +{
> +	struct cpuset *parent =3D is_remote_partition(cs) ? &top_cpuset : paren=
t_cs(cs);
> +
> +	if (!is_partition_valid(cs) || !dl_tasks_hold_bw() ||
> +	    !dl_partition_write_invalidates(cs, trialcs, tmp))
> +		return true;
> +	cpumask_or(tmp->new_cpus, parent->effective_cpus, cs->effective_xcpus);
> +	cpumask_and(tmp->new_cpus, tmp->new_cpus, cpu_active_mask);
> +	return dl_tasks_keep_invalid(cs, trialcs->cpus_allowed, tmp->new_cpus);
> +}

[Severity: Medium]
For a remote partition, does passing top_cpuset's mask directly as
parent_cpus ignore intermediate non-partition ancestors?

When remote_partition_disable() invalidates cs, reset_partition_data()
computes cs->effective_cpus from parent_cs(cs)->effective_cpus, not
top_cpuset.  Under isolcpus=3Ddomain,1, if a member ancestor has
cpus_allowed=3D{1} and its child remote PRS_ISOLATED partition has
effective_xcpus=3D{2} and cpus_allowed=3D{0, 2} with a deadline task in
def_root_domain, an invalidating write to cpuset.cpus.exclusive hits a
regression returning -EBUSY even though cs inherits {1} and keeps the task
in def_root_domain.  Conversely, if the ancestor has cpus_allowed=3D{0} and
cs has cpus_allowed=3D{1, 2}, the check accepts the write and moves the task
onto CPU 0 without admission control.

Calling effective_cpus_below(parent_cs(cs), &top_cpuset, tmp->new_cpus)
when is_remote_partition(cs) is true would match reset_partition_data().

[ ... ]

> +static bool dl_tasks_keep_parts_below(struct cpuset *cs, struct cpuset *=
trialcs,
> +				      struct tmpmasks *tmp)
> +{
> +	const struct cpumask *offer =3D trialcs->effective_xcpus;
> +	const struct cpumask *gets =3D is_partition_valid(cs) ?
> +				     trialcs->effective_xcpus : trialcs->cpus_allowed;

[Severity: Medium]
Is raw trialcs->cpus_allowed safe to use for gets when cs is a member
cpuset?

In cgroup v2, intermediate member cgroups above a remote partition commonly
leave cpuset.cpus empty.  Clearing cs/cpuset.cpus.exclusive to invalidate a
child remote PRS_ISOLATED partition under isolcpus=3Ddomain,1 then passes an
empty parent_cpus to dl_tasks_keep_invalid(), causing a regression that
rejects the write with -EBUSY even though cs inherits its parent's
boot-isolated CPU.  Conversely, if an ancestor restricts effective_cpus
away from CPU 1 while trialcs->cpus_allowed includes it,
dl_tasks_keep_invalid() accepts the write and moves the task out of
def_root_domain.

Computing cs's post-write effective mask via parent_cs(cs)->effective_cpus
(as trial_effective_cpus() does) would fix both cases.

> +	struct cgroup_subsys_state *pos_css;
> +	bool keep =3D true, nocpu =3D false;
> +	struct cpuset *cp;
> +
> +	if (!dl_tasks_hold_bw() ||
> +	    (is_partition_valid(cs) && dl_partition_write_invalidates(cs, trial=
cs, tmp)))
> +		return true;

[Severity: Low]
Can dl_tasks_keep_parts_below() return true early when cs->effective_xcpus
is empty or equal to trialcs->effective_xcpus?

When any deadline task holds bandwidth, every cpuset.cpus write to a member
cgroup (or a partition with explicit exclusive_cpus) currently walks the
entire subtree below cs under cpuset_mutex and rcu_read_lock(), even though
no descendant partition's effective_xcpus can change.

> +	/* Would the child partitions of @cs take all its CPUs? */
> +	if (is_partition_valid(cs) && partition_is_populated(cs, NULL)) {
> +		cpumask_clear(tmp->delmask);
> +		rcu_read_lock();
> +		cpuset_for_each_child(cp, pos_css, cs) {
> +			if (is_partition_valid(cp))
> +				cpumask_or(tmp->delmask, tmp->delmask, user_xcpus(cp));
> +		}
> +		rcu_read_unlock();
> +		cpumask_and(tmp->new_cpus, offer, cpu_active_mask);
> +		nocpu =3D cpumask_subset(tmp->new_cpus, tmp->delmask);
> +	}
> +	rcu_read_lock();
> +	cpuset_for_each_descendant_pre(cp, pos_css, cs) {
> +		bool gone, child =3D parent_cs(cp) =3D=3D cs;
> +
> +		if (cp =3D=3D cs || !is_partition_valid(cp))
> +			continue;
> +		gone =3D !cpumask_intersects_and(cp->effective_xcpus, offer,
> +					       cpu_active_mask);
> +		if (!gone && !child)
> +			continue;
> +		cpumask_and(tmp->new_cpus, gets, cpu_active_mask);
> +		if (!child)
> +			cpumask_and(tmp->new_cpus, tmp->new_cpus,
> +				    parent_cs(cp)->effective_cpus);
> +		/*
> +		 * dl_tasks_keep_invalid() and dl_part_hk_conflict() can
> +		 * sleep: pin @cp.
> +		 */
> +		if (!css_tryget_online(&cp->css))
> +			continue;
> +		rcu_read_unlock();
> +		if (!gone && !nocpu && !dl_part_hk_conflict(cs, cp, offer, tmp)) {
> +			rcu_read_lock();
> +			css_put(&cp->css);
> +			continue;
> +		}

[Severity: Medium]
Does skipping !gone partitions here miss invalidations of immediate child
remote partitions and nested grandchild partitions?

When a member cs expands cpuset.cpus.exclusive above an immediate child
remote partition cp, nocpu and dl_part_hk_conflict() are both false, so cp
is skipped here.  If remote_cpus_update() then fails (for instance with
PERR_DLTASK) and calls remote_partition_disable(), cp's deadline tasks are
moved out of its root domain with no room check.

Similarly, because nocpu is only computed for cs and deeper partitions are
skipped when !gone, shrinking a valid partition two levels above a
populated grandchild partition can invalidate the grandchild via
PERR_NOCPUS or PERR_HKEEPING in update_cpumasks_hier() without checking its
deadline tasks.

[ ... ]

> @@ -2642,7 +3062,10 @@ static int update_cpumask(struct cpuset *cs, struc=
t cpuset *trialcs,
>  	if (alloc_tmpmasks(&tmp))
>  		return -ENOMEM;
> =20
> -	if (!dl_tasks_keep_root_domain(cs, trialcs, tmp.new_cpus)) {
> +	if (!dl_tasks_keep_root_domain(cs, trialcs, tmp.new_cpus) ||
> +	    !dl_tasks_keep_given_back(cs, trialcs, &tmp) ||
> +	    !dl_tasks_keep_valid(cs, trialcs, &tmp) ||
> +	    !dl_tasks_keep_parts_below(cs, trialcs, &tmp)) {
>  		free_tmpmasks(&tmp);
>  		return -EBUSY;
>  	}

[Severity: Low]
Can the invalidation check be computed once instead of repeating
dl_tasks_keep_without() up to four times on a single partition write?

In both update_cpumask() and update_exclusive_cpumask(), a valid partition
write that adds and returns CPUs runs dl_tasks_keep_without() with the same
masks in dl_tasks_keep_given_back(), dl_tasks_keep_valid(),
dl_tasks_keep_parts_below(), and partition_cpus_change(), plus
validate_partition() three times.  Each pass walks all non-partition
descendants of the parent and iterates their tasks under css_set_lock while
holding cpuset_mutex and cpus_read_lock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D38
