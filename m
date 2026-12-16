Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412919;
	b=NOsgrEm2Y83hhXJ+857u8Pjv5/nXaiCn11bfZj6TtCIf2WtaaiASvgzRSgrvXjGbi3WI
	 BcYn+nv15paRhZ79U/e2BLfExom70YEzuWCNOvJuZEFx7bwoteP5fuD8l/6IXQ1xYWZMJ
	 uPushXk/NF205OC7V6C4FUaE4bZjsi7mLDBQr4KxsKoSnGTa8ZHTeLP62SakTo2Ua8dvy
	 8FgVryKCVVndmOz8/M2K2LwS7SKIrOHXngwmtuoEseddhCpsQXZyDgrPWH1tJKLhFB9Ur
	 p0lp5jIIs7jx8kzmnNKG820xDi5N+G+vc0tehbyj0TxnTZfxr9vZZ8odVLSF1TfUILQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412919;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CKZIdvHCH46PyEa6kiiKd3T6WHoYE+3SXcDazw0WHak=;
	b=wY+KwflvAbJ2QYuf+c5g94yjV4tZwp9K9vGfM+j8vfT2TKyeAs5eFkp0wIK99p2cK+F+
	 77D3tK7yY/e0sBjS54tFchOCGiJFD5sXhqweZq85zG7GH0S4Sf7WFGmAlm9O35RvZVFOt
	 TZr25yEddv1qSzyEILcYax/vzl3X/KMgIbwMUKBod256jNzdcTmi9j+o8IXXNtIGPKkrI
	 R492SyyRx/QxQEmc7w6l9/ibHWIBFzObf0c93P+XYvG0Y961XwcLPZRBMiaC6T6wOjYRK
	 hY1qaNhunrAAYxrgfrzqlOuXQ33mkZGRohE+2MbP/WAUlatc/EL8P/v+cmTKywGcf4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3vXbkzw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53EC8606A31F
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 09:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3vXbkzw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5D081F01566
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 09:21:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412918;
	bh=CKZIdvHCH46PyEa6kiiKd3T6WHoYE+3SXcDazw0WHak=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=W3vXbkzwYjd8YP4uZffV4cIt1rfmFnA7xBJkBy+yrsv9/ezWLvPwvNiaww2d501HX
	 E5JVEufHZGGUMCRWGmBZmGFSDatvqs+q+yExmzPGxmt3Y2aXcqBF0tQSRQfPV54/bz
	 ex/wywM26IQzkRr1caLGJJABnPkxUpjEvNGj42/GB5pvKUHYCAJUoq6CPkupbQo2Vw
	 fCRSm6mjEum2JNE7b2FTw09ghsU0FZvYIZlTeZ4SwO6rL2TBu4/Kvr9fAo4O1U9Be0
	 Uu3ABVHYFEENuOk/0HPal2fvG+8beBh7ul3ZF39BBuiWdaqE1xTzkM46wh2NsVA6Ic
	 2FQD/iuPRVBAA==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a13bd8d7so1194499e87.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 01:21:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEOrUe0Vlpi7UaQ/WeUEbU2eZ5OdVH20jnkNKCku5eXCandDap7vfPfYHSn3JtzeUpso6VUuqbG7o+abK9dsQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEvDXWW7/QpMhHOyvN6R4lBaqFkftUZF287RRvUqLKEaT3NOh5K
	opUyUnKwCwdUJYgTDDPIsBRIaDa4viY6SfvXlckkF/kyO+kIrFTn7HFyCUUjkkg3ZBtnWUZp1mP
	2hbeNPxctgBFlMRLjQdi2gMl/qP+lRXg=
X-Received: by 2002:a05:6512:a35c:b0:5c1:c192:906 with SMTP id
 2adb3069b0e04-5c54bc9a9e6mr439491e87.4.1797412917735; Wed, 16 Dec 2026
 01:21:57 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAD++jLnGKRRcsR7JRXGT6A0G=BRc9-GTenYv_9AGM345z+3=fw@mail.gmail.com>
 <20261216064457.101474-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261216064457.101474-1-shanshanzhang711@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 10:21:45 +0100
X-Gmail-Original-Message-ID: <CAD++jLmGoMbj-ULZe+pxzn2+=JycqR=8HMNz3+KMcjeW2p+HiA@mail.gmail.com>
X-Gm-Features: Aa3M54rEiowMVzbKIRTdtkMcuJ58t912Nl_I-8TM_VmWu7yXPMSMWmo64Wf7Cv4
Message-ID: <CAD++jLmGoMbj-ULZe+pxzn2+=JycqR=8HMNz3+KMcjeW2p+HiA@mail.gmail.com>
Subject: Re: [PATCH v2] gpio: uniphier: Use raw spinlock for register updates
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Kunihiko Hayashi <hayashi.kunihiko@socionext.com>, 
	Masami Hiramatsu <mhiramat@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masahiro Yamada <yamada.masahiro@socionext.com>, 
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 7:45=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:

> The UniPhier GPIO IRQ chip implements .irq_mask(), .irq_unmask(), and
> .irq_set_type(). These callbacks run with the IRQ descriptor raw spin
> lock held. uniphier_gpio_reg_update() then takes priv->lock with
> spin_lock_irqsave(), which is a sleeping lock on PREEMPT_RT and causes
> an invalid wait context.
>
> Protect register updates with a raw spinlock. The lock only protects
> short MMIO read-modify-write operations, so it is safe in atomic
> context. Use the scoped guard helper to keep the lock and unlock paired.
>
> This was found by static analysis; no runtime trace is available.
>
> Fixes: dbe776c2ca54 ("gpio: uniphier: add UniPhier GPIO controller driver=
")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
