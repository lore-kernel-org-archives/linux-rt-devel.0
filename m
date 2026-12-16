Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419299;
	b=LQ+sjWcrTR5HE1SidX/Ci/30ceTtVbP51PgF3O6vXcrwmmAGJBlQSpVo1JS/8bIm0fce
	 O8b8idHM8Me9sJwksWrAI/0E4a5E1UDHyk8nHUq0S4DT0yWZv8/3lCS4N6T94K4cUbQe+
	 NAYhqLGjyRVnRUbwLFUObjTF5MK4LQnhIb0Cyezwnu1LJ4uap7IW7c+//LNB3nCYyjIoV
	 AqxSdVacv+eVglradAIaiGfnP5P3ZFSh9CrgfpYw6uE3tQMwXA046OQgVl4MYsv2Vsh4G
	 hT41x0Ivk6FnzymoOOlxdRssU2rujweOe/m+VpMebJz7CA2M6C5xHmJ7vHsud8hd0Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419299;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=e2LbsshVUBJXwh2ElKKYlwmZgvPpORCijGeyU+BjIqI=;
	b=tvC5eocVlXRcdwMQFTftGZtVU4a1T+sv8DOlEAAqIIvlff0oTsDaAo8T6l5wcmWrmQqe
	 iNZhq2loyu1dD1ceKTsQ5REXwoJLpOqpJbxkik4dwKxWGHCSuKDORR0xHhPEcf86FPEAl
	 v2G4NvjZ0DWv855G/CJjX1gCsUAquNPc83OUswz1bjwNBqLadt35oLE3L4EhqSrwdsWkw
	 C3kKA2XBq1mlonHkNEBjy1pzI5fTwx8h8JP6hwAmVEVxeqZ7fdwMWC2lDEGa+LcII/wN0
	 Hv9DObgOmOzjMQkqF2aI2Bkqs9zB32UJqkzkdoFJuZ8B6smAXDW1BgsoZmXshVks+NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VufgHcPN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id ED29D606A320;
	Wed, 16 Dec 2026 11:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VufgHcPN
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 52C851F00936;
	Wed, 16 Dec 2026 11:08:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419298;
	bh=e2LbsshVUBJXwh2ElKKYlwmZgvPpORCijGeyU+BjIqI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VufgHcPNBSykWO47piqSDpAeQbtk+XNURBbBH3HsfdhTrxaT8ghWO9KvMO36GB/Ze
	 ch3oOm9LTOaXxyUQve0xodUEikROhzu0YLxtSCb2h2LYPzNTPMazQ3JLdXOkzEnbO9
	 dPiarnpQSTrAvVbMkj7CI0R/E74n3SD9xHQ4i0KKkeQ7t9NSALMoUI7NHhGtNNXQoZ
	 G+c0+qL2GO/U7ma479zF25dycn37s+vDv/g3QLpJdSPnLDqyrx6tNXOTt285DZKpoE
	 hcxKbqy4Reklsb+j5PFygcbvl8FDNYAmeaQWuL8Jf0p+Q4MpEaG//4eyRqqQVfn+D5
	 G7B11SKM+v30w==
Date: Wed, 16 Dec 2026 12:08:16 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, 
	Kunihiko Hayashi <hayashi.kunihiko@socionext.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
	linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masahiro Yamada <yamada.masahiro@socionext.com>, 
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v2] gpio: uniphier: Use raw spinlock for register updates
Message-ID: <zkiiw3lq4533rl37ozmi2ib6zuboeabpunqh26kpbysmhtzrvs@ndqtzonbvmvd>
References: <CAD++jLnGKRRcsR7JRXGT6A0G=BRc9-GTenYv_9AGM345z+3=fw@mail.gmail.com>
 <20261216064457.101474-1-shanshanzhang711@gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216064457.101474-1-shanshanzhang711@gmail.com>

On Wed, Dec 16, 2026 at 02:44:57PM +0800, ShanShanZhang wrote:
> The UniPhier GPIO IRQ chip implements .irq_mask(), .irq_unmask(), and
> .irq_set_type(). These callbacks run with the IRQ descriptor raw spin
> lock held. uniphier_gpio_reg_update() then takes priv->lock with
> spin_lock_irqsave(), which is a sleeping lock on PREEMPT_RT and causes
> an invalid wait context.
> 
> Protect register updates with a raw spinlock. The lock only protects
> short MMIO read-modify-write operations, so it is safe in atomic
> context. Use the scoped guard helper to keep the lock and unlock paired.
> 
> This was found by static analysis; no runtime trace is available.
> 
> Fixes: dbe776c2ca54 ("gpio: uniphier: add UniPhier GPIO controller driver")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
> ---

New iterations of series should be separate threads, not replies.

Bartosz
