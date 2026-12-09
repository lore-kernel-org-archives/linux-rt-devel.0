Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.119.170.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819435;
	b=Ncb04BvloXERzcMndIHmQ4rNduvyFI8AY472wPC4Y02Atn2cYs3dQws7S1FFoJCNT/oZ
	 msqvVhiBZQOGrif1X1B+RhOBUbTtQF8udWIo70ApWUnQ7Ozyax6HqlsGacQDlyEHz961N
	 ohkmUptTZVhql4jlgQ4XrsunVUbjHiLcC+Q56kVE0kwQvMWiiv9ihHAbWK8mSuEd6+VYP
	 xR2lFOFBe2VsbzOCOShlDbncc+oySUnQuizpb2rtr3TOTffX6NBAMLVpxE2yJ+0bWzaiS
	 Xhl6ubjqGfTXJgrToOpbsA5lvX9NRVjdX++Sya8KN1u9QMJ7WIAybg0zHReYP69B5FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819435;
	h=DMARC-Filter:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=R3RbJ3+NlyHA7fyufxmB7NbUXozOhyWNb4V/aJJLBto=;
	b=SBOrGZ6qmxKtX7aOGrb1CWQN/YApcGI9BAIAhFG13l34NB0p6KczUdWPeS58azcOigbR
	 MNTSz+J2edn7Y6P09e9m34O5kKtNVBqVbWlr4RttoBZ4CY0PsV3LKThlMTBmbeI9n+MNs
	 Wjif07cFoD9Cz3FdHhnAPmIC/0KRlODtYyfDGrDN8uh3RasIIKUUCdrm8+v5T4azqXPjs
	 i/U4/jou33szjx9n5x3/DyiAJstJt/6RkehpglUrYLXEMBYZKPMryRzcctwLL3yoldazt
	 11sElRH4yzBNy+laBJIu5SFzoqY1R3seBthw6/YcsSygGjAvfwDxVxbKTXM3wzS5BiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crapouillou.net;
	spf=pass smtp.mailfrom=crapouillou.net;
	arc=none smtp.remote-ip=185.119.170.32
Received: from aposti.net (aposti.net [185.119.170.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35033606A31D
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 12:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35033606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crapouillou.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crapouillou.net
Message-ID: <ec5c23f864f975feb85b65a7f074c14ec9d17fd9.camel@crapouillou.net>
Subject: Re: [PATCH] irqchip: use a raw-spinlock regmap for the TCU
From: Paul Cercueil <paul@crapouillou.net>
To: ShanShanZhang <shanshanzhang711@gmail.com>, Thomas Gleixner
	 <tglx@kernel.org>, linux-kernel@vger.kernel.org
Cc: Radu Rendec <radu@rendec.net>, Sebastian Andrzej Siewior	
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, Steven
 Rostedt	 <rostedt@goodmis.org>, Marc Zyngier <maz@kernel.org>, Paul Burton	
 <paulburton@kernel.org>, linux-rt-devel@lists.linux.dev,
 baijiaju1990@gmail.com
Date: Wed, 09 Dec 2026 13:30:20 +0100
In-Reply-To: <20261209120316.301331-1-shanshanzhang711@gmail.com>
References: <20261209120316.301331-1-shanshanzhang711@gmail.com>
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

Le mercredi 09 d=C3=A9cembre 2026 =C3=A0 20:03 +0800, ShanShanZhang a =C3=
=A9crit=C2=A0:
> ingenic_tcu_intc_cascade() is a chained interrupt handler.=C2=A0 The othe=
r
> TCU irq_chip callbacks run with the raw generic chip lock held.=C2=A0 All=
 of
> them access TCU registers through regmap.
>=20
> The regmap currently comes from device_node_to_regmap(), which creates
> a generic syscon regmap backed by spinlock_t.=C2=A0 On PREEMPT_RT,
> spinlock_t is sleeping, so these atomic accesses can sleep.
>=20
> Create an MMIO regmap with a raw spinlock and publish it with
> of_syscon_register_regmap(), so the IRQ, clocksource and PWM TCU
> consumers share the same raw regmap.=C2=A0 Behavior is unchanged without
> PREEMPT_RT.
>=20
> Fixes: 9536eba03ec7 ("irqchip: Add irq-ingenic-tcu driver")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

device_node_to_regmap() will create a new regmap *if* there is not yet one =
for
the device. The irq-ingenic-tcu driver shares the device node with several =
other
drivers, so chances are that the shared regmap is already registered, and
registering another regmap for the same register area does not sound like a=
 good
idea.

Cheers,
-Paul

> ---
> =C2=A0drivers/irqchip/irq-ingenic-tcu.c | 28 ++++++++++++++++++++++++++--
> =C2=A01 file changed, 26 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/irqchip/irq-ingenic-tcu.c b/drivers/irqchip/irq-inge=
nic-
> tcu.c
> index eebfdf107bd9..277550c80566 100644
> --- a/drivers/irqchip/irq-ingenic-tcu.c
> +++ b/drivers/irqchip/irq-ingenic-tcu.c
> @@ -10,9 +10,19 @@
> =C2=A0#include <linux/irqchip/chained_irq.h>
> =C2=A0#include <linux/mfd/ingenic-tcu.h>
> =C2=A0#include <linux/mfd/syscon.h>
> +#include <linux/of_address.h>
> =C2=A0#include <linux/of_irq.h>
> =C2=A0#include <linux/regmap.h>
> =C2=A0
> +static const struct regmap_config ingenic_tcu_regmap_config =3D {
> +	.name =3D "ingenic-tcu",
> +	.reg_bits =3D 32,
> +	.reg_stride =3D 4,
> +	.val_bits =3D 32,
> +	.max_register =3D TCU_REG_OST_CNTHBUF,
> +	.use_raw_spinlock =3D true,
> +};
> +
> =C2=A0struct ingenic_tcu {
> =C2=A0	struct regmap *map;
> =C2=A0	struct clk *clk;
> @@ -85,6 +95,7 @@ static void ingenic_tcu_gc_mask_disable_reg_and_ack(str=
uct
> irq_data *d)
> =C2=A0static int __init ingenic_tcu_irq_init(struct device_node *np,
> =C2=A0				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct device_node *parent=
)
> =C2=A0{
> +	void __iomem *base;
> =C2=A0	struct irq_chip_generic *gc;
> =C2=A0	struct irq_chip_type *ct;
> =C2=A0	struct ingenic_tcu *tcu;
> @@ -92,9 +103,22 @@ static int __init ingenic_tcu_irq_init(struct device_=
node
> *np,
> =C2=A0	unsigned int i;
> =C2=A0	int ret, irqs;
> =C2=A0
> -	map =3D device_node_to_regmap(np);
> -	if (IS_ERR(map))
> +	base =3D of_iomap(np, 0);
> +	if (!base)
> +		return -ENOMEM;
> +
> +	map =3D regmap_init_mmio(NULL, base, &ingenic_tcu_regmap_config);
> +	if (IS_ERR(map)) {
> +		iounmap(base);
> =C2=A0		return PTR_ERR(map);
> +	}
> +
> +	ret =3D of_syscon_register_regmap(np, map);
> +	if (ret) {
> +		regmap_exit(map);
> +		iounmap(base);
> +		return ret;
> +	}
> =C2=A0
> =C2=A0	tcu =3D kzalloc_obj(*tcu);
> =C2=A0	if (!tcu)
