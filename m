Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796243699;
	b=dNkrQiraVvJp5NRKIJvz0G79Wefk6afRoiwAsRjuVVcxBuRxJVkP7z+Xrb8o4NGVa3HU
	 PlFG3xl9PgMSb53MMWIhhy7cfO1ceuZeIamUxDCgNFTbrFtK5FENG6shwDsHa1U/VVuGa
	 lz5xjQDSFepDjgeZuRtXtT8AhkVOztv6ekyOMORXPOjri6bCiuhGH1ke94x17s6WUHwOv
	 pXYFOEBl4p1AC4rYawh/hpQ2LFFpUTYNMRo9ySK2wB8enN9/oK7j7wvZYaVWo6yYAw3po
	 tgic8IkjXWQY90DkvPrNxa+P8ikoshXW8SokJ5PcYbwLQqfe9AXQ3sobK2Gir1yVyDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=o9ALglt4b40bxzS7aeS+zsvQsrvtaEx4CjpYodY+CEQ=;
	b=mk2oSw1uxAJvA+33ipl1wglc15c02+RMu+mDcdw6JkohltrckmC5nHtrXbsQQrVtswza
	 7qERXjsNlMg2Goqh505hSUYU9lATe7YP+vmxOCI7bLse3AsRC2JQzpAb7dHy6vas5ik9o
	 nXjf80F21Nx6+LooHXEaQ8oBBpBPzaycLTdFqVHXESSUe5wyKLEdQSq5cyxHoUXRz7VbV
	 9gfi6n62XxJA8VmQMKDOGs/NmND7lKIah+aNFCvFwdjapFyx2DdSGdANUODIMnWW3VDie
	 mtK8i+tSv3fYDN7W9dwzf4Ivuit4aJQb5PydsLcJCNeLZdz046KxpUFbt3wWP+BmfbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVg5+ZI0;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6073D606A322
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 20:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6073D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVg5+ZI0
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6756bb1cso9054905e9.2
        for <linux-rt-devel@lists.linux.dev>; Wed, 02 Dec 2026 12:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796243698; x=1796848498; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o9ALglt4b40bxzS7aeS+zsvQsrvtaEx4CjpYodY+CEQ=;
        b=gVg5+ZI0pERLMFz5Me8oAtzof+48SmVk8MaAhNGVM4C3e66EspCBP0JLZ5rGhnsgn3
         RMJOZ8TgQbMLTQCl1GdQal+HpBZIBZg3eTGgdlsQEE1YCwrQZuyr9od6Goz0NTmcMsaz
         lcePr/KooD+QXSTzUzazoGcQYdOvXqSLMFL3rShjXl3+l1RoIDvRzWHekeV5A/zgF82n
         dc8KJEAREzHuWbzya8QDIosnnSbzk6dqDweeq4txnAOocg2uo+u3vgoeZZn5YnlQCCfk
         AI64qOvzydcNEKjL+J3ezwJgYsI0kPxEprS6JN+aLtvyvfq1oWK3qz6eIR9Z6g0mVXcQ
         RTYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796243698; x=1796848498;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o9ALglt4b40bxzS7aeS+zsvQsrvtaEx4CjpYodY+CEQ=;
        b=M4lYVoFxsvelRRArv6n3Rf6QfMqDBhYAuTsN4ebwQBHv+LmMRTIr+t0YzxPhZ6Y6Ak
         9/0pyOx5RSV64MvIvfwc1dYdivTbaU6TGGeZedEYMbL+7dHe7Srunh0+fZRpRu9S5Lfp
         TTwz97jDZ0tCgx9A9H7Dzpo1nlg4niMiuX52w6/wLcc+CdRVG7vLneT4ylOC/VXPOQRr
         AOMDuKVXHf855cP7N9UUoFDKP8+VaM/ktXwIU33XKs8/vsoAMUo9vvLAbEO7S5ZzyXOd
         ANtagGE+JPVKqZUZkkginctqvWczKw7Q7Ovs+tAYcaALD7PeWWeURS2tMzj2CHPQHIao
         9PuA==
X-Forwarded-Encrypted: i=1; AL+hErFkmMe9DxhhhUAq9zY25pIJwzkVUBw1N3bLGAOOmCo7YqD6H0SeFbmAVTxWiMIVnvAnGPIobQ+knKsJ+fk4iQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9zT/+aGt9rDQfmYqkwyIy3unMAyf0Avgm5IWpDTwoJjlTUHo9K
	SgO2+IuNlAA+i6ZEqLlTWLduVUKmg043oM5FPjoikcr6FfgczWHKPtOI
X-Gm-Gg: AZFdTZeseH5BCbsBlUDUuuYMT0NSaWIieucnauAWJxe5dKGFfMjoTm1wW2O2fRpkWhY
	M8r0NPEdj00ZQ2x4sPe2omq/1lgcB2o5/xjf8TtZMpJZCa23y+fUdu0zoG8itJ0+/pieqpzNyFh
	gWYAWEbApch8qzku1MEUUt634GmrVZaGq6JOjit7vQjV925tYtPiJ6I5tzvuuvf3w3aW7cKf8ks
	XWfYDbPoKkXVH956bOz7XfzxwmXDOEU851Jl0pcEFAgec3twM+OwSQHXohkP3GqIbwimDm5OKoG
	MDWZ0Qwg6uWo8fD0trwZz1Q5CjRR7pYzDCBbdpvzqr6z8k9Eqpd0ObQ430hgLOlg3Uat5tL+jUq
	BOVX8i9ylfVhkw2dFEohzI3fUzR94/mtzmdLDNnOIs1G2W0cXK9ixjVQQ5HWvHGqGOPmw7nvMlG
	f/oKnls5KhmbAn5qjG0RSE4MUHmmiO1QiCs6ncIrzJqRHugrf1U7geB6ceT/kZYA5ioVN69M4nV
	qpXXFWvjE8CmvnIPg2Hresc4mbktc9oAY1aJLnN7UvB+D0eZPZLNAm9wE7YJ6BXBK0P09d5Vs75
	0SYb7qDQqCvbSb0RvSUeqt4lB+2rWklfAPtgTySclS8+oJ3lx4lPXVY=
X-Received: by 2002:a5d:59c3:0:b0:491:2367:1dca with SMTP id ffacd0b85a97d-4cef750a9femr674620f8f.3.1796243696322;
        Wed, 02 Dec 2026 12:34:56 -0800 (PST)
Received: from scheduler.schedules ([85.100.65.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm46383350f8f.12.2026.12.02.12.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:34:55 -0800 (PST)
Date: Wed, 2 Dec 2026 23:34:52 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Peng Huang <penghuang@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [RFC PATCH v2 0/6] rwsem: priority boost for holders blocking
 high-priority waiters
Message-ID: <axB8mjCnXJpUhJXg@scheduler.schedules>
References: <20261201062738.1047159-1-penghuang@google.com>
 <aw8ixo21YMqkLQe9@scheduler.schedules>
 <20261201211018.41673-1-penghuang@google.com>
 <axA_8qPG-WBr9t0l@scheduler.schedules>
 <20261202174912.648822-1-penghuang@google.com>
 <axBeZylFHcLfAt1u@scheduler.schedules>
 <20261202200435.1156855-1-penghuang@google.com>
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
In-Reply-To: <20261202200435.1156855-1-penghuang@google.com>

On Wed, Dec 02, 2026 at 12:04:35PM -0800, Peng Huang wrote:
> On Wed, Dec 02, 2026 at 10:18:20PM +0300, Kayra Cizmeci wrote:
> > TB runs on TA's donation (weight) but TA doesn't pay anything
> > to make the donation. Normally on Proxy Exec, TA would pay the bill.
> > While here, TB does. TB is running early because TA wanted to run early,
> > and TA was waiting for it. If TA didn't waited TB there is no reason for
> > TB to run early. IMO, it doesn't makes sense that TA is the only one
> > demanding this, and TB is the one paying the bill.
> 
> Fair point, that's the main accounting difference from PE.
> 
> One way to look at it: in the kernel, rwsems protect shared metadata
> (mmap_lock, i_rwsem, etc.) rather than RPCs, so the work inside the
> critical section is almost always TB's own work (like a background
> MADV_COLD or /proc read), not work done for TA.  For short holds

Yeah, but the urgency of the work is coming from TA. It doesn't matter
whose work it is when we are doing the work early for TA. And we are not
demanding to do the work early, TA does.

> (within a slice), TB runs its own critical section early and pays back
> the lag when rescale_entity() restores its weight, much like rt_mutex
> PI bills the holder.  For longer holds, TB actually gets the higher
> share during the hold and only pays back up to its residual lag on
> unlock (bounded within its cgroup share under FAIR_GROUP_SCHED).
> 
> So TB isn't really penalized unfairly; the real trade-off is the flip
> side, that TA doesn't pay anything for bumping TB ahead of other
> runnable tasks.  If you have any ideas on how to account this back to TA
> (or bound it better) without hurting down_read()/up_read(), I'd love to
> hear them!

Well accounting it for TA would be similar to reimplementing Proxy Exec,
that is why I wanted to try to do this with Proxy Exec.

I'm gonna try to sleep now. (Not a big possibility tho, I drank more coffee and
tea than I should at this point)

Anyways...

Cheers,

Kayra
