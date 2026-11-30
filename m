Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048742;
	b=xUDyIbxi8NHnpzieM+ORZjFyl1YZOaO/c+6j80QeIdBl/BDKYXsRGenIh37lO50V0oct
	 CJ9jqGbjwfSp64N4ubVC3i18jA68d3k9kA98vVrT8OgrTg5a2VNgZ2RqTJXPkjnqv0twP
	 5L8shnl5vxWNWb6HT9ZFqzjD/dZoDl4lfjfUp5k/04O8qMObmsabjPTp65sRwc2Oo3O9q
	 U9ZYUIBWHDY5JHQu4XhGhZkblHfs74no4DLftXZ8i3TamNjYWZz3xY6KlWfuyvP7dFSUq
	 wqB+wkbl2bBSeqHXfWy+qSVKoO+gE77MCDjcVp/3qeFMnCwCgSQB8PFQDs+lp4lWaig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048742;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=KrZf9GRZmwp570DiRDKnN4DzQosDGKLC6zkZw7L+484=;
	b=xnB8Zm/giswUfuIqPNcawGxIn3AywHIh36hRXtXMVZqi01/4ffC/MvpARmyR8KxnRpia
	 xqrjqPAwRh8je2vGo4yn1yxqjs+dkVhQtMb5OKJkeub300r4W96IaUGhCNLMsdMakPYZZ
	 na5bcgTcGL7OpgYKBXB9F3IWAkVqmUk/Q+FdOWrDXT0unHV+SnSyX8Z+1rz75T3PnlfYM
	 gJCrKg2buRTG9l2Dqdsbz1moSTuIq3xQ1x7n/+zO9ptPn4wSwCIKrrenhBDvH8Yh0/ufk
	 BIVTOeU/nrQ0ie44CzAMk5QnCzFlmOcPMzElKJwm8iVrr6s5bd/12Awf7FZCY0JSVUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e3P2DTaH;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C3A5606A327
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 14:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C3A5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e3P2DTaH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796048741;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KrZf9GRZmwp570DiRDKnN4DzQosDGKLC6zkZw7L+484=;
	b=e3P2DTaHu5z93RwJasOJhHj5REgtqHrmCeSpogWFu7fAY6XoUtqeARG2kS0QnfO8Bnn06H
	qD7xEIY+lr+5vI/wonR7RiNop9ccDN4DVQ3lvrghDDx8pQbkktCyQ6O05tQDqlDdHeYWpT
	ss3SsyZHu7s/feGE1hcVium1aFkpd/k=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-518-MRsRQlWINDCGPco0qIyaog-1; Mon, 30 Nov 2026 14:25:39 +0000
X-MC-Unique: MRsRQlWINDCGPco0qIyaog-1
X-Mimecast-MFC-AGG-ID: MRsRQlWINDCGPco0qIyaog_1796048738
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-492b5408dedso2157826f8f.3
        for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 06:25:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048738; x=1796653538;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KrZf9GRZmwp570DiRDKnN4DzQosDGKLC6zkZw7L+484=;
        b=1oxzcHSprT+brjurjpPxoY2WvFBcn2f2L53zLGg9E0FuE2ni/esiGvlXhzgu4PGfGL
         F4odv8ce4Xg9zqWZwRNHPD4KjWcnupJ+13wbzu/357PMOKPaUO3eLaKFnwlNUftPkgOG
         BB2iGxiqSYyyIK15wt+bQQOfv5c+ToaQZBx4xlzlrjLAxIYkF/6wKeQFsEPV7XfxCSk3
         gVELqhi+/CG/oGkzKbDaigQLrIoqZ0DM+FFJ8QHomgMsjX2gdHA2CQ2HZP0UmEVtZJiO
         T55kFmAq/XMGCJ9vQDNB4JMyvyYFqLb5dbWbna/7RCBIzPyyqDckik1Us+rgDvDAG9T2
         KOLw==
X-Forwarded-Encrypted: i=1; AL+hErHVKwXwPiWHn8+O6xfQz8HA2VtmylFIFmvjoZUjle6023n208fbGkedpLTM9HGgUuHkfcRnXFACX5uZDFcIeQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9/Ul+H5UJjchbSv4xCSvAD7VK463FHhBb8BI6encrArM1sdAdk
	izPjZhcsJAFaqkhfLFGQNgJewOrx/If5jLaOChuYTvwmZIh7WWuUwQKJ07QdyZxAv5yDJakTbY0
	0zCrefVEnjTVcVtHo+4/ALjpAigdgyqRxGzY2NU22kSC5c5leW1IEqxWzup8YZcYWrudG
X-Gm-Gg: AZFdTZdMwEWdipi7a9j5Xy2AQiteda0enZhyfae6LAU8CrfSFl0qbU6zmAZU86A5+PF
	3/fSScqhhEHKiTydC1+W4QFfCoCpeuStZXyl3aPJPEslp8yIKTzCWO85Je5mci0rzIGbqcoPrNh
	QT4SP9ujGCQEX17NxMabLol8ObldBepAKBeR707rBzU0BgL72HZwBhB7pecAq90fnx6/sz5E9uo
	m8BlwFsPVSimpJQ48bqh9loelJiPNDisORZ7FqoYHNG72tmW/mabIUqVaDvHLzGTtMvZ630Q2OH
	k43Cu5POaM6ETpKPmrDTmmQHYXHiKMosR6Pd5xroPkPVao9ejQJpHGkzuCK464xPX1oiz7mOVfT
	iCrsNhutLFGKl0nvDyi0jyCI6KFwZNwWUZ3V5kdOMfTFfSnXXArRbx2G1GctSQ1+TBwZy7QJNBI
	SWmlJH
X-Received: by 2002:a05:600c:3547:b0:4a2:a6e:80f5 with SMTP id 5b1f17b1804b1-4bb888098bfmr685936635e9.11.1796048738055;
        Mon, 30 Nov 2026 06:25:38 -0800 (PST)
X-Received: by 2002:a05:600c:3547:b0:4a2:a6e:80f5 with SMTP id 5b1f17b1804b1-4bb888098bfmr685935685e9.11.1796048737478;
        Mon, 30 Nov 2026 06:25:37 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm867667115e9.12.2026.11.30.06.25.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:25:36 -0800 (PST)
Date: Mon, 30 Nov 2026 15:25:34 +0100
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
Subject: Re: [PATCH v12 23/43] sched/deadline: Hold a reference on the
 deadline donor of a boosted task
Message-ID: <aw2HXlwi46s8dGIZ@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
 <fc9257df5e5f4a17ad017384f78ae7965f72baed.1795771148.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <fc9257df5e5f4a17ad017384f78ae7965f72baed.1795771148.git.mathieu.desnoyers@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: my6Lux1bC5ao_n8yDA_zyo6I--m7BG4tkcMnlcZE-wI_1796048738
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello,

On 27/11/26 09:35, Mathieu Desnoyers wrote:

...

> Fix this by holding a reference on the donor's task, for each task whose
> donor is another task. dl_set_donor() gives a task the donor of its top
> waiter. dl_clear_donor() ends the boost. Both move the reference. A
> late walk can still leave P on the parameters of an exited donor for a
> while. P now reads them from valid memory.

Thanks for implementing this. As far as I can see it covers all the
writers of pi_se, and it closes the use after free without needing the
two rtmutex patches before it.

...

> Cc: stable@vger.kernel.org # 6.16.x and older: 8671bad873eb: sched: Do not call __put_task_struct() on rt if pi_blocked_on is set
> Cc: stable@vger.kernel.org

Nit: the second line looks redundant. Also, tryget_task_struct() is only
there since v6.12, so older trees need something else on top of
8671bad873eb.

...

> +static inline void dl_set_donor(struct sched_dl_entity *dl_se,
> +				struct task_struct *pi_task)
> +{
> +	struct sched_dl_entity *pi_se;
> +
> +	for (;;) {
> +		pi_se = READ_ONCE(pi_task->dl.pi_se);
> +		if (pi_se == dl_se->pi_se)
> +			return;
> +		if (pi_se == dl_se ||
> +		    tryget_task_struct(container_of(pi_se, struct task_struct, dl)))
> +			break;
> +		/* Pairs with the ordering of refcount_dec_and_test(). */
> +		smp_rmb();
> +	}
> +	dl_replace_donor(dl_se, pi_se);
> +}

I convinced myself that this terminates: tryget can only fail once the
last reference on the donor is gone, which means the waiter dropped its
own. The waiter does that only in dl_replace_donor(), after storing the
new donor in its pi_se, so the re-read after the smp_rmb() finds a
newer pointer. And the rq lock keeps the old task_struct from being
freed meanwhile.

Still, this is an open-ended loop with the rq lock and the pi_lock held
and interrupts disabled, and it ends only as long as every writer of
pi_se that points it at another task holds a reference on that task. We
have a few of them already and later patches rework this code. If one of
them ever gets it wrong we spin here forever, with nothing telling us
why.

Would it make sense to give up after a few tries, warn, and fall back to
the top waiter itself? It is blocked, so it cannot go away, and a waiter
with no parameters of its own is what "sched/deadline: Do not replenish
a boost from cleared parameters" already handles. The boost is then less
accurate in a case that should never happen, which looks better to me
than a silent lockup. Giving up also puts a hard limit on the time spent
here with interrupts off.

One more thing. Since this fixes a use after free and seems to stand on
its own, can we move it ahead of the rest of the series?

Thanks,
Juri
