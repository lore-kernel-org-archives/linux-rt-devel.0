Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353250;
	b=MH5ztBOREzY8C3gnsCNB6U/VzLy0/yDE/VvuVq2E6+ZddI0EqfIRG1DuxMIQFinONG6i
	 FJRgofiR2Xuk4gMFzlScz4eLrhAqmI4ynMC7NvE/FY2IqdTW6EP5fYysHq7vA1wSaUaZG
	 jlG/K8BngHe3kz9+GZlNb8/u0sN061nmxWZrI5wdVSU7Dax7JAUJfaKMMZXDemlUJdfXy
	 aP3sbUD4Ple2Ee4+LtQ7nTPwXeVRNhi4cfjS/IxOrO0eXhWjWQz4Hl7Ltg3grwPljgdsB
	 GDAiRss7Zsgn8kFyPfNHbhA2bX1vqqq7drUvzTHD9wlLFuimGuKnoH2Eb27UKWIXirQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353250;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=+YfzhdD8jOxr5VZAc4joV4hPz18KTvEK5qTZocMxNvA=;
	b=OB1vIajI5Hx09XhpV8vgerwlwwJWvLL07WKI8cse30ugrCoDTJ3iDJtl+k17hlx/1k6/
	 SxZ98aGU/YqYEGQSzhylVrLfnZfGFXLfmzEDLyptLpCsjThMejAsaMs51Tf2nsQjBNm9M
	 b7AtyKcAknlWf5iSRFF2dX0yX8u2XjsYyojAP+NUmNp4WpMLDxrufHikoChL/ZLdWG+EA
	 yEQU8sFU0AO0zkzWigKH9NISeOXCFhL0S/gq9yhqt7xwHZzyWwlLHKoYOUDMrLkjW7u6f
	 07GrwxzaroTxew4XAKJwaICasDYnBcMzafrNlEIU+4GTxWbhQs4RD37UnsqrTBN0ZEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Ge/DNv1r";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03B6606A321
	for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 16:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E03B6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ge/DNv1r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797353248;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+YfzhdD8jOxr5VZAc4joV4hPz18KTvEK5qTZocMxNvA=;
	b=Ge/DNv1r5HU29faHRyTqQOoz8Yubyw7hvq2Tg2fu1bQwDYAeWe07nKTU7EYRvRhcDkEa/j
	+pr3wglAqq6Kx2rh1sd8ibM9M48NKHZH1tp4pa+/wK86KPcYisWZ03Ie2/Qo1rc8fXpE7N
	+0NQMkg12UVwMkQsYGrU6zLJQHcSTpk=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-550-zbFICepOPfq8Hds3V5WieA-1; Tue, 15 Dec 2026 16:47:25 +0000
X-MC-Unique: zbFICepOPfq8Hds3V5WieA-1
X-Mimecast-MFC-AGG-ID: zbFICepOPfq8Hds3V5WieA_1797353244
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e0af48c18so785798f8f.2
        for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 08:47:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353244; x=1797958044;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+YfzhdD8jOxr5VZAc4joV4hPz18KTvEK5qTZocMxNvA=;
        b=U0+x8PfsUL6jWmcv0CWOUbsQYPML/VT6vFnc1a4gPid8YmuzYgPtv04vV4Oofk8DCb
         JjU8Md+AvTK8NKNf4roajnxyi4uA3mHiMplAz6983ARu0Re0jZbWYvymJoOtIATBKV0+
         sK2+VTqcYO451q30nCTWmSnHwBKQqDlFbYCf3dZrddSLHvgMdUeRjCIBooS0BCKgWpzt
         li2iGfXxAAIxOIXUqcVRm2pM9oFgjEkXzFDAa037Zve/vZ9Qaqk49n/5wt/77LvS3+Ky
         yy6CJdubPTzRmMIp0IyhhlJIoVOHA66Jojf69VndfScVoighgiVYk4yA2UH37LmQuiKi
         RhCw==
X-Forwarded-Encrypted: i=1; AL+hErGSepuM6Cimqr/wcMHBShVsDy1xclEBG7YCEtO7BJD/aUzQVvIYsU6oGkXJ9Bds9uW8iFvOYGv7I7LdnSka5Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHlbAd5sGfIjSe5eeZoyDkAwzfbUbsMNYAYf54iun8Oks0GMxsN
	bfJIGeibSz5urMpe662scZuYnQBQ/PUALiyIblNkuK82I6WZGUJFCv9mRDIhkFMxmbbt6X/fBDg
	xGGsA9yUYA025WMbJfzegToIj+qhGbNMjhadOrfb4t6Ko35ndQ83eh1BJoI2ozRUy2ifV
X-Gm-Gg: AZFdTZdyLTF8mINqDcgOW/QdPqoffAiHwUmzArR344JUQhBm1ZHa/6iSSM2hq6R2TrQ
	mARLnV/M5Fr2gdI6B7cd8Z/LTbvnNKHHmMm68UQrgAI1rduJRbErPDNJ4DI85A/3710L2Nn3W37
	q3h/7yBuhVU6nPcpoeuN6DS92TElG1ttPytI/1GyZuUW8v4YpsX/kMY8Heo9DnKzdCjGactLUO2
	kcXg4Zs9C+YpKGs5WfnMwjNMXsNGVUtQHf7j8RZQkNXNwBBwfowDcDsrMdFaeLmKpy/FzBrn/Ii
	ig+eY6rcuT5Vs/LvNPwzZDqiP5lgvirCictG/TZdeU7WSwaifT84dWYp0iEJszCVf/gbhEurzBj
	3Z6mHsddFjjrCEqlnAmOHAniIgD8vmMH1XPBPLYngkXVinlgVu2utQAyzcy/8GA5ygeKwwqfDDJ
	YaB/XsLgdKVi2jzA==
X-Received: by 2002:a05:6000:22c1:b0:4d1:6718:fe0 with SMTP id ffacd0b85a97d-4e5594a510bmr17186541f8f.12.1797353243852;
        Tue, 15 Dec 2026 08:47:23 -0800 (PST)
X-Received: by 2002:a05:6000:22c1:b0:4d1:6718:fe0 with SMTP id ffacd0b85a97d-4e5594a510bmr17186466f8f.12.1797353243409;
        Tue, 15 Dec 2026 08:47:23 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edca3b5sm4607706f8f.44.2026.12.15.08.47.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:47:22 -0800 (PST)
Date: Tue, 15 Dec 2026 17:47:19 +0100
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
Subject: Re: [PATCH v16 03/58] sched/deadline: Replenish a throttled task
 boosted while asleep
Message-ID: <ayFvF3WjBrPnx2mo@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <c6ffd05c6ca4b6bff30d147de25b0b923be7efa5.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <c6ffd05c6ca4b6bff30d147de25b0b923be7efa5.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: P0Judp43qxST7mUIU4wSeJsQNPIPSWvAw8ix1-TV0d8_1797353244
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> @@ -1346,6 +1346,14 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
>  	p = dl_task_of(dl_se);
>  	rq = task_rq_lock(p, &rf);
>  
> +	/*
> +	 * The timer was armed again while this handler waited for the rq
> +	 * lock: the task ran and was throttled again. A refill now would come
> +	 * before its next period. Leave the task to the new expiry.
> +	 */
> +	if (hrtimer_is_queued(timer))
> +		goto unlock;
> +

This looks right, but the race seems possible on tip already: a
boosted wakeup lifts the throttle while the handler waits for the rq
lock, then a deboost and a new throttle re-arm the timer, and the
handler refills the task early. Maybe a separate patch with its own
Fixes?

...

> @@ -1363,10 +1371,12 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
>  	}
>  
>  	/*
> -	 * The task might have been boosted by someone else and might be in the
> -	 * boosting/deboosting path, its not throttled.
> +	 * A boost overrides the throttle. enqueue_task_dl() lifts it when a
> +	 * boosted task is enqueued, so a queued task needs nothing here. A
> +	 * sleeping task can be boosted and deboosted before it wakes up.
> +	 * Nothing would lift its throttle then, so replenish it below.
>  	 */
> -	if (is_dl_boosted(dl_se))
> +	if (is_dl_boosted(dl_se) && task_on_rq_queued(p))
>  		goto unlock;

I wonder if we need a refill here. For a queued task, enqueue_task_dl()
handles the boost by lifting the throttle, nothing else. Could we do the
same for a sleeping one?

	if (is_dl_boosted(dl_se)) {
		if (!task_on_rq_queued(p))
			dl_se->dl_throttled = 0;
		goto unlock;
	}

The timer fires at the start of the next period, so the deadline has
passed by then. Whenever the task wakes up, boosted or not,
update_dl_entity() starts a new period with the right parameters, as
for any late wakeup. No refill from the donor's parameters while
asleep, so it would also take care of the overrun point already raised
on this patch?

Thanks,
Juri
