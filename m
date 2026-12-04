Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369784;
	b=D2bsCjvCJvRgxs5zKMAC4lxNk6dbQ7jtKuDJTD4mlSfOdK8MCHLj2CVQA3f9zMpfnpd7
	 UGUghJ8BC5RgQ2gfrgtHceGCPabJbEyG3jes7q1Dnh+0bCzp2rfceoiE8ukiI3AISnXr0
	 5dbn7i/QbZkrteGY0B+m8yHcJ1r/DB/gjYSyybUKBy7oFYvbrnzLXkkZaX+9mKFhTk3+G
	 Uv3xIMQ13y1m5nV+GvqJ+3Prv0MuSrpr0yACCOQ5k8BCaU8cPAJCIx1MCDZY6B3YUQ72+
	 a+2H1eYKENJJ9w+IbPnRyiDGjx+jB8vmHhwdSCHz29utE381c7qPDfkul9tL3grOBNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369784;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=27dluXQVCFPvc8UqyCOI82aJ5NNDQ8/Z+7xdTrjf9eI=;
	b=I12Cv9PinmUaw1vPatLaLrcNk+BH38AM1ANkJPH84vdf8E92bPW+VmEWrQhjZaXZ/N0G
	 oBvDV6Up1I0m3KV7VgQ12YfN3FFLh7CDbSmvmdBC5Dt6ErxGi61bD4f6ECnMjPyivIQUD
	 RFbHgFaUWaPnDyoKRyWAyWfBOjuZGQBiC9yWEvAWvJOppBPKVILKKo6UzlwmQ9imn4m2D
	 eCdQYpRF8U79BmGmL2PG0kFTd/34N5W7h4cDIN8USuYm5k6AAE1kyhr2OZFKmho154sfY
	 sjCvTFWv93dvrQsHaz5cfQXMaZfg1MOQvQw1FTzNVBUPPyc8tpv2rmbGfxhiH1X/5IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1yE0B789;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="1mjW7xE/";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE7B606A32C
	for <linux-rt-devel@lists.linux.dev>; Fri,  4 Dec 2026 07:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE7B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1yE0B789;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=1mjW7xE/
Date: Fri, 4 Dec 2026 08:36:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369780;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=27dluXQVCFPvc8UqyCOI82aJ5NNDQ8/Z+7xdTrjf9eI=;
	b=1yE0B789prI/XowcS2vWOj1kiV8VNl3sl0k+kX6kPxBJN08SslIGt8j2ZF8g7wStkXrEfk
	c5OWnuGOCj5fyAmaKgcWoIgPvkOtg7Shffp0FCztBuOC1xIy4JNg9pSEcu5gUjvZMLE7PA
	DS4yiT8dUBsvfTbQ6wdeHCPfvJ2g26fxbhM+5CA7Bbo/QgSfBdpbKuxnNFJ2/nfFcpWCZm
	Ak2jm64kviSwrsT9c7o1GbA4mLAcwq8xTJ6PUHwaDtY5bOMB3iGbizMx+9iLWaBkz8J2xA
	7Eu1DIE3BO0ga/NJCOxAYlDAPy0MyN007l5Sac6uLMFCumjQzc3a4DsnkWRqNQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369780;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=27dluXQVCFPvc8UqyCOI82aJ5NNDQ8/Z+7xdTrjf9eI=;
	b=1mjW7xE/4xPjd91m+a5m43jiHRBQRxkTKHbK/zKPw+G6eRsaIiQhj+r/HtB6XaJxDppsER
	wE6e6Ec67lUgQeAw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Rosen Penev <rosenp@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH 1/2] gpio: mvebu: restore suspend-time irq masks under
 gc->lock
Message-ID: <20261204073619.WtUqMqas@linutronix.de>
References: <20261203225820.83277-1-rosenp@gmail.com>
 <20261203225820.83277-2-rosenp@gmail.com>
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
In-Reply-To: <20261203225820.83277-2-rosenp@gmail.com>

On 2026-12-03 14:58:19 [-0800], Rosen Penev wrote:
> --- a/drivers/gpio/gpio-mvebu.c
> +++ b/drivers/gpio/gpio-mvebu.c
> @@ -1069,50 +1105,18 @@ static int mvebu_gpio_resume(struct platform_device *pdev)
>  	 * unmasking one behind its back leaves an asserted level line that
>  	 * nobody masks. Restore only bits the irqchip cache still has set.
>  	 *
> -	 * Snapshot the caches under the raw spinlock, but release it before
> -	 * the regmap writes below: regmap_write() takes a sleepable lock on
> -	 * PREEMPT_RT.
> +	 * Hold gc->lock across the writes so the restore cannot race the
> +	 * mask/unmask handlers, which update the cache and write the mask
> +	 * registers under the same lock.
>  	 */

Why was the gc-lock being sleepy on PREEMPT_RT issue in the previous
patch but not here?

Sebastian
