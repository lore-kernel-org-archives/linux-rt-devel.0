Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414023;
	b=e3OE87UYJQ9oYacPZn2Szdsr32ooboFb1tcVYfsQEAYH3SIz/AgF2lLQcqa2Z6aGgi8+
	 aWEMSmrOLcvxZhnJh6jJ+X3fRvvVOWeWZG21ZYt6lWtNf3H47BEiK63iCnvdlfwyk9BmK
	 kCXSOiAw7+vWIWdoEZoQVgwOhkW+wxrCy/H3pxKfhIKNgQY3Q+HEG9ae2/JBGsz7woc+A
	 qqJvgmT2oKwUdkllmf4eJ+K3rmFybg355M6iomFpP/4wJr9EG9mYPtvllKLIAPBXiM+k8
	 7G1u7cYhuiwq7cSLGP78hIRyV/cAlryT9FpVlDSXi+xDwJsnLLa+6s8MdCOx528nodQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414023;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8zmqK4efN1moTAbhp12Z5HaaIVR96yt5ghn85cf03s8=;
	b=KUjJCBS1kYpvNNpXaSKD+ijs2zLhHMY+YCC2Reu2Xti1L/3uD7ZH8H/3sFBAzAE0v2ke
	 RvzVwZ1T/6LdE+pAiCLRjGYhUve+VNXkXDL5uGSzLVT5sxhw/cXScdTin9QXGfPt/Zbfz
	 4w7MMSXCc2ZPjMgEMhr2tLJA3+Ux8la1hVIZpgpQgmpIOL8ry9I4fExbJbKWAaoVcFu8P
	 61ksTqPhpn0dOWTG919tE2zTqVtIxLWrIN2u5jeti6JUuEow3u8Rwo3MS0IHONx9CLIpv
	 KcaWkFQ/If+kWAiO4G3W1ez5kjd757FGPc0joUnX0o84lES5Rs00024jDgw3pkvm3yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCmqtdn6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C8F5606A31F;
	Wed, 16 Dec 2026 09:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCmqtdn6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2B7E1F00936;
	Wed, 16 Dec 2026 09:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797414022;
	bh=8zmqK4efN1moTAbhp12Z5HaaIVR96yt5ghn85cf03s8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BCmqtdn6KPGAUTe0KBvgsGCqyPbA3AQfBMqWcg0DkETH1Lz7FuFGnFuQuaBiLVSCv
	 4pYdxY25uxlBMsx864h0jI77HHX1alRR7OECXJ4wIOLEHpryN8MvI5sdyTNxoyqKSl
	 S4Ad9WSWvhF6VOq4BoSp4EBHu2lbLrGs5jURvBPiFsK4JfZWJYP1ww9a+4ABJcQyE4
	 lnu5gmJh6/kfh3ySy5+8XOQQMDEO+k79lu2+inCwQ75WEXgwwnUokG49s2w4mSUb3x
	 5uJz3SkFMS5QZVZ1hV4YDQhtWZ5o1tHWqe9vZaDXiIOX1D//zjLERRStyoAT1y3OHl
	 sgQ5sG0kgDtfg==
Message-ID: <sashiko-outbox-272656@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] soc: airoha: Add EN7581 GPIO system controller
 provider
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261216092222.125513-1-shanshanzhang711@gmail.com>
References: <20261216092222.125513-1-shanshanzhang711@gmail.com>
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
Date: Wed, 16 Dec 2026 09:40:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] soc: airoha: Kconfig allows disabling AIROHA_EN7581_SYSCTL
  with pinctrl
- [Medium] soc: airoha: missing airoha,an7589-gpio-sysctl match and
  Kconfig doc mismatch
--

commit c2b08fc907fc91ea917c4fdc756f5b3ffdd0de95
Author: ShanShanZhang <shanshanzhang711@gmail.com>

soc: airoha: Add EN7581 GPIO system controller provider

This commit adds a built-in subsys_platform_driver for the Airoha EN7581
GPIO system controller to register a raw-spinlock regmap before the
pinctrl and PWM children probe, and makes PINCTRL_AIROHA default to y on
ARM64 ARCH_AIROHA.

[ ... ]

> diff --git a/drivers/soc/airoha/Kconfig b/drivers/soc/airoha/Kconfig
> new file mode 100644
> index 0000000000000..587f805026faa
> --- /dev/null
> +++ b/drivers/soc/airoha/Kconfig
> @@ -0,0 +1,13 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +
> +config AIROHA_EN7581_SYSCTL
> +	bool "Airoha EN7581 GPIO system controller"
> +	depends on OF && HAS_IOMEM && ((ARM64 && ARCH_AIROHA) || COMPILE_TEST)
> +	select MFD_SYSCON
> +	select REGMAP_MMIO
> +	default ARM64 && ARCH_AIROHA

[Severity: Medium]
Can AIROHA_EN7581_SYSCTL be disabled on ARM64 ARCH_AIROHA while
PINCTRL_AIROHA_AN7581 is enabled?

Because the option has an unconditional prompt and PINCTRL_AIROHA_AN7581
does not depend on it, a custom config can set AIROHA_EN7581_SYSCTL=3Dn.
airoha_pinctrl_probe() then falls back through device_node_to_regmap() to
of_syscon_register(), creating a regmap with a regular spinlock_t.

When GPIO interrupts run, airoha_irq_unmask(), airoha_irq_mask(), and
airoha_irq_ack() acquire that spinlock_t under raw desc->lock, causing
CONFIG_PROVE_RAW_LOCK_NESTING splats and sleeping-in-atomic bugs on
PREEMPT_RT.

Restricting the prompt to "if COMPILE_TEST" (or enforcing a dependency
from PINCTRL_AIROHA_AN7581) would prevent disabling the provider on native
builds.

[ ... ]

> diff --git a/drivers/soc/airoha/airoha-en7581-gpio-sysctl.c b/drivers/soc=
/airoha/airoha-en7581-gpio-sysctl.c
> new file mode 100644
> index 0000000000000..ca062244aab82
> --- /dev/null
> +++ b/drivers/soc/airoha/airoha-en7581-gpio-sysctl.c

[ ... ]

> +static const struct of_device_id airoha_en7581_gpio_sysctl_of_match[] =
=3D {
> +	{ .compatible =3D "airoha,en7581-gpio-sysctl" },
> +	{ }
> +};

[Severity: Medium]
Should this match table also include "airoha,an7589-gpio-sysctl"?

The in-tree airoha,an7589-gpio-sysctl.yaml binding defines that compatible
as a syscon/simple-mfd parent for an7589_pinctrl_driver, which probes via
airoha_pinctrl_probe() and fetches the parent regmap the same way.

Without a match entry here, AN7589 falls back to of_syscon_register() with
a regular spinlock_t and hits the same raw-lock nesting bug in the GPIO
irq_chip callbacks on PREEMPT_RT.  Because probe already derives
max_register from the resource size, it can handle AN7589's 0x100 window.

Also, the commit message lists only AN7581/AN7563/AN7583 as defaulting to
y on arm64, omitting PINCTRL_AIROHA_AN7589, which is also implied by
PINCTRL_AIROHA and now defaults to y on ARM64 ARCH_AIROHA.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216092222.1255=
13-1-shanshanzhang711@gmail.com?part=3D1
