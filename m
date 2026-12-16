Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413723;
	b=5lkS+n/bzB8Eb8ZYdLUbXYxivrWMk226icMzBel5tjqJJoeA+qcKmskfeeYnB9DTjQIQ
	 vJNZE4bzk5T091xCj9Tv7IimgxUwBsgK1sdxVRky9W/xAJnBoplQArxes0w4bpt6eOi1X
	 tC3AhvXEcWRnBGibHDMtIiJam5JVtCnW0hFVm9aTq/vHvsCboBdETu5LWMyYvg6IO24Bo
	 pY9EixpzpDJSs4nqMR16JtsJmw/fFTyVsUyA9qSGgyPDmqBxxQhaQwguhrdfX9SC3CP6c
	 /FGIbSXxlvEMinRJVJTJ/ioHwpcUo43IKbH3ASOsH50M3y21VKXGP63BI7Nj05N8GnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413723;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=olrY6bLVs4qz+ewIxAPquncsndPON89IxlqjMlgwQmQ=;
	b=c5EAVDMH/+dvm4yCV1wVjLO5kmfO3eBa6uYny/Ov2HHq3eFPNvBKdD7lkFHdnOWeYW5h
	 LWEKj+BjngH/z/GrjoOZbapSp5olkaN6vkko76DRy8Ik12bGHECkSLlkQ2Zd+QKBZiH6L
	 C10kwVoc1KtacTOQwdZl2st4/kWpdJHG5lH7/FB//Zs0LAlLGTRJbrV5fOoj0l4sfaCwE
	 TRCTd/139fodqDGsFO1C+l8L0Nq12KK2DSbY/4nIjhlU5DCP1Mtj/4a/TnphXC6fZOPd9
	 iBsZay4PzDpu/1Jqh+BaovfaIr1TYgq4IxvkSxbUTdGYphLzVWprXcxyHUDjQsou7tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+6wZJVy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECA6606A31F;
	Wed, 16 Dec 2026 09:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+6wZJVy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCE541F00936;
	Wed, 16 Dec 2026 09:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413723;
	bh=olrY6bLVs4qz+ewIxAPquncsndPON89IxlqjMlgwQmQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X+6wZJVybcPVnG0fihoA8eQz4OSKCg4vzZfIX/qMEb+7QQXRHt5dSUr5uKTEmqxUv
	 Oj7OGcgLJS8Mu5lSyHtpFL2iN8i/hLjqLtnl69EY/S8k31NZZ+RusqTaTvLP8IBto2
	 YlDuRelyPuaGUeEi7OH7lG/HWM+ItQdNYQYLL/n0JwXeMLhVLHdLLv0Kt9ABMkTSpH
	 0bU3x5Bs64p6kILxwz0Pbg62MR+dVAwKf73eYgPIvxJtRoEc2GS+M9S6dpPJmUcqxN
	 xB+7XJzfOMh1N2IGx0YKEtOQW+zoD2JRE5mdXr/HiqDLVpEdp6LjHuwN9/q+PnOSy6
	 Vbzux2V5ZJnLA==
Message-ID: <sashiko-outbox-272651@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] soc: airoha: Add EN7581 GPIO system controller
 provider
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261216092244.125599-1-shanshanzhang711@gmail.com>
References: <20261216092244.125599-1-shanshanzhang711@gmail.com>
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
Date: Wed, 16 Dec 2026 09:35:22 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] soc: airoha: omit airoha,an7589-gpio-sysctl from sysctl match
  table
- [Medium] soc: airoha: allow PINCTRL_AIROHA_AN7581 without
  AIROHA_EN7581_SYSCTL
- [Medium] soc: airoha: devm regmap published to syscon_list can UAF on
  removal
- [Low] pinctrl: airoha: commit message omits PINCTRL_AIROHA_AN7589
  default
--

commit 68f15409e1d54e4706c28745f66ccc992fba701e
Author: ShanShanZhang <shanshanzhang711@gmail.com>

soc: airoha: Add EN7581 GPIO system controller provider

This commit adds a built-in platform driver for the Airoha EN7581 GPIO
system controller that registers a raw-spinlock regmap via
of_syscon_register_regmap() at subsys_initcall time, before the pinctrl
and PWM child drivers probe.  It also makes PINCTRL_AIROHA default to y
on ARM64 ARCH_AIROHA.

Link: https://lore.kernel.org/all/20261211051729.542007-1-shanshanzhang711@=
gmail.com/
Link: https://lore.kernel.org/all/axnG1S3C390grrCm@monoceros/

> Make PINCTRL_AIROHA default y on ARM64 ARCH_AIROHA so that Airoha
> arm64 platforms get their pin controller without extra configuration,
> as requested during review. imply is a weak select: the implied child
> drivers with satisfied dependencies then default to y and can still be
> turned off by hand, so AN7581/AN7563/AN7583 default y on arm64, while
> the EN7523/EN7528 entries depend on 32-bit arm/ECONET and stay n there.

[Severity: Low]
PINCTRL_AIROHA also implies PINCTRL_AIROHA_AN7589, which depends on
ARM64 || COMPILE_TEST and PINCTRL_AIROHA, so AN7589 defaults to y on
arm64 as well.  Should AN7589 be listed alongside AN7581/AN7563/AN7583
here?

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
Can a kernel be configured with PINCTRL_AIROHA_AN7581 enabled and
AIROHA_EN7581_SYSCTL disabled?

AIROHA_EN7581_SYSCTL has an unconditional bool prompt and
PINCTRL_AIROHA_AN7581 does not depend on it.  Without this provider,
airoha_pinctrl_probe() silently falls back to of_syscon_register(),
creating a generic regmap that sleeps in GPIO IRQ callbacks on RT.

Making the prompt conditional on COMPILE_TEST, or adding a dependency in
PINCTRL_AIROHA_AN7581, would prevent that configuration.

[ ... ]

> diff --git a/drivers/soc/airoha/airoha-en7581-gpio-sysctl.c b/drivers/soc=
/airoha/airoha-en7581-gpio-sysctl.c
> new file mode 100644
> index 0000000000000..ca062244aab82
> --- /dev/null
> +++ b/drivers/soc/airoha/airoha-en7581-gpio-sysctl.c
> @@ -0,0 +1,87 @@

[ ... ]

> +	base =3D devm_ioremap(&pdev->dev, res->start, size);
> +	if (!base)
> +		return -ENOMEM;
> +
> +	const struct regmap_config config =3D {
> +		.name =3D "airoha-gpio-sysctl",
> +		.reg_bits =3D 32,
> +		.reg_stride =3D 4,
> +		.val_bits =3D 32,
> +		.max_register =3D size - sizeof(u32),
> +		.max_register_is_0 =3D size =3D=3D sizeof(u32),
> +		.fast_io =3D true,
> +		.use_raw_spinlock =3D true,
> +	};
> +
> +	regmap =3D devm_regmap_init_mmio(&pdev->dev, base, &config);
> +	if (IS_ERR(regmap))
> +		return PTR_ERR(regmap);
> +
> +	/*
> +	 * The pinctrl and PWM children fetch the parent regmap. Registering
> +	 * it here makes the lock type independent of child probe order and
> +	 * lets the GPIO interrupt callbacks run on PREEMPT_RT.
> +	 */
> +	return of_syscon_register_regmap(pdev->dev.of_node, regmap);
> +}

[Severity: Medium]
Can removing this platform device leave a dangling regmap in syscon_list?

suppress_bind_attrs only hides sysfs unbind; dynamic DT removal
(of_platform_notify() -> of_platform_device_destroy()) still runs devres
teardown.  That frees regmap and unmaps base while syscon_list retains
the pointer, causing a use-after-free on later lookups or accesses.

Using non-devm ioremap() and regmap_init_mmio(NULL, base, &config), with
manual cleanup if of_syscon_register_regmap() fails, would decouple the
published regmap from pdev devres like of_syscon_register() does.

> +static const struct of_device_id airoha_en7581_gpio_sysctl_of_match[] =
=3D {
> +	{ .compatible =3D "airoha,en7581-gpio-sysctl" },
> +	{ }
> +};

[Severity: Medium]
Should this match table also include "airoha,an7589-gpio-sysctl"?

Documentation/devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.yaml
defines a syscon/simple-mfd parent for pinctrl-an7589, which shares
airoha_pinctrl_probe() and the same GPIO IRQ callbacks.

Without a match here, AN7589 falls back to a generic sleeping syscon
regmap under CONFIG_PREEMPT_RT, even though probe already derives
max_register from the resource size.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216092244.1255=
99-1-shanshanzhang711@gmail.com?part=3D1
