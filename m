Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821530;
	b=X/hsfqZko9UuuvRKqwOmtmbq2XJUm4Ls797I99nnZm1dp3WU6Bfav8tmHNEO2oGdDWMY
	 b60fWoUQCvsKnulWfb0rj8wLiwfhJ5lNpPxVUskGrRnB9tckH+nMn2/ucv5phMuOle414
	 gcgrOqaAnVHweIgrnF9MX8bozgmZMG0kedv3ZSLRGFYrby446P9rH/FymJ/H1Xog3GEtP
	 B15pLiGncFizMQcFbS14zobjJsLemSEa+NRZqOJkCpOX2CvMWGAtvi96+560EXP/4Zl72
	 zmUMdbm3hPQEpGCFRggiealVCeG2A6o/9o15Af3yvEO8czMoI6OIIsDczVSfCKZZl0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821530;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D523MUDovTJiDR/hNJvslvwupk4jvd31j9KSNw/Ryzw=;
	b=ov+EpbjAT3hzIq4H0c2n01mzXyITGXkKkixLpPgpd/llNAkPMLCdkjylfr7TRGjqtwLJ
	 02jGdHtDqTWt8GkWsNDrn+0YvwuQ2TiY+9Y+nukBs5qQ+TMhHqQMDyHkT/jc6pbwZfK+V
	 Z8iXwZh6+Mad3tW9EKdDA/yNP9a4x89+L/qbOyf06+aN9KPODqdqcvG2/UR+bJSHm3aMe
	 7gIFmoFAZR9mxDs7SiUjcBb+F3lMvni0Lw+tWkqx6JNXzacoYCTka8ozbut/wnq5EeKDg
	 BLclc/cDxUVp9DCeK4xhRJ/FidcdhCv8d/aih8FqXx4cKBMxim2dDy+3P3Lz9Cl1WsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TObSi8ZE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82679606A31D;
	Wed,  9 Dec 2026 13:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TObSi8ZE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EA8B1F0092B;
	Wed,  9 Dec 2026 13:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796821530;
	bh=D523MUDovTJiDR/hNJvslvwupk4jvd31j9KSNw/Ryzw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TObSi8ZE/cso0nQSKzxFPk9bAWXrEYffWe9BgKnx3tOE7dD5qi5Qh1Dczn5bGq5N8
	 uO+TsngA1hWGKYV6vjiKjblp8VSoj7MWW+queto8ZHy1DYFDf1+xW/bA1FWtRQoF5r
	 FmhFG7GvVU9RewHB/qb4V7LNx+y6ZhwavawyQs0uKlqAiLJlAUeqpVgMHhNl982kcI
	 r+Cbf41y+U4gLN7FCglM4Ko5GR2m4mQ7p13zIAUAYw4foI5zuMLIci/pUdoenVuZnv
	 AXs3ifxxxNWaoVjFx7sqk6M7L7lPPXaC79zy/xOFzjihOrobqPtKsf8Xs+r8teWvt6
	 iAl0hMpRz9vpw==
Message-ID: <sashiko-outbox-258771@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: airoha: add EN7581 GPIO system controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: mfd@lists.linux.dev, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261209124817.322096-1-shanshanzhang711@gmail.com>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com>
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
Date: Wed, 09 Dec 2026 13:05:29 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] mfd: airoha: PINCTRL_AIROHA_AN7581 does not select
  MFD_AIROHA_EN7581
- [Medium] mfd: airoha: missing PROBE_FORCE_SYNCHRONOUS allows async
  probe race
- [Low] mfd: airoha: commit subject does not capitalize description
  after prefix
- [Low] mfd: airoha: commit, Kconfig, and comment falsely claim MDIO
  child
- [Low] mfd: airoha: syscon regmap driver in drivers/mfd/ registers no
  children
- [Low] mfd: airoha: commit subject description is not capitalized
--

commit 355344d2b8a84683ce4ccdcc2614de157d289367
Author: ShanShanZhang <shanshanzhang711@gmail.com>

mfd: airoha: add EN7581 GPIO system controller driver

This commit adds a platform driver for the Airoha EN7581 GPIO system
controller to register an MMIO regmap using a raw spinlock before child
drivers probe.

> mfd: airoha: add EN7581 GPIO system controller driver

[Severity: Low]
MFD commit subjects capitalize the description after the subsystem prefix,
so this should be "mfd: airoha: Add EN7581 GPIO system controller driver".

> diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
> index 87ed55c155f03..3db1e379d85d7 100644
> --- a/drivers/mfd/Kconfig
> +++ b/drivers/mfd/Kconfig
> @@ -11,6 +11,18 @@ config MFD_CORE
>  	select IRQ_DOMAIN
>  	default n
> =20
> +config MFD_AIROHA_EN7581
> +	bool "Airoha EN7581 GPIO system controller"
> +	depends on OF && (ARCH_AIROHA || COMPILE_TEST)
> +	select MFD_SYSCON
> +	select REGMAP_MMIO
> +	default ARCH_AIROHA

[Severity: Medium]
Can PINCTRL_AIROHA_AN7581 be enabled without MFD_AIROHA_EN7581?

PINCTRL_AIROHA_AN7581 neither selects nor depends on MFD_AIROHA_EN7581,
which is user-visible.  If MFD_AIROHA_EN7581 is disabled,
airoha_pinctrl_probe() calls device_node_to_regmap(dev->parent->of_node),
which silently creates a generic syscon regmap with a sleeping spinlock_t
on PREEMPT_RT and re-exposes the atomic-context locking bug in the GPIO
IRQ callbacks.

Also, ARCH_AIROHA is defined on 32-bit ARM for EN7523 as well as ARM64,
so default ARCH_AIROHA builds this EN7581-only driver into 32-bit EN7523
kernels.

[ ... ]

> diff --git a/drivers/mfd/airoha-en7581-gpio-sysctl.c b/drivers/mfd/airoha=
-en7581-gpio-sysctl.c
> new file mode 100644
> index 0000000000000..ce457e49ac5d3
> --- /dev/null
> +++ b/drivers/mfd/airoha-en7581-gpio-sysctl.c

[ ... ]

> +	/*
> +	 * The pinctrl, PWM and MDIO children all fetch the parent regmap.
> +	 * Registering it here makes the lock type independent of child probe
> +	 * order and lets the GPIO interrupt callbacks run on PREEMPT_RT.
> +	 */

[Severity: Low]
Is MDIO actually a child of airoha,en7581-gpio-sysctl?

Documentation/devicetree/bindings/mfd/airoha,en7581-gpio-sysctl.yaml only
allows pinctrl and pwm children (with additionalProperties: false), and
en7581.dtsi has no MDIO node under it.  The Airoha MDIO controllers
(airoha,an7583-mdio) live under the AN7583 SCU at offsets 0xc8 and 0xcc,
outside this controller's 0xc0 register window.

The commit message and Kconfig help text make the same claim.

> +	return of_syscon_register_regmap(pdev->dev.of_node, regmap);
> +}

[Severity: Low]
Does this driver belong in drivers/mfd/ when it registers no child
devices?

MFD drivers are expected to register children across subsystems via
mfd_add_devices() or of_platform_populate(), whereas this probe only
publishes a syscon regmap and relies on simple-mfd in DT; other
of_syscon_register_regmap() callers live in drivers/soc/ or drivers/clk/.

In addition, pinctrl-airoha.c is shared across EN7581, AN7583, AN7563,
EN7523, and EcoNet EN7528, so an EN7581-only provider leaves the other
four SoCs unfixed.  Since pinctrl-airoha.c and pwm-airoha.c access
disjoint register offsets, handling this in pinctrl-airoha.c (or a
drivers/soc/ provider) may fit better.

[ ... ]

> +static struct platform_driver airoha_en7581_gpio_sysctl_driver =3D {
> +	.probe =3D airoha_en7581_gpio_sysctl_probe,
> +	.driver =3D {
> +		.name =3D "airoha-en7581-gpio-sysctl",
> +		.of_match_table =3D airoha_en7581_gpio_sysctl_of_match,
> +		.suppress_bind_attrs =3D true,
> +	},
> +};
> +
> +static int __init airoha_en7581_gpio_sysctl_init(void)
> +{
> +	return platform_driver_register(&airoha_en7581_gpio_sysctl_driver);
> +}
> +subsys_initcall(airoha_en7581_gpio_sysctl_init);
> +
> +/*
> + * Register before OF platform device creation so the parent is probed b=
efore
> + * the DT-populated children.
> + */

[Severity: Medium]
Can async probing let a child driver create the generic syscon regmap
before airoha_en7581_gpio_sysctl_probe() runs?

When booted with driver_async_probe=3D* (or
driver_async_probe=3Dairoha-en7581-gpio-sysctl), this driver uses
PROBE_DEFAULT_STRATEGY, so __driver_attach() schedules its probe
asynchronously.  do_initcalls() does not wait for async probes between
initcall levels, and fw_devlink creates no supplier link for simple-mfd
children without phandles:

init thread                       kworker
subsys_initcall
  platform_driver_register()
    async_schedule_dev(...)
device_initcall
  airoha_pinctrl_probe()
    device_node_to_regmap()
      of_syscon_register()        <-- creates generic spinlock_t map
                                  airoha_en7581_gpio_sysctl_probe()
                                    of_syscon_register_regmap()
                                      returns -EEXIST

If a child acquires syscon_list_lock first, of_syscon_register() installs
a generic spinlock_t regmap and airoha_en7581_gpio_sysctl_probe() fails
with -EEXIST, leaving GPIO IRQ callbacks taking a sleeping lock under raw
desc->lock on PREEMPT_RT.  Setting .probe_type =3D PROBE_FORCE_SYNCHRONOUS
prevents this race.

Also, the comment below subsys_initcall() is inaccurate:
of_platform_default_populate_init() runs at arch_initcall_sync, before
subsys_initcall, so registration happens before child drivers register at
device_initcall rather than before OF platform device creation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209124817.3220=
96-1-shanshanzhang711@gmail.com?part=3D1
