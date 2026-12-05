Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505262;
	b=ee44pisKD6cjFs1p45oc1GysOahHMx05tqTobi0Kfr8+BtU9oP/e2ELXu/6PL1EkaXs+
	 gCrL8c8p006Hrkm7FxYwQ8dBW15vwKiG4hkv6AhGFfj+ngklcy59kZf5V0/F494CR4Acj
	 LlNpm2lYO2lG4SeQ9z96QT2MEcW2M2SnTSRqPU24mLra2/zBvMCxdFkpegpB3HiFxf8Vd
	 RyBGfK3i+Bfa5e6gp8RiXTcoxJrudXLxcQScEhyElkaLCfL4tE7GGLI/O7gPmZ7hVo8l8
	 yoy0xEDqRtns0zrQFZkDzdc9dR/Wn+kKAP49X728fjQl5QMvT27KcP8MyxkGhE4D5yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505262;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3UQjeZV7XZW2sJ4wrr8pRYsC+dymMoAqAAiUxi0+c5U=;
	b=LXRrpn8KXl0nwUgKVEEfHlkJyd3EUdXNMF0Uv6+TMBgctDdEHvE7v9WU4my1zEgs8Q2R
	 7VePCpMILgRgHhvzP0a63OAXEoFY6KTi+eZzDJuWVAH3nAur6C6QoV+yoEJYZ8sZgY+06
	 +LdkLgYwYAuc1ueevSSehXluJy+sNUgouZLRiF7b2vwb+PYR8Hx6uXxG5kUdNZdDG3GB8
	 A9d52BDbk3J+VJYVt2EULLV1xSrv+PZa7LdoYuzm9GC78yhvCCaWDj/YRusnFe3m2CVDW
	 nKGNpuGEPygxvvhxIaDTJgDX/HaFFURTZvdeo8D5+zJNUJeVwXxhu7YE5+5L7Xy8tdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbKwbZD0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6257606A31F
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 21:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbKwbZD0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 664F71F00A18
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 21:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796505262;
	bh=3UQjeZV7XZW2sJ4wrr8pRYsC+dymMoAqAAiUxi0+c5U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lbKwbZD0dio8x7B5JBRsn7QgMroRIRF1CQyiJ7GWJkDtXy91KW/reQEGJo2WTeIGn
	 eE9BDY9N/WA+7lALJ3QhOvvWwtV/oEp85HGf82ypAf8/BHkrTBST2saQEpyTfAmo1c
	 OoOXqRdAcSqTvK2hDkIfIRkHNUkp3E3UFZrakOkCasj1MIZZMqfrEQme5T7FrR3mPE
	 k7DEhKXCXCwDMYTzdovBvF1JXb6+x1/pogt9W4l4FHEi5b35ACzEvrMjMMa1kx/pJe
	 ALOR4DITC/ADscoZ0bCxhUD0Od8FKabnWSHZvL3ngdVsArYnuMboLGyQr99uG8mK+V
	 HHr+Z2mhjFeQQ==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c1a947b4adso1500920e87.2
        for <linux-rt-devel@lists.linux.dev>; Sat, 05 Dec 2026 13:14:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG0Hi8GBv56NENJ9Sek0OoSl/zcZENsQ/eVba98U7jrMmNE+FIxXVXJmRbBnlmjXQsSGUhpOz4PCGw4+VDmyQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF2X76NOE8YvQ/XplU0G1oOGF/+07AuasaTcoIeYRxstCytS0BY
	+kMzaSKkRGy1U9M7Q+9ewTZOf2B299LqJoB7UVvflVkcApsN+P3mTIfmavxoXO42TECWeUbYh4Z
	/k2qM5Sm6s9o4WhW2UHMhG8GnOteYros=
X-Received: by 2002:a05:6512:671c:b0:5c3:90e1:12c4 with SMTP id
 2adb3069b0e04-5c390e11f13mr414157e87.50.1796505261156; Sat, 05 Dec 2026
 13:14:21 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205031111.12306-1-rosenp@gmail.com> <20261205031111.12306-2-rosenp@gmail.com>
In-Reply-To: <20261205031111.12306-2-rosenp@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 22:14:08 +0100
X-Gmail-Original-Message-ID: <CAD++jLmVz2rCDKpmS=iER3Cx9Lh5SecDKkMSw-weMgj_LdyMwg@mail.gmail.com>
X-Gm-Features: Aa3M54qgS-n21OLjtT1kEzJhl00OFXxorwQ0ETk42uyJ12Ij5Xsrmjsla5kx0-M
Message-ID: <CAD++jLmVz2rCDKpmS=iER3Cx9Lh5SecDKkMSw-weMgj_LdyMwg@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] gpio: mvebu: use a raw-locked regmap on Armada
 7K/8K too
To: Rosen Penev <rosenp@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, Rob Herring <robh@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Ralph Sennhauser <ralph.sennhauser@gmail.com>, 
	Andrew Lunn <andrew@lunn.ch>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 4:11=E2=80=AFAM Rosen Penev <rosenp@gmail.com> wrote=
:

> Commit 42269cdb3d3b ("gpio: mvebu: fix sleeping-while-atomic in
> mvebu_gpio_level_irq_mask()") made the driver's MMIO regmaps use raw
> spinlocks, because the irq_chip mask/unmask callbacks write the mask
> registers while holding the generic chip's raw gc->lock.  That only
> covers the regmaps the driver creates itself.  On Armada 7K/8K
> ("marvell,armada-8k-gpio") the GPIO block sits inside a system
> controller and the driver uses the parent's syscon regmap, which syscon
> creates with an ordinary spinlock.  On PREEMPT_RT that lock sleeps, so
> masking or unmasking a GPIO interrupt there still sleeps in atomic
> context.
>
> The syscon regmap's lock cannot be changed from here, and nothing else
> accesses the GPIO bank's registers at its offset, so the shared lock is
> not protecting anything this driver needs.  Map the parent's register
> range again and create a regmap of our own with the raw-locked
> mvebu_gpio_regmap_config, as the non-syscon path already does.  The
> mapping is not requested, as syscon does not request it either.
>
> Fixes: b6730b20837e ("gpio: mvebu: Add support for the Armada 7K/8K SoCs"=
)
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Makes sense,

Reviewed-by: Linus Walleij <linusw@kernel.org>

> -       mvchip->regs =3D syscon_node_to_regmap(pdev->dev.parent->of_node)=
;
> +       struct device_node *np =3D pdev->dev.parent->of_node;
> +       void __iomem *base;
> +       struct resource res;
> +       int ret;
> +
> +       /*
> +        * The GPIO registers live inside the parent system controller, b=
ut
> +        * don't use its syscon regmap: that one is created with a normal
> +        * spinlock, which sleeps on PREEMPT_RT, and the irq_chip callbac=
ks
> +        * write the mask registers under the raw gc->lock. This driver i=
s
> +        * the only user of the registers at its offset, so map the paren=
t's
> +        * range again and access it through a raw-locked regmap of our o=
wn.
> +        */
> +       ret =3D of_address_to_resource(np, 0, &res);
> +       if (ret)
> +               return ret;
> +
> +       base =3D devm_ioremap(&pdev->dev, res.start, resource_size(&res))=
;
> +       if (!base)
> +               return -ENOMEM;
> +
> +       mvchip->regs =3D devm_regmap_init_mmio(&pdev->dev, base,
> +                                            &mvebu_gpio_regmap_config);

If this starts to appear in several drivers we should consider factoring ou=
t
a helper for this and maybe merge into <linux/regmap.h>.

Yours,
Linus Walleij
