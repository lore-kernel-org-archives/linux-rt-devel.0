Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009950;
	b=uAPmsfSit51YFerdttUtgPiwqPM/zEupFOECkEy7u8VBtvN5SC+ElLQv9K4iemKLXg8S
	 o7RvYnizvObh5ta3WMARM6zVOgsoc6iAW4uTTCEch8Dbkg4pa7I4ieDHIayt8SQcLPt3f
	 2Z1OJB/j4pCtcnrFse2OzpbTa0LjEV//G/jmNoUu4NSIu+9Zk2Ndco2fHeZiMfRnQvY/z
	 qzIXPP42gBZjzdt3LIvr1Me8wNFPImRwR0NP2YGQ13WUuQTNLjxWfqoqZkfenLNHICvlk
	 s41Pv3G0lCh02zDFxL+Bq93OssqWZ++wW4dR+N7jb3y3y4wzyh4iR+ybxbK5i4YM5LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009950;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bZsYV6QtNXSBrPUsczXKAHq6I64eacG0jW4YY8veZyo=;
	b=ZskKr2cPv8E5loQQhguYmMELPvvXLk35XyGrmzxDz/iaPt3XvPYeoK3m5TIhgEcgoiFb
	 PhSKG6kA2jmldxLcB60KMfGhuF8+M6awHdo1/BMIu96umqtSRVcnfUiPHf8D4Y3oIU1Od
	 gf3tYdqHGMDcmMsVlrwjfbVSlb5sMiTN2bbe3HTT+w0ZpBiizn8mnocz8D15mHTdWVz00
	 OH92//ifDJN+sz3WQV0ex2EA7UGQ+jZ9+gb8yNuoEpTA4fxLkzNK/GFgnjDQfinRcxJq4
	 qvWVT9O01NPFnchLhyBDyjQKSiqrKlXxfU4th4N85DMMIk4VJtnfSoVX1bKc1+hMtHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MixzU4S1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629D9606A31A;
	Fri, 11 Dec 2026 17:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MixzU4S1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7E261F01562;
	Fri, 11 Dec 2026 17:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009949;
	bh=bZsYV6QtNXSBrPUsczXKAHq6I64eacG0jW4YY8veZyo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MixzU4S1g0g6y5Os1bN5+07OLndZs1ZckSx5PcnqJF42K+Gqo/nreYUPa0iFNALXf
	 6nTnTJ6BTjkf2dFgv0lSID8XFypdnRVoQ4mllv6fGrjNdWHUCUc6qLL7w41ukMczio
	 Mh9iwPi0kWrLp2KMaaJVvb0SD7RqoAWFV/Ny6ycG3hO4g/vOY1/eWDMoGlsv+5dtV2
	 u8zd/oB3P///zykntxhTj3jo4I7sqp5eQlosFkzHDH2Bewq+mRVpgMGozSF5rNRDnj
	 ytk6ApvuqDbOOcknj80vI3cESoHG6X0IKfM8A5Zg2Y35qUqcfLUGmjJCPJjINy6Au1
	 Ze3n5SP+Whdrg==
Message-ID: <sashiko-outbox-264110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 01/58] rtmutex: Pass a deadline donor change down
 the chain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <dd7bd1c734b0b45318bfe2103c6d933c9a16d0b0.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <dd7bd1c734b0b45318bfe2103c6d933c9a16d0b0.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:25:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] rtmutex: rt_mutex_adjust_prio_chain() aborts donor update on
  empty pi_waiters
- [Medium] rtmutex: spurious chain walk and DL replenish in
  rt_mutex_adjust_pi()
- [Low] rtmutex: unlocked read of task->prio in rt_mutex_adjust_pi()
--

commit 38f481e1853fbc11042cb85ad7b940f606628405
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

rtmutex: Pass a deadline donor change down the chain

This commit propagates SCHED_DEADLINE donor (dl.pi_se) changes down PI lock
chains by having rt_mutex_adjust_prio() report donor changes to
rt_mutex_adjust_prio_chain() and making rt_mutex_adjust_pi() walk the chain
for any blocked task with a deadline priority.

> diff --git a/kernel/locking/rtmutex.c b/kernel/locking/rtmutex.c
> index 5a9534c715b84..4af537dfd8bf9 100644
> --- a/kernel/locking/rtmutex.c
> +++ b/kernel/locking/rtmutex.c

[ ... ]

> @@ -813,8 +821,11 @@ static int __sched rt_mutex_adjust_prio_chain(struct=
 task_struct *task,
>  		 * are not the top pi waiter of the task. If deadlock
>  		 * detection is enabled we continue, but stop the
>  		 * requeueing in the chain walk.
> +		 *
> +		 * Continue if the deadline donor of the task changed:
> +		 * the owners below must get the new one.
>  		 */
> -		if (top_waiter !=3D task_top_pi_waiter(task)) {
> +		if (top_waiter !=3D task_top_pi_waiter(task) && !donor_changed) {
>  			if (!detect_deadlock)
>  				goto out_unlock_pi;
>  			else

[Severity: High]
Can the preceding !task_has_pi_waiters(task) check still abort donor
propagation when donor_changed is true?

Right above this hunk, rt_mutex_adjust_prio_chain() exits unconditionally
when task->pi_waiters is empty:

kernel/locking/rtmutex.c:rt_mutex_adjust_prio_chain() {
    ...
	if (top_waiter) {
		if (!task_has_pi_waiters(task))
			goto out_unlock_pi;
    ...
}

Suppose SCHED_OTHER task O owns L2, SCHED_DEADLINE task M owns L1 and blocks
on L2, and earlier-deadline task A blocks on L1 so both M and O have
dl.pi_se =3D=3D &A->dl.  Because M is sleeping, M->prio and M->dl.deadline =
do not
change when rt_mutex_setprio() resets M->dl.pi_se to &M->dl:

CPU0 (sched_setscheduler)         CPU1 (A times out on L1)
rt_mutex_adjust_prio_chain(A)
  [11] rt_mutex_adjust_prio(L1, M)
    M->dl.pi_se =3D &M->dl
    donor_changed =3D true
  [12] top_waiter =3D waiter_A
  [13] unlock M->pi_lock, L1
                                  remove_waiter(L1, waiter_A)
                                    empties M->pi_waiters
                                    rt_mutex_adjust_prio(L1, M)
                                      donor_changed =3D false
                                    rt_mutex_adjust_prio_chain(M)
                                      rt_waiter_node_equal() -> exit
  next iter: lock M->pi_lock
  if (!task_has_pi_waiters(M))
    goto out_unlock_pi;  <-- O keeps stale dl.pi_se (&A->dl)

Both walks terminate without updating O, leaving O->dl.pi_se pointing at
&A->dl until O releases L2.  If A exits, O can hit a use-after-free in
replenish_dl_entity(); even with commit "sched/deadline: Hold a reference on
the deadline donor of a boosted task", A's parameters are cleared at its
0-lag time and other SCHED_DEADLINE tasks on O's CPU starve.

Guarding the outer branch with if (top_waiter && !donor_changed) prevents
dropping the pending donor update.

> diff --git a/kernel/locking/rtmutex_api.c b/kernel/locking/rtmutex_api.c
> index eb18b094473c9..b19d162bdec1a 100644
> --- a/kernel/locking/rtmutex_api.c
> +++ b/kernel/locking/rtmutex_api.c
> @@ -509,8 +509,16 @@ void __sched rt_mutex_adjust_pi(struct task_struct *=
task)
> =20
>  	raw_spin_lock_irqsave(&task->pi_lock, flags);
> =20
> +	/*
> +	 * sched_setscheduler() can change the deadline donor of a boosted
> +	 * task, and keep its priority and its deadline. This function
> +	 * cannot tell whether it did, so walk the chain for any task with
> +	 * a deadline priority. The owners below then get the new donor.
> +	 */
>  	waiter =3D task->pi_blocked_on;
> -	if (!waiter || rt_waiter_node_equal(&waiter->tree, task_to_waiter_node(=
task))) {
> +	if (!waiter ||
> +	    (rt_waiter_node_equal(&waiter->tree, task_to_waiter_node(task)) &&
> +	     !dl_prio(task->prio))) {
>  		raw_spin_unlock_irqrestore(&task->pi_lock, flags);
>  		return;
>  	}

[Severity: Medium]
Can walking the chain unconditionally for any dl_prio() task trigger spurio=
us
deadline replenishments on the lock owner?

For a SCHED_OTHER task M boosted by a SCHED_DEADLINE waiter and blocked on =
L2
owned by a running SCHED_OTHER task O, an unprivileged no-op
sched_setscheduler(M, SCHED_OTHER, {0}) bypasses fair_params_changed() (sin=
ce
p->sched_class !=3D &fair_sched_class) and calls rt_mutex_adjust_pi(M) under
preempt_disable().

Walking with donor_changed=3Dtrue requeues M and calls rt_mutex_setprio(O, =
M),
which unconditionally adds ENQUEUE_REPLENISH for dl_prio().  Because O is a
boosted non-DL task (dl_se->dl_deadline =3D=3D 0), replenish_dl_entity() re=
sets
O->dl.deadline to rq_clock(rq) + deadline and refills O->dl.runtime,
postponing O's EDF deadline and refilling its CBS runtime.

In addition, if two waiters on L2 share an identical deadline, requeueing t=
he
top waiter places it behind its peer and flips the top waiter, keeping
donor_changed true so the walk propagates past the first hop.

Since __sched_setscheduler() is the sole caller of rt_mutex_adjust_pi(),
tracking whether p->dl.pi_se changed under task_rq_lock() and passing that
boolean to rt_mutex_adjust_pi() avoids these spurious walks and
replenishments.

[ ... ]

> @@ -521,7 +529,7 @@ void __sched rt_mutex_adjust_pi(struct task_struct *t=
ask)
>  	get_task_struct(task);
> =20
>  	rt_mutex_adjust_prio_chain(task, RT_MUTEX_MIN_CHAINWALK, NULL,
> -				   next_lock, NULL, task);
> +				   next_lock, NULL, task, dl_prio(task->prio));
>  }

[Severity: Low]
Is this unlocked read of task->prio a data race after releasing
task->pi_lock?

task->pi_lock is dropped before get_task_struct(task), so reading task->prio
here races with concurrent plain writes to p->prio in rt_mutex_setprio() and
__sched_setscheduler() (a KCSAN data race) and can disagree with the locked
dl_prio(task->prio) check above.  Saving dl_prio(task->prio) in a local
boolean while holding task->pi_lock avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D1
