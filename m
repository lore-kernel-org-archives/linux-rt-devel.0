Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617314;
	b=cvkF1lzvkfzCkxOeedrHhk0VuWTa6/S4ZHahvMmt1befDU/lkTx4ohk2noIpRkptkoqI
	 nyKfBEM8iBOPSYymfh1WbYdwNUkZtJgeKm+m8if43WTb+Mor0irb6ogI8vS10quGwX1iF
	 O0p637VTo7dJ+T3ORR6EYmCw6lQHtoqa1yQVmHaag5rNJ3/sKR53RFpFiKYCLXqfCVkDv
	 oYOcYcEwth3mKMfSzWhTLMNfxO5707aRZgB74PsZJb96LoJdikkHHOhobl/8qCv7TIott
	 lMKFHGn5cx1rD3hZn1LACkOwRcrX7m5QZT55VhtyvC+lMMYO00Ezs7jyAm8nVll8V0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617314;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IqWbDsaWNzUAkfJXCYDNhUMKz2UwkdDAQntipBta5c8=;
	b=dqCwFeA63zKaVDcCxeqtx82VneETltloer2wjNtZLwof9Neq+9T827x7+ohnaWitXfSo
	 8GeS8wVygYID1umcKU6p2EotNvhCp/kDCQ3twJ2cKuntqKN+dOpcaTwlvjYX4q+OcOXuS
	 1ogAhn7D0VPJbJop4zOg+94CmSej4rnxlZj4iW7NnXpFJ/ak3a31NvYmqczSZbKPvKZie
	 vhZSHMQyPlVrGhh4F/U4liTWGZZ1vmk7BLLzdiNSYMZ3rdW6UGUkRdc6crYCVklrLw6LP
	 rnR/xcrH9RUHT3LyC6drHX/WA+JvRQ/Qcf6eMrz9CAxw9I7wf769xb8uvaBKO7Qkz8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j++c8UYY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88673606A32E;
	Fri, 18 Dec 2026 18:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j++c8UYY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B2D71F000D9;
	Fri, 18 Dec 2026 18:08:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617314;
	bh=IqWbDsaWNzUAkfJXCYDNhUMKz2UwkdDAQntipBta5c8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j++c8UYYghdw6ma2z3zCVCMTPCkQlRLPpCBFzYEdtofwJrv2QyuQEDZ6MEkpiRaqt
	 vmlL0s1q/mngYZ+gzJg5iWTyGM5UTPrmEx4HsJjPRwNHUfZplF38GVVzknexN+TqxJ
	 Uoc1TqnwwBizqzUmzrlX++va51zyuN6c7fPwxXBzVGlYHlwBUdsHAwdsXXsynSweKD
	 B//wHStWAncEKYgyNkldg1PBOV9eW6J2soxvObrnll23C1WZerTdfahKPhLlZMwD8v
	 GtC7DGi3f/8E8C1a//RJ09rQDYQSP7wvtHx/wkZLU1jIhYYcMp+83K5j32EpNo8Kd6
	 2PcBI693mxwEA==
Message-ID: <sashiko-outbox-278342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] gpio: nomadik: only take the sleep mode lock if
 there is a sleep mode
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261218-rt-gpio-nomadik-v1-2-20f2845369c3@bootlin.com>
References: <20261218-rt-gpio-nomadik-v1-0-20f2845369c3@bootlin.com>
 <20261218-rt-gpio-nomadik-v1-2-20f2845369c3@bootlin.com>
Content-Type: text/plain; charset=utf-8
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
Date: Fri, 18 Dec 2026 18:08:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpio: nomadik: of_match_node() breaks !CONFIG_OF and non-OF
  fwnode probing
- [Low] gpio: nomadik: missing Fixes trailer for EyeQ5 PREEMPT_RT lock
  fix
--

commit 90b91b51a59ef9c4766f91ad673f6c61125a22ec
Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

> gpio: nomadik: only take the sleep mode lock if there is a sleep mode
>
> nmk_gpio_slpm_lock is a static spinlock which serialises accesses to
> some registers. Those registers are for sleep mode and wakeup config.
>
> The EyeQ5 platform doesn't have those features but it still grabs the
> spinlock anyway. This causes trouble on PREEMPT_RT kernels which cannot
> have sleeping spinlocks in irq_chip callbacks. The lock in question is
> acquired in nmk_gpio_irq_maskunmask(), which is used by irq_chip
> callbacks irq_mask, irq_unmask, irq_shutdown and irq_startup.
>
> Make the nmk_gpio_slpm_lock spinlock optional by putting its pointer in
> match data for st,nomadik-gpio but not for mobileye,eyeq5-gpio.
>
> Also, nmk_gpio_slpm_lock is moved from pinctrl-nomadik to gpio-nomadik.
> The goal is simpler code: pinctrl-nomadik cannot be compiled if
> gpio-nomadik isn't because PINCTRL_NOMADIK selects GPIO_NOMADIK.
> The reverse is not guaranteed. That way we can drop the #ifdef and only
> define it once.
>
> If Nomadik/U8500 platforms want RT support, this won't be enough.
> It only helps the EyeQ5 platform.
>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

[Severity: Low]
This fixes a PREEMPT_RT locking bug on EyeQ5 where
nmk_gpio_irq_maskunmask() unconditionally took the sleeping
nmk_gpio_slpm_lock in irq_chip callbacks.  Should this include:

  Fixes: 3c30cc26df0a ("gpio: nomadik: support mobileye,eyeq5-gpio")

> diff --git a/drivers/gpio/gpio-nomadik.c b/drivers/gpio/gpio-nomadik.c
> index f037c82e79dc5..2826a7262dabb 100644
> --- a/drivers/gpio/gpio-nomadik.c
> +++ b/drivers/gpio/gpio-nomadik.c

[ ... ]

> @@ -545,6 +559,17 @@ struct nmk_gpio_chip *nmk_gpio_populate_chip(struct =
fwnode_handle *fwnode,
>  	}
>  #endif
> =20
> +	/*
> +	 * NOTE: do not use device_get_match_data() here! gpio_dev might not be
> +	 * bound to its driver yet, if we are called by the pin controller.
> +	 */
> +	match =3D of_match_node(nmk_gpio_match, dev_of_node(gpio_dev));
> +	if (!match) {
> +		ret =3D -ENODEV;
> +		dev_err_probe(dev, ret, "populate: unsupported compatible\n");
> +		goto err_put_pdev;
> +	}
> +
>  	nmk_chip =3D devm_kzalloc_obj(dev, *nmk_chip);
>  	if (!nmk_chip) {
>  		ret =3D -ENOMEM;
> @@ -558,6 +583,7 @@ struct nmk_gpio_chip *nmk_gpio_populate_chip(struct f=
wnode_handle *fwnode,
> =20
>  	nmk_chip->is_mobileye_soc =3D device_is_compatible(gpio_dev,
>  							 "mobileye,eyeq5-gpio");
> +	nmk_chip->slpm_lock =3D (spinlock_t *)match->data;
>  	nmk_chip->bank =3D id;
>  	chip =3D &nmk_chip->chip;
>  	chip->base =3D -1;

[Severity: Medium]
Does calling of_match_node() here break probing when CONFIG_OF is
disabled or when gpio_dev is backed by a non-OF fwnode?

Commit caddc92c5745 ("gpio: nomadik: Finish conversion to use firmware
node APIs") dropped the OF_GPIO dependency from GPIO_NOMADIK.  When
CONFIG_OF is disabled (or dev_of_node(gpio_dev) is NULL), of_match_node()
returns NULL and nmk_gpio_populate_chip() fails with -ENODEV.

Just below, nmk_gpio_populate_chip() already uses device_is_compatible(),
which works on unbound devices across all fwnode types.  Deriving
slpm_lock from !nmk_chip->is_mobileye_soc (or guarding nmk_gpio_slpm_lock
with it directly) avoids both the regression and the cast of match->data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-rt-gpio-no=
madik-v1-0-20f2845369c3@bootlin.com?part=3D2
