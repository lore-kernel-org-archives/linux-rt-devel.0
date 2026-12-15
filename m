Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364736;
	b=Ea07d8f7UaMLIf9L0to7IFxtfLpJ6rARQthMjN7NZfVer3iXWwyaDdvF1KSwJVYf8+cF
	 Y5xqxMh36bNi/Z+B0ofpB6ZXe7BUJ8FC3XAg3Q2c1v3baAl5K8rnm+NQgG51/ndSmaFXN
	 8+7yjiyKXe4c8L6mWzYbRzXCbgmqH3ywsKIdUM4BOmQqpE/J2YFUe7hc+TMyHiZJeB7he
	 bqYY2GOyAX/uL4CuptV0aC5a2k1ik19PqFqfy68wu/Wj0pcCzHPAIPxxewMs1Hh4xlNN9
	 nuNseyyOegqIzNLDHyDVLy8t5rvhvjZVXR5hOvu1HaIyFQUcNjfBVSMOIrY3s0QWc8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364736;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=f9wHJRTL2cWJRozkSGyhTTvxp4Mo5l13ASzsV2YwGzM=;
	b=GAjAVSNntiRc56y4DcT5q1RH/yeSMd/NEaT6zXjVB1Kg3Wez5nORo09QgQDq5M220EVg
	 ZuVHyAEMq25+J/Shx7vtbKKUaq/dtiBazfCsG6J5/REyRfwHsmd9onwCMhKFEoZ6deZ8s
	 LOHheo5nHI2yY9/KREu1kMHktdrob1pPQDYgSx6gsYNcIzpCkR45q5iwsWarRQCjYh23e
	 4Ov8VTw3v9nRassPkiarSuBrc6d+ZWcZzp1JBbRFL8mxzTPMzofgywSXdBTUxmlcWbrSF
	 de3hS9Q5qNHlUv+0MNQtl5gEq1VszbWk9jVPuziuz3h7ewthMWGX+6ZROp5Js5VSFYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=iZnn58Ls;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OmRN6Gs6;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC137606A31F;
	Tue, 15 Dec 2026 19:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC137606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=iZnn58Ls;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OmRN6Gs6
Date: Tue, 15 Dec 2026 20:58:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797364733;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=f9wHJRTL2cWJRozkSGyhTTvxp4Mo5l13ASzsV2YwGzM=;
	b=iZnn58LswyewfUuJpwilTEKXzIqW9dwGwyMAjqosUYNEbdj+jeqTrCo74PVg0UDeKtpTrM
	uvVrn1ShJxQEUVC7/JvKgGs3EyTruOiuZreloRPWcPz7MOTRwxnnyARXucnOmfF8YgmaI/
	Tit5l6Fvy9TAf/0zOLJU/5d2Crw5JWhtcGjywtfRDNJWVmCrwBQEjgrDSvMquS4VKGA6Qn
	kyZuAa11x63lGRL/gJbGxtwybgoUqDy3Ly5BNxASvCOeIABVgrC3hNUH78Wt5MwhVBCnML
	N/3TGQMU8sEBcv4E43vPwao+/scFrqSMASvbFFWf4QxFBMTy7dl/9nWUcPx49Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797364733;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=f9wHJRTL2cWJRozkSGyhTTvxp4Mo5l13ASzsV2YwGzM=;
	b=OmRN6Gs6XBf/xGAusnGvp4KiMTJVWTgobjg9+GITdcIxQR2vkGa16Ty2EwujmL7hKHVwVc
	t0GpBpKcaAj3qvCg==
From: "Ahmed S. Darwish" <darwi@linutronix.de>
To: sashiko-reviews@lists.linux.dev
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
	Julian Braha <julianbraha@gmail.com>,
	Emanuele Rocca <ema@debian.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ingo Molnar <mingo@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	John Ogness <john.ogness@linutronix.de>,
	Derek Barbosa <debarbos@redhat.com>,
	Zbigniew =?utf-8?Q?J=C4=99drzejewski-Szmek?= <zbyszek@amutable.com>,
	Daan De Meyer <daan.j.demeyer@gmail.com>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	linux-rt-devel@lists.linux.dev, debian-kernel@lists.debian.org,
	linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 04/11] Documentation: Describe kconfig-audit usage and
 design
Message-ID: <ayGb-9riIZ-gNrzj@lx-t490>
References: <20261203224916.118064-1-darwi@linutronix.de>
 <20261203224916.118064-5-darwi@linutronix.de>
 <sashiko-outbox-250776@kernel.org>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-250776@kernel.org>

On Fri, 04 Dec 2026, sashiko-bot@kernel.org wrote:
>
> - [Low] docs: kconfig-audit exact-rule precedence contradicts
>   _map_pattern_rules()

In draft v3, for correctness, _map_pattern_rules() skips symbols covered by
exact rules.  Thus, the documentation is OK as is.

> - [Low] docs: kconfig-audit enabled pattern rule misses zero-match
>   failure

Nice catch. The docs in v3 now mention that an enabled pattern rule also
fails if it matches no symbols, unless an exact rule in the policy matches
the pattern.

> - [Low] docs: kconfig-audit Invocation section omits -P / --policy-file
>   option

The -P / --policy-file allows passing an explicit file system path for
policy.  This is mostly for tests rather than everyday usage by users.
Thus, it's omitted on purpose from the document.

Interested users can stil find this option through --help.

> - [Low] docs: kconfig-audit omits duplicate name_pattern rule rejection
> --

That's on purpose as well.  If a kconfig symbol matches multiple pattern
rules with the same priority, the tool will generate an error.  That's also
documented elsewhere, so there's no need to make the manual unnecessarily
verbose.

Thanks!
Ahmed
