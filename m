Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429043;
	b=pIPbHSQqsnoLegiQwD4/nMEpOJYHgfEhpXlYCKSGMwe3J8Fyf/DwJP6dK89TA7jHUD/H
	 uqK/x3kmFVXp969fBM034U3mfcGtYKuWcGdxyA4soZxB07EwLAKqZ2WzuEIlSQL4DRpvb
	 wjR9TyWm2JlDGpRFnbGYFs9i0DjTb+Obe619CD3r1r28ytTDEBVjb03bMikfkDGOkVt6+
	 9Gqqo+wEGk8YkbIhwH1tpK39XYt5QQUP33YJxcVrN/Ra8o7bABKWXE5sHzHxlD9/s1u1T
	 hVhRDxYQKGV/+3t2QPgVYXVsqncUHRjzIcTJvUk1bHAHwQECAs7fuA/1Mm0ChcnCQIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429043;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=8BaTL3SS49nWWV+lhH/PLls6bmIo4qXJ2jYhL0iCzXs=;
	b=jRklSQWY/GY1OrGtGfPNEAJwN6BPBkXKzix3Kd0yeXPjB0J2rlyiE9zmdcXDoX3Vi88D
	 zLgiVQJxY3s/ZION6aKk1ef2zWUZbIhMbJHg3pJFIi1B4lvrDEcmgCYVi+/hMlO3KvSZU
	 K8OC3GCAt1VngnX+uBHcN1M21/3t4AczfcLxipY9jS2E01W49MS/kSXzyjH/rq9oLaFzj
	 1Ac8AJSFcXS7ETs/Xftwz3D8hgZ5AhlzWNFFGHzeJF1+xBUELaiN0hK83+SA2BNmvB4yx
	 CUvUXwTn/r8oKCSFpwyEoLI2rmbqBUFOxMLmoU0R8MxQpFs/4NsygpW4uAKMHDcoJ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fH8Y0ExX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF237606A32C
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 13:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF237606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fH8Y0ExX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797429041;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8BaTL3SS49nWWV+lhH/PLls6bmIo4qXJ2jYhL0iCzXs=;
	b=fH8Y0ExXEAjSx1YTtD+aBh9Jjvsrmcmd4Pe/yuRqVnAjnfOn+SinnplDm68+vK+Z7zXvnD
	BwHlUJeFnHg5IlN7V/lxFuO8kTKT7YAqzdr/JhmOTtVOf3aTddQ3iNVXw0YRhPU5bLwAsI
	ge3uWiAIrpDXeE/PXbLmX01qdHsowcM=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-671-mWJDJJqwMWe0GHtEhUbsIw-1; Wed, 16 Dec 2026 13:50:40 +0000
X-MC-Unique: mWJDJJqwMWe0GHtEhUbsIw-1
X-Mimecast-MFC-AGG-ID: mWJDJJqwMWe0GHtEhUbsIw_1797429039
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bd8f9a9742so9296745e9.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 05:50:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429039; x=1798033839;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8BaTL3SS49nWWV+lhH/PLls6bmIo4qXJ2jYhL0iCzXs=;
        b=uhUQxmn7obDCQoPJ6Rq3ElDDohdOylIf1aZ0cUD4rnynCg4DIHCqHKUIkLZHTtN1Ad
         H3TALAgcdQtkIMU9eRqrGU0jBJsxVipJ55O/qAxCYhBOF1asg+o0jsTKeynnWucXKnr+
         ceCe4RTbRQ70W8fU9f0vr2XDgwu294m1ai4flz29Ne3YHTgEaTZT5d2rSMvMI8MNmuSm
         QGE5yVMleNL2ORLMmHzy7G1hd1mB7uc1s+vlkHYaRxAYLt3AXsu+pLMSKJlaDKjg/QMC
         epTfWYHVFGoT19HTAsMSiogVgV61Fw+47Ka1jCjAMw8uIIUiF5Q6yf9MQWhhCa+hiCbS
         Qyng==
X-Forwarded-Encrypted: i=1; AL+hErGPHFHLzhdyZeQ2es76DhwPwK00QZbg+HAitNnxRiQfM+P9D3946Fzu5rRdEGWK+aPGc2L8T+M1p82dIusWRA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHy+WyCLKkTSmP6ov0iCvs2xSoSSSRkMjqMxBTJIuVklgi+a5bD
	LRGUhBak1+q62a0hdwSsZnjHHABIClbgvHe+qq0JhBRp2CATwnIPwffF3NWxYXy19+dTRgQ0UDI
	Js68NHvKT8ry3M4qrRhRGZ9/uhGtjoLtV2DHeho8VllwbXbatN5TB1xm+KGBjLJmzH7W5
X-Gm-Gg: AZFdTZdGRdxsuYEbpUY01AjLHujNi6or0sl9zOQvNDuD04o2yBOGfZ9Fj3NEszWaXgm
	0KiUv0WaNa2p/1G7gngp7S9JV1QTa+PZLNtShiXv30zKeJYSomc7eGDvNsR0d3bqqFBh1RbAep/
	Ko7hYv1Jd0tf+XIQB4/UHj2mFPDIFzeTC7HI5paHziOcvBPQlbvwPbXqZCk7zxDaSn4zyJmphlP
	PjjZHyEiPf6I+9SxH5KBO1pfN8kOTPuza3W7QXZd9Jv+Ia8LbV8M4IKETSEKkaXoGuMQdMYb6ac
	/p0GAY4F0vSKvAWriCvcKGzqy7DfuH7VDlJ97TSJgQim7dNLGRZ9H7UnbM2lCKdupUkbsbX6M20
	6BfCEU62CNNZqCpH0X69Zh/S6z8Gxk9LsWWcbbTaQAeEt1gmWODxUV6I+S6cf/o36fX4vqiIUB7
	FMxG/Jpt/naXZy1A==
X-Received: by 2002:a05:600c:34cb:b0:4bd:831c:e8d1 with SMTP id 5b1f17b1804b1-4bd92e4b579mr51847155e9.26.1797429039108;
        Wed, 16 Dec 2026 05:50:39 -0800 (PST)
X-Received: by 2002:a05:600c:34cb:b0:4bd:831c:e8d1 with SMTP id 5b1f17b1804b1-4bd92e4b579mr51846415e9.26.1797429038694;
        Wed, 16 Dec 2026 05:50:38 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad3csm5901440f8f.6.2026.12.16.05.50.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:50:38 -0800 (PST)
Date: Wed, 16 Dec 2026 14:50:35 +0100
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
Subject: Re: [PATCH v16 09/58] sched/deadline: Keep the deadline of a
 departed constrained task
Message-ID: <ayKXK7pWudfW_tlR@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <9bc3e33d5f205d12642c5f5ee30e646e8a80ef6b.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <9bc3e33d5f205d12642c5f5ee30e646e8a80ef6b.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 6JXmyjdVe2MQD8LzT4GZwP8bn0e7q8RGMCtn-kqv8_M_1797429039
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> +/*
> + * Clear the parameters of a task which left the class, once its
> + * bandwidth is released. A task with a constrained deadline keeps its
> + * deadline, so that coming back before its next period gives it no new
> + * runtime. Back in the class, it waits for that period:
> + * - between its deadline and its next period, dl_check_constrained_dl()
> + *   throttles it, as it does a task asleep in the class;
> + * - before its deadline, it has no runtime left.
> + *
> + * An implicit deadline task keeps nothing. A task which stays in the
> + * class also starts a new period when it wakes up after its 0-lag time.
> + */
> +static void dl_release_params(struct sched_dl_entity *dl_se)
> +{
> +	u64 deadline = dl_se->deadline;
> +	bool constrained = !dl_is_implicit(dl_se);
> +
> +	/*
> +	 * Released already: inactive_task_timer() waited for the rq lock
> +	 * while the task left the class. dl_deadline and dl_period are then
> +	 * 0, so the task would look implicit, and lose its deadline.
> +	 */
> +	if (!dl_se->dl_runtime)
> +		return;
> +
> +	__dl_clear_params(dl_se);
> +	if (constrained)
> +		dl_se->deadline = deadline;
> +}

Thanks, this is much simpler than the v13 version.

On your cover letter question (a boost that starts while the departed
task sleeps): yes, I think its wakeup should start a new period from
the donor's parameters. The kept deadline doesn't survive a boost
anyway. A released task has dl_runtime == 0, so at the deboost
switched_from_dl() takes the "boosted" branch and resets its deadline
and runtime. Keeping it while boosted only makes the lock owner wait
behind tasks with earlier deadlines, and its donor with it.

So I'd drop the kept deadline when a boost starts on a task with no
parameters of its own, sleeping or runnable. Then both cases behave
the same, as for a task that never had a deadline. Fine as a
follow-up, I don't think it needs to hold this patch.

Nit: I got a bit lost in the list of limits in the changelog. They are
in the cover letter already, and they are about what this patch leaves
open, not about the fix. Maybe keep one line in the changelog, and put
the ones about the kept deadline in the comment above
dl_release_params(), where whoever touches this next will look?
Something like:

 * The kept deadline does not cover everything:
 * - a task that comes back between its 0-lag time and its deadline
 *   has no runtime until its next period;
 * - a boost replaces the kept deadline of a runnable task, and leaves
 *   it in place for a sleeping one;
 * - the kept deadline does not age: a task that comes back much later
 *   with a longer dl_period is throttled until the kept start of its
 *   period plus that dl_period.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
