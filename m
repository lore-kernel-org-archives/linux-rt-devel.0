Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269630;
	b=mPXlHr1d0nWfg66oQ4KQqhUO9BjNskDeuIgXbpPbtkAH/a+sTMvWjQTaUAi+6WzZzEuO
	 hSDu1HrDo7KNCiZzTxJgYIpRBmrqYsJq+AQRWq07xy6jBAsNNdsPaEFDF/oeTAUIq9lsE
	 R6C0M97eKVtvQNh0zVzXmMQ+M3lSq9sfFiFH9HgX13zOzYpK1viL0/BBfdjDFs/JwxTCT
	 BDfIv5cUzaVqOtZbSmBVdqrOux1/kDob5LuUQe2i7+IealKs3wNWosmLrQHzATrzyfdrW
	 Ap3I3jOYdG51wxveurGyq1dZUL3Hg3t9soGM2TpPL09MQPTuXN2fEZNOVR4VQZep3bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269630;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2N6Hj4f9B3FQ+hyawpjSljmvECjV7XlKSwKLs289EdU=;
	b=GRvHsEyZEPOvB3AEQTJm3CJwCqKYSw3BJf5yyMPxQultUlbgv2JVmTi/8ie4ZuXsqIxB
	 Nc2Cv8hpNL4SHjMs2PJSoBO3pxmpuWukDN+JQvRug5MkXZlvvwffk8LetSCLV8r6OcmFd
	 esQtakJ09rAb83OtpUoVLM/eKD0W/W4C4GH8poMBRLw1CQrri/foP6oHRZ+fXk9Uq2Mch
	 egXxyxIg8kd9EUFEbg+u9dGTQ7Hox2Wx5MH+njuzRL65dcxnt71AD2AxXTXKtDkSoi8C5
	 wbUkM9HnK76DRFxq3sjNlIm26+4TQzDUhzQEHdbEALtGCEfOCOYLzCkf/l8KzhoS+tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHQIdeTR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7A8606A31D;
	Mon, 14 Dec 2026 17:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHQIdeTR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 367A51F00936;
	Mon, 14 Dec 2026 17:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269630;
	bh=2N6Hj4f9B3FQ+hyawpjSljmvECjV7XlKSwKLs289EdU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hHQIdeTRytktO/7yi3GTetqXekAy9MoPPZD+rubPORXdrqyp4WxCHkwDPdPGV3Tx4
	 wDWcKsjd/dtz+GIp2LgTyYWfxaeGeG18J9Lx/4QT2n9Qtf0zPD5Crbk+5kLDAMRPaH
	 w3z7xBuY2PKiCP9jy5yk3DHCF3VR8620p0tTSHo8pXv9W4PNTS9M2YYgJHi0Hqy6FL
	 iTOGCzbOqvyzoFGtDo+WXJmky7aPrpwN1l1kkhO/NNb3I1bqjDnCCDRXMwas4NIV0J
	 VdAy7J3VVlyJTC19yCpdC8aHYgVcOEQ8Lfnd828cRLuvwBA7gWo5DzHn51HAz7zeau
	 7cm0c7+FGU5eA==
Message-ID: <sashiko-outbox-269165@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 53/58] sched/deadline: Keep a reaped deadline task
 in a rebuild
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <2f3dc5600f744c08b0fc0ac4db6ca3b18783a99b.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <2f3dc5600f744c08b0fc0ac4db6ca3b18783a99b.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 17:33:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] sched/deadline: release_task() dl_task_unhash() false sharing
  and lock overhead
- [Medium] sched/deadline: global tasklist_lock held on all DL
  __sched_setscheduler()
- [Low] sched/deadline: unmarked data race on p->exit_state in
  dl_task_undepart()
--

commit d052a59dd423ff69c95465a8adf8e11c169a838f
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Keep a reaped deadline task in a rebuild

This commit adds dl_task_unhash() to place reaped deadline tasks on
dl_departed_list during release_task(), keeps exited tasks on that list
across PI boosts, and takes tasklist_lock for reading in
__sched_setscheduler() for deadline policy changes.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 747d98972cbeb..9890d2bb8abd0 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c

[ ... ]

> @@ -474,10 +496,48 @@ static void dl_task_depart(struct task_struct *p)
>  }
> =20
>  /*
> - * Take @p off dl_departed_list, if it is on it. @p comes back to the
> - * deadline class. It keeps the CPU recorded with its bandwidth, and
> - * releases that bandwidth when it leaves the class again. The caller ho=
lds
> - * the rq lock of @p.
> + * Put @p on dl_departed_list if it is a deadline task with a bandwidth.
> + * release_task() calls this before it takes @p off the task list, so
> + * that a rebuild still counts @p until its last schedule. That schedule,
> + * or the inactive timer after it, takes @p off the list. The caller hol=
ds
> + * tasklist_lock for writing: no walk of the task list runs meanwhile.
> + */
> +void dl_task_unhash(struct task_struct *p)
> +{
> +	struct rq_flags rf;
> +	struct rq *rq;
> +
> +	lockdep_assert_held_write(&tasklist_lock);
> +	/*
> +	 * release_task() calls this for every task. So return before the
> +	 * locks while no task holds a bandwidth, or if @p holds none. No
> +	 * admission can set dl_bw from here on: __sched_setscheduler()
> +	 * admits under tasklist_lock for reading, and refuses a task whose
> +	 * exit_state is set. exit_notify() set it under tasklist_lock for
> +	 * writing, before this.
> +	 */
> +	if (!atomic_read(&dl_nr_bw_tasks) || !READ_ONCE(p->dl.dl_bw))
> +		return;
> +
> +	/*
> +	 * The release of the bandwidth can still clear dl_bw: test again.
> +	 * Skip a task on the list already. It departed earlier, when it died
> +	 * or left the class. A rebuild may have dropped its bandwidth since.
> +	 * Counting it again here would put it in a root domain where it did
> +	 * not run.
> +	 */
> +	rq =3D task_rq_lock(p, &rf);
> +	if (dl_task(p) && dl_task_holds_bw(p) &&
> +	    list_empty(&p->dl.dl_departed_node))
> +		dl_task_depart(p);
> +	task_rq_unlock(rq, p, &rf);
> +}

[Severity: Medium]
Does calling dl_task_unhash() on every release_task() introduce false shari=
ng
and lock overhead under write_lock_irq(&tasklist_lock)?

dl_nr_bw_tasks has no __read_mostly or cacheline alignment and sits in .bss
adjacent to dl_departed_lock and the rebuild state variables.  Any deadline
depart, undepart, migration, or release dirties that cacheline, causing
cross-CPU cache misses on atomic_read(&dl_nr_bw_tasks) during every unrelat=
ed
task reap inside write_lock_irq(&tasklist_lock).

In addition, whenever any SCHED_DEADLINE task exists on the system,
dl_task_unhash() fetches the cold p->dl.dl_bw cacheline on every non-deadli=
ne
reap, and reaping a deadline task nests task_rq_lock() (p->pi_lock and a
remote rq->__lock) plus dl_departed_lock inside global tasklist_lock.
Isolating dl_nr_bw_tasks from dl_departed_lock would at least avoid the fal=
se
sharing on unrelated exits.

> @@ -494,7 +554,23 @@ static void dl_task_undepart(struct task_struct *p)
>  	if (list_empty(&dl_se->dl_departed_node))
>  		return;
>  	guard(raw_spinlock)(&dl_departed_lock);
> -	list_del_init(&dl_se->dl_departed_node);
> +	/*
> +	 * Keep a task that has exited on the list. It may be off the task list
> +	 * already (dl_task_unhash()), and a rebuild must still count it.
> +	 */
> +	if (!p->exit_state) {
> +		list_del_init(&dl_se->dl_departed_node);

[Severity: Low]
Is this plain load of p->exit_state a data race against exit_notify() on
CONFIG_PREEMPT_RT?

dl_task_undepart() holds p->pi_lock, rq->__lock, and dl_departed_lock witho=
ut
tasklist_lock, whereas exit_notify() writes tsk->exit_state with a plain st=
ore
under write_lock_irq(&tasklist_lock).  On CONFIG_PREEMPT_RT, tasklist_lock =
is
backed by an rt_mutex_base, so a contending SCHED_DEADLINE task can PI-boos=
t a
departed deadline task while it stores exit_state:

CPU0                                CPU1
exit_notify()
  write_lock_irq(&tasklist_lock)
  tsk->exit_state =3D EXIT_ZOMBIE
                                    __sched_setscheduler()
                                      read_lock(&tasklist_lock)
                                        ... -> switched_to_dl()
                                          dl_task_undepart()
                                            if (!p->exit_state)  <-- data r=
ace

This is an unmarked C data race that triggers KCSAN.  Using
READ_ONCE(p->exit_state) (or data_race(), as in dl_clear_root_domains()) wo=
uld
mark the concurrent read.

[ ... ]

> diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
> index 4925a7fb3bffd..bca6440b73a78 100644
> --- a/kernel/sched/syscalls.c
> +++ b/kernel/sched/syscalls.c
> @@ -628,6 +628,13 @@ int __sched_setscheduler(struct task_struct *p,
>  			return retval;
>  		dl_locked =3D true;
>  		dl_accounting_lock();
> +		/*
> +		 * exit_notify() and release_task() take tasklist_lock for
> +		 * writing. Hold it for reading, so that this admission runs
> +		 * before or after them. The test of exit_state below then
> +		 * refuses a task that has exited. See dl_task_unhash().
> +		 */
> +		read_lock(&tasklist_lock);
>  	}

[Severity: Medium]
Does taking read_lock(&tasklist_lock) here couple all SCHED_DEADLINE
sched_setattr() paths to global fork and exit contention?

Under concurrent process or thread churn, queued tasklist_lock writers block
SCHED_DEADLINE sched_setattr() calls and inject tail-latency spikes, while
holding read_lock(&tasklist_lock) across task_rq_lock(), sched_dl_overflow(=
),
the sched_change guard, task_rq_unlock(), and put_task_struct(old_donor)
blocks concurrent fork and exit writers system-wide.

Although the commit message notes that the cost moves to admission, this
acquires tasklist_lock for every deadline operation matching
pi && (dl_policy(policy) || dl_policy(p->policy)), including dynamic parame=
ter
updates on already-admitted tasks, SCHED_FLAG_KEEP_PARAMS, no-op calls,
leaving SCHED_DEADLINE, and SCHED_FLAG_SUGOV setup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D53
