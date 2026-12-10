Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.119.170.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897934;
	b=LKOed+qL7NB2GQLlkVcrR1m/mOnmn30S1Zgt1OQ75v90DTi7U0cUDGNrs4eOxnZlPAFK
	 JwzsKVA5rTZ2us+SM6RSWOWgxcQrpwXHaWIkS3csU7l0VXoAwot8kuQs2SQ9cAUJREyMu
	 srNm/wT8ipJNFA650p2esQ4AHnXcAlcEa+VNG07yh/MzSVMvxViP4g+R9EP4dNyG6uMMk
	 qSHobpVP//4R5PP6NMfhTATa2tpXYCN2QpeHrH81M/7fISwKDRKZTQAHq9vp05Q/nb4QG
	 5pBduU5V2R+HBvFJKU6apR2FUUeRvEeprmBcaUUkYxL1aWUbF1M5m9OJJaNMMTDt+CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897934;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=tLlyGtghFnmMXisoDFYfB/JCxL0PQE3N8zMCt0B0NEs=;
	b=H7F/DcwRh5X+ORnNuHevKFZVeVtndWg7/fYKJFZMaMPFvG85Z2gpKLQuekStJvseFcZI
	 wVFgXuZFgf3+/uAzMnMd0DAVXKyzX5u4gq8rS7gsIx53GTZOJawiWRmXvPBUtRHtr6yNq
	 LsEAiG4EZvXU4VivHYKdEU+js8zW0rjEqYZDcHESMg8Usl9gbCsrUbeV7/ewm+jXJSArI
	 T8rkWQ+oNNg6Z7/Jyw9V/TLtF9gYEYCMAhWuHl8NQiVjCv5JS5Y9amSz4G8iomroQ/uUv
	 q0TnIytI5SEqPWVxgVJJ+sYiV/PwIISBBJ3qG1spZsiav/5ReMwkG9v5m2taE4uNRSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crapouillou.net;
	spf=pass smtp.mailfrom=crapouillou.net;
	dkim=pass header.d=crapouillou.net header.i=@crapouillou.net header.a=rsa-sha256 header.s=mail header.b=K+3zWdrK;
	arc=none smtp.remote-ip=185.119.170.32
Received: from aposti.net (aposti.net [185.119.170.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D3B606A681
	for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 10:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D3B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crapouillou.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crapouillou.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=crapouillou.net header.i=@crapouillou.net header.a=rsa-sha256 header.s=mail header.b=K+3zWdrK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crapouillou.net;
	s=mail; t=1796897931;
	bh=L20aM3UhMVZCB1JYjN0I+tDZvXuTmLO1Clonil4FaQM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=K+3zWdrKN3DIOFJj2K5kvgKuXzgw7+GPnRA1orccvuKBMFBN8YJ0YFcgx2uvrYrA1
	 iCckvlUhesv+kzDaeCpaGYWGLDFWFzItPnPK5gyrs2Ek/gPMnAN+9Z3mNzULTvvevD
	 D9jksyXCLuV/NI/wMpNqa36alW2Ij8Uv8yVeo9R8=
Message-ID: <853da49c61a3f3ffed0c4de611d8a657afe1ba9a.camel@crapouillou.net>
Subject: Re: [PATCH] pinctrl: ingenic: Use raw spinlock for regmap
From: Paul Cercueil <paul@crapouillou.net>
To: ShanShanZhang <shanshanzhang711@gmail.com>, Linus Walleij
	 <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-mips@vger.kernel.org, linux-gpio@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams
	 <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Date: Thu, 10 Dec 2026 11:18:48 +0100
In-Reply-To: <20261210100914.417267-1-shanshanzhang711@gmail.com>
References: <20261210100914.417267-1-shanshanzhang711@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi,

Le jeudi 10 d=C3=A9cembre 2026 =C3=A0 18:09 +0800, ShanShanZhang a =C3=A9cr=
it=C2=A0:
> The Ingenic GPIO irqchip callbacks run in atomic context: irq_mask(),
> irq_unmask(), irq_enable(), irq_disable(), irq_ack() and irq_set_type()
> are invoked by genirq with the raw interrupt descriptor lock held, and
> the chained parent handler enters the same raw context before calling
> the GPIO domain.
>=20
> These callbacks reach the MMIO regmap through ingenic_gpio_set_bit()
> and ingenic_gpio_read_reg().=C2=A0 On PREEMPT_RT, the default regmap
> spinlock_t is sleeping, so regmap_write(), regmap_update_bits() and
> regmap_read() can sleep in this raw atomic context.
>=20
> Because the MMIO bus uses fast I/O, setting .use_raw_spinlock makes
> regmap use a raw spinlock.=C2=A0 The protected sections only perform shor=
t
> MMIO accesses; behavior on non-RT builds is unchanged.
>=20
> Fixes: e72394e2ea19 ("pinctrl: ingenic: Merge GPIO functionality")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

That's an old commit, you'll have to Cc: stable@vger.kernel.org.

Reviewed-by: Paul Cercueil <paul@crapouillou.net>

Cheers,
-Paul

> ---
> =C2=A0drivers/pinctrl/pinctrl-ingenic.c | 1 +
> =C2=A01 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/pinctrl/pinctrl-ingenic.c b/drivers/pinctrl/pinctrl-
> ingenic.c
> index f4ad9bda92f2..37adf3e126fa 100644
> --- a/drivers/pinctrl/pinctrl-ingenic.c
> +++ b/drivers/pinctrl/pinctrl-ingenic.c
> @@ -4394,6 +4394,7 @@ static const struct regmap_config
> ingenic_pinctrl_regmap_config =3D {
> =C2=A0	.reg_bits =3D 32,
> =C2=A0	.val_bits =3D 32,
> =C2=A0	.reg_stride =3D 4,
> +	.use_raw_spinlock =3D true,
> =C2=A0};
> =C2=A0
> =C2=A0static const struct of_device_id ingenic_gpio_of_matches[] __initco=
nst =3D {
