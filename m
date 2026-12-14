Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268530;
	b=ripRrHw8KacqsbYl8sX8Wqp17HKcsqETFXB0hgZy+nxlVzf9AowTcWl8M46MM22lFKRL
	 t6vqSq9d0Atu7jvcJWOcFLHBFbLRLad6LwUg8CBLgVNHvfuJNvtFf19OIQEIZzdgKTyPC
	 yaWvX8MWgmVV+WHU9XNh4A+SXKkkkFaTBe1PSpQzLPgDibbESO7sYbYf7wDR1MrlLjUKQ
	 TDV61YTpLN83mqgff3LEaJL2BXZgB6rdFWwU7p42rQKWb1rgbQG5dzJer5bbLK4CMJPPu
	 xPp3E7hPBs1q+mBwGNY6/gTOFsR3ChiB30Trfx0cN3WBxvE4f5f95IV5zjd8cK42aXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268530;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i1oqhRqrGWmei1M738Cfw3lzhT2DijW76Gm1NhzCYHw=;
	b=2Uzj1f5sdc+6w2cnImUn4LxoVKVEeHzklOYYRj+7luHtZbbHLpqyfyGkD8FXCi5Ef6aY
	 aKpuN3i+RnA4uIPNiSGeFddghi3erwQ3KvTmt5WVNWkvhf0lU2JdM4XgA3RVkGKvojAH9
	 EdmkIZ8FwA6YRvnbOKUeTYgHCyHx7eVPI+4Zb6Y2/z8YbNzFFEFXvvnp+GTGuW9pvUxVu
	 Mk7M+dKhCMxnP4dF0DPiBsu41rqMSHgbtvUtyyO+9I4FhBZaAwpQt4qw4n4VXedrH1eW6
	 yfwkvB6zzQ5IwNBy5I+qwO2d12AYV+H3mxyhmLugYDN4pKPk6NlBE7oAG3XtCm2Qc6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6O6YmI4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA319606A32C;
	Mon, 14 Dec 2026 17:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6O6YmI4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B3271F01564;
	Mon, 14 Dec 2026 17:15:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268530;
	bh=i1oqhRqrGWmei1M738Cfw3lzhT2DijW76Gm1NhzCYHw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m6O6YmI4yXYLF8XKCUl3iQ+lqLNWFHgRB5G9+7Ah2P5/Un/xTeiikhYaHdylJOFXY
	 MxD0T99dIo+8la3xUtUDvSDcPT3X5uIWuPikqI/LqWURbpWWjj7OwGb3IAcmbd/Ndh
	 7xJ267hNisqUZatUtxwSo1/URP12F6969mx+Uw6hlei9tDgSLtiU0sfqE/olKkMF9v
	 dkDicfy5K4YVLumw3qTQHwneqvkgnXuhanfVl+bC3pfKm6c0tojo67Td0yQ2W/aaSB
	 MRUw3Kwe5LddC9rpREG7zFTDtVSD5zVQ/g46Qr2lRSwD69zTB86uX52q7DMVyuU9Af
	 ++C6LhKArYxAA==
Message-ID: <sashiko-outbox-269128@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 50/58] cgroup/cpuset: Add cpuset_cpus_allowed_rcu()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <4f9510cf338cce51a368ff5ac1ea2cc8998e07de.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <4f9510cf338cce51a368ff5ac1ea2cc8998e07de.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 17:15:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cgroup/cpuset: unmarked KCSAN data races in
  cpuset_cpus_allowed_rcu()
--

commit 8b6b6425dd993f16ad9d72b5026da684a56f4219
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

cgroup/cpuset: Add cpuset_cpus_allowed_rcu()

This commit adds cpuset_cpus_allowed_rcu() to read a task's allowed
cpuset CPUs under RCU alone, without taking cpuset_mutex or
callback_lock, and adjusts guarantee_active_cpus() to handle concurrent
updates to effective_cpus.

> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index b8a1dfd5e0fa1..3753227c25e2b 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c

[ ... ]

> @@ -4889,6 +4899,23 @@ void cpuset_cpus_allowed(struct task_struct *tsk, =
struct cpumask *pmask)
>  	spin_unlock_irqrestore(&callback_lock, flags);
>  }
> =20
> +/**
> + * cpuset_cpus_allowed_rcu - return cpus_allowed mask from a task's cpus=
et.
> + * @tsk: pointer to task_struct from which to obtain cpuset->cpus_allowe=
d.
> + * @pmask: pointer to struct cpumask variable to receive cpus_allowed se=
t.
> + *
> + * Similar to cpuset_cpus_allowed(), but read the cpusets under RCU
> + * alone, so that a caller can hold a raw spinlock. RCU keeps the cpusets
> + * from being freed. Without cpuset_mutex or callback_lock, a change of
> + * the cpusets in progress can make the mask stale. The caller must
> + * accept a stale mask.
> + */
> +void cpuset_cpus_allowed_rcu(struct task_struct *tsk, struct cpumask *pm=
ask)
> +{
> +	guard(rcu)();
> +	__cpuset_cpus_allowed_locked(tsk, pmask);
> +}

[Severity: Low]
Will this trigger KCSAN data-race warnings on cs->effective_cpus and
subpartitions_cpus?

__cpuset_cpus_allowed_locked() performs plain bitmap reads of
cs->effective_cpus (in guarantee_active_cpus()) and subpartitions_cpus
while writers like update_cpumasks_hier() and partition_xcpus_add()
mutate them in place under callback_lock.

Under CONFIG_KCSAN=3Dy, racing with a cpuset or partition update will
report a data race.  Since the lockless read is intentional, wrapping
the call in data_race() here would suppress KCSAN reports while
keeping full KCSAN checking for the locked callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D50
