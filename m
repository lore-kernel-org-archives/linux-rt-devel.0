Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282875;
	b=YMWEVd5xDJGiRDJiK5TUPZttjED4o0TtxjMDkVVoidYSej9p9XgvNh5NoM8Sj7HOlSew
	 kk25M13rv6nFemz7yg71o1GWsasJ5oBSiDAZX4Flxn57WImj8UTuf/i+bPiWUSp5Mv5gE
	 K2be9cJcrdE2JjqCsdEU4Z2rlvSVP9MCUzMSrVvFfdV1EHkw/PG2/Vn6OEFDuulv/04MF
	 IposqmgTi+JwyWuVRb8jcVDvnUpvTWnLckLWFyRmgnNlMgGtUyDcq8e92NUyMv++U/QXY
	 aF069piwmas6OgvAitOIZEFSj0GOnYhkr2Jr2vt4tOYufi8HoPgo8+dKTOhyeQu3GqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282875;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=mcWdaXfVk/T54NwwQcOCsYFsmbjndwA+gLReKFBYpIA=;
	b=4Zybmal9cwAF0gmpr1LtCkpMgJyRKAXjSM3EVatp7jyX2su6fC+hqC7MSmvjZpK4fV1t
	 FQixBcvhzKGuYF357XhljgEXkY6lVSMWGuo/rhIus5AwsNeHozEEekak+mPeBYXddeSLT
	 mz15/535ngXvcwC/v5wyNiBjywiGEKBPjKWr3YyaEPWBsmLlFclB3Ra4Q5doUZnJG8obU
	 MuF6oMqtWO8U+8lmLMSn4F1o5XfZCbwet0A/qB60mSpNEIGVzTm4P/y5mZ4C6O0GTigO6
	 Arw7dvO9BUcXdtOQEoEkMoT7jGgi5f5SctcFgFDy+8ksrVN5AQE5PqKZUZUK6aFRT6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WeHaRnpm;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334AD606A330
	for <linux-rt-devel@lists.linux.dev>; Thu,  3 Dec 2026 07:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 334AD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WeHaRnpm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796282874;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mcWdaXfVk/T54NwwQcOCsYFsmbjndwA+gLReKFBYpIA=;
	b=WeHaRnpmmEToS+UpJZHriHBFEtfNrm22crUN+Oq/MCWgC+nLDy2/dr7Iazxj03+fYRYS9p
	YUiBqk7eo9acSUgJlZMFpBi9H0qJ2UPkyqlb/qrS432p59BDCinefHPKYefF+8hDcXUGje
	znHM1aRB85xrSj1vpCm2qgnF9/sgBoM=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-164-WXqn-QCANdy25IDb-mT4rA-1; Thu, 3 Dec 2026 07:27:52 +0000
X-MC-Unique: WXqn-QCANdy25IDb-mT4rA-1
X-Mimecast-MFC-AGG-ID: WXqn-QCANdy25IDb-mT4rA_1796282871
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so116502285e9.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 02 Dec 2026 23:27:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282871; x=1796887671;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mcWdaXfVk/T54NwwQcOCsYFsmbjndwA+gLReKFBYpIA=;
        b=s/JKRoks9mpO97TlTQdt67wDlAuiR4X8lymt79KNYy+0pWPDH0TQDy0O9EbKuCh40D
         QYPXyk5rBP5/BmEAcBWzU9/NdS6KQ68bhKLz+vtPVmvu7YieGx+CAA9Nli93NT6HSltg
         8F0T6CZJZ46CY1mh+8veiKPGgxZvFHRN2rVlSoAu33v8Nv314EwXMeL6VpmVMs1TVKb9
         4WuDcBUQWSSTev1KDdtoUNVP/tpmxo+Gpm+P1c8AJx89LUkJSkBCZp3NqI6ELWPdQ4yS
         RWW66nkC5XahE8oR4vRhGLp7G6FxRfWkS6uvTum26sUQWa7kn3q1Q7wINcTlderSaQT5
         obsw==
X-Forwarded-Encrypted: i=1; AL+hErGup9GkcO5x46mo2M9pnrP0ZzAWkNSTIzFdHWhnMxcfH5jDTqS/AHxXMP/OpXmwbAryTyPtDrGji51Nmqizwg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8JZ+ahPgJhEY0B02qtvPdIjhEm6IgznKwBBu4sJpOuJaCB7zrY
	PI1TKr4cMXVmqv1FM0V3cYTDtRQ4ufuMAD/DaEUYKdcBn7nVsY2ds0gd4MKZXkSK/kXwAbegJdE
	/r+nWJVYL8WxYC8K/NMTYR8HcYtTvQAKWAIX6XoBWcn7Y7i4BQReh06cq/OKgQb7M5laH
X-Gm-Gg: AZFdTZcBOQCfHNBXGYLdUYCmpXQvp/BsIYsGVVRpTedOiK6TEOQpBi11zBsvpA7+Xk/
	iNSlIMld4VZz2OPwC21qULuFfu6fZ7beUFO/l9aaC1K3zR6RDcFND9qxCimOAG+LNzSJBYICLtg
	RYYYcBMQnTbGiUClsKEQekoc02WrNyaHpM14LKN1egONbJqjzzuE61pW/H3ErV8l71hzDZe0Bgk
	9x/IKZKLZ5HhRyI90+rTviD8Hg01OIzeOo6I/7xFjwQpCj0x990fJi8oZwGHRYIJ/7mLsrw1/Ak
	M05NKHMJ18ZPDsptTEi0EAORPAdNNi1RCp4tMqm0PNZk2Swz5joAQSv4zK8kgpv87S67KDD5CYk
	FpKIYJ0X7vrb4qBsEsh7HHsrARO2k1v5KxSBg+Xo1eT6+VqBZWzQhoy/ugAc3VbPu0nIaWf7+SI
	qgUTk=
X-Received: by 2002:a05:600c:8906:b0:4bb:a60e:a316 with SMTP id 5b1f17b1804b1-4bba60ea355mr428688255e9.12.1796282871111;
        Wed, 02 Dec 2026 23:27:51 -0800 (PST)
X-Received: by 2002:a05:600c:8906:b0:4bb:a60e:a316 with SMTP id 5b1f17b1804b1-4bba60ea355mr428688025e9.12.1796282870739;
        Wed, 02 Dec 2026 23:27:50 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba6a0d65fsm679589125e9.3.2026.12.02.23.27.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:27:50 -0800 (PST)
Date: Thu, 3 Dec 2026 08:27:47 +0100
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
Message-ID: <axEZ88Ol8IJdCGBv@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1796146461.git.mathieu.desnoyers@efficios.com>
 <835511935d961be832cbaf24e902762d1926e611.1796146461.git.mathieu.desnoyers@efficios.com>
 <axAxdNEE1Q2OuxNQ@jlelli-thinkpadt14gen4.remote.csb>
 <9430f4cd-bdb6-4003-98a2-740296aed499@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <9430f4cd-bdb6-4003-98a2-740296aed499@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 3p8EJt7FVfuVOcNg-bB4cHt2etHB7C0xPX9oZ_d6mIU_1796282871
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On 02/12/26 13:02, Mathieu Desnoyers wrote:

...

> One question. The inactive timer can be armed in one period. Its
> handler can then wait for the rq lock while the task runs a new period.
> If the task leaves the class then, task_non_contending() releases the
> bandwidth at once, as on v7.4-rc2. This is before the 0-lag time of the
> new period. The root domain can then admit another task into that
> bandwidth too early. The task itself keeps its deadline, so it gains no
> runtime. v13 closed this window with the timer restart. Is this window
> fine with you, or should the planned next version close it?

I'd leave it open. It is on v7.4-rc2 already, the rework doesn't make it
wider, and it is hard to hit: nothing holds the rq lock across the
wakeup, the run and the class change, and once the handler spins on
pi_lock/rq lock the queued spinlock lets it in after a few short
sections. The handler's CPU has to stall between __run_hrtimer() marking
the timer running and task_rq_lock(), for about a period of the task (a
preempted vCPU?).

Maybe we can list it as a known limit or corner case.

Thanks for picking up the two fixes and the bail as separate patches,
and for the new test case. I'll look at the reworked version when it's
out (but, again, it might take a while as, after today, I will only be
back for a week on the 14th before disappearing again until new year :).

Thanks,
Juri
