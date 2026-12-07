Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681332;
	b=SZpdwhHG4kt0yes/wb6Kcb+TS49hYkQEMCerc0PmIVykj66XBOiwGbWg/X5Ov9O3JuQe
	 K2puvn7EpKHJTjOCHUlWTo1+9ReOJQKnJqvYvwSxcGZ0U1V97ksRp+xwQxPsE0ROhSz5t
	 bsKAqhueccHcjp39eX7aj8/9labG1oKUPJwp8udTc3Y3v80ROiIAPYwIWAlsifuCLVbc0
	 e4U21mTsGET0EPSVbcSyqzmF8vw77x4jY5u6wgs26cMcUJYWeqfAvQ7mqco2GHBdoyL+5
	 dKduSeTpOLstV7ihlfjJeD8fSM47yxK3lP7tmIk6eJOR6fmwTDq99VOAiI8oiLHZ1vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681332;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KVP5yK00k4oDz0IMGboWbIxBY4GoRStULYIycpXQwww=;
	b=Osfjk0qL7X6hb/fQ+XU0PS8NwxizKvcJRRv9RthlkL4B7e3tAm3ZH7jK7K4vn85y6BuI
	 i2VttnZFGZUP/XlhbjUJNaO9fMm5uGwbg+Aa089zmhUIsbdHzhuYIsRYF7wD7vuale7VV
	 /+kcrGfLwZv3i5ayt8uqebFBsw7Jg5odT7Lh5PU3+IjANPGYoCHQlfPXq2BOEA37CFjgU
	 97bHq/5O/PBrHM/dnDKVh83aPicumBLonBH37EGpydI5Ji9G8hDg+W6BfEcAvlJA+Kg1O
	 LhGsqbBP68ZRatoTwsrtr45jSYpFwJy8pIFrrkd/AJMred6X73TOTVY4sD3JwNwAYWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=lmKcUeWq;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4279606A6A1;
	Mon,  7 Dec 2026 22:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4279606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=lmKcUeWq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681324;
	bh=KVP5yK00k4oDz0IMGboWbIxBY4GoRStULYIycpXQwww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=lmKcUeWq0r3rH0UdKYblmFHnd6n77qEVQSaXvWMqxjQOywINgHglzYwgen817F4e+
	 Niu/D74OlUYhEito1PxC1kKgwaXHN9USZ8u1+hfjWBldtYkMILDvbKUU2/oskk79/g
	 /ygCILiw0jqgHviewDHOIj/hiA6yDTQU6KTP4l6Bujv/c3ur6L/nJBcxKawA1XuSJK
	 UClBgCcvI0lfPWVtwDzBxhnT4+zj0bhfHo+fQLe/c8eMs+exYoi/7Ax4JyTm7WB/Zm
	 05JKO5wJ2ZmWCdj+NoQ0DXDpeSH0v4c6v1eW41JEf/fbrAC0JYbJGjvHkFUiyoTSbD
	 3VotxH8uq9wqg==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7w5vDGzcGr;
	Mon, 07 Dec 2026 17:08:44 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 14/39] selftests/sched: Test the root domain rebuild in deadline_bw_test
Date: Mon,  7 Dec 2026 17:08:31 -0500
Message-ID: <20261207220841.513911-8-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248179@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <7cc515df44c4d54245ab5c3427cb3a7a3bee04b1.1796296313.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248179@kernel.org>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Can unchecked probe(NULL) errors cause false passes or wrong skips here?

Yes. In v15, a probe() error will be a failure. The cases that need
room will first check that there is enough, and skip if there is not.

> What happens if restoring sched_rt_runtime_us fails with -EBUSY before
> the killed 50% task reaches its 0-lag time?

The restore fails, and admission stays off for the later cases. In
v15, the restore will be retried every period, for up to one second.

> This isn't a bug, but both death_zombie_hotplug() and pi_departed_moved()
> open-code this ratio instead of reusing the existing
> bw_of(ZOMBIE_RUNTIME, ZOMBIE_PERIOD) helper.

v15 will use bw_of() there.

> Should death_zombie_hotplug() and the four new hotplug cases in
> hp_cases[] skip when ext_switched_all() is true, as hotplug_server()
> does?

Yes. In v15, main() will skip all the hotplug cases under a sched_ext
scheduler that switched all tasks. death_zombie_hotplug() will skip
too.

Thanks,

Mathieu
