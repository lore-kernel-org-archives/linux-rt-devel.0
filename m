Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058952;
	b=qdYv1+dolhsv71zOq7eZUQu4+U7iBjlgdgEyEB+zn212HFkuNnwmp1+mzW/Pp6PJ7Q6C
	 w/OTjWWwwdq1CY7Cc1cZ5m63rt5YKrBchxpRz98ztTGLgjBrkAfNW5wov8uhvY87PcnoQ
	 ZHOL/+PG341MuX+RUpu5obiIC9HGIxfCsej5GDcNOBvmm9DURA4DDkT2tRti0R6mIv2NQ
	 aSU+tvDaoR+Rh0J1nSRmE+wvIgj3Cs30TwvAprJ2gBJB8NJMMPEHT6uxLN5k+2gZNS6er
	 a7Z4O7snzR2VlwjMyWpkw7epPa5zwvairgbPlMynzDIbhMJd6SgdR80rRIaykRP8hgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058952;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=CwY0tUux9J8uUgguELbMNT19WodwIIkGgSofnn0j9d8=;
	b=kZX7hmlTRDo93hVmLRMYFzN8Baj6qrP7rcDCjP6iULaQscqlJmWqv76fhmQQTBzkp2sI
	 Y1KjyBU/pbzQfts5GYGMf5MBI8tm5h/0CDqZPXq714mtCPHdR+vEG71emhiafox77pnvy
	 fPErJLxosnb6GqQE+s4ma2sKLVync3814tKO4ijSVI6/NI26PMILwBaZ00Wt9tb6Sv7TN
	 MAgzrrss+dkmFPNnkkB1hQfbtRS2F0vnR6lRJq4D/xhTPNesi7ckWe4jL4eE+5H7AG/BV
	 n4fWt+RvoCeOXCpo2PbS7+O70s04UCeMutvXhyN5KYDuUzH1Rhb24YMxHzAolRbGYjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ekEnzYpa;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7459606A33E
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 17:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7459606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ekEnzYpa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796058950;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=CwY0tUux9J8uUgguELbMNT19WodwIIkGgSofnn0j9d8=;
	b=ekEnzYpaMS7X8RgAB5iFl7oyPlOhdMo6cEHiki/zewpSnbj0NVMv1nRTTqxlqF/gJG/DnV
	rklc/dQtpJimmcBThkgIec7hrd2zFSZZEObDbGSCRhWR63nVX/gP5oy7a/bPjbGPfs6TLc
	uXXBO5nLtIeUSW2yFAF1FSgxMuWAudE=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-628-M5lp0g8ANUuJHwsDdTe57w-1; Mon, 30 Nov 2026 17:15:47 +0000
X-MC-Unique: M5lp0g8ANUuJHwsDdTe57w-1
X-Mimecast-MFC-AGG-ID: M5lp0g8ANUuJHwsDdTe57w_1796058946
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a35e1d2dddso86922325e9.0
        for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 09:15:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058946; x=1796663746;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CwY0tUux9J8uUgguELbMNT19WodwIIkGgSofnn0j9d8=;
        b=Y2KJV20YW0Pp6DwtktmCD5IWdX7oOlR2CvI7ASQoATa/rzyyiBVRV80ivz712bBCDF
         tlqL0XtDezzUmPcJW05OliYg+38cObvUF0Jcg5JThMr25cUxuQ27JTqMimkQvBo5tCwH
         Ie/9KX7DNjwZsti9e7oPlsZeUfkOh4LSK3D0NBQozQ9enOAHx0wtre/K3YJRzYgYbqef
         mJJpzBarKp3iC7MLBqE5JywULpL3w4w3ZtDvV2C7f/uwyTJnrjTaHW+XqYuGFnML1X5d
         YGg6+Zr4boCRQtwE2u+0Dhxeb1j/hVyUYnxBymjhd0Q5HYOegUh0N4597o1HmjyO/9+O
         obJg==
X-Forwarded-Encrypted: i=1; AL+hErGG/7QXMzFEXibq3CkIFNKk2HHqHwDAOEGIjCZvptr0qundSno/8pmFhmVytqM7AUOlkLWV8CNZ81WH1GVcGw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9orjwI/DjJ1ETwzR8RDb3XfZoZR9pju5OyTitVdgJTHxzPSfyz
	s6Fhc0dKKTfrXrgX+C/B6QTWq2cSm2443+P0lbnIyD8lO6pN7Gct5Sl35njZN83bUHcgFFXtBhh
	rgW2W8KUd5sN3UHMNX7GMS93LCGYQfiqMz6V4B2CAx/xJxnEEdTzZU6ixP5BUpMTvDO7Z
X-Gm-Gg: AZFdTZeEeG3fyyd1dODIe1GJCFUEHkS9HYaRyJJKtRQEGEfq5m8cYdQlFjDjRRAyenn
	D26uR97FkRlXQ3ptXq8Pr7eGeiTAa3KThX9jwQG2ZMSlmCFvPQk+KbFM/Qc7sEPxsfrSa27mfYH
	e5jOdBrlg9RKn4+s6Wa1Na+8lezllNTL4EZ+qd2jCGaU1SEy7ijbOXBlIj/l9Y9C3U6EH9kM9/3
	gis8lOyjZquWVwVWmuUFuMOPX6SSpbchxh9VV/MZwZu+qtC0OOqt4bM+X+YU34wr2BqcAerujVr
	qKKEubHykuO1q63wBEMraAf9oGn3QLe3ASREWC9IWW6cs/F4tgn2GKUhzLqkFv9JMynXbi/oR2p
	tTi7EuLt3cvKL4ivKI8sYjalFb5WQQUSP9c4pl94IVHlfnTuzzFHxVBnXGfK3yjKrCJMk4pUyce
	Qf91EW
X-Received: by 2002:a05:600c:34c9:b0:4a3:5d64:df91 with SMTP id 5b1f17b1804b1-4bb88810d28mr755571175e9.18.1796058945702;
        Mon, 30 Nov 2026 09:15:45 -0800 (PST)
X-Received: by 2002:a05:600c:34c9:b0:4a3:5d64:df91 with SMTP id 5b1f17b1804b1-4bb88810d28mr755570185e9.18.1796058945225;
        Mon, 30 Nov 2026 09:15:45 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1009835245e9.12.2026.11.30.09.15.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:15:44 -0800 (PST)
Date: Mon, 30 Nov 2026 18:15:42 +0100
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
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v12 00/43] sched/deadline: bandwidth accounting fixes and
 selftests
Message-ID: <aw2vPl8O-LffQ-33@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: nLNTz01UwVwf_eejVFzrZ_nBcnzsNAFx6vreGqj_ziw_1796058946
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello,

On 27/11/26 09:35, Mathieu Desnoyers wrote:
> Hi Ingo, Juri,
> 
> This series fixes bugs of SCHED_DEADLINE in 35 patches. It applies on
> top of the first series [1], with its updated patch 10 [2]. This is
> v12. The changes since v11 are at the end.

Thanks for the respin, and for the quick turnaround on 23 and 27!

To set expectations: I have roughly a week's worth of work left before
the holiday break :)), and I'll probably spend it on what looks highest
priority, the crash and hang fixes (23, 27, and 20 with them) plus 25
and 26 for the first series. I'm not sure I'll get to the rest before
January, so feel free to keep iterating, but expect slower (or no :P)
feedback from me until then. Having the pressing fixes at the top of the
next version, as you plan for 23 and 27, already helps a lot!

Some high level impressions on the rest, FWIW.

The rtmutex/PI part makes me a bit nervous. Beyond the memory safety and
hang fixes, it grows DEADLINE PI quite a bit (held boosts, donor
periods, an irq_work calling rt_mutex_setprio() from hard irq context),
while proxy execution is meant to replace this code. I'd rather keep
changes there to what is needed for correctness and weigh the rest
against that, and it will need Peter's and Thomas' eyes anyway. 22 also
looks like an old RT priority bug that might be worth sending out
separately?

On the accounting side, I've been playing with a different approach:
keep the bandwidth of each task in a per-CPU sum (on the CPU recorded
with it), so that a rebuild only sums the CPUs of each root domain. It
visits no tasks, keeps departed tasks for free, and seems to remove a
good part of the departed list, dl_bw_gen and attach bookkeeping. It's
still WIP; I'll try to post it as an RFC, most likely in January, so
that we can compare, if you are up for it?

...

> Ingo, Juri, a question on patches 25 and 26. Would you rather have
> them in the first series, after its patch 10?

Either way works for me, as long as they come right after it: as I said
on 25, at the top of the next version (with 23 and 27) is fine too. I
think 26 first needs a fix for the race Sashiko reported (its first two
findings on 26 look right to me).

> Peter, Juri, a question on patch 37. Would you take a follow-up for
> tasks with an implicit deadline?

I think so, it's what the XXX in sched_dl_overflow() asks for.

> Peter, Juri, a question on patch 37. It is large: it adds about 600
> lines. It is one rule, applied in several places that depend on each
> other, so I kept it whole. Would you like it split?

I'd find it easier to review split, yes. The period_start /
dl_next_period() part, for instance, looks like it could stand alone.

Thanks a lot!
Juri
