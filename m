Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165831;
	b=G3TX1rtTo1OghvQtmXkgL3VOuirO5dIl3w4acE8HFy66ZiZnE+hW+NIaD/0RF3yIZ9wj
	 b6d2IgBgjQJ9plcHSRmoW5fAt7Y7q9YSPqDwO2cOQZNBba8S1RGOmZQNwanaKWjkj1obu
	 F+J7Nra0JJv+t8Ur51mV3FwR8GBEvcn1FNPGPgA0uW/BVASw6oj2S+SceEvxoBbr3nA4n
	 e1h+AIinqEWRIWLoZD5fbgmXj6dKrTy+PwrYx/CyFcab3echCfIMdCZ860hsbKmQAibGo
	 nCiAJ84W76l3BEx8uLjmevewUb37CHld9eZtlBO+U9jVoZWua9n4UBLdBOU6z5A08MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165831;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SQCpDfOyz1iUaWegsOiJa7ENv16wMlDuFgGcBC1k/tY=;
	b=rulSZwRY9lU1mHTpVHnFCWp40ayW4NQ+WjcBfRHtVdC/KiiqgiGguYG/lAODMddyangI
	 q2q3WlP4MJazC0znMRLhSse+Smvk5IY92y5wylyUVf/mp/URyYC+UZBmeTNauc4Z1SR3Q
	 v9/D1TQrmKu4xELhK8IFmKaU06yCOSOpn3tqCw5BuZpQAouJ7k4oiovDMW1o0J7akRDVF
	 nakszMl2owSodJQl+KZ2sFuRsdow7MM3mss31iuJLFaN5QojCinPTUVdKQrkoWyv9TLSs
	 nfr3YqcEvhokKQqf4VZ6jwdlImlrClH73hZx3JtkmLX/Ign8tlcTd64RNJm/wCM+nOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eemqjUo0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CE5606A31D;
	Sun, 13 Dec 2026 12:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eemqjUo0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69BC91F01562;
	Sun, 13 Dec 2026 12:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797165831;
	bh=SQCpDfOyz1iUaWegsOiJa7ENv16wMlDuFgGcBC1k/tY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eemqjUo0CSpr+SRyyJHyVxvaYlGP3T7ZZ0ZfawVBIwrVyXG7SUn+2s0XTwnty2OHq
	 BrCXPzZnhlTqWc42QSoryBgfiAnzxftDMa1fgObPgcgxn0MlLIykldM5ekti+gF5Uo
	 0Oa+y+aQItAFQmbxvIcK2iiR4qRwZRvVfYmLCchNYSkmc4ICDFebbAE0YfBP9HcKeJ
	 vc5POoRvGU/2O05gJAiku2St5bVJCkfoxSOJPMO9iW9doW+s5Uf5Y8SelQt345Uht8
	 jg38RVVzzTKmFr+2q2aDemcJjN07oPJzcN8OQ7mM9wmS1EDP2L84W/M3WeSYCKCyok
	 0dJp1LYEYXr1A==
Message-ID: <sashiko-outbox-266780@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mmc: meson-mx-sdio: Use raw locking for IRQ context
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>, linux-amlogic@lists.infradead.org
Cc: linux-rt-devel@lists.linux.dev, neil.armstrong@linaro.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213123222.218791-1-shanshanzhang711@gmail.com>
References: <20261212055706.33695-1-shanshanzhang711@gmail.com>
 <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com>
 <20261213123222.218791-1-shanshanzhang711@gmail.com>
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
Date: Sun, 13 Dec 2026 12:43:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mmc: meson-mx-sdio: missing Fixes trailer for commit
  ed80a13bb4c4
--

commit dc91887a76f54c05dee19a1a8dbf81b480030d41
Author: ShanShanZhang <shanshanzhang711@gmail.com>

> mmc: meson-mx-sdio: Use raw locking for IRQ context
>
> meson_mx_mmc_irq() is the primary handler of a threaded IRQ, so it runs
> in hardirq context.  It reads the IRQ status and command state, reads the
> command response if a command has completed, and acks the pending
> interrupts through the MMIO regmap.
>
> On PREEMPT_RT the default regmap spinlock_t is sleeping, so those register
> accesses can sleep in hardirq context.  Set .use_raw_spinlock in the
> regmap config; the MMIO bus uses fast I/O, which makes regmap select the
> raw_spinlock implementation.  The critical sections only perform short
> register accesses.
>
> host->irq_lock serializes the command register sequences between
> meson_mx_mmc_start_cmd(), meson_mx_mmc_irq() and the timeout callback.
> Since the hardirq path also takes it, convert the lock to a
> raw_spinlock_t and use the raw lock variants.  Behavior on non-RT builds
> is unchanged.
>
> The threaded-only pattern cannot be copied from meson-mx-sdhc.  The SDHC
> primary handler only records error bits before waking its thread, while
> the SDIO primary handler captures the command response and ACKs IRQS
> under irq_lock; the SDIO thread then starts the next command or completes
> the request.  A threaded-only conversion would move response capture and
> ACK into the thread and needs additional guarantees for ARGU lifetime,
> ACK semantics, timeout ownership and ordering before the next SEND.  Keep
> the current state machine and make its existing hardirq context safe
> instead.
>
> Fixes: 59472e8c2943 ("mmc: meson-mx-sdio: Switch to regmap for register a=
ccess")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

[Severity: Low]
This patch also fixes host->irq_lock being a sleeping spinlock_t in the
IRQF_ONESHOT handler meson_mx_mmc_irq() on PREEMPT_RT, which predates
59472e8c2943 ("mmc: meson-mx-sdio: Switch to regmap for register access").
Without citing the original commit, older stable trees miss this fix.

Should this also include:

  Fixes: ed80a13bb4c4 ("mmc: meson-mx-sdio: Add a driver for the Amlogic Me=
son8 and Meson8b SoCs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213123222.2187=
91-1-shanshanzhang711@gmail.com?part=3D1
