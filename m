Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413850;
	b=X8Tfh3Yn4toCdHjiINhMa36/JIzZBJSbk5HX8h3xf6VLXkpy0ERq9wGdqqrZI7R1SBdH
	 IkoPD/qj8kxfc8N5Hpfq/ll2UUjP6N7bqT0FWhX+uDTxrO1IjTMCjPLzGw+OaWPirrEf7
	 gXbjxtQP9hmdNc74vIuKRs5MgKcWyhoSb+M4szGDi7Idazis+n6/gtu7SGXFOShzHzdJR
	 GteWYlSGTKGgazSIlTFXlKb1DeCq7sJvs/vyQKjb4ZoiGyl7uRmmY4HKjo66nof1srAOZ
	 k0a6zvk5sNIaEDvszqr4nTw9/gUoWLrMkc9NevGMABnJQnFxWSh6sXEddkfKhqVAsgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413850;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=3sS+jQ8aeLMQFoQBQaBDcqplcKDlEXIAG1kMINCdQFc=;
	b=Ox7vJcdyzhMOjnEkrlSDlfg3gqjUdGYylCInXt7eAEvbTpcsvK8CvLDMVG5gq/4nQm9z
	 RxIiGG5QrYtxtM2A/MjRctIYjxrIzyUI9s9Pa4q9LqftRIDuQ3JSARB/pHchoj698Oh43
	 sLczZ0swqU3eM1ykOGIBa84CTnUE6rdv1fkDiCNWcZljVeeiaHPGhL5T9jF74Niop4UKl
	 RLT6pUpWPofbeEf83K7m+DNJyqC6q0Xf8kvVJnNHDUgllxfjvRbdDMq2JbXDFJ7Els41n
	 CA1ln6xUUGDUky3+HCEwr/FhQrMtgxdp8XH5InypZXVYmU4wW9WDFXL/uyriHjDPMxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZVrDvcP3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xwAJiZQY;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8123606A32F
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 09:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8123606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZVrDvcP3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xwAJiZQY
Date: Wed, 16 Dec 2026 10:37:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797413841;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3sS+jQ8aeLMQFoQBQaBDcqplcKDlEXIAG1kMINCdQFc=;
	b=ZVrDvcP3704yzZnXYhloUSUF4S4Y+MxB91iysAsxY8RxQengG0WSOsxWNpgckj/BFUTLOE
	Ox6DIFd5BKXy6KB6RtmFjKK1GDPKSera2Zjlhv46ozgoNpJlLzFwnT++eW+/wdrgO89eUU
	bBX88N2KzG6IRyk71I687emla6xS2Bh7apZEsruyk0q9Om8wlM2fzNJocSkP71AaoR5CWk
	FFn05uZR8GB0crYz/OzTDhnkqyTQfHddL1iaTwp/texqCxqUbvVTIJgvN/+d0P8JVHUzFQ
	mHvjHPqH7SoAZdNnVHTHpy11JvaY2YGBOzDOR4pGCiojOhyuFQ/hQ7+UUeNxTQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797413841;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3sS+jQ8aeLMQFoQBQaBDcqplcKDlEXIAG1kMINCdQFc=;
	b=xwAJiZQYDJbDTRqyOwxC0rySFh3U9177eGQ+Eaw2mAi16/FEBCx9z/iQDPYYifFouVPUCf
	bzUM/C3XcCQdNwCw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdhc: move IRQ handling to threaded
 handler
Message-ID: <20261216093720.atTIVJpB@linutronix.de>
References: <20261209034654.237594-1-shanshanzhang711@gmail.com>
 <20261209081634.ZQ9pFasM@linutronix.de>
 <20261209161130.Qz2Vnt0p@linutronix.de>
 <20261210070207.367475-1-shanshanzhang711@gmail.com>
 <CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com>
 <20261213111611.209378-1-shanshanzhang711@gmail.com>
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
Content-Disposition: inline
In-Reply-To: <20261213111611.209378-1-shanshanzhang711@gmail.com>

On 2026-12-13 19:16:11 [+0800], ShanShanZhang wrote:
> Hi Martin,
Hi,

> remaining value here.  I will drop .use_raw_spinlock in v3 and update the
> commit message and changelog accordingly.

I don't see a v3 yet. If you do repost as described, feel free to add
| Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

> Best regards,
> ShanShanZhang

Sebastian
