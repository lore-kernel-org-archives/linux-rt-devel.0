Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889922;
	b=OihV7dJ5rlNejxxTb+T2hNVNanOPP88rwZntXWmxG/CeovcAGMyanGv/ZP6/+giQ5dxD
	 eE4lw0FvO8sdrywi3NLgh4IVW1HQxKFzc757rjkroyyTqIm7brBVH9l2dbqXtEKl2o+rt
	 xqBYjRjHXCq8t8MsVj1H0+P2RAqNcf/zkL0yhjrjeZAtU0ATISTbuPiGRyne9m0W2TkMS
	 sEhvmrv5t72Bgz+n+ugWoZ1J8bdnpARHQpq8OIy6HU/Xk7+UdjGp+AlHejXY4FdZE4fsQ
	 /aLSFBaz88KxcqBT+1epZ1Eo7U0PhFbmIMFofxpMdL2Jl3RTrkI2IVBcTjj10wrClPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889922;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mRK+u9s7xhvw9Ll2tezXRM+YbIBPIBLqkwSdF3J3+tc=;
	b=w5tEdjrg6u3MyJaJ9JY0YC+UeONf2ZE4vFnLlvqLa2+6NsdxcNwJaX49DO5Z0+3IpW8I
	 9jAIDOz8FwHO097sozqVV+fwqQpT8NLzp5jVbEiCVyVHw8KW26PBcni1jTCa/AvUznckA
	 sKXXPHkWUmLftam1I+eemRyA2mLa2LwJeX94qeoJWzyffYhN2kANsFNztf+dJzFfTqhPl
	 TGqdBM+V1ZmJ9YYjvY+x0EiBymTMdBtlcLqabqaEzgs4AtnymC3GacNu+VhbfBbYCDIkB
	 Fd4h1R4dnXoQ3YpnaeYEJ+joaJobQNK8PgmryEu4pvPDDKdztLz3ejHHVcjeEsh6MXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXfPItby;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5CF606A31A;
	Thu, 10 Dec 2026 08:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXfPItby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C3FB1F0092B;
	Thu, 10 Dec 2026 08:05:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889922;
	bh=mRK+u9s7xhvw9Ll2tezXRM+YbIBPIBLqkwSdF3J3+tc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kXfPItbyiE19lhnG9S2UlAU21kzRRAZkG3qanlvyvHLt15RSuL5RPqQJ2hqUoNh+l
	 tTDp0dd6EI7+Y/9GhUeehv7twd8xL59qp7tcRXOwf2TBHBPQ1QoUOpWoJC+OxsjBek
	 CTVVPE2XKYXidziALx8djKc2Kkwo/vIVBLXSsucEVi0QyPnc0U2h3u3c+oaUx2rp/g
	 ibCb5rNH0hVy+aABsoVKXlQdgd0Ygao5IZrZ7wjVxOHeDc34SqzXkHZXvoIHbyviti
	 Co+J3n0sMCvifT4wjxaVk7fLbTNT4HgncDKhAaUn3thheKfPadtxHszIMVnhF75Vzb
	 AWpPiShBciKfQ==
Message-ID: <sashiko-outbox-260471@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mfd: airoha: Add EN7581 GPIO system controller
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261210074442.386124-1-shanshanzhang711@gmail.com>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com>
 <20261210074442.386124-1-shanshanzhang711@gmail.com>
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
Date: Thu, 10 Dec 2026 08:05:21 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] mfd: airoha_en7581_gpio_sysctl_probe() rejects valid non-0xc0
  DT reg sizes
- [Low] mfd: regmap-only syscon provider in drivers/mfd/ registers no
  children
- [Low] pinctrl: airoha: Missing HAS_IOMEM dependency when selecting
  MFD_AIROHA_EN7581
- [Low] mfd: airoha: Wrong linux/resource.h include instead of
  linux/ioport.h
--

commit 821afb2bf26b33fa34fd0b8d3e979c6408a030b6
Author: ShanShanZhang <shanshanzhang711@gmail.com>

mfd: airoha: Add EN7581 GPIO system controller driver

This commit adds a dedicated syscon regmap provider for the Airoha EN7581
GPIO system controller so the pinctrl and PWM children share a
raw-spinlock regmap on PREEMPT_RT kernels, and selects it from
PINCTRL_AIROHA_AN7581.

> diff --git a/drivers/mfd/airoha-en7581-gpio-sysctl.c b/drivers/mfd/airoha=
-en7581-gpio-sysctl.c
> new file mode 100644
> index 0000000000000..4ed717bacfb49
> --- /dev/null
> +++ b/drivers/mfd/airoha-en7581-gpio-sysctl.c
> @@ -0,0 +1,84 @@

[ ... ]

> +#include <linux/regmap.h>
> +#include <linux/resource.h>

[Severity: Low]
Should this include linux/ioport.h instead of linux/resource.h?

linux/resource.h only provides process rusage and rlimit declarations,
whereas struct resource, IORESOURCE_MEM, and resource_size() come from
linux/ioport.h (currently pulled in only transitively via
linux/platform_device.h).

[ ... ]

> +static int airoha_en7581_gpio_sysctl_probe(struct platform_device *pdev)
> +{
> +	const struct resource *res;
> +	struct regmap *regmap;
> +	void __iomem *base;
> +
> +	res =3D platform_get_resource(pdev, IORESOURCE_MEM, 0);
> +	base =3D devm_ioremap_resource(&pdev->dev, res);
> +	if (IS_ERR(base))
> +		return PTR_ERR(base);
> +
> +	if (resource_size(res) !=3D AIROHA_EN7581_GPIO_SYSCTL_SIZE)
> +		return -EINVAL;

[Severity: Medium]
Can rejecting any DT reg size other than 0xc0 cause a silent fallback to
the sleeping generic syscon regmap?

The airoha,en7581-gpio-sysctl.yaml binding does not restrict reg length to
0xc0, and generic syscon previously accepted any size of at least 4 bytes
and derived max_register from resource_size(res) - 4.

If a DTB specifies a different valid window size, probe fails with -EINVAL
before calling of_syscon_register_regmap().  Because the node also uses
simple-mfd, the pinctrl and PWM children still probe and call
device_node_to_regmap(), silently creating the sleeping-lock syscon map.

Checking resource_size(res) < 4 before mapping and computing max_register
as resource_size(res) - 4 on a local copy of the regmap_config preserves
the existing syscon DT ABI.

> +	regmap =3D devm_regmap_init_mmio(&pdev->dev, base,
> +				       &airoha_en7581_regmap_base_config);
> +	if (IS_ERR(regmap))
> +		return PTR_ERR(regmap);
> +
> +	/*
> +	 * The pinctrl and PWM children fetch the parent regmap. Registering
> +	 * it here makes the lock type independent of child probe order and
> +	 * lets the GPIO interrupt callbacks run on PREEMPT_RT.
> +	 */
> +	return of_syscon_register_regmap(pdev->dev.of_node, regmap);

[Severity: Low]
Does a regmap-only syscon provider belong under drivers/soc/airoha/ rather
than drivers/mfd/?

airoha_en7581_gpio_sysctl_probe() registers no child devices via
mfd_add_devices() or of_platform_populate(), as simple-mfd already
populates the children.  Other SoC-specific of_syscon_register_regmap()
providers (such as drivers/soc/renesas/rz-sysc.c) live under drivers/soc/.

[ ... ]

> diff --git a/drivers/pinctrl/airoha/Kconfig b/drivers/pinctrl/airoha/Kcon=
fig
> index 0f0986c81219b..51e62707c41e3 100644
> --- a/drivers/pinctrl/airoha/Kconfig
> +++ b/drivers/pinctrl/airoha/Kconfig
> @@ -34,6 +34,7 @@ config PINCTRL_AIROHA_AN7581
>  	tristate "AN7581 pinctrl"
>  	depends on ARM64 || COMPILE_TEST
>  	depends on PINCTRL_AIROHA
> +	select MFD_AIROHA_EN7581

[Severity: Low]
Can selecting MFD_AIROHA_EN7581 here trigger unmet HAS_IOMEM dependency
warnings?

Both MFD_AIROHA_EN7581 and MFD_SYSCON sit inside "if HAS_IOMEM" in
drivers/mfd/Kconfig, while PINCTRL_AIROHA and PINCTRL_AIROHA_AN7581 lack
that dependency.  On ARCH=3Dum with COMPILE_TEST=3Dy and OF=3Dy, NO_IOMEM
defaults to y, so this forces both symbols on without HAS_IOMEM.

Adding "depends on HAS_IOMEM" to PINCTRL_AIROHA or PINCTRL_AIROHA_AN7581
avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210074442.3861=
24-1-shanshanzhang711@gmail.com?part=3D1
