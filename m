Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011540;
	b=n6mOgnL1K6YvD8xvk7+UElUWm+A54qPMBQzGOI6r9T78b8R+mJuWA1fs840lejBBvW5v
	 VyYix/P9YSzQ2dMH//bEpbu/LNvAhfi+o1JLlmU1WVNlNgouxQiCYivMzjsSyFRpBC0Sy
	 77KT6YgeGBz1KQ0MtK/nNe0HEP2Lf5Mq400K3hI/piGWlvxKbFx56pV5KZuoNkIyHByeX
	 5od76V56+I6agwBTNL3B/Qsz/8k0bxN4kj0IagzBahinsqmT0AvGnecxPLmxR157CQ5Py
	 kTCtg9jJ0lP41jq9q9fCGdAX2XpoUmvX5yz1DJCEPpdMH3Ue999t5TS6zEvhNofITdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011540;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fKsyh9ex1qviXeoo8FaaWQCvofYINZ7iPBbBJCg9YO8=;
	b=S68ryL1RWsnVxHSZwb5b+Hv40+B5pg3rxe/Aq77ZZu0X2KJM4n1FmHdNOdUxbYHbWCDk
	 mGB1oxne5yPSj0ruYhMthe+VsQhwCp5bt2Ayzd1+JIZqKIxjxSZTjICWPFhliXh58iCnX
	 NzzyHLkLKbatetgYA3A/we6Fl5VDE8P4wuVNpWrIdBMnV5JFlYZUEmDlgkYVpayvrcfFU
	 OUb/T4sx9pZLwYKiWg/Ex0Q6y9f0DjuD+i4tUYcUCwC55fIQ0ZBNraIez+jLTnd7PBmJz
	 8mNEPCcNsI/BGPRrE+BLyeCmQlccS+hWF0DL7D2tLh8jIQE0aE3ah/WnldLlFRsAmCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGIC48Jw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56744606A69A;
	Fri, 11 Dec 2026 17:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGIC48Jw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC3AA1F0156D;
	Fri, 11 Dec 2026 17:52:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011539;
	bh=fKsyh9ex1qviXeoo8FaaWQCvofYINZ7iPBbBJCg9YO8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kGIC48Jwn7lnar0GO8RakWDFgrxBjS57a3cXC8EVQr3RVFKE6xyCycH6P/Jvsslo6
	 7Iwzln6c864Hq0gCjsTki3z37G2p+rbi1AufE3JN101iTLKeq5TwKV/sajdC3B+WoM
	 c2qR5kfMSpzJ0GqAfIyY9Zm7twtaoaaHZClbpop0lh4zO75IgHjV2y9GDV1I4eUrOc
	 j3kSF1O4HE9+c95s3YPEy6xzJFpH1D9XaGEC7kdhfQ+kWCbGvL7i5v5wzQq2ItrMtS
	 zEjldIOftBX/3geWdInBI9v5ZI+5zndz2+HBVdTK4Y9WELD66iDrC+lXp/udrFrtBw
	 75h2knPOT+vZw==
Message-ID: <sashiko-outbox-264176@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 31/58] sched/deadline: Count a task in the root
 domain it runs in at a rebuild
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <29fbea0757dd332e0f601c19887df691f47d5aca.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <29fbea0757dd332e0f601c19887df691f47d5aca.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:52:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/deadline: dl_task_rebuild_cpu() miscounts proxy-blocked
  tasks
--

commit 042b32d95922d193850afba1364360c44e599731
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Count a task in the root domain it runs in at a rebuild

This commit changes sched-domain rebuild accounting to count each deadline
task on an active CPU from its affinity mask or its queued runqueue, using a
new dl_bw_def flag to keep tasks on the same side of def_root_domain across
rebuilds, and leaving out tasks with no active CPU instead of hitting
BUG_ON().

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index f03009eb08fa3..97494368db015 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c

[ ... ]

> @@ -3953,13 +4011,91 @@ static void dl_get_task_effective_cpus(struct tas=
k_struct *p, struct cpumask *cp

[ ... ]

> +static unsigned int dl_task_rebuild_cpu(struct task_struct *p)
> +{
> +	struct cpumask *msk =3D this_cpu_cpumask_var_ptr(local_cpu_mask_dl);
> +	/*
> +	 * Read the record once. The caller holds only the pi_lock. Under the
> +	 * rq lock of @p, the release of a task that died or left the class
> +	 * clears the record. It runs at the last schedule of a dead task, or
> +	 * later in the inactive timer.
> +	 */
> +	int recorded =3D READ_ONCE(p->dl.dl_bw_cpu);
> +	unsigned int cpu;
> +
> +	cpumask_and(msk, &p->cpus_mask, cpu_active_mask);
> +	cpu =3D task_cpu(p);
> +	if (cpu_active(cpu) && task_on_rq_queued(p) &&
> +	    (cpu =3D=3D recorded || !cpumask_test_cpu(cpu, &p->cpus_mask)))
> +		return cpu;

[Severity: Medium]
Can this count a proxy-blocked deadline task in the wrong root domain under
CONFIG_SCHED_PROXY_EXEC?

When a SCHED_DEADLINE task blocks on a mutex with proxy execution enabled,
it stays queued (TASK_ON_RQ_QUEUED) with task_is_blocked(p) set.
proxy_migrate_task() can then move it onto the lock owner's active CPU in
another root domain outside p->cpus_mask.

If a sched-domain rebuild runs while the task is proxy-migrated there,
dl_task_rebuild_cpu() hits the !cpumask_test_cpu(cpu, &p->cpus_mask) check
and returns the proxy CPU.

The task's owning root domain then drops its bandwidth and can admit tasks
beyond capacity, while the foreign root domain gets phantom bandwidth that
can reject admissions or fail CPU hot-unplug with -EBUSY.

Excluding proxy-blocked tasks (!task_is_blocked(p)) from this early return
would keep the task counted in its own root domain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D31
