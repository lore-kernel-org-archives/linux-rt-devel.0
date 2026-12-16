Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432864;
	b=o6rV+7wLL2eHPC33x4Tn+t1bLK5shOOk1iFx8Q8xcNQEnVdhPit7eBONO6IyjVAoKg/0
	 HYk4HH33LqRbw2dMD0tszTACOZn1Aot1Rc0kvBASlF8GSIRMrzJKMS47i3M1wS6KvClTb
	 iL4tWGo2RqIkoVD5aZ5qtaNaMuKpPQAKDZjsRoWFhwUd+PY4k2N0/gbgYzXeJSrkPFP/D
	 xtttUirsCAih39qEeinqzqdpkFYCcHn9Krq2WvTnZEUKD2+ujN5ODWY6xZkPTE5K/Wdae
	 OdLnDjNw3124Oh8iQ4Avr4mRCn8Y7Ri8YnzUNkS5zFlMLGeaMhSStTwpLA/CXEMKglg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432864;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=EsZdnLuphLoZizd88f1yZbHaghrpHoQMbEFKaUxo96s=;
	b=Dvkgr5IvEJX/6ayBVmz2ri2f9PxiYxD66S+3wgVffpq+ZdPQ8RMhePjRud3qnVsbVP78
	 ORwUqnb0w2WZBlJGwEBP+ofoq8ZqCG6Hey0HVB4vAG0rsDV7hxqF9Kkz4B7gcg+N2FKqm
	 OCH+/wvDZ5aa4RLHTiPj8B7wxZp+IVs6C9UTFhMppEATn9MMbr8EQjmVMFSxYaGkkAnUV
	 fDOHl5v23WTv6xXFzl6/5F2rflbx8h7ele7y4u8OQsBYrUvFcMPmYt8QKz24ASkdqwzbb
	 IXMwyoNZ6Eiv2wJj1S+XHcIy0rbi7UHtAt1ykGdFmvuotGvYDQ7RH+yOz4GMTtezkVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y+f27v5h;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C42F606A322
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 14:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C42F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y+f27v5h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797432862;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=EsZdnLuphLoZizd88f1yZbHaghrpHoQMbEFKaUxo96s=;
	b=Y+f27v5hfPen7DFkrs/6mCH8oioMOOalyRKWRFZXQiR2itJGvxPlQmVrK/Horq/O24jgzK
	FJnj8K6OCU0filBGS9cyRNXr0oY3czHXRTDSfXgfkLvFHVtzReXAcaVzo7jY0Vz3CmUY6W
	QPyr5/68BbjlFC/Q8SVFU5GOroXwyxY=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-658-SajfcjeiPYCuJS8_vSvvJA-1; Wed, 16 Dec 2026 14:54:20 +0000
X-MC-Unique: SajfcjeiPYCuJS8_vSvvJA-1
X-Mimecast-MFC-AGG-ID: SajfcjeiPYCuJS8_vSvvJA_1797432859
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4903fc8537aso1624165f8f.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 06:54:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432859; x=1798037659;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EsZdnLuphLoZizd88f1yZbHaghrpHoQMbEFKaUxo96s=;
        b=eM2MgqFqDkPyVf9TilXa3vIT4qu/elLDKBIQRd/r0is4BeI7wxhxnFUYWrxXuodMLJ
         52UKO7h2vAgggMFIc73h/GHsT8UdkkwPpKQnyRPBszV+kEsZys/nv8jlDHZpcQ/Gmzxi
         zIp4+cHeomCbIB9tGoxKLUFtseGnR7WZyA0e2LmBLdpivtCjaH2ntJ451h+wW7G3tEx+
         xv+2OuyeGOQ157GZQn/WYXdEItPIqqBhLn4PdCRWBV5UrkYwUtnkyLMXsNNbK1lg/fwj
         JDY9otWhIDMRCREupgffLeNCdZHItJbJa3hJkbWD4wi7aIan5vbWNI5JR76Gv0i7ZOdh
         ll3w==
X-Forwarded-Encrypted: i=1; AL+hErFOn2hlClKDtjPKsKWuaIbnE9braK3Wp4LFwJnNbZU9Fg1XQdxJHLZGT2TPknnjd1sTsrzzjj9gJS5MuGRozw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGXxeC0/x7X8BM3IEgJwJxILIaGLX92zFsyXTbjH6Uld5TR65eH
	wt16wK844iIpGVZs0fY1eP8IPHbqpHJ0WcA/bn6Wditji4mMl4tu6imaroRNaYM9EGDG0s6b2qe
	9tBLrrc9VAV97wGsAD60AMi8M1KOAHztfzdmOe+xjA/lzKLlYFWVZ9YwWdNoRPjaWLtkC
X-Gm-Gg: AZFdTZf0xpZYxYi2FaJHmYpNcgF08Ti5G+77xw8/yNbOcFG84McmbyWICTCNGoHbbza
	LKsrFaeqIGkNGC19SRcS6X9jU9qUInnlddXY0hpteKvRzmoJbVau7Se5HpFhQrMBGaF5bJ5V1QB
	QM3DYhkwLoKNfxx2MrDd6mB4ioCti7vgTmHlpjcCtwiUDmhTBB4ZElZtwv2kQIMnfiE7C8u3mox
	3hNWZeecgOlsevLoLWm8bAd8wpuhHQHayEBd/JqCqaUhdraZJcrSLmhn7B704AOZudteU4nIb4M
	5Q/Mlpp7QQNLbVppAwp1+KuEQkIOW4tUaDZbHnAZXY4q7/Prk9GmeBerpE2lHSu5vziJhFMEOL7
	pcK//j42eNrhvMvkdk2cZ1AK3omNDWkoIJ7IRv8BWzChqDcSc7yQwGnCmswwx7i/4siI7PBVik2
	QBT6G6ul5Hkn9LFg==
X-Received: by 2002:a05:600c:4e12:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bd92d2f8c9mr51793315e9.19.1797432859516;
        Wed, 16 Dec 2026 06:54:19 -0800 (PST)
X-Received: by 2002:a05:600c:4e12:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bd92d2f8c9mr51792575e9.19.1797432859122;
        Wed, 16 Dec 2026 06:54:19 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm46855155e9.4.2026.12.16.06.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:54:18 -0800 (PST)
Date: Wed, 16 Dec 2026 15:54:15 +0100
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
Subject: Re: [PATCH v16 42/58] sched/deadline: Cap the runtime left of a
 constrained task at dl_runtime
Message-ID: <ayKmF53pbRGu0KB5@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <0ed7eadc19909700a43dc1a823bd902cfb195532.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <0ed7eadc19909700a43dc1a823bd902cfb195532.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: zuGx4PjeVTXVHSTQAyqFjv3sD3N0W3EjgFHL1Xvxz10_1797432859
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> +	/*
> +	 * The checks below let a constrained task keep up to its density
> +	 * times the time left to its deadline. After a change to a shorter
> +	 * dl_deadline, the deadline can be more than dl_deadline ahead, and
> +	 * that allows more than dl_runtime. So cap the runtime at dl_runtime
> +	 * first. An implicit task is checked against its bandwidth, which
> +	 * keeps it within its reservation for any deadline. A boosted task
> +	 * runs on the parameters of its donor.
> +	 */
> +	if (!dl_is_implicit(dl_se) && !is_dl_boosted(dl_se) &&
> +	    dl_se->runtime > (s64)dl_se->dl_runtime)
> +		dl_se->runtime = dl_se->dl_runtime;
> +

Looks good. Outside a change of parameters the runtime never exceeds
dl_runtime, so this is a no-op there.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
