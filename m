Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051059;
	b=Yg8TryuKJnvH/GiW6QtM80zqsWo49rUZHuYNvEXZbKZ0lpR3jIMlY7N/rYvqUtMMs2DB
	 RJB4SXc2/xCE5ipL43Aqdt26ti+taB5/Uq7CrQpFBpGJ0/zH0si7GQomsg3gOZuQFbHSC
	 hVZVxGET5UVkM5/1AvtJ9c9UXaE0651rA4wJMzK/ivlW9GbfCE7Y1/5lvbFShvi9kZZhb
	 +DPriCgBqLaPUI13T6MWvt8rBujaKATh6Dgd20R34SzwbFXszk5BbeBXojhuHtBjCI0OK
	 p+i/OKGLB4pWfq4bWzzSza8IfOlHE6OsMQt0oFCCUdtW4v8WRpB1DF7gQ+n7Gi8VUSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051059;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=piBpSDOB89s4XQ22wgU3nnJUFnzHUwscHN3aiv51H7E=;
	b=w4m+B4yrN2bt9FnsO5iFOzEp+ETLx1ASqriVXqW9Tm4F/2mrNXX71mZblhG8mcrTcBSr
	 mKOV65cQD9JC4atiJhClILC3pmwOhXqUJyhFstQJ+Lohh4vNa8IRbA08b37ARbBeMRBwq
	 EFpB9lDftlYFxs9O0uMICNBjchjHQn9gjxv7uYNCdUaXAr4wWDuXS4PiqJUKLdS+8/Rdc
	 zcHYGzjsiBH+BGBEO1JnlQUiIViZX0BrLUSvIxXrmW1diOGpbJuW7vZcuniZXjYvb1TZs
	 /c1tYOKCeQGOfetOdGiDqR57m420PeQyWaaxH069Uf0ltVFMhQQG3Gh/F6Xy0EAr6gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=A0UH9m8c;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6Khufdum;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B770E606A332
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 15:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B770E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=A0UH9m8c;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6Khufdum
Date: Mon, 30 Nov 2026 16:04:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796051056;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=piBpSDOB89s4XQ22wgU3nnJUFnzHUwscHN3aiv51H7E=;
	b=A0UH9m8cWqRQD0peMPwdutxeyR4wF7ng2lyRzZoK3tSP9dDfoNnBWkXzJPbFV/pecFoook
	fWyjyVcOnACixJncYd9Unu0GQnXrUn6fC1h8vrmTyI+LtQyeMkhxuRwM3uLE6/t0T2VWyy
	KuSGjbE9/eJaOItyXMBY7+LnO9HXPQIaltFLYZdIyOqHPCI5BavO4bnhBMjG7aenuiGx/x
	TOKqAVYQK5jAKxKaBBe5wbvj5wKTx57MjB4gaKf1HtX6fqh/LfQZ3nFFMnRWi3YyP1cK8S
	KFYcSs5ZhxcURnIfJH/g3IENNCBqQ5xWzi8r2tDaLhFpkvofw4kgVVJQT9BKuQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796051056;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=piBpSDOB89s4XQ22wgU3nnJUFnzHUwscHN3aiv51H7E=;
	b=6KhufdumIBqfvnFSxR1NA/YS2TGhF2SR1TFPqTrHALXntz4XFfCSRc0qSpEEpPT0YiVADZ
	z72xUwh3NYKfDdCQ==
From: "Ahmed S. Darwish" <darwi@linutronix.de>
To: Zixin Wang <w1355457260@gmail.com>
Cc: linux-doc@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	bigeasy@linutronix.de, frederic@kernel.org,
	john.ogness@linutronix.de, clrkwllms@kernel.org,
	rostedt@goodmis.org, corbet@lwn.net, wagi@monom.org,
	atomlin@atomlin.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7] Documentation: real-time: Add runtime tuning guide
Message-ID: <aw2QbdKENwxOIu_L@lx-t490>
References: <20261126114102.615558-1-w1355457260@gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126114102.615558-1-w1355457260@gmail.com>

On Thu, 26 Nov 2026, Zixin Wang wrote:
>
> +``CONFIG_RCU_NOCB_CPU``
> +-------------------------
> +
> +:Expectation: allowed
> +:Severity: *info*
> +
> +Enable support for offloading RCU callback invocation from selected CPUs
> +to per-CPU ``rcuo`` kthreads.  Use it when RCU callback processing causes
> +jitter on CPUs dedicated to latency-sensitive tasks.  See
> +:ref:`real_time_rcu_offload` for the runtime parameters and
> +Documentation/admin-guide/cpu-isolation.rst for the isolation model.
> +

I think this should be 'expectation: enabled', with a severity low.

Then, integrators can have the freedom to use rcu_nocbs=, or not.

Thanks,
Ahmed
