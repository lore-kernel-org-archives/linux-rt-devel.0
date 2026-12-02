Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223357;
	b=cgwvmrd9SzJjTfpofkmFUZahcDw7es16Q3R/3EnXIUVbYpcf4kjUBhp+yxIQjfvrCTSG
	 tSQu1ZiBmhI1hREThi6FL/OracMHRPXcNk9VBmtRsiEqOXUDJLNwp3FoxsDJxaGtYDMGs
	 YQaucRDurXHJS1VQYEy0YpY2EIj/Rsy43+QqiElccsl5KF3G+Fjb6LLSPEC6TjGm2WIYS
	 aqVPJFdL6Yz2F9zvLMjg98e77yiXaEgT0M5bTIPXaJqPOPcifA3k1ZvKVIKWismuqebuV
	 2SecArihxj42/8P0v9U9RFD2y1Y1coalkODC04tasdy0JBnluyQFEu7zND5UPUvtlTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223357;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=tYvM4GTqBOyk4VesOzaURMIi9BPaOPfWvhoWexHpYPg=;
	b=Vsv8rEd++jFgn2NmM2Yd30qCi4kB8sgtxDOFKjY9EQJX0wFJBpA+hekUuVn0Nc99sDNJ
	 qQbcLlcBtw8ZBQDlv2dzNugjTb+J3W1rBll5Gmq/kX5nhWhOUXzwC1MFj2D/C+BhhZZ2g
	 PuObGavQ14/TFFQc1znw0HEQiyA1gDyre1uaFROyIXYi6nreDZkHMJOri7UZJFtetMj69
	 DnxfD0fx9VCk1PtLVqtsj9gekRM+LVzBXMWncoxtJGq8Dr/6E0U0sSLj8m/j+azbdLAGs
	 kgs+GpIpTxtffZMiF5k2HtWI325Iir0OHmNGAO6lOsvvHyMU6gQ3TBR7NWtLKPdpZUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GwSDAadZ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5EB7606A32C
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 14:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5EB7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GwSDAadZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796223356;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tYvM4GTqBOyk4VesOzaURMIi9BPaOPfWvhoWexHpYPg=;
	b=GwSDAadZ9jvtOshYdjfxro137X20yVuHSdLAQwELnVn7/FtclAJ/YsKQfeIDvNbG4Ebkyc
	BTSNgWBDcg1wddVhDM6h+R1hBx2HQVAFk9dJo6nxnmjMsjD4dXuTCLiUGU3+sTMKK1aRGr
	zviIvYiQfuJtlZzvlzgeIPmwIna3KEU=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-575-5UuoIEuyOMedSFG7RI0w6Q-1; Wed, 2 Dec 2026 14:55:53 +0000
X-MC-Unique: 5UuoIEuyOMedSFG7RI0w6Q-1
X-Mimecast-MFC-AGG-ID: 5UuoIEuyOMedSFG7RI0w6Q_1796223352
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bbc325f62cso18951025e9.2
        for <linux-rt-devel@lists.linux.dev>; Wed, 02 Dec 2026 06:55:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223352; x=1796828152;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tYvM4GTqBOyk4VesOzaURMIi9BPaOPfWvhoWexHpYPg=;
        b=c5HFpXavlhhvsRtIy/xXtFZVRbKmX1kpLHVN+xMSn4NaGKG7mBGrzp7TrHCe/iX8fl
         vqpeITOoUQViow4cUOGyIRkCQCFzQy7qNVsmhQlG3n4H3vj3Dl9eQDBTgeA1VDrFnfl3
         WoT7jy2MVaY5Cmjx2jyRuh+th41utxEIDkdBtJeFcmAsMUVjQ/Z0hYMFWyZrrMZQ5nIw
         sxnhks/ABUa+F4e8UyacVf7YiVTOLoX6u7Fu9Mw3fuxLx85Y3VmIhQILjb3vNVpxZ6jy
         myDOA9/tJDgi7AEtkr5RziiuoNPKSMhVkebM+IGeGxSdelptxBfV5fKCBDmjT14ardVW
         zy9w==
X-Forwarded-Encrypted: i=1; AL+hErGY35fDjOfGDyKdWiC/Ec0122h/KnUJjm7g2PjAqiPbB+LGpAYdULBenPSoq7pIlR8tSoudiKJmBkVl3IgYjw==@lists.linux.dev
X-Gm-Message-State: APuU4Z87NH0SnALKfiDZ1fG11bR/My/q5MsjNcK6yJf9aBgS09/nEbeO
	yNeSd3PW/y33zu/0l5Jv7weYyIiSF4lJtDaRsiDopBsD3xw73PoU4KcLMF78zPkmUCI+NmiavZf
	v5U8CNSNbMeN6IZ/tUkIYYsI72nOfhy0jEpyCzt/F2V1UWAE1EhlkI+DYTcO9hJtmmQfh
X-Gm-Gg: AZFdTZfdJQ/eb+NiaLOC0jpV/6E7bYsobNc/Ro0vl46RzFxgqaIDAxo5LsWhQuOqMSX
	Nxk2fwk2G4SlrlbjsRrzkmlrvB+EDb/ZYCVh0GBfp+KKOiahM72Sb1hunEEd0SCx+qcwbGYq6xK
	1ESuNj6kHEZXrf43VliyXUoRjHYf6fsbYWAHL7YLz8lHxDVSEA3PfZWT5GkDQwStNCdf4hzhYdD
	0mV8eKVHyAVtBK//Kr408IdeZ6xlpZmpNO02HXGIm0wLAUmSJjdA/sdh6eTjetcfaZInxzsSAqM
	LYz8gKeqzgtktgkEU7a3HPf/iz9S2HUwP9eXr3tDcTzoIfKy+taF9V/vKTLCH5eaqQCzW0PCbyX
	g3rzOU8WAQ8/74ThxZvah+2HUe6VmbcltB1rGLPsnF9QKl9jUPJwg15JfQ/sveuF+sRqpvLUnA+
	DgOHQ=
X-Received: by 2002:a05:600c:64c7:b0:4bb:872a:f500 with SMTP id 5b1f17b1804b1-4bb887c2697mr789294435e9.3.1796223352304;
        Wed, 02 Dec 2026 06:55:52 -0800 (PST)
X-Received: by 2002:a05:600c:64c7:b0:4bb:872a:f500 with SMTP id 5b1f17b1804b1-4bb887c2697mr789293875e9.3.1796223351830;
        Wed, 02 Dec 2026 06:55:51 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989e3sm79882767f8f.52.2026.12.02.06.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:55:51 -0800 (PST)
Date: Wed, 2 Dec 2026 15:55:48 +0100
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
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v13 05/36] sched/deadline: Keep a departing constrained
 task until its next period
Message-ID: <axAxdNEE1Q2OuxNQ@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1796146461.git.mathieu.desnoyers@efficios.com>
 <835511935d961be832cbaf24e902762d1926e611.1796146461.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <835511935d961be832cbaf24e902762d1926e611.1796146461.git.mathieu.desnoyers@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: EwnPIAUgX9Ro2UoM3mFnwDm7JcE9LYH_77sjksceE8w_1796223352
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello,

On 01/12/26 12:43, Mathieu Desnoyers wrote:

...

> Fix this by keeping the bandwidth and the deadline of a constrained
> task that leaves the class until its next period. task_non_contending()
> and inactive_task_timer() wait for the later of the 0-lag time and the
> next period.

I went through the patch and I don't seem to have a correctness
complaint about the code. But I find the patch somewhat hard to digest:
about 100 lines, half of them comments, and a 120 line changelog :).

While thinking about it I ended up with two fixes we seem to need
anyway, and a question about the approach.

The fixes first; neither is new with this series.

1. check_dl_overrun() clears dl_overrun with a plain store, without the
rq lock. On x86 that is a load and store of the whole DL bitfield word,
so it can write back stale dl_throttled, dl_non_contending, dl_bw_oncpu,
... values. On !RT the window is a few instructions against another CPU
holding the task's rq lock (sched_setattr(), rt_mutex_setprio()). On
PREEMPT_RT the task work runs with interrupts on under an rtmutex
siglock, so the task can be preempted between load and store and the
stale value can stay in a register for a long time. Clearing it under
task_rq_lock() should do (siglock -> pi_lock -> rq lock is already a
valid order, from signal_wake_up_state()).

Fixes: 34be39305a77 ("sched/deadline: Implement "runtime overrun signal" support")

This is also the reason dl_inactive_pending is a bool at the end of the
struct (8 bytes more per task at this point of the series)? With
dl_overrun fixed, it can be a bit like the others.

2. sched_dl_overflow() admits a task coming back to SCHED_DEADLINE
before its 0-lag time with old_bw = 0:

	if (dl_policy(policy) && !task_has_dl_policy(p) &&
	    !__dl_overflow(dl_b, cap, 0, new_bw)) {
		if (hrtimer_active(&p->dl.inactive_timer))
			__dl_sub(dl_b, p->dl.dl_bw, cpus);

so the new bandwidth has to fit on top of the old one it still holds,
and a round trip with the same parameters can fail with -EBUSY in a full
root domain. The in-class branch just below does discount p->dl.dl_bw.
Discounting it when the timer is active (and, after your patch 6, when
the recorded root domain is this dl_b) would make the two consistent,
and would also close the window where patch 6 counts both.

Fixes: 387e31300b57 ("sched/deadline: Fix the update of the total -deadline utilization")

Could you add these two as separate patches ahead of this one (or I can
send them, if you prefer)?

Now the approach. IIUC, the only thing a returning constrained task
needs is its deadline. A constrained task that sleeps in the class and
wakes after its 0-lag time never gets a new period before its next one:
before its deadline update_dl_revised_wakeup() keeps the deadline and
scales the runtime down, and between the deadline and the next period
dl_check_constrained_dl() throttles it. The 0-lag time only drops
running_bw. A departed task loses this only because, with patches 9 and
11 of the first series, the release at the 0-lag time also clears the
deadline.

So, what about keeping the release at the 0-lag time as it is now, and,
for constrained tasks only, clearing the runtime but keeping the
deadline when we release? Something like:

	/* in the two release paths, instead of __dl_clear_params() */
	u64 deadline = dl_se->deadline;
	bool constrained = !dl_is_implicit(dl_se);

	__dl_clear_params(dl_se);
	if (constrained)
		dl_se->deadline = deadline;	/* runtime stays 0 */

A task coming back then goes through the in-class rules:

 - after the next period: new period, as now;
 - between the deadline and the next period: dl_check_constrained_dl()
   throttles it until the next period, for a wakeup and for a runnable
   return (it runs before the ENQUEUE_MOVE/setup_new_dl_entity() path);
 - between the 0-lag time and the deadline: runtime 0, so nothing left
   to spend from the period it gave back.

The bandwidth goes back at the 0-lag time as today, so admission of the
returning task is a normal check (plus fix 2 for an earlier return).
Implicit tasks are unchanged: for them a new period after the 0-lag
time is what CBS does in the class too, so clearing the deadline is
right.

If this works, the timer restart and dl_inactive_pending shouldn't be
needed, departed tasks wouldn't stay around longer than today (one less
thing for patch 6 and the rebuild to deal with), and the change looks
like a handful of lines.

What do you think? If you see something that breaks with it, I'd still
suggest splitting the current version: the bail in inactive_task_timer()
for a task back in the class looks like a standalone fix (exit race,
already on v7.4-rc2), then dl_inactive_pending on its own, then the
rule. Reading the state once in task_non_contending() (it is read up to
four times now) would also help.

Thanks,
Juri
