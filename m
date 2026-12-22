Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960229;
	b=k+kI5uq9oSODJOIaTBwoLE7lXjxQuEbdBsKYO76CELFZav9RFDwH5Gatoolxyavki9Ql
	 sS+GTATfyVbh4/B20emqGPcVOnvMsNJe2w7OQVSkDQEiNOulOEAzOHSzNkYOPqHJw93Rk
	 0MF8EOt8oECohMVbbCCTp0WHQ+slP1M6+7ABJNymesDZahhbkEmheV1H0gwYAjoQTaI9g
	 l2PWQbCPUpMVseUXODRvZUM8l8WgPC4My16m/PIcovMb0vEu0v+4Iw5Qu0Hk76WO3MJbk
	 oNkm/s9K1mdBU7/tV8LtnAySSCxrFvb1L1ln7ptVLG8eAPAAWfYyspgGBwmAlDNWrjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960229;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=F8I2W5Joj3wFpAUNNQVvfx8WNJ6yAdb5fV29Ro9a2qQ=;
	b=OQxDS/OuI9xOpYd/C3c55ehaTQrxRQlc4OSGFvwjlS6qj93a6rH76X7FUHECg6gMbQ7B
	 Q6AkGFlD8RP+1jKldTSvrmPPDRx9t1E9f4kEyGLBtMo0+lyUrm6veJi3YMCLAeAtYHSHM
	 72V/RIhQHC1xKzGcCFceOl67uE/fTMxWSwv4npRE1GBEg3gWs4fnfZYnUKw8dUaac43yK
	 jbGuWkdzxQ59FYheTzuHSSPMJzPRbqnOiyucYhRzc4ECySD2tJ40Hgha4cbu+JifRvbzF
	 g8Ho5/rg+0mdinHYcedTkYkHfuFmZOYJzDTapk8yYHvi11scUEx88m2DhQEwFH9oinw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=GWkTQlkC;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=yTxVLR8v;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11491606A336
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 17:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11491606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=GWkTQlkC;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=yTxVLR8v
Date: Tue, 22 Dec 2026 18:23:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797960227;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=F8I2W5Joj3wFpAUNNQVvfx8WNJ6yAdb5fV29Ro9a2qQ=;
	b=GWkTQlkCZMo8uKheuxCjO0lSMKEw0/O8nxtCEc1hSwW4Kpty6CkDljvtp97t5z0Ge5IrAp
	HN9eCOQOOJhQCRg0sGJfJ4tOCNFu9ErrAyqUUzXWRnMO50LDTAgwCH4WZOvDB0XoGCeqMK
	TNwwkGFf9+pucYJ1eTrrKnYIX3zmr+ygNNwjufBNsfsQg8ojez8ZP2CctC9L2FoZERfbQ8
	dXCw8uskvVz9Ikr3ZGVRAYYTxqoGNQK7rP2/J7jq956wVHDOKo4pHMw21JlewYbqz2675F
	84Kn4JQoMRgL6qymsjGJsnkFEFxklu/Js1LKQtorY5i3mW8DIybPsGjTKVWMkQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797960227;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=F8I2W5Joj3wFpAUNNQVvfx8WNJ6yAdb5fV29Ro9a2qQ=;
	b=yTxVLR8vQC/sA4pL+89hFhed3JrGG5BUo38rO03qn02x9c7J6jGAes+HCCEnP8gn7vB3pf
	5/IsnrrGp1jdi1Bg==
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
Message-ID: <20261222172345.e9wd-pl8@linutronix.de>
References: <61e7928eb0fd6d946528fd3d067e6a0446fd2b78.1796148059.git.cyyzero16@gmail.com>
 <ayW51e97LOUj2bL2@pavilion.home>
 <20261222084104.iyJ2x4-5@linutronix.de>
 <ayqr5O2W_lNdmbhN@localhost.localdomain>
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
In-Reply-To: <ayqr5O2W_lNdmbhN@localhost.localdomain>

On 2026-12-22 17:57:08 [+0100], Frederic Weisbecker wrote:
> > On PREEMPT_RT we don't have the same situation. Hard-IRQs are mostly
> > reduced to waking the IRQ-thread. This is accounted properly.
> > Soft-IRQs never run as piggy-back on a user-task. Soft-IRQs run either
> > at the end of the interrupt-thread or within ksofirqd/ktimers and
> > *never* within an actual user task. Soft-IRQ does not steal time from an
> > actual task that was on the CPU by chance.
> > 
> > Therefore I don't think this needs to be accounted somehow or we miss
> > something.
> 
> Ok but then timersd and IRQ threads need similar treatments.

Do we gain anything from it? On !RT means the task was not preemptible
and not doing its thing. On RT it does not mean that.
And what happens if networking as part of send() disables BH while
allocating a skb for the transfer?

> Thanks.
> 

Sebastian
