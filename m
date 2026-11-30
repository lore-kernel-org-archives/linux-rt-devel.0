Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057235;
	b=Zb5DjWULHtRSjVgpsN7L1o/7wC2LPuBUZaATpCt5I4abMjTPEhjsPxp0KEOhzvh26rs1
	 qtNt2b0u9Ym2cKxE/FbcC+4wa/4cFQiGq5xIO3Pi4I1KboPu6nqut8TH+oCCLN2o4uNJd
	 gIUlmVOOYCmzwHO5/S/oasTgtW0DZrOkYriytzxkHYhkGfpVeJ202LBhgWfnorYo7F5Zm
	 xDPjqsjQdWEcung06YCGRmVtF7S2Bf6BbAQCNXKclisDmA68nMS60b7OO9Y8OH8jFDgS1
	 3qWROeNVuY8YX+CLbY9BDti0g/hqqqig59wbnEJaJYoe8/PCl8M03y0PBhimdNbjcqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057235;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=R9N9YnOZFX984/dyxCOxd80P6hbJbsbMPxRdBzLvUdk=;
	b=wCLQF+IFef0jwWY7vk8Fc4bEg2lOQXsLUsdE8Vs/IeMmNt1MXczgSeqW3JofQMdzK9tC
	 Gx34A7PU3riJr70f+ud6ZB/qCE8mzmeoCZ/wUt0QFTK0czfpFPPGqb79Pq7ZPm5ZV5Hdl
	 VS9tdHKHSA+3nPizMLoiblAcTTWBXn0SHlEWAi3Jlf9hSP487b5lCnA60v8sBmHZkIOwX
	 goCAjyF71wXCyOzViV+CHFVt9Bp6+msHx/DU+HfUvvtOJcbZQ6Rl7PQhBHOxHEHUOeio7
	 gRT4mrN6SwV6dCF5Z+mn70iBofthgbJQyKQhWRlnUZ+eN/szmAMdIsQM9+YirqAcQHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BMnwP8dJ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CFC606A32F
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 16:47:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82CFC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BMnwP8dJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796057233;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=R9N9YnOZFX984/dyxCOxd80P6hbJbsbMPxRdBzLvUdk=;
	b=BMnwP8dJUd9xDcxJlouLagbQqBbhQ/q7Xs/FOOqH6tLEUf95E9sDngvwFwYhcPJkaMRcUw
	p31Nb36tp9Hb06kO8/ccVyePIlVlQ//QxfX+ajaocCle2ubVeON1fyJIZn7kk7b0DvKY38
	G2zQrCLDc/pVlrebohTqJvnKCZjqN0o=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-228-xXPQcGNdPzCS4QuzTi1Stg-1; Mon, 30 Nov 2026 16:47:10 +0000
X-MC-Unique: xXPQcGNdPzCS4QuzTi1Stg-1
X-Mimecast-MFC-AGG-ID: xXPQcGNdPzCS4QuzTi1Stg_1796057229
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a20e41008cso58378485e9.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 08:47:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057229; x=1796662029;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R9N9YnOZFX984/dyxCOxd80P6hbJbsbMPxRdBzLvUdk=;
        b=VzgfsTYRvlluFM/rUc9RNt1qU1k+mYyJwnT/N4zTxWb0Fb9ibOMB0ZuJfqIkWS00R5
         AdeKG6hqgSeuhP6XatIiYvH54XRDV3NwTdvd/5R3gtXsr4N+tOeo8Ig93HK4CDBlKPxo
         JgFZ9Xo9oTB7kE0b5j25LGDAdJw3Sk+El2mNYkOMNddbkQ+QJ+jfc39egn6IyYOLfHFX
         WE2qTlBCzIzbEy5orcO4HnyFGw1/J8UQKJ2BnCxPPguo5PDShrayI7FqUEbsWmJV6puZ
         dzx3yh2MhAIKbErGLgXe25vPxlhOB7KmaG7E9a/w2q+28TiI5QJHFNyTs6Di73dK5Nk4
         D9ag==
X-Forwarded-Encrypted: i=1; AL+hErEhYJyaR8zvL8meRMhqnJQ7/OO/S7oB0rlQIYgZNDpYBV9k4kR3TrmM4T/iQLm78/pYJZD8wHQi6rXjAyygnw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8MSeaz3g3p1MK3KhqTbB7t/L+1y6uzq9FNfgsaGrrRcNonhyvK
	Hp1pi4u5nUAVcwcUBUAjOHfhtpAaogQBSbrByeNIWK/wPFd+1djltG5huNjEjoHcQF0trMr32Px
	6ezwhNvWcBou8iwhwVKH/SOOfoLavqumor4X5h1DlT4+UjZ7xMrTaSyLw9+BSSAKMReNA
X-Gm-Gg: AZFdTZeZCJl05/cpuNcuMpjMP4okgT8qFOOePYObIq8ghL9py0r612U0L22MCjont2Z
	rYiUlq+wLvlA4waF98TMpec2F7zeyQTrIyCkiATGKrlXAJS69yGghztpnJO7bVG/3gFMps+iSnj
	wHL5C2egTQ1VgKgHPmXLDHSEt6vgU9+BGlxYC0fi/m+71nFfiDzNTx8k7ctod2fjJLfTIDwvF9O
	7sF07DLKGhtG56H4HStUUrEFT+BHdQ8EvrDyauuBDVAC+Q96tcaT42DfC8htO0lt9JbaS9LmQt/
	w/NCOlzgvpWllrTCDd6BoAmZMHwG9Htn2vGC9N/6J/96agOOVzyi84yuT2LauiN/+FhoqrjIafD
	f9c819rQ7olvEAjzmJrF3TpCxHxk1QzvrYNjQ+37x1KK5rSMyMY+3Ng+LXLxy45zB5rmh7dUR2p
	ZkwcNg
X-Received: by 2002:a05:600c:870b:b0:4bb:c3b3:13c3 with SMTP id 5b1f17b1804b1-4bbc3b31449mr84436635e9.32.1796057228860;
        Mon, 30 Nov 2026 08:47:08 -0800 (PST)
X-Received: by 2002:a05:600c:870b:b0:4bb:c3b3:13c3 with SMTP id 5b1f17b1804b1-4bbc3b31449mr84435985e9.32.1796057228439;
        Mon, 30 Nov 2026 08:47:08 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm802328665e9.2.2026.11.30.08.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:47:07 -0800 (PST)
Date: Mon, 30 Nov 2026 17:47:05 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, will@kernel.org, boqun@kernel.org,
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v12 25/43] sched/deadline: Count the 0-lag time from the
 next period
Message-ID: <aw2oiW0VDlbUiq7N@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
 <6d4923bb2cc2d45c2b06e81a9246a77bb9c60cab.1795771148.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <6d4923bb2cc2d45c2b06e81a9246a77bb9c60cab.1795771148.git.mathieu.desnoyers@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: lu3vYR9XAoLeP1CtNR00BZ9SRWVJETgzPrbeHKaus-4_1796057229
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello,

On 27/11/26 09:35, Mathieu Desnoyers wrote:

...

> Fix this by counting the 0-lag time from the next period, with
> dl_next_period(). Update the formula in
> Documentation/scheduler/sched-deadline.rst too.

...

> @@ -1756,7 +1764,7 @@ static inline void dl_check_constrained_dl(struct sched_dl_entity *dl_se)
>  {
>  	struct rq *rq = rq_of_dl_se(dl_se);
>  
> -	if (dl_time_before(dl_se->deadline, rq_clock(rq)) &&
> +	if (dl_se->deadline && dl_time_before(dl_se->deadline, rq_clock(rq)) &&
>  	    dl_time_before(rq_clock(rq), dl_next_period(dl_se))) {
>  		if (unlikely(is_dl_boosted(dl_se) || !start_dl_timer(dl_se)))
>  			return;

Nit: the patch also makes dl_check_constrained_dl() skip a task with no
period yet (deadline of 0), which could otherwise be taken for one in
its constrained gap right after boot. That isn't obvious from the code,
so maybe a comment before the check, something like

	/*
	 * A deadline of 0 means the task has no period yet: this enqueue
	 * starts one. Skip it, or the check below would see a deadline in
	 * the past and, while rq_clock is still below dl_period (right
	 * after boot), throttle the task until a next period computed
	 * from that 0.
	 */

and a sentence in the changelog?

Apart from that, this fix maybe should go at the top of the series so
that it can be picked up more easily?

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
