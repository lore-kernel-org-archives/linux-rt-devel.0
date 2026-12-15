Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366091;
	b=rK309b80W4NNcOyLRkAivj/5GzbkRfTxIDdhjumTbfBTZmDlYoLl3Dno7osOmdgdNls/
	 Fsvv6VedojWHwBVKXCpicpcVjhWbNwGLiijBKIqIiyYjBxVwou0hlyIucLZClhcjjXdRv
	 KIAUn+9XJxAcztBW94Ikeih7p5Xs/RzUtIWXeJFPFPfVFB1ZvAXp2yi5m7YeZ/WRTcZDm
	 8oiedhBVGrVNG/OnXs/3kvRFf7J5bJ4jaojbL04sqGSA+SGAQpXeizZqeZmZsA77fozyw
	 yBkkDNihnM3zksd0c3w0Ccqyk7GZRMs2IfonSnx9B8dF3tUN4ZwITNhf8fVwbi+Mc/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=QBNDKaYA79i4awbeOxLv7kEgbZgiM+U3+qzYO+Y+0dI=;
	b=hNuq2TxnwLCwOIBz1cHCW7zZz71sKcJ/kQ66ZSBqDhiOuO4OQr0E8mJ6elTvjv0bVXv+
	 SvXmBQn9pJ68JfLM5G5+fFmi54EHFE3r3scVWl3yWA4LseA+D3HQFE3BcIJxpkwYM/tkR
	 GkWF4MzGj0z8v3RxqhyHXoT9Jjuxkio4Z6DfSAENnMOpt/13N+kXWST9y61b0gYwigeJW
	 MBsLCiHKXKt457ESFVJdwQfIXTMfyw9BUa3V50YpIMuyGf5uQXh+ZgVJq1FIkVuibMAYt
	 Hvo48ySHOhKR8G/6DofPCEPCZ4yrrJ1yl5DWl+OAn2U5pDEJKdF+edfw3LjUCHFNefQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kCpjYBY2;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FA5606A31F
	for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 20:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51FA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kCpjYBY2
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso577565a12.3
        for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 12:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797366090; x=1797970890; darn=lists.linux.dev;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QBNDKaYA79i4awbeOxLv7kEgbZgiM+U3+qzYO+Y+0dI=;
        b=kCpjYBY2JFQGl6ieeTyMWPks8PIK0FfXzU3xUyED68wicj4b/J7uWRUQKxeCX+/agk
         JkLYMQMzgVLAsZVaT20ND0Z5GmQEWUSj1mDKW7qwqqPa/2Q6yH32nsZ+w3OCPwCvxfH3
         U87gUZju6wEAUZXaYpqy3nVnvthgHD2rrs1pcrQSzrwcgZzc9m7AUpuX0oLhL/NhMXN4
         ho5O5+vw9/oyvYJDAUmPKXfn8hhVjedvyO+u+UoaJzPIdKccpYlKduXcWdFsjtDA21x6
         NTmXwWHRPNo0eQPyHQbUhE8ArrJeQmaIoSzFBdez8kbkIUyFVe77r4AiVa5ABBPFhRz+
         nUUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366090; x=1797970890;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QBNDKaYA79i4awbeOxLv7kEgbZgiM+U3+qzYO+Y+0dI=;
        b=Fz8d42bUlBCmw2s2p9+n0UGcpY/91ZvWlXBmSpBGtbPXme7tjwiR2i4hr6DzM3HQuD
         SFT72JfEUYFrOev4tRMscuxqQpDn6FlgXrVGf/pdPbpfKOZ0rXKn7czFef+QlMvQkwi3
         txI1O4dPQfLjtqpQnA31uaeAQsF6Vpg+lkva3oUqfuuupWDb2sWxbZ5pC19umsJBhws6
         l+B3LaynAqpCVd8oB2K2080Y+RBcZ7hsbFIoyrVWxqoXWnEMHEhFnoj9M/Csfjqjm9Fh
         U4mKWUGeG8qi//iJ4SRmONflt3LxM32DM1OWWn0ZlGquAwhcd0wcexUHs0zSFskbGxyi
         Bq8w==
X-Forwarded-Encrypted: i=1; AL+hErEntYovqBQEiuRuWkRXR7fXrKzwzz2T2gl0sas81Vlo+YMB7vOIcNkLq9g/7LVLqfko/TIGWVsWu1tiGU4NKg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGjC8lgxblg4UyDaZbLDZnyeWn0VffFpi4T/feZ6idcsgr/yuU7
	OTEpCLQdAcTYTOYNhQYbi/9d4GUVAVeKemjOkGasXKy7evPDeLqZAKbE7z8Ddw+3kjY=
X-Gm-Gg: AZFdTZce5LSv0Xc4DsfvR34mpfjKECmvMTfDtiggJxsnmwE4Q3Retn02HzqtvEwsxqG
	5h/HO1TIdO65MAGU+ympws/4b8hVHMoxWWlLbb6CkkZT3XkB+2YFAqTfHdIsxsJgmK9vwRND8L8
	89fvlx4Qp8HIgDGBKi0YfMvrwpgAueLIBtLCdsBDzTwvsGx0CiipaRJJHD4qbUXZSIOYsElv2y4
	CH+FaePwvUpd5qXqfMbHQHI/G4htNPt2cb0K+La4HsQjPJ26wXp+HJBWDZTDXXB+qsYSeq49UiT
	ahQLQ1XuI/l27SIfpOmTw4/2eLIjPURpyVSvmedkH8irJmfqSwK2rcQslOXXbJvhoQIP84ON8Do
	O3M2a7KMNkerooLRMAx6iU4PcJJcVh6T3nRX5gNMBdO0W9UthP/Wp9xz3dEltijCoaYOE4117cq
	FmLVldhjD9hWF7FLAx4aWeyB9lCF55hQZZfQsmQytIF1NLMYtbFI+VtXDF0ZrFvuKxk1AUxXdBt
	V+sdQ9mmi41kA0rk8tnW5KtJvtqocr6g+riJDgkj9rA0ECiMhk/0vD1KOwvNV9CGY/4LD35+pHi
	f3AOHRTUqrbD/fccR6gfpvJVkXEdDZ/686DEsNVJWO/hlt0=
X-Received: by 2002:a05:6372:4584:b0:3eb:affa:32c9 with SMTP id adf61e73a8af0-428585ff141mr48200637.0.1797366089648;
        Tue, 15 Dec 2026 12:21:29 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce3dae66eaesm244496a12.8.2026.12.15.12.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:21:29 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Ulf Hansson <ulfh@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Sudeep Holla <sudeep.holla@kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Christian Loehle <christian.loehle@arm.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: Scaria Kochidanadu <s-kochidanadu@ti.com>,
 Maulik Shah <maulik.shah@oss.qualcomm.com>, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v2] cpuidle: psci: Allow domain idle states in s2idle for
 all CPU idle states
In-Reply-To: 
 <20261117-topic-lpm-psci-domain-callbacks-v2-1-744884105846@baylibre.com>
References: 
 <20261117-topic-lpm-psci-domain-callbacks-v2-1-744884105846@baylibre.com>
Date: Tue, 15 Dec 2026 12:21:28 -0800
Message-ID: <7h7bhal2gn.fsf@baylibre.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Hi Ulf,

In the v1 discussion, you pointed out that genpd needs to know about the
per-CPU idle states, since it can otherwise select a domain idle state
that doesn't fit the state of the CPUs below it.

While testing this v2 on a TI AM62L, I was able to reproduce that. When
the CPU's power-down state is disabled through sysfs, or excluded by the
QoS limit while a domain state is not, the CPUs only enter a retention
state in s2idle, but genpd still selects a power-off domain state above
them.

In OSI mode, the TI firmware rejects this state, so this series still
works as expected.  However, s2idle keeps retrying it until wakeup so
there is lots of wasted cycles repeatedly attemping a PSCI state that
the firmware rejects.

To address that, I've posted a separate series that lets genpd know
which domain idle states keep the power, and which devices (here, CPUs)
are suspended in retention, and limits the domains above them to
retention states:

  https://lore.kernel.org/r/20261215-topic-lpm-genpd-retention-v1-0-733b7cdacbd2@baylibre.com

There's no build dependency between the two, but the new series keeps
this patch from hitting the case above. It's also a first step towards
making genpd aware of the per-CPU idle states, limited to s2idle for
now, like this patch.

Feedback on both would be appreciated.

Kevin

