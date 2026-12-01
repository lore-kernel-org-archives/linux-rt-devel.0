Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112331;
	b=DGwY3HHjfXJHsdNSZhW06Yh2X3TF+dzYz51XdZf5KzkPZtL4JpgrZLL7jn1mjOD45oof
	 E7836tOUGZcNy9z9PupiIPwV5ri+cfn34/K2/OU1ZPVm7udA9XGSJz9Drn4qK+TNU0vGp
	 h6KZRU2ZlpOyCpOdgPqag1OpSMyyPDp1lzvk77gOBBPn6dF/bxCP6eePdjmqXIs7zMORS
	 vxYak3EWpeXXPjhX5n8F+jwGkc6pp8naewotLu8OFz3DGqNBCwxsB0lKT/OnxBtLmtN73
	 ejogwcRTaANaQnwe6mOeoeF+mOlyB1js907ip4Qqm84NDYo9wKTvkUsak5BsNRxVu/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112331;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ZjqF5yl06R8Dsmj+od0vuF4vFyrqMxwReTdFTvZbk3c=;
	b=nBcngcLdFGTCtIkl9BISNNFKWuZmzv1dGqQcSKGL3iS1NMXbzsn/lxjflJ1dFm4WywHj
	 qsKlzjnkb/5cpyTVglfSAuEYNY2oFoogKsqvLW0fNh5xTZgtblSudpW3+j8KcDd3WdD7n
	 WzQc3VsOWJLsLtLA77PiEkQeagakMO/CoF8GA9MSxsduFvNDXSPffj5aEHmDTIQfQ59oX
	 TwNSXEeeiOq2fz8yQkJUgfl7mIrrFKQTaVNj9BVuqS3moIM3XOV1IjpSS2Ek+wDzDGfMj
	 tAAUsIjmD8Laqop0FCJWLm9XB7mgZcII/cK+i02e9P2EgVoLdh6dG4iupBiXNV8ndSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MSlGVxwQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PHOk6Vjf;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9406606A325
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 08:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9406606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MSlGVxwQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PHOk6Vjf
Date: Tue, 1 Dec 2026 09:05:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796112327;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZjqF5yl06R8Dsmj+od0vuF4vFyrqMxwReTdFTvZbk3c=;
	b=MSlGVxwQniBi4BBBbUsMib2cFkzco7Q1nPUWRw125YfGhRYhbBstjcrKwIHryevTiovkG7
	FOoMuHjZdSqSR8zW4Mz+EZyB8UoY9AUX3oPhnCC2swjU0blqnY+nXgf111UG5Tmwz2rB6O
	oPj5R3gGWuO+d+OLCRBtDx8/oyHAUSMCNqc+n9OxZvTWfRHEmxehFsvoA3nPp2rpIQLB1S
	aNC/h4s+tegPt5JV1VGmFfv38ZGW2wpU/ECeRCnA/4XqkRcvV7ge6B0dwlk59yNABY0Bn7
	sF//j3ua9zMErziEEe7t0E5d/sE/IwW9Vd1iG7So9zYsryzxblKJaX8jUNiNRQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796112327;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZjqF5yl06R8Dsmj+od0vuF4vFyrqMxwReTdFTvZbk3c=;
	b=PHOk6VjfKcTh548hzCY2cDG0UvKn5VrAAoUQcajLv2ilPxsnUvcWv5MhxTnVGELFAMjN/Z
	ZSdz/jw6GtaBZKDA==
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
Message-ID: <20261201080525.SHqAV1O5@linutronix.de>
References: <20261130093411.5582-1-parri.andrea@gmail.com>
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
In-Reply-To: <20261130093411.5582-1-parri.andrea@gmail.com>

On 2026-11-30 10:34:10 [+0100], Andrea Parri wrote:
> On PREEMPT_RT, irq_work_sync() on a !IRQ_WORK_HARD_IRQ item waits for
> IRQ_WORK_BUSY to clear and then calls synchronize_rcu(), because
=E2=80=A6
> Sashiko reported this on v1 of the series [1] and Sebastian acknowledged
> it [2], but the patch was applied unchanged.

Yeah. I sort was thinking to lift the restriction somehow but didn't so
far. Do you think you can shrink the commit message to something
readable?
The sense itself makes sense.

> diff --git a/kernel/irq_work.c b/kernel/irq_work.c
> index 73eabcbdcd50c..121f604569d17 100644
> --- a/kernel/irq_work.c
> +++ b/kernel/irq_work.c
> @@ -271,6 +271,7 @@ void irq_work_run_cpu(unsigned int cpu)
>  	if (!IS_ENABLED(CONFIG_PREEMPT_RT))
>  		return;
> =20
> +	guard(rcu)();
>  	irq_work_run_list(per_cpu_ptr(&lazy_list, cpu));
>  }
> =20

Sebastian
