Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050142;
	b=LPamzjhvlXqu48kWlPDL0t+GfaouyVIBS0gk0HZO86DxTs8F5fEg18/N7RdOtOHIP39R
	 ke+ri9z3TW5RlKC42ZpfuCnwpUF1N99mDTgHsCUtlhwArXO0Ph5H4XM1bnTsJwe3WvoWw
	 P+uUNkKUXaYL//n8rWIF7rMV3WrXlAyvCeuwq8axYJrtWCvJ9274e5DQ7WP49Vtdc9yUf
	 sRV0kDn4itcxmh94/g4Wc9vCMTNxzuQf/TkoBRadAope5dp1lN16C3flRVARVqgwT7lF3
	 4eIz3CNSGuQHPGGIL0GgnXedqeRsv+/lxbUNbPR+YgZBVWWuifM0vluh/lCp+JtTG0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050142;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=5EbtkQ+5O2Izko2Pja3+QAoPQCOmiEmkdY14nHLtzmU=;
	b=LOm1V/hmLsP+tdMBoRHHGCCEj2lfzGS+jlBa9Z7yNyx1UfWT1T+BghIvrxcLk4gJ7ccX
	 CHyDqPvzWELoVY7bDqrp36Yd1VvAHAzyp3voWXFZkeC0ZYTUQ1EYDjciuYCYUyUNxDHIp
	 7nNFPtSVoacHRyqwUcRJV0RPdy6Ne45jcJ1vgv5ZoV2wCKysOFFv4uh9wUxXg4KKUJlUx
	 p1y4GFXozuyx2PNKE3pk0cMpmo1QolTfEGqUvhqpdnhcwrCzTCyfHdqHrmR+12jt/ES42
	 gMiHHZJCwoMyzepWJhByD0ZkiWCYmxqSx1qsGjejDDcz+kPPtvXJ3E6ryz5QsJK4ltA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Rc7VDQbX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C040F606A325
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 14:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C040F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Rc7VDQbX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796050140;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5EbtkQ+5O2Izko2Pja3+QAoPQCOmiEmkdY14nHLtzmU=;
	b=Rc7VDQbX8/LTV+MarZ0FY7bwrB60vKMtnPsrfiUVjs7rN/Byz3bKDsaa/M0FXPu+yxVHsl
	Fl6W3m6M9dK6i7dKoPYcmKp0XD6w64Hr6yTph1UOXBUgr0+qdw7rU4PWfoknWHwrkJhCnt
	zL3PpA2Gwt0JylbYlORFo7ggCV8BzXE=
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com
 [209.85.208.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-677-EouukrqzPte4ws-jAh32Hg-1; Mon, 30 Nov 2026 14:48:59 +0000
X-MC-Unique: EouukrqzPte4ws-jAh32Hg-1
X-Mimecast-MFC-AGG-ID: EouukrqzPte4ws-jAh32Hg_1796050138
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6bab3771146so4999048a12.3
        for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 06:48:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050138; x=1796654938;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5EbtkQ+5O2Izko2Pja3+QAoPQCOmiEmkdY14nHLtzmU=;
        b=Fog6jQQkqIbNbuZmtRSRg5YMcnYbITzucJRT9UX7CDbvUImqGeMc/qy38gm0bmxKrd
         Zo9Blw4pIPUGVOlvTuIIAuh8a6+yXWgUWS6MQkSNktFxLC5qCefeC1bZENzeOo1W0avb
         Y910trKGJh7zwNnK+Qg/cypJjdR1a5IXY3oCqZ6zA8AfcBZjgCBWyR8YOpUW4c2ippbd
         xUqR4M8Vp6iMyN1AcbpeDqvuh2eod8rkcWmxKZsMnERRos8hw9nvd/sfMFVgeCL/U2MW
         ocVV62Y2eecvvhg9VA5B/Fs7o2cLtt3a+EGR1jqCx6IHeVXkmhfmx5cCTF1JWti4xG6X
         I/RA==
X-Forwarded-Encrypted: i=1; AL+hErFo34ja6DythkRTL6YLi+zE+cLE7cLrEvEJIdzdHtpp3obXjq7ljn6BFMkQYjsvjbrqpvzN6rm4mCZNWJ+t8Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z96e9m1gBlqPcj4KAUB27AOk6e/3q+EiA0aR/GlgmSK6Vc9j8ik
	/eZwynObG9o5xsqLwIPAwUaJbE6iCO7ScYU0N4LvgIiNniuYfLCCrLpLV+2zjJXBoRg7yV52dJu
	bdR+W7xaZ5SJJa0+//6Qw2/LzYi0cnql7et4QM4/GBFAlpORLYBj2HlkWEVRfP23h6QWarjPgtm
	mX4EA=
X-Gm-Gg: AZFdTZckusbhJXNTSRrG449hjN7fYxuzxtIJjBx1dIa+QnGjt6WKJoykpVoa3kL4ioD
	tozMcybxV0Mc+x9woiHpEYdVksf7PhuMIsITULHWQ0LbiryqgojiMUKJ5Ym19dzCXWcAFZLaGLB
	f+U8iUPbDhBRtlzmcwQLZq04nF9OjzhpfrYvveAAZL3cV2OXCfI6DGTvcPoB1VNfxWbcgjEvcMN
	qPsz5sccHXNlDnPUuZIxc8QSc/FWtOn4aNd7cISXbHh2panD297urb/8lYvto5ZlTIuzEdNhyy7
	a6AP5WWkp/FWJh+vNe6xZ3QBkAcjhXBB9ZA6gMtJdtOVJZ2GBz6nj4WAx9N6jbhV292LV7NhNKx
	LMPUWndJBjdGApNRZu2etmrnXk1hM0TdYRVHQpzf3aOwkqlUql4ZaSbRGE5ZYGJYFqAHO92KRhy
	oQx80N
X-Received: by 2002:a05:6402:370d:b0:6ba:8559:cf05 with SMTP id 4fb4d7f45d1cf-6ba8559d179mr17873112a12.9.1796050137731;
        Mon, 30 Nov 2026 06:48:57 -0800 (PST)
X-Received: by 2002:a05:600c:5303:b0:4a2:1a:a11d with SMTP id 5b1f17b1804b1-4bb88785d24mr661892355e9.0.1796050126950;
        Mon, 30 Nov 2026 06:48:46 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884ab091sm1280351045e9.11.2026.11.30.06.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:46 -0800 (PST)
Date: Mon, 30 Nov 2026 15:48:43 +0100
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
Subject: Re: [PATCH v12 27/43] sched/deadline: Replenish a throttled task
 boosted while asleep
Message-ID: <aw2MywDTn3-4OkuK@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
 <20a888f86e1cf2d286e5848b10e419c0a5e2a3af.1795771148.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20a888f86e1cf2d286e5848b10e419c0a5e2a3af.1795771148.git.mathieu.desnoyers@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: X7TyU266GIKCK0IBzjw7oBfQ6YMNu9A_ifXqzV7EL8M_1796050138
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello,

On 27/11/26 09:35, Mathieu Desnoyers wrote:

...

> The refill reads the parameters of the donor, from the timer. So this
> relies on two earlier patches. "sched/deadline: Do not replenish a boost
> from cleared parameters" keeps the refill from looping on cleared
> parameters. "rtmutex: Continue the chain walk when a waiter's deadline
> donor changes" keeps the donor pointer from going stale.

I think the second one should rather be "sched/deadline: Hold a
reference on the deadline donor of a boosted task" (23/43)?

What the refill from the timer needs is a donor pointer that points to
valid memory. The chain walk patch keeps the donor up to date in more
cases, but cannot guarantee that (its changelog leaves a stale donor as
a known limit and points to 23 for it). With the reference, a stale
donor is still readable, and if it left the class its cleared
parameters are handled by the first one. A stale but still valid donor
only makes the refill less accurate, as for a boosted task that is
queued today.

The other way around, without 23 this patch adds a reader of a donor
that can be gone, from the timer.

So maybe 23 and this one can go together, ahead of the rest of the
series? If it makes sense, could you please fix the changelog
accordingly?

With that,

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
