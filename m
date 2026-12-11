Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012137;
	b=a4GjMgVottpkFyxsLvzMrG8MyxyFlM/s9MRpj2I87dNygV5gCHPOSMX/zA5YBx/iWaXU
	 ySGiu+t8rTPUViUtRHQmT6KVvzjCr+jPDC/TPKnFMuDZFkl2zuuEKEwQm0CJHSconG/NR
	 nzxEHG/aK3mhgY7QQsH/A2gdDr3PxPzFVqOFsD2vRQs8kNi6wssC/w0vfk1ThQOCMYmG9
	 BLpRWnZA9YU+4pNOppR0Fye0qcTqvgmrrB6+H1/f+M7Q21Nr+9SiL04/ioCTwrn818QvL
	 vHavzjhAXuPa2BG79Ivo2C13HO8DhGfnAts6XoSVh0vKanWg5gW/xowGDGFD/648JmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012137;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2dqPrNA55xnWFoBFNdtP2np6DYxawusOYd48G2ye2t8=;
	b=RaZ0RvikHULdkF4c5IzuGbAN/HU6IObNoezyzRRfp+ezjt0bE+Diy7b4dACnyMpepdNj
	 a/e2j4+Ywh0tuM0NjmQzxz3sLmnAHE5wumbEUSN1k+RQPCGgY3Ao5veS5zc5hjRMj3fey
	 PyYpw1DL06xw/S7wzsbiiVd5Shaug3aNjqB21D5vv3Vuap4P00RGwMOrX1deh2lFfEGAS
	 nOzScvgGUP2hx/k2Lrze1RaxWwkZjW7paZMTaUXmk0rVA7CIduNOVefGosU4TSGWNfdfo
	 FGxTDTcCg3LQg7IhrWXmFCzPt4gTVfhgPgSym0f1/RF11C9nQYQh8vPGBhzdN8gbPnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMJI9d7c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A03606A31D;
	Fri, 11 Dec 2026 18:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMJI9d7c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 277691F01562;
	Fri, 11 Dec 2026 18:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012137;
	bh=2dqPrNA55xnWFoBFNdtP2np6DYxawusOYd48G2ye2t8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SMJI9d7c5I2B6LYu/NoL6n91VFXVAYDfk7wwIW/SbzFNL7t/HflgMqQDkxEaZ/T+T
	 AvPoE2Dv5vE6/e6Cn6Potcc4dNf7QVkhbXS2dxlhHlZWy1/HDby6WkQKNhkgF+33gJ
	 kMJGgf2+qG7/QdEovwfZmMNTrgGD79cO7hb+fSdpkuvO/ciXjMldXCi7up9hTcV5d2
	 Qx4AdYyTxIUfNv7I79YG/RfRk/NGiwe7uAKRIEeg6AMBy0LWwXgDbLZIAXSNyihPZ5
	 LZqR6WYtvKVTbbFGJg6CrXc14B/j15/oIarK2e9LnSy6mjALijMXUogAq520kSQu+k
	 nb7JuJa0pibAw==
Message-ID: <sashiko-outbox-264205@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 38/58] cgroup/cpuset: Refuse a partition change that
 moves a deadline task
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <3780fc85db5f7de134271a458c5d5cea71c80964.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <3780fc85db5f7de134271a458c5d5cea71c80964.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 18:02:16 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] cgroup/cpuset: wrong offer mask in
  dl_tasks_keep_parts_below()
- [Medium] cgroup/cpuset: missing ancestor masks in
  dl_tasks_keep_valid()
- [Medium] cgroup/cpuset: missing cpu_active_mask in
  dl_tasks_keep_parts_below()
- [Medium] cgroup/cpuset: missed nested invalidations in
  dl_tasks_keep_parts_below()
- [Medium] cgroup/cpuset: spurious EBUSY from
  dl_tasks_keep_parts_below() on invalidation
- [Medium] cgroup/cpuset: dl_tasks_keep_without() misses child isolated
  CPUs in gives
- [Medium] cgroup/cpuset: dl_tasks_keep_without() misclassifies newly
  onlined CPUs
- [Medium] cgroup/cpuset: dl_tasks_keep_without() omits early
  dl_tasks_hold_bw() check
- [Medium] cgroup/cpuset: dl_tasks_keep_without() leaves xcpus in
  pending for PRS_ROOT
- [Low] cgroup/cpuset: redundant dl_tasks_keep_without() scans on
  partition updates
--

commit 390f8bb011373b08786814b617f0206552db3392
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

cgroup/cpuset: Refuse a partition change that moves a deadline task

This commit adds deadline root-domain checks to cpuset v2 partition
updates, invalidating a partition with PERR_DLTASK or returning -EBUSY on
cpuset.cpus and cpuset.cpus.exclusive writes when a partition change would
move a deadline task out of the root domain accounting its bandwidth.

> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 1a19b39530f2b..7cc8577179958 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c

[ ... ]

> @@ -1199,6 +1200,128 @@ static void effective_cpus_below(struct cpuset *c=
p, struct cpuset *from,
>  	}
>  }
> =20
> +static bool dl_tasks_keep_without(struct cpuset *root, struct cpuset *pa=
rt,
> +				  const struct cpumask *xcpus,
> +				  const struct cpumask *gives, bool enable)
> +{
> +	struct cpumask *new_cpus =3D dl_keep_cpus, *pending =3D NULL, *leaving =
=3D NULL;
> +	struct cgroup_subsys_state *pos_css;
> +	struct cpuset *cp;
> +	bool keep =3D true;
> +
> +	lockdep_assert_cpuset_lock_held();

[Severity: Medium]
Should dl_tasks_keep_without() return true immediately when
!dl_tasks_hold_bw()?

Unlike dl_tasks_keep_invalid(), dl_tasks_keep_valid(), and
dl_tasks_keep_parts_below(), it walks all non-partition descendants of
root (often top_cpuset) and runs effective_cpus_below() under a continuous
rcu_read_lock() before dl_tasks_keep_cpus() checks dl_tasks_hold_bw().
During CPU hotplug (cpuset_handle_hotplug() ->
cpuset_hotplug_update_tasks()) or update_cpumasks_hier(), each invalid or
remote partition repeats that full hierarchy walk even when no deadline
tasks exist or admission control is disabled.

[ ... ]

> +	if (root->partition_root_state =3D=3D PRS_ROOT ||
> +	    root->partition_root_state =3D=3D PRS_ISOLATED) {
> +		pending =3D dl_pending_cpus;
> +		cpumask_copy(pending, root->effective_cpus);
> +		/*
> +		 * The CPUs that @part gives back join the root domain of
> +		 * @root too. If @part is isolated, leave them out of
> +		 * @pending: they are in def_root_domain now, and leave it at
> +		 * the rebuild. With them in @pending, a task counted in
> +		 * def_root_domain would be kept by them.
> +		 */
> +		if (gives && part->partition_root_state !=3D PRS_ISOLATED) {
> +			cpumask_or(pending, pending, gives);
> +			cpumask_and(pending, pending, cpu_active_mask);
> +		}
> +		if (root =3D=3D &top_cpuset)
> +			cpumask_and(pending, pending,
> +				    housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT));
> +	}

[Severity: Medium]
Should xcpus be subtracted from pending when root->partition_root_state is
PRS_ROOT?

dl_task_keeps_root_domain() expects pending to hold only the CPUs remaining
in root's root domain after the change.  Keeping xcpus in pending lets
cpumask_intersects(span, pending) succeed even when xcpus removes every CPU
of a deadline task's current root domain.

For example, if a valid PRS_ROOT partition R on CPUs 1-2 (holding 140%
deadline bandwidth) grows to CPUs 1-3 while having an invalid child
partition P on CPUs 1-2, update_cpumasks_hier() re-enables P via
dl_tasks_keep_without(R, P, {1, 2}, NULL, true).  Because {1, 2} remains
in pending, R shrinks to CPU 3 and its 140% bandwidth is placed into a
1-CPU root domain without an admission check.

Subtracting xcpus from pending when root->partition_root_state =3D=3D PRS_R=
OOT
fixes this while keeping the same-write parent-growth case working when
xcpus is a proper subset of root's old CPUs.

> +	/*
> +	 * An isolated partition can give CPUs back to a parent that is not
> +	 * isolated. The rebuild then takes them out of the default root
> +	 * domain, except those that isolcpus=3D"domain" isolates. A task
> +	 * counted in the default root domain must keep a CPU of its new
> +	 * mask that stays there.
> +	 */
> +	if (gives && part->partition_root_state =3D=3D PRS_ISOLATED &&
> +	    root->partition_root_state !=3D PRS_ISOLATED) {
> +		leaving =3D dl_leaving_cpus;
> +		cpumask_and(leaving, gives,
> +			    housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT));
> +	}

[Severity: Medium]
Does checking only part->partition_root_state =3D=3D PRS_ISOLATED miss CPUs=
 in
gives that belong to an isolated child partition?

A valid PRS_ROOT partition can have a PRS_ISOLATED child whose CPUs are in
isolated_cpus and def_root_domain.  When part returns those CPUs to a
non-isolated parent root, partition_xcpus_del() un-isolates them via
isolated_cpus_update(), so they leave def_root_domain at rebuild.

Because part->partition_root_state is PRS_ROOT, dl_tasks_keep_without()
adds gives to pending and keeps leaving NULL, allowing a deadline task in a
sibling cpuset under root to be moved out of def_root_domain without
admission control.  Filtering gives against isolated_cpus (excluding it
from pending and setting leaving to gives & isolated_cpus &
housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT) when root is not isolated) would
cover isolated descendants too.

[ ... ]

> @@ -2171,10 +2318,13 @@ static int update_parent_effective_cpumask(struct=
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

[Severity: Medium]
Can a CPU hotplug online still move a deadline task out of def_root_domain
through this path?

Offline CPUs remain attached to def_root_domain (with their bits set in
def_root_domain.span via rq_attach_root()) until
rebuild_sched_domains_cpuslocked() runs at the end of
cpuset_handle_hotplug().  When a housekeeping CPU comes online,
cpuset_handle_hotplug() adds it to top_cpuset.effective_cpus and calls
cpuset_hotplug_update_tasks() -> dl_tasks_keep_without() before that
rebuild.

Because gives is NULL, leaving is NULL and the newly onlined CPU is placed
in pending.  If an invalid partition becomes valid on top_cpuset's old CPUs
and pushes a deadline task counted in def_root_domain onto the newly
onlined CPU, dl_task_keeps_root_domain() sees that CPU in
def_root_domain.span, allows the partition to activate, and the rebuild
then moves the CPU into top_cpuset's root domain without an admission
check.

[ ... ]

> @@ -2594,6 +2747,261 @@ static bool dl_tasks_keep_root_domain(struct cpus=
et *cs, struct cpuset *trialcs,
>  	return keep;
>  }
> =20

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
For a remote partition, does dl_tasks_keep_valid() miss intermediate
ancestors' cpus_allowed masks when computing parent_cpus?

A remote partition always has at least one non-partition ancestor between
top_cpuset and cs, and on invalidation reset_partition_data() and
update_cpumasks_hier() compute cs->effective_cpus from
parent_cs(cs)->effective_cpus rather than top_cpuset.effective_cpus.

With isolcpus=3Ddomain,1, if member ancestor A has cpus_allowed =3D 0 and c=
hild
remote PRS_ISOLATED partition cs (holding a deadline task in
def_root_domain) has cpus_allowed =3D 1,2, an invalidating write to cs pass=
es
top_cpuset's CPUs as parent_cpus.  dl_tasks_keep_invalid() sees CPU 1
staying in def_root_domain and allows the write, even though cs inherits
CPU 0 from A and moves the task into top_cpuset's root domain without
admission control.

Applying effective_cpus_below(parent_cs(cs), &top_cpuset, tmp->new_cpus)
for remote partitions would reflect the actual post-invalidation parent
mask.

[ ... ]

> +static bool dl_tasks_keep_parts_below(struct cpuset *cs, struct cpuset *=
trialcs,
> +				      struct tmpmasks *tmp)
> +{
> +	const struct cpumask *offer =3D is_partition_valid(cs) ?
> +				      trialcs->effective_xcpus : trialcs->cpus_allowed;

[Severity: Medium]
Is trialcs->cpus_allowed the right offer mask when cs is not a valid
partition?

Any valid partition below a member or invalid partition is a remote
partition, which derives its exclusive CPUs from parent->effective_xcpus
via compute_excpus(), not from cpus_allowed.  Using trialcs->cpus_allowed
allows a cpuset.cpus.exclusive write on member cs to invalidate a child
remote partition without checking its deadline tasks (bypassing admission
control), and causes spurious -EBUSY errors on unrelated cpuset.cpus writes
when cs->cpus_allowed is empty or disjoint from the remote partition.

Two related issues remain on this remote-partition path: tmp->new_cpus
passed as parent_cpus to dl_tasks_keep_invalid() is derived from offer
rather than parent_cs(cp)->effective_cpus after cp returns its CPUs to
top_cpuset, and shrinking cs->effective_xcpus so a remote PRS_ISOLATED
child gives housekeeping CPUs back to top_cpuset without becoming invalid
is not checked against top_cpuset's deadline tasks.

> +	struct cgroup_subsys_state *pos_css;
> +	bool keep =3D true, nocpu =3D false;
> +	struct cpuset *cp;
> +
> +	if (!dl_tasks_hold_bw())
> +		return true;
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
> +		gone =3D !cpumask_intersects(cp->effective_xcpus, offer);

[Severity: Medium]
Should gone also intersect with cpu_active_mask?

effective_xcpus can include offline CPUs.  If shrinking cs leaves a
populated descendant partition cp with only an offline CPU in offer, gone
is false and cp is skipped, but update_cpumasks_hier() ->
tasks_nocpu_error() then invalidates cp with PERR_NOCPUS and moves its
deadline tasks into the parent's root domain without admission control.

> +		if (!gone && !child)
> +			continue;

[Severity: Medium]
Can a write to cs invalidate a grandchild or deeper partition even when
gone is false?

nocpu and dl_part_hk_conflict() are only evaluated for immediate children
of cs, and this check skips deeper valid partitions whenever !gone.  In a
three-level hierarchy cs -> P1 -> P2 where P1 and P2 both hold deadline
tasks, shrinking cs so P1 has no CPUs left outside P2 causes
compute_partition_effective_cpumask() to invalidate P2 with PERR_NOCPUS,
merging P2's deadline tasks into P1's root domain without an admission
check.

The same gap misses nested PERR_HKEEPING invalidations on a grandchild
isolated partition, and misses a descendant remote partition invalidated by
remote_cpus_update() when expanding its effective_xcpus fails.

> +		cpumask_and(tmp->new_cpus, offer, cpu_active_mask);
> +		if (!child)
> +			cpumask_and(tmp->new_cpus, tmp->new_cpus,
> +				    parent_cs(cp)->effective_cpus);

[Severity: Medium]
Does running dl_tasks_keep_parts_below() when cs itself is being
invalidated cause spurious -EBUSY errors?

When an empty cpumask is written to a PRS_ISOLATED partition P sitting
between a PRS_ISOLATED parent GP and a PRS_ISOLATED child C (holding a
deadline task in def_root_domain), dl_tasks_keep_valid() already checks P
and its subtree against GP's CPUs and returns true because the task stays
in def_root_domain.  update_cpumask() and update_exclusive_cpumask() then
still call dl_tasks_keep_parts_below(), which sees an empty offer, passes
an empty tmp->new_cpus as parent_cpus to dl_tasks_keep_invalid(C, ...),
and rejects the write with -EBUSY.

[ ... ]

> @@ -2626,7 +3034,10 @@ static int update_cpumask(struct cpuset *cs, struc=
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
Can the partition validation and dl_tasks_keep_without() checks be computed
once per write instead of repeating them up to three times?

On a valid partition update that adds and removes CPUs in update_cpumask()
or update_exclusive_cpumask(), dl_tasks_keep_given_back(),
dl_tasks_keep_valid() -> dl_partition_write_invalidates(), and
partition_cpus_change() -> remote_cpus_update() /
update_parent_effective_cpumask() run dl_tasks_keep_without() three times
with the same arguments (and validate_partition() twice).  When deadline
tasks exist, each scan walks all non-partition descendants of the parent
and acquires css_set_lock per task in css_task_iter_next() while holding
cpuset_mutex and cpus_read_lock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D38
