Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562302;
	b=ulbq5CLWCu9zJhReXvVAeH0w9MuUEzNVl1T5VBwTo2X4szo5MF92s5bWnqXpvN4Gr4oH
	 U5max/r9ZnkVv7KLVrvQRt1Dwr6ZM3zZRLELOi5VJ3X4ReTMHszKqXO7EJwDaOZOqypDt
	 wXZOD+n7yNBVVsLLbj65sWlXjTFkbp0w+wRoQHWbApG+bwP8SAickwB234BtcatkY2N4u
	 r5Ti0dpiUvm/mS6pgh5t38fyXqfRzAksCZb/5xnMhv1Dx4KgiyED6sCdtPgANEwljn2BG
	 Mj1hoGlCzUknrtZ25k+OnShDHoaGUlOIYGOQLNpPSoKpljEEq+icdmZV+m/+sIAt1lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cxcPRWtKviUkXANsUjQuj944nS1SUB/ulkxMXLO+s/A=;
	b=xT2dzmKrKq9qdMUGKKIjj4r6b+fQNZhwfLg0PCJGblO03ek9SHZHZc39KQz9IuDpL3ni
	 +Y62WVWTso7uLwl3trpEyHFwuDanY9rDPF5AWvyVNvKZbfDUX/sxWK/azmTVZAX9uBfIW
	 Vad/DugUxR5D/PEX913PUJRAfj5WxhVBPD4wmp7wnSqs7UA7iYdK7EgPOcnrOQs8l/WfG
	 LPbNlQRp/jjmCTm/LhmNqhrUbgLS5TrI+H1DYDMbM/mqsNHkDaBjJn10hqQZB9HXk8pDi
	 zU1w8v9CUjs5sAf0waC1lOaNPvqKabAhIxP97wL0GoPP/s1EVquyOCj8+et42ibdQHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omvQXTLQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741A4606A31D;
	Fri, 18 Dec 2026 02:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omvQXTLQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 300A41F000D9;
	Fri, 18 Dec 2026 02:51:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797562302;
	bh=cxcPRWtKviUkXANsUjQuj944nS1SUB/ulkxMXLO+s/A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=omvQXTLQicARxtFBiKQrc+JckuFNah4T8UIrXxylt622dx+0bFoR0d/GX3owEg/aX
	 5OXY0M+C/gc0XLOntDo1amL3zSjGT8x7HwgANyquucyJoobIuvxm7WqDKZNmVldopW
	 FureCQeeuxAFEo8dVYb9gzWaveH1gaVgsyY/ZJLs5YITNiT2C3MTNgBot22jAFjqiW
	 FQkCHtCe0j2mFKw/lBOoyMr6TUew1mXY1L1oCW+WiXCxbQSl1lHZpvlP6+QCIJBY/d
	 V/URV0e5x1C+vxBLOgzV2AFIC2nbp34LpAo3AjoLb8GD9RSKUbYBsZzoVikouL3WYC
	 NnRmDi1qtk35g==
Message-ID: <sashiko-outbox-276593@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwspinlock: Convert the per-hwlock spinlock to
 raw_spinlock_t
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ping Li" <leeonion.muyu@gmail.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261218023846.2013939-1-leeonion.muyu@gmail.com>
References: <20261218023846.2013939-1-leeonion.muyu@gmail.com>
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
Date: Fri, 18 Dec 2026 02:51:40 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] hwspinlock: qcom_hwspinlock nests regmap spinlock_t under
  raw_spinlock_t
- [Medium] hwspinlock: regmap use_hwlock nests clk enable_lock under
  raw_spinlock_t
- [Medium] hwspinlock: raw_spinlock_t adds hard-IRQ-off busy-waits on
  PREEMPT_RT
- [Low] hwspinlock: commit message misstates raw_spinlock_t hold scope
--

commit cf720b24ac89e5e0ae3ba663bb827e71f690e4e0
Author: Ping Li <leeonion.muyu@gmail.com>

hwspinlock: Convert the per-hwlock spinlock to raw_spinlock_t

This commit converts the per-hwspinlock lock field in struct hwspinlock
from spinlock_t to raw_spinlock_t and updates __hwspin_trylock(),
__hwspin_unlock(), and hwspin_lock_register() to use the raw_spin_*
locking primitives.

> Convert hwlock->lock to raw_spinlock_t to restore the documented
> behaviour on PREEMPT_RT.  The raw lock is only held across the single
> hardware trylock attempt, never across the retry loop, and the
> HWLOCK_RAW and HWLOCK_IN_ATOMIC modes never take it, so no
> busy-wait critical section is introduced.  On non-PREEMPT_RT kernels
> spinlock_t maps to raw_spinlock_t and nothing changes.

[Severity: Low]
Is this description of the lock scope and non-PREEMPT_RT impact accurate?

When ops->trylock() succeeds, __hwspin_trylock() returns with hwlock->lock
still held until __hwspin_unlock(), so the raw_spinlock_t covers the entire
caller critical section, including busy-wait loops such as sprd_adi_read()
in drivers/spi/spi-sprd-adi.c.

On non-PREEMPT_RT kernels with CONFIG_PROVE_RAW_LOCK_NESTING enabled,
lockdep still enforces wait-context nesting between raw_spinlock_t and
spinlock_t, so this change is not a no-op there either.

> diff --git a/drivers/hwspinlock/hwspinlock_core.c b/drivers/hwspinlock/hw=
spinlock_core.c
> index a509b73da190d..39fe82ae535dc 100644
> --- a/drivers/hwspinlock/hwspinlock_core.c
> +++ b/drivers/hwspinlock/hwspinlock_core.c

[ ... ]

> @@ -111,17 +111,17 @@ int __hwspin_trylock(struct hwspinlock *hwlock, int=
 mode, unsigned long *flags)
>  	 */
>  	switch (mode) {
>  	case HWLOCK_IRQSTATE:
> -		ret =3D spin_trylock_irqsave(&hwlock->lock, *flags);
> +		ret =3D raw_spin_trylock_irqsave(&hwlock->lock, *flags);
>  		break;
>  	case HWLOCK_IRQ:
> -		ret =3D spin_trylock_irq(&hwlock->lock);
> +		ret =3D raw_spin_trylock_irq(&hwlock->lock);
>  		break;
>  	case HWLOCK_RAW:
>  	case HWLOCK_IN_ATOMIC:
>  		ret =3D 1;
>  		break;
>  	default:
> -		ret =3D spin_trylock(&hwlock->lock);
> +		ret =3D raw_spin_trylock(&hwlock->lock);
>  		break;
>  	}

[Severity: High]
Does holding raw_spinlock_t hwlock->lock across ops->trylock() and
ops->unlock() nest a regular spinlock_t inside it for qcom_hwspinlock?

qcom_hwspinlock_trylock() and qcom_hwspinlock_unlock() use regmap_field_*(),
which acquire map->spinlock in regmap_lock_spinlock().  Neither the MMIO
regmap_config structs in qcom_hwspinlock.c nor the syscon path in
qcom_hwspinlock_probe_syscon() enable use_raw_spinlock.

qcom_smem_probe() triggers this on boot via hwspin_lock_timeout_irqsave().
On CONFIG_PREEMPT_RT this sleeps in atomic context and can deadlock, and
under CONFIG_PROVE_RAW_LOCK_NESTING lockdep reports an invalid wait context.

[ ... ]

> @@ -289,17 +289,17 @@ void __hwspin_unlock(struct hwspinlock *hwlock, int=
 mode, unsigned long *flags)
>  	/* Undo the spin_trylock{_irq, _irqsave} called while locking */
>  	switch (mode) {
>  	case HWLOCK_IRQSTATE:
> -		spin_unlock_irqrestore(&hwlock->lock, *flags);
> +		raw_spin_unlock_irqrestore(&hwlock->lock, *flags);
>  		break;
>  	case HWLOCK_IRQ:
> -		spin_unlock_irq(&hwlock->lock);
> +		raw_spin_unlock_irq(&hwlock->lock);
>  		break;
>  	case HWLOCK_RAW:
>  	case HWLOCK_IN_ATOMIC:
>  		/* Nothing to do */
>  		break;
>  	default:
> -		spin_unlock(&hwlock->lock);
> +		raw_spin_unlock(&hwlock->lock);
>  		break;
>  	}
>  }

[Severity: Medium]
Can keeping raw_spinlock_t hwlock->lock held until __hwspin_unlock()
introduce long hard-IRQ-off latency spikes on CONFIG_PREEMPT_RT?

In drivers/spi/spi-sprd-adi.c, sprd_adi_read() and sprd_adi_write() hold
hwspin_lock_timeout_irqsave() across 2000-iteration MMIO polling loops on
every PMIC transfer.  Other paths such as _regmap_multi_reg_write()
(udelay()) and sprd_hwspinlock_trylock() (dev_warn()) also run under it.

With hwlock->lock converted to raw_spinlock_t, those busy-waits and printk
calls execute with local hard interrupts and preemption disabled on
PREEMPT_RT, regressing worst-case interrupt and scheduling latency.

[ ... ]

> diff --git a/drivers/hwspinlock/hwspinlock_internal.h b/drivers/hwspinloc=
k/hwspinlock_internal.h
> index f298fc0ee5adb..9fbd66e8a82f2 100644
> --- a/drivers/hwspinlock/hwspinlock_internal.h
> +++ b/drivers/hwspinlock/hwspinlock_internal.h
> @@ -42,7 +42,7 @@ struct hwspinlock_ops {
>   */
>  struct hwspinlock {
>  	struct hwspinlock_device *bank;
> -	spinlock_t lock;
> +	raw_spinlock_t lock;
>  	void *priv;
>  };

[Severity: Medium]
Does converting hwlock->lock to raw_spinlock_t break regmaps configured
with use_hwlock when a clock is attached?

In drivers/mfd/syscon.c, of_syscon_register() enables use_hwlock with
HWLOCK_IRQSTATE for syscon DT nodes that specify hwlocks while also
attaching optional clocks via regmap_mmio_attach_clk().  regmap then holds
hwlock->lock in regmap_lock_hwlock_irqsave() across each MMIO access.

regmap_mmio_write() and regmap_mmio_read() call clk_enable() under that
lock, taking the non-raw spinlock_t enable_lock in clk_enable_lock().  This
triggers sleeping-in-atomic on CONFIG_PREEMPT_RT and invalid wait-context
warnings under lockdep; use_hwlock also allows regcache and async writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218023846.2013=
939-1-leeonion.muyu@gmail.com?part=3D1
