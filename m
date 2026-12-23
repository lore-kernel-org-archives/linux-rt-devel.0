Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039071;
	b=jnBA3IvFslm/RJSUQJJ/xjfK5kvQplWGIkUr/WwrHH069oG9ZIxcjXcuwCgOvJBFlXhX
	 UnMhE6wxE9AxlQ001y6ukFBkwuAlzM+I0qRzL9TpaZ94e/WHrZPghaRKja80I3LJx1kM8
	 H6NyNWIugYoKJ2veKVZIB/e9MIGieYEDtzhgf5uDeUAW/+UE6bMVIRNqO5adjYaN/nU+7
	 6ys/ZzOwRz83HUFIH1kAA9p6Be7nWt8W8YwS+B6Fn2Iky7oAJH1rL0HTLVWrqAStrLhNR
	 aM0amIBvuUNv+vqPbCxqyOjz786E/reRI96Yfl5Z2MjU1Koekf4s+JR83OyuuWQ1uAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039071;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=w+GI5ZasRLp0/8cSKZVtjbxPOgbhgIRn3xyg6G45yOw=;
	b=LUfvnPRJUH4yz3xiEiW+QrNOXPSYgQ9be96M3LqIjeBgS/OJXdviS894rMVoRoeH3ls/
	 Gx3faOcYlpKa1ycGftbSq0rPujc0WqvbBp0B6DVLw05xe3ydSt3PCFGKj2hUXURUGryqF
	 4YjsNg8WA14BdgC1snUPtH9mAXZfYuq6WOKywCc8DBtjAOJaT/oZKiYKBBb7AAzSZ8mwy
	 gOYetwYzeOVU1+nYazB9URkUssrJfUiqU71UPbkaCkJzYjsVVOptUM4lB4oQICYHZ9Hzc
	 S+FIGlS74uPT/X8MlzCtBTUQeNdc6cFx0ZjPYN40dbE7tl1PIV8OWM5ilEE7i3KM6Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqFNXDHl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E907606A31F;
	Wed, 23 Dec 2026 15:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqFNXDHl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 133EF1F01556;
	Wed, 23 Dec 2026 15:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039070;
	bh=w+GI5ZasRLp0/8cSKZVtjbxPOgbhgIRn3xyg6G45yOw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UqFNXDHl2mR9ZM4WTzMUnkY7gMucPbgKnGr9YXfk6eztlaPqt0B3ldjAMgLomEO+q
	 CcgQ2gQMSeajylsz3iYTSrF+0R6ybGr7t0DgbUMuo5Z0UG9VTHgNXtqZvoyJ8OyXNE
	 RMLG/4K68kYRKSaeMxlbTZDCeSw8Otz6FoqnwgF7D7yDDbHpip609pZbHXWsq+9fiu
	 0gtiqow+b2cjik8CzOSvnYC0GQPD3mp1uvG1EEDFFDiHuCMqV1x+BeYuaKJ8aZ4i8u
	 nTwzoFXRxa+gx91no5cWi/7rMgc7g2pCnv8O1OX2hWhaIgY9h1rmBJqwuG967Hl0kK
	 QMrExPMtf3ekQ==
Date: Wed, 23 Dec 2026 16:17:47 +0100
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
Message-ID: <ayvmGzRBJOSxae7y@localhost.localdomain>
References: <61e7928eb0fd6d946528fd3d067e6a0446fd2b78.1796148059.git.cyyzero16@gmail.com>
 <ayW51e97LOUj2bL2@pavilion.home>
 <20261222084104.iyJ2x4-5@linutronix.de>
 <ayqr5O2W_lNdmbhN@localhost.localdomain>
 <20261222172345.e9wd-pl8@linutronix.de>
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
In-Reply-To: <20261222172345.e9wd-pl8@linutronix.de>

Le Tue, Dec 22, 2026 at 06:23:45PM +0100, Sebastian Andrzej Siewior a écrit :
> On 2026-12-22 17:57:08 [+0100], Frederic Weisbecker wrote:
> > > On PREEMPT_RT we don't have the same situation. Hard-IRQs are mostly
> > > reduced to waking the IRQ-thread. This is accounted properly.
> > > Soft-IRQs never run as piggy-back on a user-task. Soft-IRQs run either
> > > at the end of the interrupt-thread or within ksofirqd/ktimers and
> > > *never* within an actual user task. Soft-IRQ does not steal time from an
> > > actual task that was on the CPU by chance.
> > > 
> > > Therefore I don't think this needs to be accounted somehow or we miss
> > > something.
> > 
> > Ok but then timersd and IRQ threads need similar treatments.
> 
> Do we gain anything from it? On !RT means the task was not preemptible
> and not doing its thing. On RT it does not mean that.
>
> And what happens if networking as part of send() disables BH while
> allocating a skb for the transfer?

At least ksoftirqd and timersd should consolidate their cputime
accounting. Other tasks executing softirqs do it more "by accident" I
guess.

> 
> > Thanks.
> > 
> 
> Sebastian

-- 
Frederic Weisbecker
SUSE Labs
