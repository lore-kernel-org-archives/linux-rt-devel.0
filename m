Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007351;
	b=K93Md4jLVjjd45UWzeGvJMNnJbcPeyHpQGtcRncxXZia054NgYPHJLoaLiSU3dH3/Yuj
	 ExBoqTQClA/wmUAy+Yp3AnaAjk1U4MhWDhdYibzKJkRofa0mG6e0Un4DeyF9nTbps35CJ
	 O+yg2Yqn+iUaAodbwUbMQs8ocNZ2Jkbs2NOwqpie71/+KXKXUBjAuN4/SozEI6aQS6n1z
	 SZ4UsP8ln+ys10IoQw67wYduCEEhAU23/n4QRmkDsvKgjQUSV34IeuxEJOHaCZ9VSKFqM
	 SPtDAix1vmnUYcjvdP2UdXlYNOi4knhfnCncvgD9zFa8TSBfq5m7T2nrAbVkZHzT0BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007351;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=XyrJPtveK6X+fIwXYganlA2ycGpBlT0MbijGylwilg4=;
	b=RvSLKXuzcXC/uWijfuFf1tVFxBoaRltAwzSlW3ent6JHbqRb/JkRT8hZZvoJsoWZRHx9
	 Eaobl+gOdxvVL1gWzpLddC0+Ciybj6QwdxlpjI4W8JZVoe6CXOpZBhWsi5EDbszSKzO87
	 8lUZt/4kjdKBFASzYe5DubSZkFqxnvbV9dKvld11OgHVLPeJukr8fBbk2ij/x5WKO8rnp
	 AGJiZENaSTbnFrG/uglKLHr9YsyDJUORABBBw9fVJr1Ogee2K5XSLb3OLTuK2heKfYfcp
	 F9o7RhsaeMzhD6OIZsaGf2ImoBdqLxcj4mDwFKfZ1xqp1yGRnA/znVgrOCwCNMiA1BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBLeMbhx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C7AD606A32E;
	Fri, 11 Dec 2026 16:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBLeMbhx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E4B71F01564;
	Fri, 11 Dec 2026 16:42:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007350;
	bh=XyrJPtveK6X+fIwXYganlA2ycGpBlT0MbijGylwilg4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=oBLeMbhxrFP+UvkJCGOIlGrdrq4WstlctBYlwOPZZDvcLKkx0dbYk1bAgiVFq2xN7
	 jHLv9anmhHq0FHR0NnguarLSgAL29lyNDCLnDn1QfJpKgQYrWvLFIP/dIntbxHAsb7
	 DerIs/Pv+zM2S1DMj3yLibwbYzVpKaIYydHvIeLUeyz2xJR9rMAg6eAP/9gzsSXTDA
	 XbvgHP4GhgaupgVItXsPr2LbswJ2UZdtjmZFacBzfQyw5Wg/cVMQBTwbDVICYM0337
	 HikC3ee6/RHU5gNUHgKRtIYkOOr6y3p/51UeCsWp843+0RkbORxvWASlnTw6xLkYOz
	 E4O4YbKtrST9w==
From: Thomas Gleixner <tglx@kernel.org>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Radu Rendec <radu@rendec.net>, Sebastian Andrzej
 Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Paul Burton <paulburton@kernel.org>,
 Paul Cercueil <paul@crapouillou.net>, Marc Zyngier <maz@kernel.org>,
 linux-mips@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v4] irqchip/ingenic-tcu: Use direct MMIO access in IRQ path
In-Reply-To: <20261211020457.496198-1-shanshanzhang711@gmail.com>
References: <8733s5hyeh.ffs@fw13>
 <20261211020457.496198-1-shanshanzhang711@gmail.com>
Date: Fri, 11 Dec 2026 17:42:27 +0100
Message-ID: <877bhfhiq4.ffs@fw13>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Fri, Dec 11 2026 at 10:04, ShanShanZhang wrote:
> Changes in v4:
> - Use the generic irq_gc_mask_disable_reg() callback.
> - Drop the now-unused select MFD_SYSCON.
> - Update Documentation/arch/mips/ingenic-tcu.rst.
> - Correct the commit message hardirq and shared-regmap description.

First of all. This does not apply to the irq/drivers branch of the tip tree.

> - Reorder the new base declaration per tip-tree rules.

Secondly I fail to see how this is according to the tip tree rules:

>  static int __init ingenic_tcu_irq_init(struct device_node *np,
>  				       struct device_node *parent)
>  {
> +	void __iomem *base;
>  	struct irq_chip_generic *gc;
>  	struct irq_chip_type *ct;
>  	struct ingenic_tcu *tcu;
> -	struct regmap *map;
>  	unsigned int i;
>  	int ret, irqs;
