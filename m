Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822132;
	b=P4jccTGAF1NbBU5j+X6WiWQXGzwuIc/qHEm0Nb4gysVdep2N9QAiRQTjZlrbkZpFp902
	 ymrRIZhK7qDvV9ZeiMMwDpsjQA20DWf/B60c0l/uR1Iq8ELqjeo0y3BT2+au/jL8QXcVz
	 j9KEYg4Brun5ZBxmb62YxtSynV8V/7tarrAIkhczSdCLCYN3qX8OOs578OngKljo+wG5p
	 Kfldf5SdeFVpwsTElNsurxdids+0lcRpci4hJdcZ/1yZOnwYuI6ctZrUqFPIlozwtr6oX
	 IlunUFgFvoR7gic+nABL5iiUWPeb1NDkiX7gTG6eFC9kb744KGhp0yDD2fFYhwlY7Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822132;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w1BBLhm4hJzx0BvFamqdY3vTPxQCgQqi5FTeqMt/sqU=;
	b=RR7Yzi4u9fzrnb7mMvW/wfdXpEzt46gkDOpUILm9tvVyUxVtZrDEdm9BOaiFWBvtTBFZ
	 M3R7HGTyFhVg4atIDXRE0/dD8MkOte4HcKyNuD4T8PjiIlTxdfwgR/c88ibIS2vN8TcZu
	 juI/iIeILgd2x2anTRxtx+gHOW3CJWC3VBacSVIBkynSL8piGPRV4zHnaQYDwPrIQRqJm
	 xtXA92MqELg2k3DYoWaqDYKzg1OR4uwS76m5s297yKC0Vm5+17atKiGXLIvRr3H4jy2kc
	 a/A3UL7dv//P0tUGhfeUbiRq7Lis7yRJWB9DJscN0D3v+NRBJtuUDF7HICWjanitZ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bh7QMv/5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B91A606A31D;
	Wed,  9 Dec 2026 13:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bh7QMv/5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89F0D1F00A06;
	Wed,  9 Dec 2026 13:15:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796822131;
	bh=w1BBLhm4hJzx0BvFamqdY3vTPxQCgQqi5FTeqMt/sqU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bh7QMv/5WI0hqi11xk7h7jmYukLB7ZDtUSrDXXDcfOvxWNPP+ZfoLbApSGOndXW0z
	 WhWrR8578+LnDxIDrP6kBjyJu7ZxmemfkM7iSwqq+MzEalKvZirYJe3bgu/luyVdTo
	 3UhHT8MHUNbCngVfCA9XOkziYVBh9nsh5Xkx4eaMxN5AeF8jPgp1LGH8CAoFKdqKek
	 mSMY6iIOAh9glUZj7SzgFcsWfxpTGgwUu7QlQ5dhy35Ip+HNkbFVTy+h5/FFxQ08MT
	 rY5I1F2muwHnsWwxq8/sm8gnHZVb9msQttcR8jaIJSqm6QCWCPMhDuNDNBmjMiTl7X
	 3fTI6YWJnmXrQ==
Message-ID: <sashiko-outbox-258787@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] irqchip: ingenic-tcu: use direct MMIO access in IRQ
 path
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261209125743.328465-1-shanshanzhang711@gmail.com>
References: <ec5c23f864f975feb85b65a7f074c14ec9d17fd9.camel@crapouillou.net>
 <20261209125743.328465-1-shanshanzhang711@gmail.com>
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
Date: Wed, 09 Dec 2026 13:15:31 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] irqchip: ingenic-tcu: duplicate irq_gc_mask_disable_reg()
  callback
- [Low] irqchip: ingenic-tcu: obsolete select MFD_SYSCON in Kconfig
- [Low] irqchip: ingenic-tcu: inaccurate lock claim in commit message
--

commit af6e69ad294f5850581cdd78f7fa0c14dfc770ef
Author: ShanShanZhang <shanshanzhang711@gmail.com>

irqchip: ingenic-tcu: use direct MMIO access in IRQ path

This commit maps the Ingenic TCU registers directly with of_iomap() and
switches the IRQ cascade handler and generic irq_chip callbacks from
syscon regmap accessors to generic-chip MMIO accessors.

Link: https://lore.kernel.org/all/20261209120316.301331-1-shanshanzhang711@=
gmail.com/

> The TCU IRQ cascade handler runs under the parent IRQ descriptor lock,
> and the generic irq_chip callbacks run under the generic chip raw
> spinlock.

[Severity: Low]
Does ingenic_tcu_intc_cascade() actually run under the parent IRQ
descriptor lock?

It is installed as the parent flow handler via
irq_set_chained_handler_and_data(), which generic_handle_irq_desc()
calls directly without taking desc->lock.  Sleeping locks are still
invalid under PREEMPT_RT because it runs in hardirq context.

> diff --git a/drivers/irqchip/irq-ingenic-tcu.c b/drivers/irqchip/irq-inge=
nic-tcu.c
> index eebfdf107bd92..e9ab234486de2 100644
> --- a/drivers/irqchip/irq-ingenic-tcu.c
> +++ b/drivers/irqchip/irq-ingenic-tcu.c
> @@ -9,12 +9,10 @@
>  #include <linux/irqchip.h>
>  #include <linux/irqchip/chained_irq.h>
>  #include <linux/mfd/ingenic-tcu.h>
> -#include <linux/mfd/syscon.h>
> +#include <linux/of_address.h>
>  #include <linux/of_irq.h>
> -#include <linux/regmap.h>

[Severity: Low]
Can select MFD_SYSCON be dropped from config INGENIC_TCU_IRQ in
drivers/irqchip/Kconfig now that this driver no longer uses syscon or
regmap?

MFD_SYSCON is defined inside if HAS_IOMEM, while INGENIC_TCU_IRQ depends
on MIPS || COMPILE_TEST without HAS_IOMEM, so keeping the unused select
triggers a Kconfig unmet direct dependency warning on NO_IOMEM
COMPILE_TEST builds.  Other Ingenic TCU drivers select it independently.

[ ... ]

> @@ -62,11 +58,10 @@ static void ingenic_tcu_gc_mask_disable_reg(struct ir=
q_data *d)
>  {
>  	struct irq_chip_generic *gc =3D irq_data_get_irq_chip_data(d);
>  	struct irq_chip_type *ct =3D irq_data_get_chip_type(d);
> -	struct regmap *map =3D gc->private;
>  	u32 mask =3D d->mask;
> =20
>  	guard(raw_spinlock)(&gc->lock);
> -	regmap_write(map, ct->regs.disable, mask);
> +	irq_reg_writel(gc, mask, ct->regs.disable);
>  	*ct->mask_cache &=3D ~mask;
>  }

[Severity: Low]
Can ingenic_tcu_gc_mask_disable_reg() be dropped in favor of the core
irq_gc_mask_disable_reg() helper?

After switching to irq_reg_writel(), this callback is identical to
irq_gc_mask_disable_reg() in kernel/irq/generic-chip.c, and
INGENIC_TCU_IRQ already selects GENERIC_IRQ_CHIP.  Assigning
ct->chip.irq_mask =3D irq_gc_mask_disable_reg avoids duplicating it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209125743.3284=
65-1-shanshanzhang711@gmail.com?part=3D1
