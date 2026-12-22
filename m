Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928869;
	b=B3ADlJD7X0rQT9z/N8RmrZ15ZpIzcF80OOOGcUzoPtVaCyzxFcc5ZltC/qqAuHwXL6eF
	 rXRTpP0hynJzJ3an3jGnwbZvltNmt3S/6/RrCYhHHvzsjEe+JnacIHgEryBP1qBkFyHTS
	 SyKQ41ZCzawNcrh/9UOMEc6qg07dgY3CXQ/BpjKTlAfNTSfbrdG54Rvzo2HwBi8SOIkwF
	 JNuAW03gHz/eLHgz+tO+BN7OII+KmlW+0VY1m+3HacvA7d/Ax026gI4Wlra1BGW4Lv8TK
	 +iAAgqPKxZumJtNqOjytcWTF9pMpLQi7B5ekmtSHmI6GSbSNwa141HHwf8IA118tlXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928869;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=61+uV+ixJjVbuaTz2CcqF7brq/8jkyAGfPxVIi+1wr8=;
	b=Z5qxXd4izeBZMWpwobbUwNcfgrrt2J5eocaJmzOMTm8O9dA7BsmFbryE9OnjPn/q5Mmn
	 80ZJoI7bjFT+Vs4uuMm/pTYgjHZIoxsz0b3wNhSndj05ig9Aff+p/KVMt6y0luOj8zUMC
	 O0HndNJ77gJMAeOwOhl0qaeqTGgafsZJQkMveJIp0GL4dS0eK2KLroPbfZATnEzc200MH
	 NgUJTWDONjI3QAmrcj5iJfpSXa7TKQebSrJmWJktLx2iqW2ZkbyzDvWbElNcRy3WIBa0x
	 pzdgp73yQMxpqEwgReIlzt3Ee0KzCwZH4wV6p35SkBZ2wmnVNcbKmBL+n7fsplQv1aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QzA8ssFU;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=3EgQDsaY;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A935E606A31A
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 08:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A935E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QzA8ssFU;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=3EgQDsaY
Date: Tue, 22 Dec 2026 09:41:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797928866;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=61+uV+ixJjVbuaTz2CcqF7brq/8jkyAGfPxVIi+1wr8=;
	b=QzA8ssFUEhacM0QtA/UFOK0D5CPClOk/LLywBm8vy7Od0kYI8UnHuYAWnjWBNgOCUucHdC
	KGCSTF9s10eNpzIOl7Tjml/fc26WLwbMoy9zox9/vaeZitYzD3bpKDldWgt68+iYVt27b0
	s94VAaxd8jcnKJJPf8yFienACqXCO8m0h7nYB84li4dmKY3lGgLdEVAHJba/+NuYGw9zSq
	r1zkDlTGwa7cXXgdwOKf3WdshCI7xaU9Rpp2hWFBRI3BUCMt8mmM9gb46pVIsdybKasYqH
	hwjae3KM0QHEB4yjPVcpP2qB6ZJinpUEKKYDrwUSAkskrP5sTxuxmZUxb5mxIQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797928866;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=61+uV+ixJjVbuaTz2CcqF7brq/8jkyAGfPxVIi+1wr8=;
	b=3EgQDsaYpp9R6HU2bb41vCtBgLDqClK4ZS5ZcqRWpC1JbRSC8KQjNhcwYBYYW/B2V9wMy7
	1IAzg9Hme0KFNwAw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Frederic Weisbecker <frederic@kernel.org>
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
Message-ID: <20261222084104.iyJ2x4-5@linutronix.de>
References: <61e7928eb0fd6d946528fd3d067e6a0446fd2b78.1796148059.git.cyyzero16@gmail.com>
 <ayW51e97LOUj2bL2@pavilion.home>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <ayW51e97LOUj2bL2@pavilion.home>

On 2026-12-18 23:55:17 [+0100], Frederic Weisbecker wrote:
> Le Wed, Dec 02, 2026 at 02:06:42AM +0800, Yiyang Chen a =C3=A9crit :
> > IRQ time accounting uses a per-CPU timestamp and assumes that a task
> > serving a softirq cannot be scheduled out. On PREEMPT_RT, softirq
> > execution is preemptible, so another task can run on the CPU without
> > an intervening irqtime update.
> >=20
> > If the softirq task resumes without an intervening hardirq or softirq,
> > time spent in the other task is charged to CPUTIME_SOFTIRQ. Conversely,
> > if a hardirq arrives while the other task runs, IRQ entry sees that the
> > interrupted task is not serving a softirq and advances the timestamp
> > without charging CPUTIME_SOFTIRQ, losing the prior softirq time.
> >=20
> > Account the elapsed softirq time on entry to __schedule(), before
> > update_rq_clock() reads the IRQ time total. Advance the timestamp
> > before local interrupts are re-enabled when resuming a task serving a
> > softirq. Do this also when the scheduler picks the same task, so that
> > time spent selecting it is excluded from softirq time.
> >=20
> > Fixes: 8b1c04acad08 ("softirq: Make softirq control and processing RT a=
ware")
> > Signed-off-by: Yiyang Chen <cyyzero16@gmail.com>
> > ---
> >  include/linux/vtime.h | 17 +++++++++++++++++
> >  kernel/sched/core.c   |  3 +++
> >  2 files changed, 20 insertions(+)
> >=20
> > diff --git a/include/linux/vtime.h b/include/linux/vtime.h
> > index 82825e775499..d8fe56bc9af6 100644
> > --- a/include/linux/vtime.h
> > +++ b/include/linux/vtime.h
> > @@ -176,4 +176,21 @@ static inline void account_hardirq_exit(struct tas=
k_struct *tsk)
> >  	irqtime_account_irq(tsk, 0);
> >  }
> > =20
> > +#ifdef CONFIG_PREEMPT_RT
> > +static inline void account_softirq_sched_out(void)
> > +{
> > +	if (unlikely(in_serving_softirq()))
> > +		account_softirq_exit(current);
> > +}
>=20
> Right, but then irqtime_account_irq() discards that time
> if current is ksoftirqd.
>=20
> Does that mean softirq time is never accounted on RT?
>=20
> The comment states that:
>=20
> 	/*
> 	 * We do not account for softirq time from ksoftirqd here.
> 	 * We want to continue accounting softirq time to ksoftirqd thread
> 	 * in that case, so as not to confuse scheduler with a special task
> 	 * that do not consume any time, but still wants to run.
> 	 */
>=20
> Not sure that makes sense, but assuming it does, then what about softirqs
> executing at the end of threaded hardirqs through
> irq_forced_thread_fn() -> local_bh_enable() ?
>=20
> And what about timerds ?
>=20
> I think this patch fixes the problem outlined in the comment above and th=
en
> the current =3D=3D ksoftirqd condition should be removed from irqtime_acc=
ount_irq()
>=20
> It's a bit of a semantic change to irqtime though, but probably for the b=
est
> given that it was broken?
>=20
> Sebastian, what do you think?

On !PREEMPT_RT you have a task running, a hard-IRQ comes in. The task is
on CPU but is not doing "its" work but the hard-IRQ is served instead.
After that the softirq-IRQ comes in and the task does nothing while it
still on CPU. By looking at the time of a task we see how much time it
spent doing its thing and how much did it do other things such serving
hard- or soft-IRQ.

On PREEMPT_RT we don't have the same situation. Hard-IRQs are mostly
reduced to waking the IRQ-thread. This is accounted properly.
Soft-IRQs never run as piggy-back on a user-task. Soft-IRQs run either
at the end of the interrupt-thread or within ksofirqd/ktimers and
*never* within an actual user task. Soft-IRQ does not steal time from an
actual task that was on the CPU by chance.

Therefore I don't think this needs to be accounted somehow or we miss
something.

> Thanks.

Sebastian
