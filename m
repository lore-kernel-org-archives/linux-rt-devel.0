Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958631;
	b=Y+W24O/g+EosnxaUu788SE6BT8Q1NyHU7dMue786pK/ekbKnuUfA2fx8A3OHvonkcGBW
	 admuQX5+CzMnbxl1MPqAp+17MfxeowwZOV1fdsKseO6rYRpU60ZP8S7qM8Kk38Gb9Rr6G
	 8Crh18SsXDC0+4B/WzWAEP1zH8caSc3U3Mh8AmYbnvlqlrbqbiPz6e1F5CTciRxCt2q3F
	 MupK3Bd+cvjQCbdzQKSR7112A5I7/tphQaiSG74SeM5vysdZOhPAvZNMiclrJopok23dm
	 itsqPTnr5NNYVPR6V66Gn4DzQk8DANW3Iw1PrvadUIncjNwcIaOTIE6D6CxXu+zQ34w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958631;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=RQDybCBJzqdYHXZ2KMmfhH2iskoHX4emHV0K25xnKqA=;
	b=Rn07chdK/xu73U9fqsBWzONtlLhex7Y7ov+wdwne0OVrmeiHedsn+9Vd9SkNdxzjoNjU
	 3sZgFmR5uYqcEOCvXOd0SZslJtGB0zXvrTDZKXME9vySgASw6VZAFllYdYTwGgy9qV8Rl
	 KUkGxj6vGWbCCpeiLf9s/uqAw+v/sVzDI8sqapNXqa/IEuC7KzkG5vZNejt+IrPq1RhR3
	 8/ynaHC1H95HD1d4GOpfuOPxC9lQioABbMm4L2fdEynMlGmFBdkRoGPg7Dx7cvxn+uOIa
	 lfVLQIUAnWl/ocvhJaQBES4kzSpo+3WZShPUEZCvo/a6XPg4ILlH/ziBEZtESFKOGPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMxj04H7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C21B606A31A;
	Tue, 22 Dec 2026 16:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMxj04H7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81D6D1F000D9;
	Tue, 22 Dec 2026 16:57:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958631;
	bh=RQDybCBJzqdYHXZ2KMmfhH2iskoHX4emHV0K25xnKqA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eMxj04H7zWHDyUsspXJIA5PmceGOCq4HeSSo0OnbbamYTP90RDGaTVplJMjCAO9Eg
	 9NQ+b6vk6e3yrR15bHPhmEMo6IjFL3oSF4smfeCPLpUb6mvmq0LHtWXmA0BnPXc1zX
	 pd4MDGfhesmq8dm/ZWhZn5aYxzFxPUtmZvz8FJz0nvV09IldOXbVqB3klDsTVFzYmL
	 Q6HLFkYRzqUTQ4BLe+GsIJM2/H+Tr3hZYlNFyja9nFS/pfuoFDm35ZrxdI3pIEyrC3
	 JyTrkS8HFj4RNAl0zxk+3BfA8FvqiF0ztqHr8TZa+b88T0cicSuGCsPDsPNdFGBquH
	 /e+tvacegIGhA==
Date: Tue, 22 Dec 2026 17:57:08 +0100
From: Frederic Weisbecker <frederic@kernel.org>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Yiyang Chen <cyyzero16@gmail.com>, Ingo Molnar <mingo@redhat.com>,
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
Message-ID: <ayqr5O2W_lNdmbhN@localhost.localdomain>
References: <61e7928eb0fd6d946528fd3d067e6a0446fd2b78.1796148059.git.cyyzero16@gmail.com>
 <ayW51e97LOUj2bL2@pavilion.home>
 <20261222084104.iyJ2x4-5@linutronix.de>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222084104.iyJ2x4-5@linutronix.de>

Le Tue, Dec 22, 2026 at 09:41:04AM +0100, Sebastian Andrzej Siewior a écrit :
> On 2026-12-18 23:55:17 [+0100], Frederic Weisbecker wrote:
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
> > >  	irqtime_account_irq(tsk, 0);
> > >  }
> > >  
> > > +#ifdef CONFIG_PREEMPT_RT
> > > +static inline void account_softirq_sched_out(void)
> > > +{
> > > +	if (unlikely(in_serving_softirq()))
> > > +		account_softirq_exit(current);
> > > +}
> > 
> > Right, but then irqtime_account_irq() discards that time
> > if current is ksoftirqd.
> > 
> > Does that mean softirq time is never accounted on RT?
> > 
> > The comment states that:
> > 
> > 	/*
> > 	 * We do not account for softirq time from ksoftirqd here.
> > 	 * We want to continue accounting softirq time to ksoftirqd thread
> > 	 * in that case, so as not to confuse scheduler with a special task
> > 	 * that do not consume any time, but still wants to run.
> > 	 */
> > 
> > Not sure that makes sense, but assuming it does, then what about softirqs
> > executing at the end of threaded hardirqs through
> > irq_forced_thread_fn() -> local_bh_enable() ?
> > 
> > And what about timerds ?
> > 
> > I think this patch fixes the problem outlined in the comment above and then
> > the current == ksoftirqd condition should be removed from irqtime_account_irq()
> > 
> > It's a bit of a semantic change to irqtime though, but probably for the best
> > given that it was broken?
> > 
> > Sebastian, what do you think?
> 
> On !PREEMPT_RT you have a task running, a hard-IRQ comes in. The task is
> on CPU but is not doing "its" work but the hard-IRQ is served instead.
> After that the softirq-IRQ comes in and the task does nothing while it
> still on CPU. By looking at the time of a task we see how much time it
> spent doing its thing and how much did it do other things such serving
> hard- or soft-IRQ.
> 
> On PREEMPT_RT we don't have the same situation. Hard-IRQs are mostly
> reduced to waking the IRQ-thread. This is accounted properly.
> Soft-IRQs never run as piggy-back on a user-task. Soft-IRQs run either
> at the end of the interrupt-thread or within ksofirqd/ktimers and
> *never* within an actual user task. Soft-IRQ does not steal time from an
> actual task that was on the CPU by chance.
> 
> Therefore I don't think this needs to be accounted somehow or we miss
> something.

Ok but then timersd and IRQ threads need similar treatments.

Thanks.

-- 
Frederic Weisbecker
SUSE Labs
