Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887836;
	b=j4F76jsSBLUCQe/KlvqxMbARekIDF7DjzjzreCkguDGgQdlDb+pzsnz5gFClNdIrd7cB
	 BD8TzwNVOUeKYCNYgGLNtCaEE7GhSqa181jM/KSa8sWQRhuzUxIZDUy2rf9XETEmL1L8A
	 4jGulI+OsgcH0r5ZRLVREccrvEns8SGo/Zh8DET2zj7stALsWcYUzfOTVHqZ4Ub6/LnJL
	 5Uj0VzkFRRTIO0KKfLp3CMG2ppMoK7uDjqTRWS1hJgR4vKC48KyVtSTp1z5uZYAIzQUG9
	 fxO3fRhdIqNBFl7XNmlL7mROg/COEFPhibuLntLf74cG4P+IAII3VGmuzQKGJY6lu2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887836;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ExqUpUZjmtOsq1qJjczpcsdJaaoSLGq/6WvVJvuHc2k=;
	b=Sdkq+T1B8XCWrmPgaVofBrovGyvp5cvhCUplIBhKwnUKyFq9MGlBQCjEwAsB5mvw7wDA
	 M1xHZFfWcYxkk3U2rjDwfgC9RiZRzduYA0QFnAM93AU3ZzkniyAARsQ22MWQknr2QPmqD
	 S6RE+yVZl1ciQc44g8zHMspGmHyzpcNpOFQMBnSIiibKLxxS03+/VbYo18T+BvrJLWcoG
	 Lf9zBKmh39arIi0CLpzoR9vVwbtYm7GlwV5ltbbp+uhwGenp1cPPsRDqeVtP9GSTDl00j
	 a2P3PE+W8dDWVUlUXdx1NDvpAEdP0BFFPTrDscMzkF9yMZf4hZE4kkUySBxTP+oeteg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jn0TABAK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6E2606A684;
	Thu, 10 Dec 2026 07:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jn0TABAK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0080A1F00936;
	Thu, 10 Dec 2026 07:30:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887836;
	bh=ExqUpUZjmtOsq1qJjczpcsdJaaoSLGq/6WvVJvuHc2k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jn0TABAKYOMi18ACM7x7eFu+Aw2s24Pemv932PgwN1+PRuIEwxQJLbXtsxvvh3Dzv
	 ShVi8VkfaEvlAIyz955ft/MdM/jJkdUI7kZyxUFuZgQB6hxiuJBZdjkrOnMYrHRfV3
	 EA7+4rtbuj9q+Z0rCps6m7H6YGdkdhfAsjE7KKySX7ktgFYXEFUnOnMZK489OZ/pn0
	 DW7Hm6c4mMolr09fBhxj+ylUzFIQ4RZ/b5GmAT/HKf4VVyLCvB52XLhkHQzeFQ2YSt
	 jUHwldOkuStkaTwDM1Ze7W4Ew4xhizgW4FBY2+cxdz+Nadip1CiRGEH9+saKVMPmJJ
	 cLuYm+cs2LE3w==
Message-ID: <sashiko-outbox-260407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] irqchip/ingenic-tcu: Use direct MMIO access in IRQ
 path
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261210071417.370348-1-shanshanzhang711@gmail.com>
References: <87ecbqi0cl.ffs@fw13>
 <20261210071417.370348-1-shanshanzhang711@gmail.com>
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
Date: Thu, 10 Dec 2026 07:30:35 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] irqchip/ingenic-tcu: duplicate of irq_gc_mask_disable_reg()
- [Low] irqchip/ingenic-tcu: obsolete select MFD_SYSCON in Kconfig
- [Low] irqchip/ingenic-tcu: stale regmap claim in ingenic-tcu.rst
- [Low] irqchip/ingenic-tcu: commit message misstates cascade handler
  lock context
--

commit 0a6a02898817b0a72e257e4d5f17c69f27c92a7f
Author: ShanShanZhang <shanshanzhang711@gmail.com>

irqchip/ingenic-tcu: Use direct MMIO access in IRQ path

This commit replaces regmap access in the Ingenic TCU IRQ driver with
direct MMIO mappings via of_iomap() and generic irqchip MMIO accessors
to avoid taking a sleeping syscon regmap spinlock on PREEMPT_RT.

> The TCU IRQ cascade handler runs under the parent IRQ descriptor lock,
> and the generic irq_chip callbacks run under the generic chip raw
> spinlock.

[Severity: Low]
Does ingenic_tcu_intc_cascade() actually run under the parent IRQ
descriptor lock?

It is installed as a chained flow handler via
irq_set_chained_handler_and_data() and invoked directly through
handle_percpu_irq() -> intc_cascade() -> generic_handle_domain_irq() ->
handle_irq_desc() without holding desc->lock.  The regmap spinlock is
unsafe there on PREEMPT_RT because the chained handler runs in hardirq
context with local interrupts disabled.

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
Can "select MFD_SYSCON" now be dropped from INGENIC_TCU_IRQ in
drivers/irqchip/Kconfig?

With syscon and regmap removed from this driver, the selection is unused
and forces MFD_SYSCON (which depends on HAS_IOMEM) to be selected under
COMPILE_TEST builds without HAS_IOMEM.  The other Ingenic TCU drivers
already select MFD_SYSCON on their own.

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
Could ingenic_tcu_gc_mask_disable_reg() be dropped and ct->chip.irq_mask
assigned irq_gc_mask_disable_reg directly?

After switching to irq_reg_writel(), this callback is identical to
irq_gc_mask_disable_reg() in kernel/irq/generic-chip.c.

[ ... ]

> @@ -88,19 +82,19 @@ static int __init ingenic_tcu_irq_init(struct device_=
node *np,
>  	struct irq_chip_generic *gc;
>  	struct irq_chip_type *ct;
>  	struct ingenic_tcu *tcu;
> -	struct regmap *map;
> +	void __iomem *base;
>  	unsigned int i;
>  	int ret, irqs;
> =20
> -	map =3D device_node_to_regmap(np);
> -	if (IS_ERR(map))
> -		return PTR_ERR(map);
> +	base =3D of_iomap(np, 0);
> +	if (!base)
> +		return -ENOMEM;

[Severity: Low]
Should Documentation/arch/mips/ingenic-tcu.rst also be updated to reflect
direct MMIO access here?

It lists drivers/irqchip/irq-ingenic-tcu.c and states that all of the
listed TCU drivers access their registers through the same regmap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210071417.3703=
48-1-shanshanzhang711@gmail.com?part=3D1
