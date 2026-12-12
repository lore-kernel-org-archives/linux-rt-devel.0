Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055927;
	b=ZUNiJrBYx5vVhduhApv8X1mwDnV8/oLCPo6KgUwZwhKacgLX/HWVZUS1cW09mVhl2Bz3
	 OqOGfQ06xGqivyUcvrONVWbXMcJhK9nIbBUjdJw++taDhEfMd7eoXEFt93AqiX1oKp1c8
	 0EeYhhuBLKovrdhmAxo3CquFJFxbxWKSSYv1fmMFDX3cX4Uuc/TedBzKg46gEWh1lXagS
	 QFxSmbzVazjtBdhS5XdKpAmUUaqxaAwKF8VlkOQLtXuHT9ZJ1lQXoQGKRU8z++DYnUK0/
	 Mrl33Vvzxu6z0EY+1W7jC4mKdGE/M6T7h+BttITo7u8QC9icxp5YsbfrqB/XP6ZW5KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055927;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QLPLGldPNKNq4pbBTZ9oq24Mwr13wYgDdJl12hmFqJQ=;
	b=GEtCJfeltodLcsXGXrUHCNsPDqEkse0eZAdDW7hOcuTm2ATseG6GOK/GfC8TnVrZd2PN
	 u9I81E19mMdQ3HEK/agFW5TLZke0oXRBnGDk8hQH0ZGsUGQFGaSqYaRNwqJ1Doh28v7WP
	 ieqx1UmxnX/nzF4NrJb37P0a5O4gU83dEGLyjuK44lXyc5RjNUoHJevxwwEYDS5pi2Cxe
	 4tpZhDGk3Az49A7B+G0A3ii24DQ6unvmgc4W4BKt+Nm8Gufr7cZAsuQHQ3jWqrfMkaQAm
	 SV9qW2Wom4/KdUBjA+zATWseHB3G2UqqR39/xTBqn8SoTP0pXcKBNymEJNDv+ONuOnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WNSzLulA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4494C606A31A;
	Sat, 12 Dec 2026 06:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WNSzLulA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 674371F01562;
	Sat, 12 Dec 2026 06:12:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797055926;
	bh=QLPLGldPNKNq4pbBTZ9oq24Mwr13wYgDdJl12hmFqJQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WNSzLulAhA7mFYmW+kwYnd32KUWjpNDd0c8mZqfNqLzmSf19peuj/xXX63c+JwHtd
	 6Etc8Gy0sYpT5J8VfLoxI3kuen0gllsE4GmDiSxWsHp8m6Bh7CdWKLO9hzNMIdJdPs
	 lALZS4kqUreN31tDXWfhM81npOTuDgOLWOq6pNaDc07LO50H3Xi2a6lNgCwbO91Con
	 /OHoYOf3eoiQn0jCIT7pazzx/QfroiMaW8UDNLmgRkguXnYn+TKsI0xO3AKi1Yf0r1
	 LYmSzHMHTrQSlpKxBfuR8xO7GlTv9Al4k1dlyHhEv//cbnMcRul+ZiEyZlk5qlnJVA
	 fnfTMIVtF8Dng==
Message-ID: <sashiko-outbox-265114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mmc: meson-mx-sdio: Use raw locking for IRQ context
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>, linux-amlogic@lists.infradead.org
Cc: linux-rt-devel@lists.linux.dev, neil.armstrong@linaro.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261212055706.33695-1-shanshanzhang711@gmail.com>
References: <20261212055706.33695-1-shanshanzhang711@gmail.com>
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
Date: Sat, 12 Dec 2026 06:12:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mmc: meson-mx-sdio: missing Fixes trailer for commit
  ed80a13bb4c4
--

commit 9ae686ef4b5a920a1d9271f893d981d1783e3d23
Author: ShanShanZhang <shanshanzhang711@gmail.com>

> mmc: meson-mx-sdio: Use raw locking for IRQ context
>
> meson_mx_mmc_irq() is the primary handler of a threaded IRQ, so it runs
> in hardirq context.  It reads the IRQ status and command state, reads
> the command response if a command has completed, and acks the pending
> interrupts through the MMIO regmap.
>
> On PREEMPT_RT the default regmap spinlock_t is sleeping, so those
> register accesses can sleep in hardirq context.  Set .use_raw_spinlock
> in the regmap config; the MMIO bus uses fast I/O, which makes regmap
> select the raw_spinlock implementation.  The critical sections only
> perform short register accesses.
>
> host->irq_lock serializes the command register sequences between
> meson_mx_mmc_start_cmd(), meson_mx_mmc_irq() and the timeout callback.
> Since the hardirq path also takes it, convert the lock to a
> raw_spinlock_t and use the raw lock variants.  Behavior on non-RT
> builds is unchanged.
>
> Fixes: 59472e8c2943 ("mmc: meson-mx-sdio: Switch to regmap for register a=
ccess")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

[Severity: Low]
In addition to the regmap locking introduced in 59472e8c2943 ("mmc:
meson-mx-sdio: Switch to regmap for register access"), this commit also
converts host->irq_lock to raw_spinlock_t to fix taking a sleeping
spinlock in hardirq context on PREEMPT_RT.

Without a Fixes tag for the original driver commit, stable trees
predating the regmap conversion will not be flagged for the
host->irq_lock fix.  Should this also include:

  Fixes: ed80a13bb4c4 ("mmc: meson-mx-sdio: Add a driver for the Amlogic Me=
son8 and Meson8b SoCs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212055706.3369=
5-1-shanshanzhang711@gmail.com?part=3D1
