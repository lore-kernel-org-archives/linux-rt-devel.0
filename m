Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264762;
	b=3DZpfAIs1a6aqmKYAdvWHJ9Kb7CngSQJiletlAH2uk8ZrWCRQYTDsGXqwdNpefgYQ4yh
	 kXF0CMe91pUn6ZUt4EJJlsaIttE4U6iEyYWk5J1OueMMQO2cCgg4v4uMRTA9Nlfae2gfv
	 TXJznwBwbmPd6GKnJU/L/qi7RDqUf9qbYXPxFzCjySmYBsxhTgR4KlBvesvq4f9TMZNZe
	 HHFKe0ujSPBJUKDjJGkYFpvm9l0pEMYvLdDQaj7iJSLeB05YtBdgZw0ESkMIAt0mOQ9mz
	 Fs3teKuWkJPt6x3RKcOMGHMCfhtST+RraFaL/3mWFK6QXAk6R4JlNLEGu9ainerFJNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264762;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xFZreLUbwPLc2gRjcZFUknQlMLFANVcCGkHR3Is7MAc=;
	b=ZIZRI/j6jNW8vU6MZUKOgsIEUfzucNe0GOIIKm4LZGv5C1nOe+mSYEvXYeXcWT1BQimC
	 4iHohkNUqVTB+x52jlU9Iyd8B50fsLDqZZFfzwMbm/wjmmLE8FbDAAa3km9X9fQMEgh6g
	 M90SlrkZKAZQtIyeRV/d2nxhDamqSXNVyydzxZ0AYgH6BfOqZNaBogdQp7EB0OQ2Bkwfn
	 RmgHiB6gvn2aW7W5GVxRqy3ymRyHopdqnIQWmTaGCEURsOc+P6TBbGEu1FjvmjMGQNPI4
	 ZA02hlSYE5WRZBA44OdjGFhey0jv8nLfOFvERuMDUBpcn40A3LlUwpqlxhL9QUE2Y/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzHq5Huo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60AB4606A31D;
	Mon, 14 Dec 2026 16:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzHq5Huo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFBA31F00936;
	Mon, 14 Dec 2026 16:12:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264762;
	bh=xFZreLUbwPLc2gRjcZFUknQlMLFANVcCGkHR3Is7MAc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EzHq5Huo1RDdWuTZ4iX+fGEn74BK/MljHSyQWvvf7dFcq99l6WlzbEpKv3T6upGbv
	 aj95IWLa66lV/uNhWFj0wOZ+eKV8EE4Qx9eHa3RT12pL0bg2PwDgsWCJcbfQS+KZSF
	 Bj3+3E8zfUlNNmWhoGRbWldOXE/Cy0Cj9oZZfKAvWXDZsLgHsbxigurVHKXytzKoeG
	 wfZJUVcnNqrOR4NI1GOTQLZt062OUENCawkYYzDWn2jfJlAvqlSi2TkkDU0fWuBVkT
	 clC5dG5rvHxm2g5/bbLUcQOOoRMeR2o3yQ8KIQCkvZSerRQXA6g2BtnBEcSK7ErGpp
	 IH0f3urCjRadw==
Message-ID: <sashiko-outbox-268972@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 30/58] sched/deadline: Use HK_TYPE_DOMAIN_BOOT for
 the isolated CPUs of a rebuild
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <8dff844b1204d7edc1e9a72b9a2c9089bfa944e2.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <8dff844b1204d7edc1e9a72b9a2c9089bfa944e2.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 16:12:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] sched/deadline: BUG_ON panic in dl_add_task_root_domain() on
  CPU offline
- [Medium] sched/deadline: dl_get_task_effective_cpus() miscounts
  isolated kthreads
--

commit ec3b2b51cb387b7fc0a6bb1e067d73d6ecfb8450
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Use HK_TYPE_DOMAIN_BOOT for the isolated CPUs of a rebuild

This commit switches dl_get_task_effective_cpus() from HK_TYPE_DOMAIN to
HK_TYPE_DOMAIN_BOOT so that sched domain rebuilds only treat boot-isolated
CPUs as outside housekeeping.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 9d650c9eefbb6..ff10b17b34a46 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
> @@ -3938,8 +3938,13 @@ static void dl_get_task_effective_cpus(struct task=
_struct *p, struct cpumask *cp
>  {
>  	const struct cpumask *hk_msk;
> =20
> -	hk_msk =3D housekeeping_cpumask(HK_TYPE_DOMAIN);
> -	if (housekeeping_enabled(HK_TYPE_DOMAIN)) {
> +	/*
> +	 * Not HK_TYPE_DOMAIN: cpuset updates it after the rebuild. During
> +	 * the rebuild, it can still leave out a CPU that just left an
> +	 * isolated partition. That CPU is already in a new root domain.
> +	 */
> +	hk_msk =3D housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT);
> +	if (housekeeping_enabled(HK_TYPE_DOMAIN_BOOT)) {
>  		if (!cpumask_intersects(p->cpus_ptr, hk_msk)) {
>  			/*
>  			 * CPUs isolated by isolcpu=3D"domain" always belong to

[Severity: Medium]
Can switching to HK_TYPE_DOMAIN_BOOT cause dl_add_task_root_domain() to
panic on BUG_ON(cpu >=3D nr_cpu_ids) when offlining the last boot-isolated
CPU?

Consider a system booted with isolcpus=3Ddomain,1, a sleeping SCHED_DEADLINE
task in top_cpuset pinned to CPU 1, and an active isolated cpuset partition
on CPU 2.  Both CPUs are in def_root_domain, so dl_bw_manage() allows
offlining CPU 1 because dl_bw_cpus(1) still counts CPU 2.

During the hotplug rebuild, cpuset_handle_hotplug() leaves top_cpuset task
cpumasks unchanged, so p->cpus_ptr still does not intersect
HK_TYPE_DOMAIN_BOOT.  cpumask_andnot(cpus, cpu_active_mask, hk_msk) then
returns an empty mask and hits BUG_ON(cpu >=3D nr_cpu_ids).

Later commit "sched/deadline: Count a task in the root domain it runs in at
a rebuild" removes that BUG_ON, so this regression breaks bisection and
standalone stable backports.  Ordering this change after that commit would
avoid introducing the panic.

[Severity: Medium]
Does this regression miscount SCHED_DEADLINE per-CPU kthreads pinned to
cpuset-isolated CPUs into top_cpuset's root domain when no boot
isolcpus=3Ddomain is set?

cpuset_update_tasks_cpumask() skips PF_KTHREAD | PF_NO_SETAFFINITY tasks in
top_cpuset, so a per-CPU kthread like ksoftirqd/2 stays in top_cpuset while
admitted under def_root_domain.  Without boot isolcpus=3Ddomain,
housekeeping_enabled(HK_TYPE_DOMAIN_BOOT) is false.

dl_get_task_effective_cpus() then falls through to
cpuset_cpus_allowed_locked(), which returns top_cpuset's non-isolated CPUs
instead of def_root_domain.  This allows def_root_domain to over-admit
deadline tasks while top_cpuset's root domain rejects admissions with -EBUS=
Y.

Later commits "sched/deadline: Count a task in the root domain it runs in at
a rebuild" and "sched/deadline: Refuse an offline that moves a task to
another root domain" fix most cases, but the misaccounting remains if
sched_rt_runtime_us is set to -1 to offline that isolated CPU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D30
