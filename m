Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370548;
	b=mKGu2gqPm26SNPh1azSa6IM0bMRw+mGy9Mec6ccNfjY0GvvM7gSy1exeMGzt7/Kx9S4l
	 z8qJIRSQ8YMiVAKYpNV6tKWrMLV1KlN0wkht+itk2095StYWpq/s1uQhPsvVkATzIkXMJ
	 7B8oS4LVftD1d0KD4YX+zPp+1eYoaPYzANLXnF/3PYdsG6V3PERXVtkVJEY2GsPyuWIDT
	 NwUJFHapzOwqOa1C/q40ZB6otG3JCrY6zPV70IHBeJn//dKEt+0nSs/xCaZ4kb0KarN79
	 cETAxlvlZXct38xEkYXE9FW/mpyHE4vOJkPcg8T9DyZ/8u0nwEG/6vsOSQraj9kdRFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370548;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=n5SchUrWY37QzyidtLDa5lrVCIUigFpaF61ibSMQ/wo=;
	b=T+dXyALNHkVo1O772jxSFDsiXT7TIth/m21thLDvy7eY912aABNL2fkYjayFEAVctiHo
	 huZu5txO06OT6nWItzvsiiHPOxo+d+lzH+J889VQ8WIMPtMCSzS7ziptXicTaYGXN5iBE
	 fl5Cu1Wst/Yq6QTmcs5WP7SN8iQhvCXtFdnTSIDOofo8uU2eEcr255h0zpG5fWnXuLbk9
	 7x1/MCvSxxF0LCJ8e74vfbEq+8EbDMFXZzF0X+e/9E+qlzOLduvUHWOCpyMHte3UyqIIo
	 +AmrW7Gl6TL+QPxqfaiGdnLJH5GpbtXRhWxQPC+WakW3UzFfgNhIL+3bPIrpDhnUEAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0cUKoCNt;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=iQRzlR7Q;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844C0606A68A
	for <linux-rt-devel@lists.linux.dev>; Fri,  4 Dec 2026 07:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 844C0606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0cUKoCNt;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=iQRzlR7Q
Date: Fri, 4 Dec 2026 08:49:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796370545;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=n5SchUrWY37QzyidtLDa5lrVCIUigFpaF61ibSMQ/wo=;
	b=0cUKoCNtjr51+sjP/0X3cwqpjLhQ+tZ8Vxddm8vxiepkplwgNrtlXP1+Qcv8lTs2K7Feic
	BaUTvbtr8KcP4oSPlUDxteSEEbHNTcM5L68OwP/ISjb3wujZatEgQolDQnASEKZW9n8Pui
	ikm9S94swnnKY1Y1/1J79DwR1RHywVMVTfbLgAfV67++j79FHhHNq+7LzfdP5NPVmil10x
	10xC0VF7bE2RZyfmV7pc6K67qmrBq0ODVhrSZXx0k54Gsf2Sn2Q+0VvqbSqz1RgcV2GndH
	kbRbCHxXurbPstyxWWDqRIEaCHx0QCbuz/Hnn+ulDCloc3ovIPWxZromg4DGaw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796370545;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=n5SchUrWY37QzyidtLDa5lrVCIUigFpaF61ibSMQ/wo=;
	b=iQRzlR7QpXJMApZw/W+UX55qPa4GyH5TJghMLACADcfnXW1FhRWjr8XDxJ1HTuWX20j2tB
	Z3UMPqfNvrZo5qCQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Rosen Penev <rosenp@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	Lee Jones <lee@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH 2/2] gpio: mvebu: use a raw-locked regmap on Armada 7K/8K
 too
Message-ID: <20261204074904.kayWZp5_@linutronix.de>
References: <20261203225820.83277-1-rosenp@gmail.com>
 <20261203225820.83277-3-rosenp@gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203225820.83277-3-rosenp@gmail.com>

On 2026-12-03 14:58:20 [-0800], Rosen Penev wrote:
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

If that is your goal, this patch needs to come first.

> The syscon regmap's lock cannot be changed from here, and nothing else
> accesses the GPIO bank's registers at its offset, so the shared lock is
> not protecting anything this driver needs.  Map the parent's register
> range again and create a regmap of our own with the raw-locked
> mvebu_gpio_regmap_config, as the non-syscon path already does.  The
> mapping is not requested, as syscon does not request it either.

I asked once or twice if we could make syscon mapping use raw_spinlock_t
locking since this is the Xth patch creating its own mapping for this
purpose. Everything is a plain register read/write with no caching what
so ever. If I remember correctly there was an issue if the clock parent
is missing or the other way around.

> Fixes: b6730b20837e ("gpio: mvebu: Add support for the Armada 7K/8K SoCs")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>  drivers/gpio/gpio-mvebu.c | 26 ++++++++++++++++++++++++--
>  1 file changed, 24 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
> index c202b946f595..a2974515b408 100644
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c
> @@ -1167,7 +1167,29 @@ static int mvebu_gpio_probe_raw(struct platform_device *pdev,
>  static int mvebu_gpio_probe_syscon(struct platform_device *pdev,
>  				   struct mvebu_gpio_chip *mvchip)
>  {
> -	mvchip->regs = syscon_node_to_regmap(pdev->dev.parent->of_node);
> +	struct device_node *np = pdev->dev.parent->of_node;
> +	void __iomem *base;
> +	struct resource res;
> +	int ret;
> +
> +	/*
> +	 * The GPIO registers live inside the parent system controller, but
> +	 * don't use its syscon regmap: that one is created with a normal
> +	 * spinlock, which sleeps on PREEMPT_RT, and the irq_chip callbacks
> +	 * write the mask registers under the raw gc->lock. This driver is
> +	 * the only user of the registers at its offset, so map the parent's
> +	 * range again and access it through a raw-locked regmap of our own.
> +	 */
> +	ret = of_address_to_resource(np, 0, &res);
> +	if (ret)
> +		return ret;
> +
> +	base = devm_ioremap(&pdev->dev, res.start, resource_size(&res));
> +	if (!base)
> +		return -ENOMEM;
> +
> +	mvchip->regs = devm_regmap_init_mmio(&pdev->dev, base,
> +					     &mvebu_gpio_regmap_config);
>  	if (IS_ERR(mvchip->regs))
>  		return PTR_ERR(mvchip->regs);
>  

Sebastian
