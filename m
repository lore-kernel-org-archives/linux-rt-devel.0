Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141126;
	b=Hjjkbtumja7SxJA92pjCsN1lW6EBYZ0lTRYgcYOvTHwWnV0V5RtKjkYPStxnynf+4QF1
	 L9iXByu9Wi0JXzyD6YRKmk9jKDcCflgpfJ8b3p/hrUeqaskXStRaFPIQUZN46KMHjZlWC
	 BHWE6SpHuHr2KKuJap9My/d7RyS41MyBpvZZHwsCDRNRtbssi4BI8OoONPOTACf1x3CbY
	 WkA64EVeTdkZitfo42s7RMvh/MiCX7OsncouRalVm58cUgeIDyOIGVw5ZFmou88KYCS/J
	 rA32lmi8DuJDqN0PVF47PHdgT86By3XDffz6MZL4HxedjrKvJfMic0/HZsTkt4WJG0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141126;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=yrB/r0GwKNdQaqOxPOZMy/g0dENDBkKsBqm+jgcNu8s=;
	b=FUX2pwC0czNndDmaRjZknVaSla6YtKb+YS6Nx+SZpkrjRQWGLhkM6IOBcIkuJ/UGKDRs
	 BS5ZvkqxWb09Fogs8QdbRjCC0N3ftuezAIs6gcBS7Dy3xlVnMWfSzMBgYmIfq35QRJolF
	 z0FduOBYGwRLr39JPnt/zkRoY6hyXWh8bwn09kRQOfzWOvBznBtx538K1iOKSPe/m3e4B
	 8MFJJJZCyWFYJMkbHBwfaOgO29DDyJA0Xl2w2yoDlzyj5EUzTCUQaRkC//w3PKRMnSmkk
	 MjXhw3huPvDTbTvJPNqXHkxr8xslf3K6p9ZK0BlJzNUVur0rSeiTsL4KS7A5EAzmt5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="c/ibv839";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bYJuogvv;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1153E606A31A
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 16:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1153E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=c/ibv839;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bYJuogvv
Date: Tue, 1 Dec 2026 17:05:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796141121;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yrB/r0GwKNdQaqOxPOZMy/g0dENDBkKsBqm+jgcNu8s=;
	b=c/ibv839fK6+uhIATbCjqjnNaXdcevwwkvMhUMAqqygZk4Iuy1Fzj7aCQ19L/sik1WcRq/
	VVs1F4uR6QfjPMXX9QnisBOm3WQwKyu4TCsTHbv1L9SQYjGe2WJd+9HyFqZ83U56YsSV56
	rKc528m0T4PwtzgGEjjJmwoKTSw7aXBivZCUae5aN/yZFnw+Tu6rb+mimQ+fg1jtDtGCoQ
	ZhQfGY1tLWwszdt4oG4cRZzMUFAn1R5HOvShLFf9KeKygyvgi5nHD+gvKDEkRXObZZ+ijZ
	hvcoJPOIc5x+5MpCceRe5EIIg90if2LtR9n8ag1Y/5t8rfzWx2M4y25E6aGYXg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796141121;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yrB/r0GwKNdQaqOxPOZMy/g0dENDBkKsBqm+jgcNu8s=;
	b=bYJuogvveRAYzOK5+DaS7GA6EyoXn6LqGg6kmP3sxy8nvPph9edG9p7Bd/imtn04ajj6u/
	VXIM751mV4sQmoBA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Andrea Parri <parri.andrea@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Steven Rostedt <rostedt@goodmis.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] irq_work: Fix use-after-free in irq_work_run_cpu() on
 PREEMPT_RT
Message-ID: <20261201160519.0NCaM2Ev@linutronix.de>
References: <20261130093411.5582-1-parri.andrea@gmail.com>
 <20261201080525.SHqAV1O5@linutronix.de>
 <20261201133039.7540-1-parri.andrea@gmail.com>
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
In-Reply-To: <20261201133039.7540-1-parri.andrea@gmail.com>

On 2026-12-01 14:30:38 [+0100], Andrea Parri wrote:
> On Tue, Dec 01, 2026 at 09:05:25AM +0100, Sebastian Andrzej Siewior wrote:
> > Do you think you can shrink the commit message to something
> > readable?
> 
> Sure, v2:

Thank you, seen it. After reading your patches I was at
	https://lore.kernel.org/all/20261201084138.4kc3M7Mp@linutronix.de/

and now I am thinking about removing the RCU requirement which would
also remove the requirement for the RCU read section here. I think. I
keep you posted.

> Thanks,
>   Andrea

Sebastian
