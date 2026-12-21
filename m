Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872483;
	b=vA4rhbfhu49Ym7fYEvZ1wleCxklomYLl5r4kp/nawLqMsotgTWckDli22BLD9oxNU2cd
	 HluvpriCZEytjRrPMaa/83/rDf4xqfWq5IRc79u4kNRTNGqNmtCKYxU/K6gPGyM+r6BUq
	 7BdfIoYzhu/P0IdEYLVzKtTvx+yeXDYnzMlaBnM5p9CROPEZI7JmSX/cnjnbXmlhJgAvI
	 AGrGcwoBaJE+qEOQgfHLLYfTSdY3FtLkb/i+Z7Pb5rYIJK7FKWhmKYd8/7sMrKEAZ25Wz
	 vBg6xS1DO0jhmkJ06BljyAZoZCc6FHl1xT2U6UpdBapdhISg1AfITt+qYFaGtwtUmVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872483;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:Subject:
	 Cc:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=Zb4j4wbgGq9vicdFqALl+4hiwODmrQQjDpPsSnT2Zgk=;
	b=nK39mmXLOA/I0/q1FqhGdQ4H6XSqFeggNOQ+Ui4ByN5Y0bN/6u3EtdNFckWtuwPv5eYq
	 znmWrUf5opBmXLN8CfLRefNruAfgoIWHzLtFHKA5It5uN8lHh5IuUFQhKwpUH+AQScXer
	 CfPkGfnWi2Fso4J4b55hKSkZsuo+9IvzKx01LVAOGTU+IFG9hsQYuQXBQkTANyrrZjGT5
	 anrkaEGNMolDG259cykpRO9zpzPFFO5o4k0RwVisSKMKavsqZB4klWlINalhRVFwMnhni
	 GLIl6P7oHFFDlyDOzseU43X9KJOLWKy7yc8ns0U7cu/6srBSJJi12JWTMJPMY4ggbPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b5acgl1R;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31894606A334
	for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 17:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31894606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b5acgl1R
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id D4E471A1B86;
	Mon, 21 Dec 2026 17:01:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A944F60360;
	Mon, 21 Dec 2026 17:01:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E3648103C1963;
	Mon, 21 Dec 2026 18:01:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797872481; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Zb4j4wbgGq9vicdFqALl+4hiwODmrQQjDpPsSnT2Zgk=;
	b=b5acgl1RohnJoen4cC6OokXH0jPuOy5o3FukF5GNpDsvXSuBHnNKI35ykXWIHsdAJpnaJW
	ThjA/ifRg21a2kxsepX2oYd51x5p4Thj8NEeja98I/E3n3BZWD6tPnIJaFHF+XU7yrIVmv
	ItZYFjXhASeVrzCvmjhT8inRrO4uAxoAFQKj7hZLiHIoCQl9VNERZKdtxl1q7zHzcqH+cj
	lBYPW+YMW1IJ67i4Pg7a9VnaPOh7I7ih2Ja/IBSV3lbas5a0br1wk31KBKAXCR16cVZcn9
	1zmfTruNwjIz2hXqc5bzI71BXmK7ckBxNKjirZrPL0aHyN7RrIWBpDVjoZlT4Q==
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 18:01:19 +0100
Message-Id: <DNQKLQYH68WT.2Z926ABSFXQ9A@bootlin.com>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH 06/21] MIPS: BCM63XX: make the interrupt controller
 locks raw spinlocks
Cc: <linux-rt-devel@lists.linux.dev>, <linux-perf-users@vger.kernel.org>,
 <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
To: <sashiko-reviews@lists.linux.dev>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-6-860f28dc63e9@bootlin.com>
 <sashiko-outbox-281661@kernel.org>
In-Reply-To: <sashiko-outbox-281661@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

Hello sashiko-bot,

On Mon Dec 21, 2026 at 2:10 PM CET,  wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] MIPS: BCM63XX: missing Fixes trailer for raw spinlock conversion
> --
>
> commit 1cc7cd24662eefda6091dcac9ffb5342912d1f6a
> Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
>
>> MIPS: BCM63XX: make the interrupt controller locks raw spinlocks
>>
>> ipic_lock and epic_lock protect the internal and external interrupt
>> controller registers, shared between the low-level interrupt dispatch
>> code, in hard interrupt context, and the irq_chip callbacks, called
>> with irqs off.
>>
>> On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
>> switch to using raw spinlocks. Critical sections are tiny: they access
>> a few registers.
>>
>> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
>
> [Severity: Low]
> This fixes a wait-context locking bug where ipic_lock and epic_lock were
> defined as sleeping spinlocks despite being taken in hardirq dispatch and
> irq_chip callbacks.  Should this include:
>
>   Fixes: 74b8ca3f3160 ("MIPS: BCM63xx: Protect irq register accesses")

NAK. This is a bug fix only on PREEMPT_RT=3Dy kernels. But MIPS doesn't
support it, so we are not fixing anything here.

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

