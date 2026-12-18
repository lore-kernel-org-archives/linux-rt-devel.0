Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613743;
	b=3l4C3BeZM+k6fG7apPFnGCwvbtE/yHxGALlMneevx73MdG7oxnZNVrlBSbee+w5JJTSK
	 7kPGY8P6daHFwNDelaWJNuogFFDMMgog4sN8yZxNRD6LTC8nDSOTkO72GaJ/mPgnZWgix
	 izyQ6G6vshmgxSm0Jgf/+2NzRPeEDlJrO1LW9zJVOxY4+1wvGJrfVlatpKntJXZBNJomz
	 xjzpfXdPPV4lHfeW/0IQcCpPSYrvq+iH6FW7jU6Y4/oS/3ibsSx1J28TbN1OENYE0Sfhm
	 U6VRcQlhzaPqM0dWnEQJ5CFsDLoxFhqbwyGhvuXjx4n/jzl5fm6eK5nWwzgOgq85ykQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HphBvd8j7v/3l8w4ThIxcsC5MGi3ve9iWgX8ch0TYR4=;
	b=JiOaaSDLB6NRAcGHb/trAwt01y5txtt00PNLco/cJg54Jx04xErj2wxeKy7tCuA4/eTF
	 P2KdhRh7jPewZp4AnphlkbbqFHwyzX8nBeoxwOOWD0VWzd0ZP+gr3oqQ8sn6HQPralHYj
	 pLL1VAZ3DzY98Uh0zq6Xr7uT7wC5+F7YIviSCxSUV+9oir781G1uuP6mmfkulj+/iljUs
	 fScoX2fp80U9pzVXwcq9EqGphJbOZfsOGkvnGgYv2QR/j46VgotMmKD1RxaeXz52U8hiD
	 4MTZrv23Kd2afXzAOXQggnCAdEX8HdqYyV7g+duuyeu4h4+8KqnG24kEME6D8P2XL/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n8Y/mEo3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85724606A32E;
	Fri, 18 Dec 2026 17:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8Y/mEo3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FC481F000DB;
	Fri, 18 Dec 2026 17:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613743;
	bh=HphBvd8j7v/3l8w4ThIxcsC5MGi3ve9iWgX8ch0TYR4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n8Y/mEo3kvSI99So7VG5Kb+yTjts1AGQpa5BLN4I1ih6QK1Bq/u1C9qkzdMuJWna3
	 SJubhRno6c4CHtvPqMlAOpHQ54ij/U1XEcchDLcVu4BJP1CecvpHD96FNjSrnYok9u
	 NMA82o7UjJDCYI05GWqwvoh+OIiI/21p+BOm5VTvHdwPEB0OSvxA8HdWQGoagQfRMK
	 dw2FYzE+G6VbUpPyMHZErkj1uivSrxaiHkgiFRzPgl/1dBRMwuUaBb5tH2WXGqznNX
	 g0MdYjW9DsNS3Gs479ZG8sK9WWf74KxG3LHkAArrmzx4JQopmyuAGb8EHY7JykM4Wr
	 uv0Vp5KFKLu0A==
Message-ID: <sashiko-outbox-278265@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 1/6] locking/rwsem: Track held rwsems per task
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peng Huang" <penghuang@google.com>, "Peter Zijlstra" <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Will Deacon" <will@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>
Cc: "Waiman Long" <longman@redhat.com>, "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Ben Segall" <bsegall@google.com>, "Mel
 Gorman" <mgorman@suse.de>, "Valentin Schneider" <vschneid@redhat.com>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, "John Stultz" <jstultz@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Christoph Hellwig" <hch@infradead.org>, linux-mm@kvack.org, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Clark
 Williams" <clrkwllms@kernel.org>, linux-rt-devel@lists.linux.dev, dsterba@suse.cz, linux-kernel@vger.kernel.org
In-Reply-To: <20261217170850.3003141-2-penghuang@google.com>
References: <20261217170850.3003141-1-penghuang@google.com>
 <20261217170850.3003141-2-penghuang@google.com>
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
Date: Fri, 18 Dec 2026 17:09:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] locking/rwsem: irqs_disabled() overhead in
  rwsem_boost_track_trylock()
- [Low] locking/rwsem: rwsem_disown_read()/rwsem_own_read() omit
  sem->owner update
--

commit 81b1e9cca1dc7517d4819119976f6f85dbc46dfb
Author: Peng Huang <penghuang@google.com>

locking/rwsem: Track held rwsems per task

This commit adds per-task tracking of up to four held rw_semaphores in
struct task_struct under CONFIG_RWSEM_SCHED_BOOST, along with
rwsem_disown_read() and rwsem_own_read() helpers for cross-task read
ownership handoff.

> diff --git a/include/linux/rwsem.h b/include/linux/rwsem.h
> index 6a1a7bae5f811..4bd533bc74f43 100644
> --- a/include/linux/rwsem.h
> +++ b/include/linux/rwsem.h
> @@ -327,8 +327,60 @@ extern void up_read_non_owner(struct rw_semaphore *s=
em) __releases_shared(sem);

[ ... ]

> +static inline void rwsem_disown_read(struct rw_semaphore *sem)
> +	__no_context_analysis __releases_shared(sem)
> +{
> +	rwsem_boost_untrack(sem);
> +	rwsem_release(&sem->dep_map, _THIS_IP_);
> +}
> +
> +/**
> + * rwsem_own_read - Claim read ownership of a disowned @sem
> + * @sem: rw_semaphore previously disowned with rwsem_disown_read()
> + *
> + * Call at the start of the task context that will release @sem, or on
> + * synchronous submission failure to reclaim ownership in the caller.
> + */
> +static inline void rwsem_own_read(struct rw_semaphore *sem)
> +	__no_context_analysis __acquires_shared(sem)
> +{
> +	rwsem_acquire_read(&sem->dep_map, 0, 1, _THIS_IP_);
> +	rwsem_boost_track_owned(sem);
> +}

[Severity: Low]
Should rwsem_disown_read() and rwsem_own_read() also update sem->owner?

Under CONFIG_DEBUG_RWSEMS or CONFIG_DETECT_HUNG_TASK_BLOCKER,
rwsem_clear_reader_owned() only clears sem->owner when it matches current,
and down_read_non_owner() explicitly clears it via
__rwsem_set_reader_owned(sem, NULL).

When task A calls rwsem_disown_read() and task B calls rwsem_own_read()
and up_read(), sem->owner stays set to task A while the work is in flight
and remains stale after task B unlocks if another reader still holds sem.

If a writer hangs on sem under CONFIG_DETECT_HUNG_TASK_BLOCKER,
debug_show_blocker() then blames task A instead of task B.  Clearing
current from sem->owner in rwsem_disown_read() and setting it in
rwsem_own_read() would keep owner tracking consistent.

[ ... ]

> diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
> index b9c180ac1eee7..dbad91bb6f477 100644
> --- a/kernel/locking/rwsem.c
> +++ b/kernel/locking/rwsem.c
> @@ -28,8 +28,184 @@

[ ... ]

> +/*
> + * Trylocks can run in IRQ context or with IRQs disabled, e.g. BPF
> + * helpers that defer the unlock to irq_work and release the lock
> + * with up_read_non_owner().  Leave those untracked.  Check the static
> + * branch first so rwsem_sched_boost=3D0 avoids reading IRQ flags.
> + */
> +static inline void rwsem_boost_track_trylock(struct rw_semaphore *sem)
> +{
> +	if (!static_branch_likely(&rwsem_boost_key))
> +		return;
> +	if (unlikely(!in_task()))
> +		return;
> +	if (unlikely(irqs_disabled()))
> +		return;
> +	__rwsem_boost_track(sem);
> +}

[Severity: Medium]
Can the irqs_disabled() check be avoided on the rwsem trylock fastpath?

With CONFIG_RWSEM_SCHED_BOOST=3Dy and the default rwsem_sched_boost=3D1, ev=
ery
successful task-context down_read_trylock() and down_write_trylock() runs
irqs_disabled(), including hot callers like get_mmap_lock_carefully() on
page faults.

On x86_64, irqs_disabled() emits a pushf; pop sequence with a compiler
memory clobber (or an indirect paravirt call under CONFIG_PARAVIRT_XXL).

bpf_mmap_unlock_mm() in kernel/bpf/mmap_unlock_work.h already calls
rwsem_release() before queuing irq_work for mmap_read_unlock_non_owner().
Converting it to rwsem_disown_read() (or adding a non-owner trylock
helper) would avoid checking irqs_disabled() on every normal trylock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217170850.3003=
141-1-penghuang@google.com?part=3D1
