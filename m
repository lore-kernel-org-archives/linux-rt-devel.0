Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797879793;
	b=q+146b5S20ARwvr9Sv8lN8iH9niiKzB86/twRu9B4YYYeMSAXZ01KPOe+2UCIYcAO3vy
	 K1B2O8KS2BMQPl8KPIIJlPPRgVyQGd9C4sMCxYFQVFdUXtI+i+ZwCYrQ0jNehWThp3Gzz
	 VN64X2jkQIY1EoOmvelq49gdhVzmAR6dPmyRx3ZJBw3yBvi7esGDyFNtMWe6bUchJNqVq
	 Fjn3tEYtmNcw21gljdH+3PEuf22jSnnOw6yThD/aHNuDx1IKMsnSE0k2gBoxjbQdWJ9pc
	 BZ5e2Wuxrx/sSyUdQV+yZRmyp9unD5mLOl4oNDsKeVYeFWCvapvtfZGMfTxkEnIGdew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jbU9910YhHyXqDDb7D5Jza3pGPP0+4ZeKjyB/2aJLdI=;
	b=pqrxOZ5+D/Dv8j82bN9ii7YNzjaKOBg72ncXdBkc5bPqzdSlGvMb1PNYQ0aLkUI+75bH
	 nVVaQo6SxuEfZu0OJui6CesMWqQcDFjnD5vKe1PFOb30uzzoWYgi8scbjadoohA3e01R3
	 g4A1jSlkK+K5TfUKbZfQwF0dxCL8Mm3Qv/gdNH8HCWkZdmTvEzbkpKtwq07D4ziHLru8/
	 bst4duYGgLAWJ/LFKn3wCMpQiPiup8vXPc0KU4I6jpdeF20wfW3UU6EuzkPsxa3Iox2gG
	 PjCABhjsg6Tkro0MfZ/IfK8bZAh3VMEJj2ZrPVoMTAbJMHsTefUX8Gg945EWABb0YnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mpKoIiW5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10401606BA5B
	for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 19:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10401606BA5B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mpKoIiW5
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f76bb5e893so460155ad.2
        for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 11:03:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797879791; cv=none;
        d=google.com; s=arc-20260327;
        b=Nird6s006UwsrsKTPeHxOWZqTJGyw5GjrIvhtpeJANf/H/LJqsJXgK+qylftubECOA
         vR+xmvAPyt/rY9TxPwasFWU24RzN868SugmRFCFaFumn1ROFHSrhnAKi0k+R00WgilWA
         TAbKIokA+VZ7dqJjpiU4EZb/LIs6FjWWgTEcz1kUjJrrdsGJKCfkX2U/nmZJvfsotAvy
         V2X6ePlXiTDS5h/+LXWBR1NoID9qkcDvRX4wt75Fw4fe+QexKUR/E3sZ+vkkJxhI5nLp
         NuW784Y7V4ANOy/P7zV2VtrvTCfdHN2W+WWh5a8Fgymxr764t+BEHZ99QPq+t/hVrjkZ
         J3yA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jbU9910YhHyXqDDb7D5Jza3pGPP0+4ZeKjyB/2aJLdI=;
        fh=4DuhpDCSBuvAnZWd1IFl5Zt2N5dGoo/wblSlIQxXGZ4=;
        b=Z1m62piTN/go72avApDJBqRReYtmAhlp7eshT6FGF1f5jKp4ALBCdwg7p7lT1crZr5
         GQ+gvacbkwBHGH/jIzBWem+qONHokXEgoyhfWldlHin8tQioOqsd5hG8FB+RBFnyS9Wn
         PNLDGj9QDOlI6WpQPQlCJc5eAvPcxITZ9LSQnrF84G05YFgDsN7bzOqdOLncqTE/mVFl
         j580+sT/nCZkv+Fp6+do7wdtgksZW5c2Sw0GMHYbEgwsJe/yAcGZ1DXzXFtDC2LpJqTU
         7OrRGUUDReWb0FCAwKTIMiHBRZkZGXfnacQq2Z1GCl7a1rnCTDp5MyHW6DbGY4OnGF/u
         wsaQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797879791; x=1798484591; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jbU9910YhHyXqDDb7D5Jza3pGPP0+4ZeKjyB/2aJLdI=;
        b=mpKoIiW5/I7VI1+7pBlHLNSi7pdyon1nLDgfl7ULy4615CaCajmyAf9+1XB0Aj3ywu
         zmFO1+7xrduSYuT+3bba5tkD8gZz8adSv9dbAreCQQI1bV4kRXoOlKUsaDB34c6TxA7Z
         2UhvFo6m4XRfv6Vb6nS+hyO8weFJ4TyXM1EJY4Wh0mmGncBPXYMg/BwqhyQZsGCVrTB9
         m+XSnIocH9FDTYPkPBRCe/f4OCTK/QuYntqnVNuFE31xUHqViT8d+OulJHVII5J4bxxY
         YQU0nFyw8Sa/TNRJZj20yQCBhI9FAyx1gMNnPYQfg/59J4zkmFkq4XrqT+60rPlcw5C3
         Yb2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797879791; x=1798484591;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jbU9910YhHyXqDDb7D5Jza3pGPP0+4ZeKjyB/2aJLdI=;
        b=tFfsWOzzZISa2rv++liaGatEyg/27729fUEZ8IS5ouz6wMH9h8xMjD0Qph1yA/cA3V
         Ku79cCb2kC7bgjD4hpg19lmcKBPSGS7XkEqljhxSbl4oDWm0qIuUBuaj6OGN27IODX6U
         +9808/LbmoVaQOO9oBHYfoY52otXCNga3zmzSTr6b8/GM2eHVxaQUYm/U9XXNmgXgKc9
         lYDDXBrVzSKz4mVpkn9uXUjNhSTJjk6xMJz2DNMKcWGRc9ctvMW2UAansH3U4IPm93k/
         1lAfDqA2fk5aKzyjoGTagEFhHRhWUuH2JWr3v3rN3uvQN3NxsbM9sXw9yy7O6cnnc6xb
         1LcA==
X-Forwarded-Encrypted: i=1; AL+hErGBGG8s9fMtYQJ4CgRMJr+QEJzKwTi7QQjkQvwPH3epEmJFCkPjJJfqod1fJUQpjhZClkLtoUq7VFeLlGaPlw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGtyGlnHLqo/bb2teF1KA9iOdBsSLsrv0Xk60+KeD4XDJMAxMDn
	pe1uI2HeIVASi4+wZBlPtUGDFlvVFOIRjBlZ8dsaHeKqPLLfn30RJuw7Zth9BkbGZtB7RpW2fb3
	fNutBj4F5vHxY8C+dHJypGp7sS4dRjqk=
X-Gm-Gg: AZFdTZfqr9VGIqoPuc5ynyrecQ1UgYCfY5jPV9g5U8d9lzhxTg96WNdE+uVNMLv+VT1
	AW1QgZlWMscNbZpCp9HN3vIlAdSiAh4qLmM2V6p+qNdAKDjuCvRTwUFfAQj2gnrIVj6mE+fwHFo
	XGSbNBGcDOXIHsO9METzN0FWtsqb4RNr4NN4G13K+vI0MWnupRtP1DwZg/ETxFOUOzqLab7yDDU
	gZndmrd6RED9TV4Wzekkx8veZIVjg8vYwQzPzrY12o0gV052r11T/i9+qjR4aXf7TwKuBPWN0uH
	2z6p5NuTFZ0e38vv6N5dMjJbYeshdT7muZSmzEq7KVpK86JkExizXx8hI7kQTpEO7YXDUIxac6e
	zCTDQFhcdu8pbmr79RIhF5+YjmzwTWKUoUtlkw4jgMpgJtknhGvp54ALOQB8dITBjk8etLwicGR
	0awY1wMMZ/jcXlHKw=
X-Received: by 2002:a17:902:e812:b0:2df:35f1:8771 with SMTP id
 d9443c01a7336-2f59104bdddmr75866075ad.54.1797879791121; Mon, 21 Dec 2026
 11:03:11 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <61e7928eb0fd6d946528fd3d067e6a0446fd2b78.1796148059.git.cyyzero16@gmail.com>
 <ayW51e97LOUj2bL2@pavilion.home>
In-Reply-To: <ayW51e97LOUj2bL2@pavilion.home>
From: Yiyang Chen <cyyzero16@gmail.com>
Date: Tue, 22 Dec 2026 03:03:01 +0800
X-Gm-Features: Aa3M54ofHAgtQtTtxLGnG7c3_UXLLT4etn6tWZNZ0dt3cGJkpEmlmhWcHvND6Wg
Message-ID: <CAD_b050L0MX-3P2OBOFo14nJLdptLLBVtDsk_E0A+90n1GiBHA@mail.gmail.com>
Subject: Re: [PATCH] sched/cputime: Account for softirq preemption on PREEMPT_RT
To: Frederic Weisbecker <frederic@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Thomas Gleixner <tglx@kernel.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Frederic, Sebastian,

On Sat, Dec 19, 2026 at 6:55=E2=80=AFAM Frederic Weisbecker <frederic@kerne=
l.org> wrote:
>
> Le Wed, Dec 02, 2026 at 02:06:42AM +0800, Yiyang Chen a =C3=A9crit :
> > IRQ time accounting uses a per-CPU timestamp and assumes that a task
> > serving a softirq cannot be scheduled out. On PREEMPT_RT, softirq
> > execution is preemptible, so another task can run on the CPU without
> > an intervening irqtime update.
> >
> > If the softirq task resumes without an intervening hardirq or softirq,
> > time spent in the other task is charged to CPUTIME_SOFTIRQ. Conversely,
> > if a hardirq arrives while the other task runs, IRQ entry sees that the
> > interrupted task is not serving a softirq and advances the timestamp
> > without charging CPUTIME_SOFTIRQ, losing the prior softirq time.
> >
> > Account the elapsed softirq time on entry to __schedule(), before
> > update_rq_clock() reads the IRQ time total. Advance the timestamp
> > before local interrupts are re-enabled when resuming a task serving a
> > softirq. Do this also when the scheduler picks the same task, so that
> > time spent selecting it is excluded from softirq time.
> >
> > Fixes: 8b1c04acad08 ("softirq: Make softirq control and processing RT a=
ware")
> > Signed-off-by: Yiyang Chen <cyyzero16@gmail.com>
> > ---
> >  include/linux/vtime.h | 17 +++++++++++++++++
> >  kernel/sched/core.c   |  3 +++
> >  2 files changed, 20 insertions(+)
> >
> > diff --git a/include/linux/vtime.h b/include/linux/vtime.h
> > index 82825e775499..d8fe56bc9af6 100644
> > --- a/include/linux/vtime.h
> > +++ b/include/linux/vtime.h
> > @@ -176,4 +176,21 @@ static inline void account_hardirq_exit(struct tas=
k_struct *tsk)
> >       irqtime_account_irq(tsk, 0);
> >  }
> >
> > +#ifdef CONFIG_PREEMPT_RT
> > +static inline void account_softirq_sched_out(void)
> > +{
> > +     if (unlikely(in_serving_softirq()))
> > +             account_softirq_exit(current);
> > +}
>
> Right, but then irqtime_account_irq() discards that time
> if current is ksoftirqd.
>
> Does that mean softirq time is never accounted on RT?
>

It is accounted on RT. In the tick-based accounting path with IRQ
time accounting enabled, irqtime_account_process_tick() charges all
the CPU time it attributes to ksoftirqd to both CPUTIME_SOFTIRQ
and ksoftirqd's stime via account_system_index_time(), even if the
tick hits outside handle_softirqs().

What seems odd to me is that the accuracy of CPUTIME_SOFTIRQ depends
on which thread runs the softirq. If ksoftirqd wakes up, handles a
batch of softirqs and goes back to sleep between two ticks, the tick
path misses the whole batch, whereas in ktimerd or a forced IRQ
thread we measure the elapsed time directly.

> The comment states that:
>
>         /*
>          * We do not account for softirq time from ksoftirqd here.
>          * We want to continue accounting softirq time to ksoftirqd threa=
d
>          * in that case, so as not to confuse scheduler with a special ta=
sk
>          * that do not consume any time, but still wants to run.
>          */
>
> Not sure that makes sense, but assuming it does, then what about softirqs
> executing at the end of threaded hardirqs through
> irq_forced_thread_fn() -> local_bh_enable() ?
>
> And what about timerds ?

Both cases bypass the ksoftirqd exception in irqtime_account_irq()
and are affected by the preemption issue addressed by this patch.

That also raises an interesting question about whether ktimerd
should get scheduler runtime for the softirqs it handles, just
like ksoftirqd does.

>
> I think this patch fixes the problem outlined in the comment above and th=
en
> the current =3D=3D ksoftirqd condition should be removed from irqtime_acc=
ount_irq()

I was wondering if we could account for ksoftirqd's softirq time
directly in irqtime_account_irq() as well, charging it to both
CPUTIME_SOFTIRQ and the thread's stime, while avoiding double
accounting in the tick path.

I think the time ksoftirqd spends handling softirqs should continue
to count towards its sum_exec_runtime. Simply dropping the check
would exclude that time from its runtime even if ksoftirqd is never
preempted. See commit 25e2d8c1b9e3 ("sched/cputime: Fix ksoftirqd
cputime accounting regression").

>
> It's a bit of a semantic change to irqtime though, but probably for the b=
est
> given that it was broken?
>
> Sebastian, what do you think?
>
> Thanks.
>
> --
> Frederic Weisbecker
> SUSE Labs

Thanks,
Yiyang
