Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043416;
	b=BjmimFpOI82yVm2Q84KDpI/fEu8bEzn8vPyTjqV82i30/n5+3OREvIwGk/lHI5M7RJ10
	 7WBDrgoWl0V2+qnqN09tHKLC4PbjUoogceqw9Tj7/23/RSrP8fBvIe00R/+EKXvCOfbAP
	 49sxQW8sF9fJvYW2hnvNA7x1Cps0hfWuUOF11kkrHAicJaY88g0x8uWnc2u0LDuG9EV0K
	 h3TfdcSawaVjLnoQKzIf3kGINUNqfOMvN9H9hUVVN7EclI6oYO1X7P3ZJV5LD2j7KM4A/
	 dnfnxwEsGkrxDYrnB/BwhTQow3EphSqkMEqZ2s87jD5f7T1HlnLvK8a9Ef6n5tg091w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043416;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=P3syI39eRSDc9Phd8X9UkUq6xsabyrWAg1aO7wN6oP4=;
	b=YMe7JImDTgSrjCmVRQ0IekzoboDMDHKUS1YL1+FmAnJmoB8nnK/gJcz/E2y2V16DRgIH
	 TRUqUTA4CGoOHwbnXZOspgdzlCSGl24vUufsbo9mrkCwJcgdSQA5ZC9KoQDccuR9ilWSx
	 aqEgvNCSLFwMs0avwJR4xZCu1Nh+AyuXVGMQ6C8u/zRtRZmxAxaQ1y0kMJXr0hfeG0J/y
	 64jS0SSiBr+BzoqdlQTqpsaNRHcrAfvxJs2AhFUKKfESXLtKPf9iI5FRWxjHSFZhDG8SG
	 Wt0tpf+xD4yD9wfZiC1B1zFsA5NIjfURdU1/RlxCWZRzAZDSv2ua5BzTWwCyVF4eiaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WNq6liB0;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B75606A320
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 12:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2B75606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WNq6liB0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796043414;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=P3syI39eRSDc9Phd8X9UkUq6xsabyrWAg1aO7wN6oP4=;
	b=WNq6liB06A24Z8vlYrKBXqx9dBclAjJ8q+g8vQ9YE1EH4eI6HeGowOqcXSjJmvgewou632
	L+w7jG/027vYi00wY3e2aLIytO6KyugQySIZABGin8kfA223GB83vXDr54+SCnDNE9pbMF
	8i/2SiHeawTfz6u1liwaeoVZocJ8cuk=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-475-AGNj2dyEN2mvPJGhIB1slg-1; Mon, 30 Nov 2026 12:56:53 +0000
X-MC-Unique: AGNj2dyEN2mvPJGhIB1slg-1
X-Mimecast-MFC-AGG-ID: AGNj2dyEN2mvPJGhIB1slg_1796043412
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bba5f21b85so28145845e9.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 04:56:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043412; x=1796648212;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P3syI39eRSDc9Phd8X9UkUq6xsabyrWAg1aO7wN6oP4=;
        b=vYgDNf+Dod4cIt7Q/2V4Wr6BGsrtBP5+2ijTFRYGRCuT0g4OQFwNG1C0smAOJcOJr0
         G4bvuJEIgyiiPkIvq8ZJjVtkFyypXDsBrGl68kuJS5QbvBJvtnaJqk2wjMyj1yV2kZQ7
         vi4ozqMYifLNYafKZlxsFNNzYKO5LuKEK5Fe/XPyNfYMzypGHTUbvlZeSkR/C84D99Kp
         YvLwvNjtKZll1skngoHSzFt4lK1uprQzPK6yNB4YGOT35lH4JmAr1HcYZKLQi+UFlyYx
         16GImPTWHfxWSy/VcA1XZF2zzrUqqonfsBgl0tHir2KbHyb29NapCobj9IPBSMX90KfK
         UjWg==
X-Forwarded-Encrypted: i=1; AL+hErGSpx7YP5UVGvt1CoBl81TiwFFMbxzmzPAvigGkDFDLtQToRgTqgLY6kAJhHunmtxvIP1ZyIbAB6ddmSY/3Lw==@lists.linux.dev
X-Gm-Message-State: APuU4Z99Hki45/7ZX/2aOafA8j/aFY5aMg9u1iIJ2VCXvdP2VxkaCsYJ
	TzAxFH/GSpGvNfz3dC5Y0JTVEYolYwwGe19RPOg3KT8AC2xceiNKcDvZrndDfcklGcuJho3wYg+
	QFy2YjieWY33lEJ/7diedDZfOJ3vo56LEoCExMV+Icfr//WyP/EdJN65CgIIOGhooAlZo
X-Gm-Gg: AZFdTZfVnY4slINKwAzWoieoZRVApD2VR/QXObtPrrsi1He08grXKYKpy2YJt9L8UXf
	ChB3lgf66kT+P0k+wpLC0t89dziS+XF69oSEWGcKluDx4yD1AD3DmynCAmufE7LhY5eTud7ke+z
	FyrWakec0gOHuZYV3dxJigSJeX3odrHfky7gSu8GQd6MUntY6VEnT+e37zyyPDyyKkOt+7NLq5K
	SK70SaG7AQrqmgTPE1fEQxzR53TU2woHs5azjHfoHVwou38A1frn1wK+5pii8RTqbc6aH3wBw24
	bWuGitPvmRL6LvhEUh/J1QbirTKjW8EhbOVP3F/VIeeg9jQ93HPgDJr/wMYWYxLTTJ6ZlhnuSvg
	9wLg9QXoO8OTbb+cAFsF1EiV9Bp0pud7vgbhiwYio9t+k8Ak6uXgST6tXcsBxAAnMgctS0svFzK
	f25sM1
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id 5b1f17b1804b1-4bb8880fe46mr670972805e9.11.1796043411871;
        Mon, 30 Nov 2026 04:56:51 -0800 (PST)
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id 5b1f17b1804b1-4bb8880fe46mr670972425e9.11.1796043411522;
        Mon, 30 Nov 2026 04:56:51 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1144497855e9.6.2026.11.30.04.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:50 -0800 (PST)
Date: Mon, 30 Nov 2026 13:56:48 +0100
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
Subject: Re: [PATCH v12 20/43] sched/deadline: Do not truncate a bandwidth to
 32 bits in __dl_add/sub()
Message-ID: <aw1ykItMlv6n3cmV@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
 <3300daac81b2483e451bca006dfaa2da5b21fced.1795771148.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <3300daac81b2483e451bca006dfaa2da5b21fced.1795771148.git.mathieu.desnoyers@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: -CU06JhDoFuskh4nvm_erP7J2JmIa81vcWGcy0_vF-0_1796043412
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello,

On 27/11/26 09:35, Mathieu Desnoyers wrote:
> __dl_add() and __dl_sub() spread a change of total_bw over the extra_bw
> of the active CPUs of the root domain. Commit daec57983670
> ("sched/deadline: Reclaim bandwidth not used by dl tasks") added this,
> for the bandwidth of one task. That is at most 1 << 20, the bandwidth
> of one CPU.
> 
> But cpuset_can_attach() reserves the sum of the bandwidths of all the
> deadline tasks it moves, with dl_bw_alloc(). __dl_add() and __dl_sub()
> cast the bandwidth to s32 before the division. Past S32_MAX, more than
> 2048 CPUs of deadline bandwidth, the cast flips its sign. The extra_bw
> of each CPU then moves the wrong way. GRUB lets reclaiming tasks run
> more than the free bandwidth, or less. This was found by reading. It
> needs a machine with more than 2048 CPUs, so no case tests it.
> 
> Fix this by dividing on 64 bits, with div_u64().
> 
> The Sashiko AI review of the first series found this.
> 
> Fixes: daec57983670 ("sched/deadline: Reclaim bandwidth not used by dl tasks")
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: stable@vger.kernel.org
> ---

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
