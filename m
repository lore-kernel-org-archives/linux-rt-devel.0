Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601470;
	b=MCmc6M0ithDmboCPkbgghSM7HJODJm2FdPbW0HRTA88+fm7QJDnPAKOB3piwgg/1kTeR
	 12hxt28bljZYFH+HfrUcfsCrvckuV+vCKMmlEbQ731uaG7Dta1imvnepS7Z02Z4IGxodF
	 hp7NZQcwjhVtt0wFEOLR2JXr0nttpK+WVbq4FmioqzBdBsLwdJa6FR+aBCmQVuVCFN3wo
	 O5ocIxw2FCkDtHpK6039/BOsNr53Rmqm02TbwqfIMHN0Xd6XuC1wTpdlCOuOCZmO8bWgf
	 xsQrT9fa7Q2PL9bLnBk4GnaplW2DM/WVzxyB4gjKrAg+qNycW2Cz7INXzBgisdmawPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601470;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=P9pRiLZ71klzxSVuSt/+QaUY+NO0CCGumHSF10Cm3C0=;
	b=YC7L+9Tc+LBQ0ZelUssYYw5nLeq1SoLz2OZKMZXG/0Tx5GFjOhYVi2LsFYdTG+KYnqiK
	 5/8M9qIz27ndi4nhZ3c+HdecA1OOGPRWaH0DH3fgW7gD3BMA4mtcVdyHfJa0EI8Zko1Mg
	 ZSdSzIRcrys4PsQOziSzFU7uvNuALFBcb/wn6A4xkJ2NKhs8QD1bZw+IKp7E/KXaCPHHZ
	 rAMleUAgXrZSMDV31tgdogEaxfrEEYvT7qWfoEerhA9dnBYVVDRnUSzltK1T1WQZy2IUn
	 25T9aqqheb7r/4L3qnV4Sn9OozPmhAckJDqgcqPl0jlwCone4au778dHzIw7B4Cz9jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FHYZ2C80;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="p/ReIJR+";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE17E606A32D
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 13:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE17E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FHYZ2C80;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=p/ReIJR+
Date: Fri, 18 Dec 2026 14:44:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797601467;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=P9pRiLZ71klzxSVuSt/+QaUY+NO0CCGumHSF10Cm3C0=;
	b=FHYZ2C80x+yHU0XjOJyeuAQb9HhsXWy2RKAAK0meWaE1F82TzQi5c5HQF5HnJOs1ACfv6w
	oy8eh6WsLcCqUCsOCBZTfBDqjhNroaltsb87OB5yRZz1CZ92qSe0cY29OEbo9mRZX6o26V
	XKxOmiplOljg2rrUwB5kY65827/tWqEEmp97lPE7UQDf1SHUMYDUDqJxa/1g9wRKiBEtQ1
	UYnbKdrtBIEPKxHGmh2pcI+KFSIf2m0D4v5KsVTx/+7uR6WWrX4z+fu6YOuEMG+zYEp8xh
	nI/BFF/bdrmT7R61vZqnjh0r4qghfyP0iGTS6FC83W+fs7ZXbW6xmJBuDLtczA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797601467;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=P9pRiLZ71klzxSVuSt/+QaUY+NO0CCGumHSF10Cm3C0=;
	b=p/ReIJR+9CWqO4vUF5tpgwQIRmVx32muaqv8TrV4+HdT+n3k7hIc7x340Q8tO0KYDTb0Yc
	7Bs8/rYv36EDWUBA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Alexander Potapenko <glider@google.com>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>, Marco Elver <elver@google.com>,
	Bradley Morgan <brads@mainlining.org>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Clark Williams <clrkwllms@kernel.org>,
	linux-rt-devel@lists.linux.dev, kasan-dev@googlegroups.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 5/6] sched/core: Pause KCOV in try_to_wake_up()
Message-ID: <20261218134425.YxiU2oua@linutronix.de>
References: <20261107131710.89264-1-kmehltretter@gmail.com>
 <20261107131710.89264-6-kmehltretter@gmail.com>
 <CAG_fn=XViAi0zWayELdXeYCSCMZmGC3KwPUsPxArxN5QZ0bP-g@mail.gmail.com>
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
In-Reply-To: <CAG_fn=XViAi0zWayELdXeYCSCMZmGC3KwPUsPxArxN5QZ0bP-g@mail.gmail.com>

On 2026-12-18 14:40:00 [+0100], Alexander Potapenko wrote:
> > During task-context wakeups such as a pipe write waking a reader, these
> > helpers record coverage that depends on the target task and runqueue
> > state into the waking task. Before commit feb5c9a2447a ("softirq:
> > Preserve interrupt context on return from interrupt"), the IRQ-exit
> > ktimersd wakeup under PREEMPT_RT also ran in task context and failed
> 
> Nit: I couldn't find references to ktimersd in the code, was it renamed?

kernel/softirq.c:       .thread_comm            = "ktimers/%u",

Sebastian
