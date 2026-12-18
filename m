Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609703;
	b=Ry0T74Ln9GHXXQyl8UAdkGOVAqTC8ulKfxkubPoGkmcGGkKN/x6KD9Ybzenj81lMhvhi
	 Die7psxksqUHDF6M4kpBYagz3SzOLalC6c4nPpaIOCim/V8FRpCEQhkl3q2u8xUmyUf5b
	 FgakSAuTf6JJDUQWMDRS6EFhnuSgv5dW9Enhj/QRblPIWRV5bbmhgy7yB6a4QN7sciYJH
	 lwlXBF8QbwxTaE+ciUF1kZnwVPBDPdFqYRPSL5utW+McInl0R7K2rISUGwmzWEINel+Th
	 uT1S1GteWsCFPQLauVK8ppdsLz5uNBgD0dJxevr8YqqMlxhRIZvHpbdSsgn8XGund8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609703;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J0jgCWsnw8D2R+1CjpDgLFd0y3qUZGecWraK2nisqQk=;
	b=TrcM1iFPnUitbuP6FaLEYoJqFh1Uy3RfApXmLUwEg0HTrt6eH5+YYE3iDDO42J1oNW81
	 mX2U2WrAe5Q/SEiDaUsMjtJ7feP0la4O/HAoOUiz5w09G/KA7I8yC9l+hkWsAWzFx3BP+
	 v9eMyF+DWZ1tzoWMrGd/uTMOqesPiQ/IpG1u8TDfGbQmTfFai+VN5S8gv4aqHob/7garQ
	 5BUvVZv3wRgm5RxaZa58OUtiGToPpxEiEFOTFLmKs+kgxvZYI9Pa4mUnfczXTcPOG34tr
	 rrfLwyPi9L6dYWpX1rQmHB1svfZzUGaUzi/DWRGZSdkMtNSV6PQtTDvhyCCQBZbRkGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3nOtsFx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4FC606A32D;
	Fri, 18 Dec 2026 16:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3nOtsFx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A88021F000DB;
	Fri, 18 Dec 2026 16:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609702;
	bh=J0jgCWsnw8D2R+1CjpDgLFd0y3qUZGecWraK2nisqQk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M3nOtsFx7RrUsyxvdlVn8xbWhxKroEemRxX9EfSC3btK1cgsbRT29wuq9csv5dNk4
	 mZ7NuLUaiWNiq7GzSOEDIvyj1Z011Qqujqm2AeckfuAp4xGZPA0JNOgKF/n8/1nZvV
	 nQA11khj2mIDxSX8HoZmCgc4Qwxv7RdoZ3nq2zO7RdhG4YqE9bJOxaHIt30swMRmbm
	 2Ay83zg7KeaG27DQ2vidixtvdhTRj5NDstz3SSbmnlzPGpyV7MTnIJGdVkNIfK4NuF
	 G+dimYgdDPEMS/a01H9jie/Dl0Xgvljppjb5yf1qAVuq9ccHrv92Md1U11GMHvsFwo
	 jyqPLI9ftaDfA==
Message-ID: <sashiko-outbox-278129@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 01/17] rtmutex: Do not stop the chain walk early at a
 deadline task
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <ccd5cb24d31825db91d02f5da1c15d1cb52734ca.1797608828.git.mathieu.desnoyers@efficios.com>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
 <ccd5cb24d31825db91d02f5da1c15d1cb52734ca.1797608828.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 18 Dec 2026 16:01:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] locking/rtmutex: dl_walk misses DL-to-non-DL deboost leaving
  stale dl.pi_se
- [High] locking/rtmutex: dl_walk breaks PREEMPT_RT ww_mutex cycle
  termination
--

commit e34126c936f5e3d38ef5225de4d09f8de88335b1
Author: Juri Lelli <juri.lelli@redhat.com>

rtmutex: Do not stop the chain walk early at a deadline task

This commit skips the early-exit checks in rt_mutex_adjust_prio_chain() and
rt_mutex_adjust_pi() when the current task has a deadline priority, so
changes to a task's deadline donor (dl.pi_se) propagate to the end of the
lock chain.

> diff --git a/kernel/locking/rtmutex.c b/kernel/locking/rtmutex.c
> index 5a9534c715b84..8f43b9d0b0dab 100644
> --- a/kernel/locking/rtmutex.c
> +++ b/kernel/locking/rtmutex.c

[ ... ]

> @@ -800,12 +801,22 @@ static int __sched rt_mutex_adjust_prio_chain(struc=
t task_struct *task,
>  	if (IS_ENABLED(CONFIG_PREEMPT_RT) && waiter->ww_ctx && detect_deadlock)
>  		detect_deadlock =3D false;
> =20
> +	/*
> +	 * A task boosted by a deadline task runs on the parameters of its
> +	 * donor, dl.pi_se, and passes that donor down the chain. The donor
> +	 * can change while the priority and the deadline of the task stay
> +	 * the same, and the checks below cannot see it. Until deadline
> +	 * inheritance is reworked, do not stop the walk early at a task
> +	 * with a deadline priority: walk to the end of the chain.
> +	 */
> +	dl_walk =3D dl_prio(task->prio);
> +
>  	/*
>  	 * Drop out, when the task has no waiters. Note,
>  	 * top_waiter can be NULL, when we are in the deboosting
>  	 * mode!
>  	 */
> -	if (top_waiter) {
> +	if (top_waiter && !dl_walk) {
>  		if (!task_has_pi_waiters(task))
>  			goto out_unlock_pi;
>  		/*

[Severity: High]
Can the walk still stop early when a middle owner is deboosted from a
deadline priority to a non-deadline priority?

Take the commit message's setup (A -> L1 -> M -> L2 -> O, B -> L1b -> M),
with a non-deadline task B.  When A switches to SCHED_OTHER,
rt_mutex_adjust_pi() starts a walk with detect_deadlock =3D=3D false.

In iteration 1, A's waiter is re-enqueued behind B in M->pi_waiters, M is
deboosted to B's non-deadline priority, and top_waiter becomes A's waiter
via rt_mutex_top_waiter(L1).

In iteration 2 at M, M->prio is already non-deadline while
waiter->tree.prio on L2 is still a deadline priority.  dl_walk is false,
so top_waiter !=3D task_top_pi_waiter(M) exits early and O keeps its
deadline priority with a stale dl.pi_se pointing to A.

If A exits, replenish_dl_entity() hits a use-after-free (or, with commit
"sched/deadline: Hold a reference on the deadline donor of a boosted task",
reads cleared 0-lag parameters and causes deadline misses).

Should dl_walk also check dl_prio(waiter->tree.prio)?

> @@ -829,7 +840,8 @@ static int __sched rt_mutex_adjust_prio_chain(struct =
task_struct *task,
>  	 * enabled we continue, but stop the requeueing in the chain
>  	 * walk.
>  	 */
> -	if (rt_waiter_node_equal(&waiter->tree, task_to_waiter_node(task))) {
> +	if (rt_waiter_node_equal(&waiter->tree, task_to_waiter_node(task)) &&
> +	    !dl_walk) {
>  		if (!detect_deadlock)
>  			goto out_unlock_pi;
>  		else

[Severity: High]
Does skipping these early exits with !dl_walk break transient ww_mutex
cycle termination on CONFIG_PREEMPT_RT?

Just above, rt_mutex_adjust_prio_chain() clears detect_deadlock when
waiter->ww_ctx is set so rt_waiter_node_equal() stops a transient ww_mutex
cycle once all tasks are boosted (P1 holds A and ww_A waiting on ww_B, P2
holds ww_B waiting on ww_A, and P3 blocks on A).

When P1 and P2 have a deadline priority (directly or boosted by P3),
dl_walk is true on every hop and the lock/owner deadlock check never
matches P3 or A.  The walk then loops until depth exceeds max_lock_depth
and returns a spurious -EDEADLK.

For a plain mutex_lock() or rt_mutex_lock() caller
(chwalk =3D=3D RT_MUTEX_MIN_CHAINWALK, ww_ctx =3D=3D NULL),
rt_mutex_handle_deadlock() emits WARN(1, "rtmutex deadlock detected\n")
and hangs the task forever.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797608828.gi=
t.mathieu.desnoyers@efficios.com?part=3D1
