Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921497;
	b=spUn3ImwI42NzDAhjzxq/KgnkdxsP87B+HP0EX6OwDl23nAaM3ykuqN+XShQQL+uxLlu
	 syKGNX+0breukQzhWkaQ6nONNKjLLxLatLl+sfR9Wg5TnVfO58ttWMUcUedFZGPYjSZDZ
	 budi7WU9ZdbeXuzr+dWQrPoeoA3nEixYU8Xqxtn/XXgxV8u9fBWVo7XKRpZJdJ1JhEdll
	 sLwiArWSTixrmNDDR/mFE6GP5z0yWHmGt0qLd7Rer6YO4XU1vOgu1qST+4iTI5WchbITx
	 7w0JF5oYdczhmap3AvMAdBVYn6wp4bknqNpjKxu3nR9c0J9e6YqZFsqZSdaCYhHRh0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921497;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=Opvf+ZLvcqgKD0VNl5b+WVkqg8MkO6ZcjsJJgoaEc1s=;
	b=xs+bB22Kpf42dM5X9cnaM3SRwQCWdFuoX/XBHz4bGvvOsETeCkjnPVoSo25Ix73IHEj+
	 7xvyEDnCbMw14WMmeP9yeIwt+mjNf7KIJkDD2k3BgxP2rkogLzGzQQPIb8hOqRNBjyqAa
	 9rn4gE5WrdPK8LlWA8rmAe3CO6hA1RH1K06voM8g8bXo0CBSli0wluwyUZHkmjCR1SiQ5
	 RIrcpdoiWPKse064C/cdsj9bjm+/dP8kJATxx/DhCC7C16XgBB2a8FIKlW+JS7xceiiHv
	 jZk5r17nZ4hgyIkOiMX6VzgRsilteoSUr3yWEWVOke70v4Rqt/0+S3eti6ZIXLJ53Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaJp2LBG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E430606A31D;
	Thu, 10 Dec 2026 16:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaJp2LBG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 868C61F00A04;
	Thu, 10 Dec 2026 16:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921497;
	bh=Opvf+ZLvcqgKD0VNl5b+WVkqg8MkO6ZcjsJJgoaEc1s=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=IaJp2LBGEsedluRskknS6jBDPcyL/wCS2vl5dkzVZcKT12VkCepnbzUdoT8DU/w47
	 4Wo3MtjJhBDRGCJkuPhkZge9ES+AfTFetTFXElnWB2QzcUP4RUybMggsNkNHE6UHhx
	 cc0E2njZpXI/qHkryqy3O80bgeAVI5GKebDDqQPu48HYmwnOmAuPhh9/wN1cflLHSX
	 H+m4mbxczgGRcEN8ZSApRTyHhfpJLdOJ4C6FtHq6ZPb6RkJCYjXhiGkdbyT4fQ0WkH
	 EV0fCWi87xrHqSSEdWe8bwEC4TWkixe+7q8MYEInUjOH1Rbuihcrl4SFakhDBj78wk
	 3ZfuCtkJhxL2g==
From: Thomas Gleixner <tglx@kernel.org>
To: ShanShanZhang <shanshanzhang711@gmail.com>, linux-kernel@vger.kernel.org
Cc: Radu Rendec <radu@rendec.net>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, Steven
 Rostedt <rostedt@goodmis.org>, Paul Burton <paulburton@kernel.org>, Marc
 Zyngier <maz@kernel.org>, Paul Cercueil <paul@crapouillou.net>,
 linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v3] irqchip/ingenic-tcu: Use direct MMIO access in IRQ path
In-Reply-To: <20261210071417.370348-1-shanshanzhang711@gmail.com>
References: <87ecbqi0cl.ffs@fw13>
 <20261210071417.370348-1-shanshanzhang711@gmail.com>
Date: Thu, 10 Dec 2026 17:51:34 +0100
Message-ID: <8733s5hyeh.ffs@fw13>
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

On Thu, Dec 10 2026 at 15:14, ShanShanZhang wrote:
> The TCU IRQ cascade handler runs under the parent IRQ descriptor lock,
> and the generic irq_chip callbacks run under the generic chip raw
> spinlock. They currently access the TCU registers through a regmap
> returned by device_node_to_regmap().
>
> The TCU device node is shared with other drivers, so this regmap may
> already have been created as a generic syscon regmap backed by
> spinlock_t, which sleeps under PREEMPT_RT. Map the TCU registers
> directly and use the generic chip MMIO accessors instead. This avoids
> the sleeping lock access and does not create or register a second
> regmap for the shared node.
>
> Fixes: 9536eba03ec7 ("irqchip: Add irq-ingenic-tcu driver")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
> ---
> Changes in v3:
> - Use the proper irqchip/ingenic-tcu subject prefix.
> - Capitalize the subject description per tip-tree rules.

You forgot to add:

  - Ignore the shashiko review findings on V1

