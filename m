Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434083;
	b=wllvsVo3Za0f3jyRebbnZSATWgPm8B5lzfHgR0eFyD/a6fjvDnLzzGu6ybGxNsQNQHCv
	 EIq+XaVCKAv1Dp32hmxaftciTBCNmIO7VsaGhbXRU09qMhEfSL4930qDBuJhy2EfC4FVy
	 iQiNp9gR8xYLw/mz7Gc1dk+kuiOSUwxXVoFR5J9IPsanWhI0y61HgM2AK6xr1uj52v7yJ
	 T0uSggpIa01xcUyfWZPcD8uKfP51RXipEgoOrc25FtUPBI+ORkZxl3jwwR0E+JJcJjiOt
	 kzSqw9V+3x8GF4OhK9eKPyARfrsFK17K011oybO8q/bxliMfLTcke4bUeKrKht8zybA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434083;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=7fAT4DryuO/ylF9vhtwbnXqDP4PqYSWGbDNTVzOllaU=;
	b=bglrZVhLbiYxGYw853gsPh1ohINygD8xS0/FVKKO6uxfOzdVP4tF7WG+K+wi8V6mJwLf
	 W8MyUbER8pR9eFOVahHB3QYCdzRFWzeviwxADdrgXJlqyY1Zbt/JzP0BDTSbV/vZNlF/U
	 6JOqFjRRCo5Tgxx6Fsr18zHHP5+QD2o5h8u4rhzjPMA3JZr9XPs1Lzi5A+ooWtHFN1Vpl
	 cMRsQ/tkYa7mFBuXCVuJpWwhxMBD0ex1N6QRUgDfMw7IJu1Y4yxbz4FkiKPE8V9wQp6c+
	 r39Nnm6kGKbnRpp5z6HGrd5Bbz8P4LIVJMX+BxGe4fupz4DfObtxucdml86JZCreOfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bU0znrsM;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA401606A321
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 15:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA401606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bU0znrsM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797434081;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7fAT4DryuO/ylF9vhtwbnXqDP4PqYSWGbDNTVzOllaU=;
	b=bU0znrsMQDUy+TSIYPy4yFOb2vJW0icTKzKWBW/00Aq/L8d6El4fYQMmV80a7kqIqNG0mV
	9dzJbJwWyD3MIHX2Sja37GBPTJJv66UsxR3+mgxzye5/WP35/dclTcIAui8eZGYveRoSC+
	SHe9gXhAqojBL5bibHpAMC2CEWYgsVc=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-501-lRsoqnC2MciMPJG3fGrXQg-1; Wed, 16 Dec 2026 15:14:39 +0000
X-MC-Unique: lRsoqnC2MciMPJG3fGrXQg-1
X-Mimecast-MFC-AGG-ID: lRsoqnC2MciMPJG3fGrXQg_1797434078
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4e8c2910d1cso1350483f8f.2
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 07:14:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434078; x=1798038878;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7fAT4DryuO/ylF9vhtwbnXqDP4PqYSWGbDNTVzOllaU=;
        b=FXPI2FemiGlzWiDfwPOxP3QjaclwUIK/nl3zEVCiNbhkLphaxFgJNu1mobfh1B7ZDs
         uOx7c2EsQCNuqGPeiAs8XkIflvMGYtHLW7gT3uNdsbG+WDkLfwdn8NFD3uiirfFqaAfV
         GJkEWsVyAD00cNZgfjVt4nqIczNF0GITMWvCXvBjX7rHiG49S2MwGL8fXCd3mcChpIKw
         0oA/Y40FTgmGD7NkOVkxBqimDCLeBqRbm2ACaTDzTH1iW67nFvhUH3NFDGPAmIrDsu/U
         9LWLeoQPd3Qkz3wxD2tjn795zr/0cFAXckjUui/wBfXRWwWtMnO5hhhwc5rc+33T+ldP
         KF5g==
X-Forwarded-Encrypted: i=1; AL+hErGHQcNi5ylGelXYlS/K7qv6QyizHWuF7SkV5E+qBcr/hEdLk8HNsEnxm1Q8wnWDGExgUd//V8i8mdn3coFP3Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uFzlxxJ7nv1fFHW2W2dl5ImOkeYtMWNsLPjYgonBWZAGFt1Mj64
	hwO9qLQ7XQ+bWIwEvfW/4NCq2TF2cZ2KBhEjCFNine1QLnY6L2QIiGBZD+FufFX0eROR6HOBzjY
	nQVsYlIQfpp+1cr5pxK2JcODTxqRJGV++Z44NayNzIRS1qFbj6vmVmRbHwvBOlzy/BfdB
X-Gm-Gg: AZFdTZc+Ad8cw3ztMbLmYyY00+g+Yb1Cpdk9kzoCnv/1rfeW/XvAixHyAvAAsT3KTCb
	mnrkzy2eys9PequNSYLtQlE+5kBQhF+n5UbBEKBmokOvH1+63j2QS+ltsvYaDHdyjJc1bNcSZwW
	mqenaqZuR2elHSPoQZ6AgQxkIc2/GJuLgjuwTiFc6dh8uOnokHknge0cU8rl/FhR84YOW1cQ4QQ
	94bgPmBemMr1urdGClO7BkB2Dc+YvBo9K2Ec+3fAFH/JTlhObZ/WhqxNKABLC7hkDk9RRZU1Vlb
	4kU5lnIBWKTGTmC5ttlpUzfUtY5Mf0RWcWAhd/n63T66b6RP68dozYEuRT6Opf+dxXfHuLXnREO
	1fR+8uVdGErH+7QTbE+whv0nwzb8raKyUQSpPA1KtmWMKMBPwUL/7dPjDj8emOUyPzYzGSaGf3E
	YVnG+jRRhU4Qr0dw==
X-Received: by 2002:a05:6000:2911:b0:4aa:323a:d7b7 with SMTP id ffacd0b85a97d-4ea7f19e6fdmr5073100f8f.23.1797434078194;
        Wed, 16 Dec 2026 07:14:38 -0800 (PST)
X-Received: by 2002:a05:6000:2911:b0:4aa:323a:d7b7 with SMTP id ffacd0b85a97d-4ea7f19e6fdmr5073047f8f.23.1797434077817;
        Wed, 16 Dec 2026 07:14:37 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm6421118f8f.40.2026.12.16.07.14.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:14:37 -0800 (PST)
Date: Wed, 16 Dec 2026 16:14:34 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
	will@kernel.org, boqun@kernel.org, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
Subject: Re: [PATCH v16 00/58] sched/deadline: bandwidth accounting fixes and
 selftests
Message-ID: <ayKq2iHgQ2WNoImr@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: B8Mdw8LJxY8IdTXbzBlUu4ahD_TjVeU27UcjyAq9rf8_1797434078
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello,

Thanks a lot again for all this work!

On 14/12/26 09:44, Mathieu Desnoyers wrote:
> This is v16. It fixes bugs of SCHED_DEADLINE in 42 patches.

...

The first set of these fixes [1] went in by splitting it out of the
bigger series, and it is now in tip sched/core. I'd like to try the same
again: take out a part that is ready, or close, and get it merged
sooner, 1-10 plus 42 and 43 (the Xmas edition :). They are all fixes,
apply on tip sched/core as they are, and add about 330 lines.

From the reviews so far, for v17 of that part:
- 01: the walk change I proposed, pending Peter's view on how far we
  want to go with rtmutex changes before proxy execution.
- 03: lift the throttle instead of the refill, and the
  hrtimer_is_queued() check as a patch of its own.
- 09: the new version, which I'll look at again.
- 11: drop it here, it goes with your sysrq-n series.

It also needs its tests. Could you carve out of 29 and 49 a small test
patch with only the cases these fixes make pass? In my runs these fail
on tip and pass with the fixes: params_return_full,
return_running_new_params, wake_constrained_new_params,
server_write_vs_rebuild and the five reenter_*_in_gap cases.

The rest (12 onwards) has the design questions we are still discussing,
and can follow as its own series.

Peter, Ingo: would that first part work for you?

Thanks,
Juri

1 - https://lore.kernel.org/all/cover.1795115075.git.mathieu.desnoyers@efficios.com/
