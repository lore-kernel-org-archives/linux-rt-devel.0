Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853438;
	b=fS2XfrXaA9A4mlRF3V7KKx3cY7uN5XikE+JsU4MCfKmMwuwb89LS3ykWNQPqIuH9HKgi
	 K8ZXWg1j20ptXJYeMbMeRYzY42RxI0fNWABYH2TKwbM4nDh+oZv0GSahDQrqm5bGMdooJ
	 vZeSeHLUuJF5PxCd/P7GXCMRVhR2VscooPDOzCXnBdQuv5XBawBfHAfdAqtt5p5HN5Uwm
	 hrqCnUzRlf9UMxTlxr5MQhAHywJ/R2i2UtazZ2scJv3PPjzo6OGCdlM03E59XcWII7kE4
	 7M2MMClVu0lVqbKZeZGbVYOiy5vLEv08nk6EgAsNNSceUFbia2A47sur5W1pI9DqriA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853438;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=2KQU8zJGOl3hJF49V80XThuSBq7zEoVfm/CxpGs8KQ8=;
	b=XAkZ5BaxW8qZWjwC5vSYrqcjltiyM2LolD6hOUy3aflXLOYbTYdS3imp5rslzF+HzCw/
	 kG+g91xsHz3WGAVT5WOVaCNq+6HI6RJoGYodtnIpjyoVnii/JYIczvyF0VPn7RfuZBcll
	 RespNF60b9v5jyadxLlVCtR9E25ClryFWUGKjSJ756cj7vtRg9Y2G3uucPDKE6cHzXDhV
	 zDIVBaSNta7wp0MQGqXl/XLW7vg4l8u44mZcy/4O+WZSr8RZtrZ6Ec8K+Ys4ZfNzfjX3W
	 /JNbTtwyIBs03ZB/ymS/YbFWYjnmeMUQOu3dachhRn/NKEGvVAJKMUzobkfZaM2cFAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQRq+6Ek;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A127606A31A;
	Wed,  9 Dec 2026 21:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQRq+6Ek
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D45851F0092B;
	Wed,  9 Dec 2026 21:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796853437;
	bh=2KQU8zJGOl3hJF49V80XThuSBq7zEoVfm/CxpGs8KQ8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=VQRq+6EkvxU9X2R2nPO3YmLC8qi2h+ixXe6ufQ9pAKPA9peLGhIJp54s9tDZcYg+J
	 ayOh7eYW0R3zd4gAiTcevgt+TW+Bow49x2KGUm6SoEojtrhBdYNOXnE81gqSKHrQc8
	 vq6W2ZYEGjOnSeRVLgLUu5EqF13UM/CujkvsRLtLKjULHgRaIiVdDxd8YfZJm8RgQV
	 rTToN1vzzls/NemFdgfmjk0gd8fajc5J1qfK8wr735d4mcsyK6au4e1ZdzmEEoh/VN
	 XZXlHEdpTrGQtmN8c40J4OH+BVh3DTQwnfWhGZ9vGT4KE00CuiMfBzwmo3fDqQtBYX
	 Bve3VpQ0JkJow==
From: Thomas Gleixner <tglx@kernel.org>
To: ShanShanZhang <shanshanzhang711@gmail.com>, linux-kernel@vger.kernel.org
Cc: Radu Rendec <radu@rendec.net>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, Steven
 Rostedt <rostedt@goodmis.org>, Paul Cercueil <paul@crapouillou.net>, Marc
 Zyngier <maz@kernel.org>, Paul Burton <paulburton@kernel.org>,
 linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH] irqchip: use a raw-spinlock regmap for the TCU
In-Reply-To: <20261209120316.301331-1-shanshanzhang711@gmail.com>
References: <20261209120316.301331-1-shanshanzhang711@gmail.com>
Date: Wed, 09 Dec 2026 22:57:14 +0100
Message-ID: <87ecbqi0cl.ffs@fw13>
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

On Wed, Dec 09 2026 at 20:03, ShanShanZhang wrote:

> [PATCH] irqchip: use a raw-spinlock regmap for the TCU

'irqchip' is not a proper prefix. The convention is: 'irqchip/NAME:'
where name is usally the filename stripped of the 'irq-' prefix and the
'.c' suffix.

>  
> +static const struct regmap_config ingenic_tcu_regmap_config = {
> +	.name = "ingenic-tcu",
> +	.reg_bits = 32,
> +	.reg_stride = 4,
> +	.val_bits = 32,
> +	.max_register = TCU_REG_OST_CNTHBUF,
> +	.use_raw_spinlock = true,
> +};

https://docs.kernel.org/process/maintainer-tip.html#struct-declarations-and-initializers

> +
>  struct ingenic_tcu {
>  	struct regmap *map;
>  	struct clk *clk;
> @@ -85,6 +95,7 @@ static void ingenic_tcu_gc_mask_disable_reg_and_ack(struct irq_data *d)
>  static int __init ingenic_tcu_irq_init(struct device_node *np,
>  				       struct device_node *parent)
>  {
> +	void __iomem *base;
>  	struct irq_chip_generic *gc;

https://docs.kernel.org/process/maintainer-tip.html#variable-declarations

>  	struct irq_chip_type *ct;
>  	struct ingenic_tcu *tcu;
> @@ -92,9 +103,22 @@ static int __init ingenic_tcu_irq_init(struct device_node *np,
>  	unsigned int i;
>  	int ret, irqs;

Thanks,

        tglx
