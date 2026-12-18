Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634520;
	b=Q2SIXHVfcCWUzoVqxZ42zNBoDFNFPcbTugkmTM4y4MEfivgsIMZnBUQqKum1QNkeNZac
	 T1p8Ru2O4STeW3/G+6JHUs1qAN9dLhHxYBB8WkRtswiZl4V3pZ9OWk6zXp6GdRhvNCWA8
	 Kt48N7SAMhJ8wWTMrrviDxTC+geIJ1UViN0TQVbVXzLmHKioG7omUmZEv0a8jkGK1lW01
	 2qe/ois+1yke8sw5b5F5l8ujgXeh57SmHxFD6dXr8dGFWCK5EVjR69ieZ/8ndUd/js1xK
	 A1KcH7vi+OWPkk81UUSN7S4YyQzrTgFr9vVwlDm88n85kbJd6Jkpb1w9VoSKYnYrd7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634520;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=th7zwzxMs2smfCH6UyEvnYRYPS5CCk8mPwkgjcuWrlo=;
	b=iW/8HYdAGY22gkdy/nSdSvdGEsMMuLVAVQ+sEvsHvfPSkmVKIHekyMucYchwwvwSy0Xr
	 dmswS4vN0pSVTSKwZovcymVR55BjRWPWo46LTGgEVLn3M7qZSz78eP2RauASWLYKivZkU
	 gc4403wxFhoAzhVaFrG1Oc+PUD3sGgM/x5K04GrM2JAjlj9hCJjDJjOq04zyCRPSuL7OG
	 jPPt1TWsNTI7Jt36PV3yH0ZFrte5+WhmgKXpuuh4fy9oBwXlPiQJW36J+5rUiHMDMcszB
	 mT7soy/HqSl/HAOnf7sNvWu8o0VPI2BUQxvt439PYuCqNaKiWdnZ+pmexwHve6vdMiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vy2LhEgx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC4C606A32D;
	Fri, 18 Dec 2026 22:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vy2LhEgx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C01091F000D9;
	Fri, 18 Dec 2026 22:55:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797634520;
	bh=th7zwzxMs2smfCH6UyEvnYRYPS5CCk8mPwkgjcuWrlo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Vy2LhEgxED0KfJ1UIJyBz8/a2s2bmpEumxM8dU410YrneHyRDJLYDvSdwkKz3GRT7
	 tDwkAHb+f3KytypqQ8YvZgrtoIafG4CvNZnDYpP9hR9nszTQyYlWnSzPQdPm+cCpHB
	 efEciC5GkMPrZcONGuqg0SpmQo0e/0e11nOW52qzrosSmm95WWg6FkzRyu4JxIgUWN
	 Xkn75Z1/QZZQg2R5IMTBj3jaRjZDCcP7AnMXqRAmBC0JklAJ90pqtcXw/g3XR9XXNp
	 XPEF3Kc+JNO6hTI8UWhjBUClSKllc9lL1PWohVSCPk7EeRQXgeHJAXLk+qwPAXAtOS
	 uJvFLNJ81RTRg==
Date: Fri, 18 Dec 2026 23:55:17 +0100
From: Frederic Weisbecker <frederic@kernel.org>
To: Yiyang Chen <cyyzero16@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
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
Message-ID: <ayW51e97LOUj2bL2@pavilion.home>
References: <61e7928eb0fd6d946528fd3d067e6a0446fd2b78.1796148059.git.cyyzero16@gmail.com>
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
In-Reply-To: <61e7928eb0fd6d946528fd3d067e6a0446fd2b78.1796148059.git.cyyzero16@gmail.com>

Le Wed, Dec 02, 2026 at 02:06:42AM +0800, Yiyang Chen a écrit :
> IRQ time accounting uses a per-CPU timestamp and assumes that a task
> serving a softirq cannot be scheduled out. On PREEMPT_RT, softirq
> execution is preemptible, so another task can run on the CPU without
> an intervening irqtime update.
> 
> If the softirq task resumes without an intervening hardirq or softirq,
> time spent in the other task is charged to CPUTIME_SOFTIRQ. Conversely,
> if a hardirq arrives while the other task runs, IRQ entry sees that the
> interrupted task is not serving a softirq and advances the timestamp
> without charging CPUTIME_SOFTIRQ, losing the prior softirq time.
> 
> Account the elapsed softirq time on entry to __schedule(), before
> update_rq_clock() reads the IRQ time total. Advance the timestamp
> before local interrupts are re-enabled when resuming a task serving a
> softirq. Do this also when the scheduler picks the same task, so that
> time spent selecting it is excluded from softirq time.
> 
> Fixes: 8b1c04acad08 ("softirq: Make softirq control and processing RT aware")
> Signed-off-by: Yiyang Chen <cyyzero16@gmail.com>
> ---
>  include/linux/vtime.h | 17 +++++++++++++++++
>  kernel/sched/core.c   |  3 +++
>  2 files changed, 20 insertions(+)
> 
> diff --git a/include/linux/vtime.h b/include/linux/vtime.h
> index 82825e775499..d8fe56bc9af6 100644
> --- a/include/linux/vtime.h
> +++ b/include/linux/vtime.h
> @@ -176,4 +176,21 @@ static inline void account_hardirq_exit(struct task_struct *tsk)
>  	irqtime_account_irq(tsk, 0);
>  }
>  
> +#ifdef CONFIG_PREEMPT_RT
> +static inline void account_softirq_sched_out(void)
> +{
> +	if (unlikely(in_serving_softirq()))
> +		account_softirq_exit(current);
> +}

Right, but then irqtime_account_irq() discards that time
if current is ksoftirqd.

Does that mean softirq time is never accounted on RT?

The comment states that:

	/*
	 * We do not account for softirq time from ksoftirqd here.
	 * We want to continue accounting softirq time to ksoftirqd thread
	 * in that case, so as not to confuse scheduler with a special task
	 * that do not consume any time, but still wants to run.
	 */

Not sure that makes sense, but assuming it does, then what about softirqs
executing at the end of threaded hardirqs through
irq_forced_thread_fn() -> local_bh_enable() ?

And what about timerds ?

I think this patch fixes the problem outlined in the comment above and then
the current == ksoftirqd condition should be removed from irqtime_account_irq()

It's a bit of a semantic change to irqtime though, but probably for the best
given that it was broken?

Sebastian, what do you think?

Thanks.

-- 
Frederic Weisbecker
SUSE Labs
