Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408590;
	b=MwyZsxVQjsliPdEX1mm7Qpoonb+4+DZewjBL/1ZBfdnrSdqtxUNMs7RgtAlSAgtuUqCo
	 43ZDeBChUUy5KhZFtVobwsAprqw8JfBQahw4vmefvM+BBfwgN7t4mjjt7aq/p9GpwsmVb
	 HgmRuGmnAfLDe0XqYWUJnBLePAPbKZWoJ9HY4P+yhEc7xIcjXTA1Xl1VP6WraLDFnOSeZ
	 rx9Qs5KRi0Dk8Zka2wIb+N7QXeKxbcAeu2eRXImk8rpe2GBpoKIBJrNxFa77BZSuKyay7
	 j16DTCuqKO7E5+CH2K1ZvhwyNdScAD1B3nxXmvRsyNKtHdq+Q0iK5BWOKqbUORD8rbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408590;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=lkvLquyqzfisl+Bn9mfolN+9URUY1kXzjN/r+CLzy7M=;
	b=sGc4GC0bl/e85KlSzW96VjACZlgOkF23mhy7F4NsF39TEkzRYPkltEXKKl76RjxxaxML
	 ZwnZ2P67AYKNc0PXum7ytANrKvWiDX1L7OY4nd22uSvRYrtjYPWtYvN+t7xtGJTkXjD8w
	 gPs41Y4GVg3mFbaUgtjqKKii8HOZCzkJAnce3cW7N4PZd+MZZLJ9jDL9OXw6F5/ZRlU/m
	 kS8oQyRcbqOA4kEW2tT4g5pP4qOBnDwoJACFU638GPqPdXy9XotSsaenMGoan/qhc9f9G
	 rvFaMRFofNlC3AAC7ZPJ60ndITYst906TCWFAm1mdfOiuBNrGb7nvIreVVGHYkctgHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nYvvm1dc;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=k88TaVv5;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A253606A322
	for <linux-rt-devel@lists.linux.dev>; Fri,  4 Dec 2026 18:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A253606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nYvvm1dc;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=k88TaVv5
Date: Fri, 4 Dec 2026 19:23:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796408587;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lkvLquyqzfisl+Bn9mfolN+9URUY1kXzjN/r+CLzy7M=;
	b=nYvvm1dckIZ+I3k6iJ6lCDoHWqCemmVJwVWrzkApiz7saTkk+aAfoYWQFCitLipa2KMl0T
	1oUD0KeQHPPutbK3IRHPCQs46pxnwRkEqDn1fzi8LHD3zcCqlF8A1RvaDjYV+fkNZluvfT
	Nsxx3RqzUS2ELHk40lHXKsFVcP3zfXY6NxyBhi7iy+rDQhBtHOUCOarWRLblkAqONCZPjt
	pBiM/83lvGNfP9Ms4wIAu7Xjs+ePNEcHBwm9wC9FgEh40mgTlaDQQzCUMInRw2pzRf94JD
	IAM0+T7eGBRWJbGEuMDgxx3rHTN0RUIBtiRzf5YLW+XjKNrk9ioHAOTbMhna6w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796408587;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lkvLquyqzfisl+Bn9mfolN+9URUY1kXzjN/r+CLzy7M=;
	b=k88TaVv5C7mvd8Kgy2VL174q9Xu3IA/YW7x82NL9IfcU86s8wDB1A0DcQ/3AcJCB7qGDRE
	5KOJYav9INqYsuBw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Peter Zijlstra <peterz@infradead.org>, juri.lelli@redhat.com,
	mingo@redhat.com, vincent.guittot@linaro.org, tglx@kernel.org,
	anna-maria@linutronix.de, frederic@kernel.org, will@kernel.org,
	boqun@kernel.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
	kprateek.nayak@amd.com, luca.abeni@santannapisa.it,
	tommaso.cucinotta@gmail.com, mathieu.poirier@linaro.org,
	longman@redhat.com, ridong.chen@linux.dev, tj@kernel.org,
	hannes@cmpxchg.org, mkoutny@suse.com, shuah@kernel.org,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v14 01/39] sched/deadline: Hold a reference on the
 deadline donor of a boosted task
Message-ID: <20261204182305.mcwMVU1F@linutronix.de>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com>
 <22d46c764dc269349e9d1cbb90c880d349974d2a.1796296313.git.mathieu.desnoyers@efficios.com>
 <20261204172648.GY2668804@noisy.programming.kicks-ass.net>
 <3de69426-43c6-4fd0-9f21-d87df7463e2e@efficios.com>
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
In-Reply-To: <3de69426-43c6-4fd0-9f21-d87df7463e2e@efficios.com>

On 2026-12-04 13:03:35 [-0500], Mathieu Desnoyers wrote:
> The planned next version will drop the WARN_ON_ONCE() and keep the

be aware that all printks with the RQ held can be deadly if the console
is not nbcon.

> Thanks,
> 
> Mathieu

Sebastian
