Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177562;
	b=MzD1Z7F8d2wN23TLmcWExHJ2vPw06xc5gW9VmU+zlhc4R6UolgybgKlotZV4g0vcgvOZ
	 l02zaLrEaL0Iat1Y3l3fzP5TzuKw7DQqxgzER5irQBTur7cU5EU/vMDe+t2sMk5XCSxsv
	 9JjfIpXoUQLMxzjKXUkjV4ksMMrdG/0gVAmtsav47rtbc1LsS0ZMN+xx1gLiiubBBUBcZ
	 EUaLtb/qUkMAFzFsXzXurubQwosaooa3eXvmdSs4Yq+U76jmga0/w8e6JqG6ysOZD11R6
	 pPFfTSGo28YI++oNkYkJkxapx0Rg8K6H8+XUpbMyGdcsj3IWrKf+6abc+6HLT4gm0hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=T419/zSFQlr0yX1HqbJseGqVC0x2sMW5k5JUHCmmcFg=;
	b=J2OusYV814xUsgh3Fjrt/TBtoFZ838ZccK0ENVxuLR1SeGbs1ckfJJgYGfneQkR4f+ZX
	 KJiVFDt4XATIhMOWafFRw5eJisfuJwkAdPfkLQoKQgvNSN7SHNw5lqmHrODSFYEs7ewpJ
	 f8m3C4CEQbLPSmcKCEYRXj79/5hzE5BOOvR+jA7y+0fZM2xkaDFJe6hFTxHDH+wES0hTS
	 /wbuHsPWj1sIfMx2JMsytcykHImuW3f5L5pWUyuuDRF5VauxXZGW6QMdMOrCyRmXkPlFv
	 Z5fQBMMjJzRhhoetzlzEP8krFppD/ZFTZBUP92S/1pB7rEt9FOVI+5QCZadXDA5rnqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NbaDFgFa;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C557B606A323
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 02:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C557B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NbaDFgFa
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdab938dc83so4923806a12.3
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 18:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796177561; x=1796782361; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T419/zSFQlr0yX1HqbJseGqVC0x2sMW5k5JUHCmmcFg=;
        b=NbaDFgFa313OCeMk/aS2NeuBdCsNTCj3gLpU5MCzZxpDoKgNdZ18sS5xjeOcPe3x6z
         ys+K+zenZRIQ6FyJ4BkXwo4i6umJRckB3lOs9swQ2WIoE0LdcMAD2NczO5qVFzySYbJc
         To7vHjZQkX53dpR40luw4HQbDbgUaHX9fF+OC/43aw8VNTjWd3uPchdWpDJ2+UjSEVar
         nKU9BbHuwiu43W7JBckkOlV7vlTuMyk9QzjJbiIMbjO7dtvb2j2XP+C7279gVSrNgL1r
         rYIFpDwCOw1m99hOpRCvKD4kmqanD8DNcyER80yMBIHdprAyDWBkuJoHoQmgHzvEyjmd
         H0Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796177561; x=1796782361;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T419/zSFQlr0yX1HqbJseGqVC0x2sMW5k5JUHCmmcFg=;
        b=1hbmhsKzYTGSO25zOZ5o63sWDdNwSzqMh0SPADzRl6kCtrW4YK5hgpaosG0hn4C6Od
         rhgM+5fPTXfKACrvkMMEDEvFxKo1UKn3P0S72nHevmAMpJC2PM0T1m/kqbUzYXBTgqfZ
         cyomS1tuMnCcoLlAC2W7Rr7gZTQgR5nJRrUw4bRkr7F0aE1SPoib1l+H/PHMC/sZ/Jer
         lPj5rrfjevPb0hiB7wHXIPOg2fVjEbDOoPORMOfKTsqdIuXIlDbPyPv/lmdknrMaBMrC
         9+nKvaLAnWVat63qKVS9GPq0bLQFb2fvtdGwdsvINeTM5IViUaduBrDptmtZRrk/ul8v
         OcfQ==
X-Forwarded-Encrypted: i=1; AL+hErHbPyKb2NCEJ5E7BrR2lbRK3nnYYjUzzlINK0BbcgIByRzEUC3r9U7mRHbR9kLNWiYivXpC89jPnmPQ5bFH2g==@lists.linux.dev
X-Gm-Message-State: APuU4Z8IWrsKGEFGI1QTy4b2pv3N+PVkhKMNrgLLKUjspMazp8gMrmgE
	WTJ2fSJqTMFM4gtUhBKiob8rhtrzB31QnlDHcU/5SyF7FySFUZoGFk/2tNcawKna/y8=
X-Gm-Gg: AZFdTZeeFK1tDTMrBLLYQiEW1S4FKJKGJ3KVOCLfw+DDXrUclyC/P+WbceXvna4eMh4
	Dv6bgFk7f3zli+yuONJ9gTSRkBqx3EZl/upFipcmvzdOehAftao9yMLviBkIx//iTW34Hz/y9c8
	TE5LeejY2x1jhSdRDCINhtAuwaJrYUsiCvwlUTnlsr7S6cAFrXvKHFWKKYrdB5searg8Ld8aM7C
	uIm5mPh3RxfB5lIgKfvrHrItSzAh38ZbX8G14XK8MqgZe42TWyDBq4kLk9Ux7U3ZARvJpY8iYnO
	sbOoI5XqJDbCVFNYYGxiMpBRXyQBXIJQvYg3zNxsYVQkVKFU/Pbw/gdiVJl2thD7cOvL86DInR2
	wV0E+jiERtcgTqMF/CfYxBWHDECAxwUYF66O0ypNhzvwD9e1TvH6Z93ltW20REa0+iJNVKpTFqH
	QQi2XFRwzY2SUdfl+vT6+tj8/eeasAyswYU9q+C6/Q/nsx333BiTUnsBVVzKWSB5KYBycF/tQip
	5fhuU9q9DW+5ETG0gAd/jzpIMP6w5aV9Y/9MJ15QHQqBefqxF3KQkYv5r8Rr9APeuY9HRF04ui2
	g84P9CsYThqUJnWuo4O0mTS4mQ==
X-Received: by 2002:a17:90a:d2cf:b0:3b4:12a9:2dc with SMTP id 98e67ed59e1d1-3b41c7abf82mr40505617a91.8.1796177560961;
        Tue, 01 Dec 2026 18:12:40 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5210be133sm28548899a91.11.2026.12.01.18.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:12:40 -0800 (PST)
Date: Tue, 01 Dec 2026 18:12:39 -0800
Message-ID: <20261201181239.f00ecd55d127@baylibre.com>
From: Kevin Hilman <khilman@baylibre.com>
To: "Kochidanadu, Scaria" <s-kochidanadu@ti.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, Christian Loehle <christian.loehle@arm.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: Maulik Shah <maulik.shah@oss.qualcomm.com>, linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v2] cpuidle: psci: Allow domain idle states in s2idle for all CPU idle states
In-Reply-To: <3d3924f2-9fd0-4ca9-acc4-aa82bfb2f6e5@ti.com>
References: <20261117-topic-lpm-psci-domain-callbacks-v2-1-744884105846@baylibre.com> <3d3924f2-9fd0-4ca9-acc4-aa82bfb2f6e5@ti.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

"Kochidanadu, Scaria" <s-kochidanadu@ti.com> writes:

[...]

> The cpuidle and genpd governor select a domain state considering the
> next timer event and predicted idle duration.
> This does not necessarily guarantee that the composite cluster state
> selected is compatible with the CPU idle state
> requested by the participating CPUs. Should'nt the firmware act as the
> final arbitrator, rejecting composite states
> that are inconsistent with the overall system state?
>
> Thus I believe domain-aware callbacks could also be enabled for shallow
> CPU state in the regular idle path.

Possibly, but I intentionally left the regular idle path out of v2
because it's a lot more complicated, and I don't want it to be a
dependency on the s2idle part working.

While I agree that the firmware *should* act as the final arbitrator and
reject states that are inconsistent, I have very large doubts that
firmware does this today, and how we could be sure it does, so it's not
something that is safe to assume.

Kevin
