Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345682;
	b=npKxkrAyiLol30V0EpXQ8iAjJGV7mfR7BnZWUkDok91+VldSOoIfgwJEDNhutTb4EGs6
	 Hzr6sEA7Uil9p8jSUO2chJ1UpjomzsVcQu4aMr9R/lQQy65vFCRPDweMyplZ+CGDwRVr/
	 NByf8XkIY9miVdjEEwgrPgFH1t+xf6PA18ob8m9yl8uuumy8pASeadprjZt/CFhIHycyU
	 i3hbf+NHlwb95yUxUkR3qPShOdOPYhIDVKA/Xal79ScSvlK8vDkBJkMbOaGNeTTV4AV57
	 Yf3lzCPPzfZxJ2mlJDyR7MTeVRKP9aS8JtPWr0Kzf7p2QHUsgWrxUHYGatBOkJekpGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345682;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=VqlXxP+OspdZOQ2R0ClqEm2iknXapB9Ao6y9FhiKTUQ=;
	b=g7tOZ6Ye05G0TxoWSch1ralapVbdLu5N5rz0hgAmtVjFy8XyIHQMccmFLXyVnixRP7RT
	 51Am8d8+68KZkeFyvw73F15z+64Ztz0EXeStTb+1slo9E0BFSJ9DourE1mLk6pzEdYIqn
	 IhzEWm/kkqzL0OARQRV23iJKbihjyOmhgM3B9qabbHBEgmxe8HOJ6qADyyoAWexE2Ogle
	 OpghTxGKKzTAf4Clr2RLa+MeNj+IlWph9jS5irs6SEX7rfzd9ParlfxXAdRGa07K87zJ3
	 YK++6Tff131VGt5isuGv46yC1PLX3fhtuvgXh9hAEuaL1Y3bvfTnGSuU4wHgl43axVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AZAd6taC;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 786DE606A32D
	for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 14:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 786DE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AZAd6taC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797345680;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VqlXxP+OspdZOQ2R0ClqEm2iknXapB9Ao6y9FhiKTUQ=;
	b=AZAd6taC9qVMhasNal7KyZdvwlI8tA2WqfYUnrCeoxMPOCTVQOnT3Ci7UzwdCwW+ckQPUP
	PimKAiib3YLrhEPvS3xzx0Tb1sdT4T91zo6gG7/Y/FRuoKcRg5RohQaPJXLSX8I2HbrrrQ
	/nfxiEXSfF291xgjnxW+yqAW+63MnSg=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-12-NnRMPOZwOrqPQiumK5vDLg-1; Tue, 15 Dec 2026 14:41:15 +0000
X-MC-Unique: NnRMPOZwOrqPQiumK5vDLg-1
X-Mimecast-MFC-AGG-ID: NnRMPOZwOrqPQiumK5vDLg_1797345673
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4e8c2910d1cso543052f8f.2
        for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 06:41:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345673; x=1797950473;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VqlXxP+OspdZOQ2R0ClqEm2iknXapB9Ao6y9FhiKTUQ=;
        b=OAbSI3Xmrp2c6bgP5P+3+cQbkwgrcvyHEBWBdZq9cH3XKOMpUiuHzUIzTfzSIF0V4o
         5DrMzNZ63oDwv/3u71eATRmeqsn3d3Gls6UO4AvatlHYDG1RoZK0DehUmLXEIplP3Q5B
         kRrhh9U1E3ldfaEig0jw7/F5vFF1A0vu5hXntXt5CALhLkDR1NWapkkUrevA56LH2bAm
         uG43bWQvLyVX/7V05WigIsaBWH8H5iNj5thUMk4+FyvENEL7L6PIKoX2eDx/TlCztO6q
         IdAqQoh+nZbn7TAWqi3YrCvS92XGOb9G2NovWULBVVychxu9NPMtBNBvtDnSiNgLL7am
         D2Gw==
X-Forwarded-Encrypted: i=1; AL+hErEvNuKLSe6yajQ4FqdPOzlez3opNwQjktJte0eU2pkzzo3z0kLnKcFdN2GfGQPAV9Jf70A3ygOHuCEV0aP4Sg==@lists.linux.dev
X-Gm-Message-State: AB4q+uH/8UnjoDaSkAs6loe/QaXEKPlbqDvthH634YVPddHmjXItxhNt
	T2XmoBxOcw26GhVFBCTyQ6FT1c9+kWyb6vn4GyNs0bNHSkNA9mxzuQoRMVuwYfg/6m6gTbe+ny5
	rO8CqZ+Qsw3meYQ4UjFBEX6WXJGXxheW148hi6bYZUW6PlflxcrkfqVzMEBtNiqTUsQjN
X-Gm-Gg: AZFdTZcM9t8vxn67bZtzT5Oq1Y/3HdAm5qiXf5oloP7w3ELmAzLgeaSi2D4CI9CTjls
	7asolqkmPFOGSWjsuaaC9Ksma/VRs0BGEnZmd8OS78SFOuj9txJILPZkXTqqZL3JzWOtIEOIeNc
	/SYKwDn8hHV+1X6d8gh0im12hVMierkSLd7P6ZUL0ImPeHUPpfnrI4y51GMHl8efi/k77+mXQuF
	zJVvABYUpwh13ZuoSU5ZJL99YR+2J9i8R9xrvqSKfVAN6q+kRTm0OGNCtxIfLfUYvE5GbfZ58Ac
	afLX1ypR4DlH8RyNH3dB8L8BNzRDEJ5TZyqSFYP0kpCij3onVScWJT27dzS7zd6tcm9eJM3NGYO
	aCn1L9190u/CTmK/zoq5J3yK5H9cm/zjNTRmDM6QTABtVDah3u4aCcvDHZqot3oUozJMQX5SQ1I
	cFnnYfBM/LVmEyZg==
X-Received: by 2002:adf:e006:0:20b0:4e4:203:5ab2 with SMTP id ffacd0b85a97d-4e55aca4e03mr12885158f8f.51.1797345672688;
        Tue, 15 Dec 2026 06:41:12 -0800 (PST)
X-Received: by 2002:adf:e006:0:20b0:4e4:203:5ab2 with SMTP id ffacd0b85a97d-4e55aca4e03mr12885105f8f.51.1797345672176;
        Tue, 15 Dec 2026 06:41:12 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fde7sm4123274f8f.7.2026.12.15.06.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:41:11 -0800 (PST)
Date: Tue, 15 Dec 2026 15:41:08 +0100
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
Subject: Re: [PATCH v16 02/58] sched/deadline: Hold a reference on the
 deadline donor of a boosted task
Message-ID: <ayFRhPKS_LTS0dRm@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <bc7a9cfb2d6661aac7873435e2377f0f8096603c.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <bc7a9cfb2d6661aac7873435e2377f0f8096603c.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: CfMgg_pIw9DCCdimOmDLlAzx3freMNKsFSljtivK4EA_1797345673
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:
> A task boosted by a SCHED_DEADLINE waiter runs on the parameters of a
> donor, dl.pi_se. The top waiter can be a boosted SCHED_OTHER task,
> with no deadline parameters of its own. So
> commit 2279f540ea7d ("sched/deadline: Fix priority inheritance with
> multiple scheduling classes") made rt_mutex_setprio() copy the donor
> of the top waiter to the owner. Each owner along a chain then points
> at the deadline task at its head.
> 
> rt_mutex_setprio() keeps the top waiter as a plain pointer, because a
> blocked task cannot exit. The donor further up the chain can exit. An
> owner keeps its donor until a chain walk reaches it, and that walk can
> be preempted.
> 
> M, O and P are SCHED_OTHER tasks. W is a SCHED_DEADLINE task. L1, L2
> and L3 are rt_mutexes, such as PI futexes. A task points to the lock
> it waits on, and a lock points to its owner. At the start, M, O and P
> run on the parameters of W:
> 
>     W --> L1 --> M --> L2 --> O --> L3 --> P
> 
> Then:
> 
>   P                   M                         W
> 
>                       times out on L2
>                         O deboosted
>                         walk from O: preempted
>                                                 times out on L1
>                                                   M not blocked: no walk
>                                                 exits
>   runs out of runtime
>     replenish_dl_entity() reads P->dl.pi_se:
>       W's freed task_struct
> 
> P would read freed memory until the walk of M reaches it. If the memory
> was reused, P would run on whatever values it holds. By reading, it
> could run before every deadline task of its CPU, with no limit. Only W
> needs CAP_SYS_NICE. The FUTEX_LOCK_PI calls with a timeout need no
> privilege.
> 
> KASAN reported this use after free through the case which "rtmutex:
> Pass a deadline donor change down the chain" fixes. The preempted walk
> was found by reading. No test covers it.
> 
> Fix this by holding a reference on the donor, for each task whose
> donor is another task. P can still run on the parameters of an exited
> W, but they stay readable. Once they are cleared, replenish_dl_entity()
> gives P a deadline of now and no runtime. It already does so for a
> donor which left the class.
> 
> The comment of dl_set_donor() explains its lockless read of the donor,
> its bound of 8 tries, and its fallback when they all fail. In that
> fallback, a task can run with a deadline of now, ahead of the deadline
> tasks of its CPU. This lasts until the walk of the CPU which changed
> the donor reaches the task.
> 
> Stable trees need these with this patch:
> - "rtmutex: Pass a deadline donor change down the chain".
> - Before v6.17: 8671bad873eb, named in the Cc: stable tag. From it on,
>   put_task_struct() frees every task through call_rcu(), and
>   dl_set_donor() relies on it.
> - Before v6.12: tryget_task_struct(), added by
>   commit a8532fac7b5d ("sched_ext: TASK_DEAD tasks must be switched
>   into SCX on ops_enable"). Only that helper is needed.
> 
> Fixes: 2279f540ea7d ("sched/deadline: Fix priority inheritance with multiple scheduling classes")
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: stable@vger.kernel.org # 6.16.x and older: 8671bad873eb: sched: Do not call __put_task_struct() on rt if pi_blocked_on is set
> ---

The changes since v13 look good to me: no WARN after DL_DONOR_TRIES
(as Peter asked), the narrower fallback, and the old donor now put
after the rq lock is released.

Nit, not blocking: I found the comment above dl_set_donor() hard to
follow. Maybe start from the big picture and then go into the details?
Something like:

/*
 * Make the deadline donor of @pi_task the donor of @dl_se, and hold a
 * reference on it: a preempted chain walk can reach @dl_se after the
 * donor stopped waiting and exited.
 *
 * pi_task->dl.pi_se is read without @pi_task's locks, so another CPU
 * can replace it and put the last reference on the old donor. That CPU
 * stores the new donor first, so if tryget_task_struct() fails, read
 * pi_se again. The rq lock holds off the RCU grace period, so the old
 * task_struct stays readable meanwhile.
 *
 * Interrupts are off, so give up after DL_DONOR_TRIES reads. This is
 * safe: the CPU that changed the donor also walks the chain, and that
 * walk will set the donor of @dl_se.
 *
 * Until then, if @dl_se is already boosted, it keeps its old donor.
 * If it is not, it needs one now (enqueue_task_dl() would not queue a
 * non-deadline task without it), so use @pi_task: it is blocked on the
 * lock and cannot exit.
 *
 * That gives @dl_se the parameters of @pi_task itself, not those of its
 * donor. If @pi_task is not a deadline task (it is only boosted), they
 * are all zero, and replenish_dl_entity() handles it as a donor that
 * left the class: the task of @dl_se gets a deadline of now, and runs
 * ahead of the deadline tasks on its CPU until the walk fixes it.
 *
 * Called with the rq lock and the task's pi_lock held. Returns the old
 * donor, to be put after the rq lock is released.
 */

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
