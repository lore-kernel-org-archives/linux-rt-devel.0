Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958445;
	b=qxd68NJ2Ky+p5FbIzOHqXgC/ZynP3WsKIQjLSXA7adujjEgaT1n3DfgkEpRwX4qdJfTZ
	 y5fWP7o2+erB9ZTdegpotR8tsElB9LxLwoNYx+x7kiFLknoM85gxn6v49r86UCK/ttQBe
	 EjfO6Gx4+lX3TFS8NAY+ieJmFi8cXS+kvH/5C4KIJApvth4URVMA6NBOWJD3pRJoKBer8
	 ATOiZKdtnH5vw0wlXe9sRL4fsjW1/UsVJASx7cicoTaA31dc77RszScF0Er2koxTPh8Yw
	 N3W4AqwnDuEaO0BiYJ8qJmg7FTseyyOneqQTY5PthGTeRYQq+cTptw0ifoz14GRPQvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958445;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=akkQRBk9A70qN1TmNaEy7Pxxmaunt8Xp4p7g+CdghO8=;
	b=wQ0IQckQxVlENHWLJEu5eJu9iyXZbOvwBfZhas+wv5d4AnjbB7lK3b1o7d8D2y7lPEqK
	 qtnQZvUliqaAtZCB29EcicHMB023D4aIOBhlPenZw6ujOLVT52TjdYVBIF2Fi40eBxRYZ
	 X5rFe5lG8VslWuTMxSWCrsjkAmRahZY7KbhVWcLg5e5eqkMYtX3dJk5NKy8+drRIOAwop
	 cM6mVaiQ37j5AVS8PFC2xJUpQBNc9KzVOfAvqTfqhtNHrQCLrsd+rw/hhyDLn7+LurnmN
	 HEtVJVAfztzUjRyaPR/NA+zOhO1h8Lq5hE8ORy8myEAX8524ABXwty3QhYm3e8UGGzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfZsL7NU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1134606A31A;
	Tue, 22 Dec 2026 16:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfZsL7NU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A321C1F000D9;
	Tue, 22 Dec 2026 16:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958445;
	bh=akkQRBk9A70qN1TmNaEy7Pxxmaunt8Xp4p7g+CdghO8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kfZsL7NUt1pz74K0fi+ZqTWAQYwsQlDfxjt9bsJifv4sZy2QXzBUrc2o2tq8P63BG
	 ghoOERxzKLcSJvV3dskN4cSiwxmaaC8LpQ2J/EKOGwclTEWpMhbA2D1tzMw8eDPEG1
	 rYidxmKZptw/YriJDrwsx/XittdktdYrcehDrSlyv7EvtM2cis1FkdOEbHYOm2CmE+
	 MlX+E2BK3HMlQZhcy9DjO4dBYWthBurQYhS6aJLlPkKlJZDMon+SBtiKR3xRy0zgcu
	 lXT5sRyPog6UmZQ9zbIKBQaCH7ihQwjlemmdd4LLuP4DfoK8nDnXNaZZ2j3p8Xcwy6
	 SBWuz+0jP4nrA==
Date: Tue, 22 Dec 2026 17:54:02 +0100
From: Frederic Weisbecker <frederic@kernel.org>
To: Yiyang Chen <cyyzero16@gmail.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] sched/cputime: Account for softirq preemption on
 PREEMPT_RT
Message-ID: <ayqrKnVnbY8e63cY@localhost.localdomain>
References: <61e7928eb0fd6d946528fd3d067e6a0446fd2b78.1796148059.git.cyyzero16@gmail.com>
 <ayW51e97LOUj2bL2@pavilion.home>
 <CAD_b050L0MX-3P2OBOFo14nJLdptLLBVtDsk_E0A+90n1GiBHA@mail.gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD_b050L0MX-3P2OBOFo14nJLdptLLBVtDsk_E0A+90n1GiBHA@mail.gmail.com>

Le Tue, Dec 22, 2026 at 03:03:01AM +0800, Yiyang Chen a écrit :
> Hi Frederic, Sebastian,
> 
> On Sat, Dec 19, 2026 at 6:55 AM Frederic Weisbecker <frederic@kernel.org> wrote:
> >
> > Le Wed, Dec 02, 2026 at 02:06:42AM +0800, Yiyang Chen a écrit :
> > > IRQ time accounting uses a per-CPU timestamp and assumes that a task
> > > serving a softirq cannot be scheduled out. On PREEMPT_RT, softirq
> > > execution is preemptible, so another task can run on the CPU without
> > > an intervening irqtime update.
> > >
> > > If the softirq task resumes without an intervening hardirq or softirq,
> > > time spent in the other task is charged to CPUTIME_SOFTIRQ. Conversely,
> > > if a hardirq arrives while the other task runs, IRQ entry sees that the
> > > interrupted task is not serving a softirq and advances the timestamp
> > > without charging CPUTIME_SOFTIRQ, losing the prior softirq time.
> > >
> > > Account the elapsed softirq time on entry to __schedule(), before
> > > update_rq_clock() reads the IRQ time total. Advance the timestamp
> > > before local interrupts are re-enabled when resuming a task serving a
> > > softirq. Do this also when the scheduler picks the same task, so that
> > > time spent selecting it is excluded from softirq time.
> > >
> > > Fixes: 8b1c04acad08 ("softirq: Make softirq control and processing RT aware")
> > > Signed-off-by: Yiyang Chen <cyyzero16@gmail.com>
> > > ---
> > >  include/linux/vtime.h | 17 +++++++++++++++++
> > >  kernel/sched/core.c   |  3 +++
> > >  2 files changed, 20 insertions(+)
> > >
> > > diff --git a/include/linux/vtime.h b/include/linux/vtime.h
> > > index 82825e775499..d8fe56bc9af6 100644
> > > --- a/include/linux/vtime.h
> > > +++ b/include/linux/vtime.h
> > > @@ -176,4 +176,21 @@ static inline void account_hardirq_exit(struct task_struct *tsk)
> > >       irqtime_account_irq(tsk, 0);
> > >  }
> > >
> > > +#ifdef CONFIG_PREEMPT_RT
> > > +static inline void account_softirq_sched_out(void)
> > > +{
> > > +     if (unlikely(in_serving_softirq()))
> > > +             account_softirq_exit(current);
> > > +}
> >
> > Right, but then irqtime_account_irq() discards that time
> > if current is ksoftirqd.
> >
> > Does that mean softirq time is never accounted on RT?
> >
> 
> It is accounted on RT. In the tick-based accounting path with IRQ
> time accounting enabled, irqtime_account_process_tick() charges all
> the CPU time it attributes to ksoftirqd to both CPUTIME_SOFTIRQ
> and ksoftirqd's stime via account_system_index_time(), even if the
> tick hits outside handle_softirqs().

Ah you're right, I missed that.

> What seems odd to me is that the accuracy of CPUTIME_SOFTIRQ depends
> on which thread runs the softirq. If ksoftirqd wakes up, handles a
> batch of softirqs and goes back to sleep between two ticks, the tick
> path misses the whole batch, whereas in ktimerd or a forced IRQ
> thread we measure the elapsed time directly.

Right. Also accounting softirq on ksoftirqd also increase ksoftirqd->stime.
But not when accounting softirq on hardirq thread or timersd.

> 
> > The comment states that:
> >
> >         /*
> >          * We do not account for softirq time from ksoftirqd here.
> >          * We want to continue accounting softirq time to ksoftirqd thread
> >          * in that case, so as not to confuse scheduler with a special task
> >          * that do not consume any time, but still wants to run.
> >          */
> >
> > Not sure that makes sense, but assuming it does, then what about softirqs
> > executing at the end of threaded hardirqs through
> > irq_forced_thread_fn() -> local_bh_enable() ?
> >
> > And what about timerds ?
> 
> Both cases bypass the ksoftirqd exception in irqtime_account_irq()
> and are affected by the preemption issue addressed by this patch.
> 
> That also raises an interesting question about whether ktimerd
> should get scheduler runtime for the softirqs it handles, just
> like ksoftirqd does.

Exactly. Probably p->stime should always add softirq time to current->stime
in PREEMPT_RT since it's always threaded.

> 
> >
> > I think this patch fixes the problem outlined in the comment above and then
> > the current == ksoftirqd condition should be removed from irqtime_account_irq()
> 
> I was wondering if we could account for ksoftirqd's softirq time
> directly in irqtime_account_irq() as well, charging it to both
> CPUTIME_SOFTIRQ and the thread's stime, while avoiding double
> accounting in the tick path.

I guess we can try that. And generalize that to all threads in PREEMPT_RT.

> 
> I think the time ksoftirqd spends handling softirqs should continue
> to count towards its sum_exec_runtime. Simply dropping the check
> would exclude that time from its runtime even if ksoftirqd is never
> preempted. See commit 25e2d8c1b9e3 ("sched/cputime: Fix ksoftirqd
> cputime accounting regression").

Ok sounds good.

Thanks.

-- 
Frederic Weisbecker
SUSE Labs
