Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066332;
	b=2bnGpWr6+Eiegk9mA+mggnLQdPd76smDcy0Bi3rWYc1GHi7hRHNVf/8zokTVwafnVfuR
	 tDNzZPcG+AMihAefYZIfdx0JCDPDMTWwYPZCNiEkexNBWOmf+9dFbXm09c97tC5GD2Kzx
	 rYAEgB6bA0MziOToUStQ9i+YMtYoNNjMp6Uc7VKvYDxI2ST6zgf4UZNXZgV1XoMd3+CrU
	 angyT/etJwjXDXk+mhNEqPufPZHaDvSqHH9qK/bH9d4wodH2SgZte+5bwQypG9guyKzCQ
	 Q9tNtHoH8OJc8DbOyirC36ttlChernyRAAmoGLL52Hy5DjwB7DnqTiJDf8m2spBqXIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066332;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rzRmaenCBLI7bXr6nbcr/tTBjrJxRCBPAEiQFEnYIoI=;
	b=CZvD0ZpG7NheHH2gOPI/4Cgy5xUIL66CV0HQoKqu0hnYICP/94wjaXIlC2cVS1Lo57kW
	 FyavReeahTHS467j17YudDj0J1QUUqQa20WlsmIyupzLoLA0IQOIOk6f1qj1UR7IUzExN
	 et5RMWdmwxLNaglGVyjPCiF7LsNUXZLo2N1rX3fvD7m2Zb4zz/rgWvKk1aejUKsfvjEDa
	 ZCRHYqRnC4NQ684FPQYLuWXt8iGO4y9QlkRboPYYQcjyBtg57aO5E/BPNGNu7Sv1OZ17c
	 xdxJPn29qNjAmrDGciMvow82ps1VyZQhqGGCy9dNfuaGwu0uJzUECiX/PU+NuqX8IUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2d++IOM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259CE606A31A;
	Sat, 12 Dec 2026 09:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2d++IOM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD9B81F01562;
	Sat, 12 Dec 2026 09:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797066331;
	bh=rzRmaenCBLI7bXr6nbcr/tTBjrJxRCBPAEiQFEnYIoI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N2d++IOMAz5jW1za8ynzS6GU9sxm36+MLIPapN6r9i6I/QWv7nnEexDxEkgRNTaXk
	 gsv0g+XbSF3U9CQ6hjXJoK4aX3RzkwEl/be2jr621qXLCj2Xh3yqg61N6jvqk6+hDF
	 ml2PEq7gNcemKPbgdkKzJ1Jp1SMq+g8OUYdT74UlxnTWWUthXG7MTw3M9FtcomnXsi
	 8W3b3Px7fXO2W4NgMPljMJruDZbq+SPG9SqzeNjWEMsYRNmAZEUO63zcT+VoFhxxi5
	 71/3UXdcKPhBPqREstyGTj45mv7r+6DowKI4Svqh0qOD0znEYftPvyTwibdPgYHTh2
	 igWD/aJS+Csrg==
Message-ID: <sashiko-outbox-265259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] mfd: hi6421-spmi-pmic: Use raw spinlock for regmap
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: linux-rt-devel@lists.linux.dev, mfd@lists.linux.dev, linux-kernel@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261212085118.67875-3-shanshanzhang711@gmail.com>
References: <20261212085118.67875-1-shanshanzhang711@gmail.com>
 <20261212085118.67875-3-shanshanzhang711@gmail.com>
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
Date: Sat, 12 Dec 2026 09:05:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mfd: hi6421-spmi-pmic: raw spinlock holds IRQs off across
  SPMI polling on RT
--

commit 4716fe446300697f8603eb5c3860e09963635c9d
Author: ShanShanZhang <shanshanzhang711@gmail.com>

mfd: hi6421-spmi-pmic: Use raw spinlock for regmap

This commit sets .use_raw_spinlock =3D true in the Hi6421v600 PMIC
regmap_config so that register accesses are serialized with a
raw_spinlock_t instead of a regular spinlock_t.

> diff --git a/drivers/mfd/hi6421-spmi-pmic.c b/drivers/mfd/hi6421-spmi-pmi=
c.c
> index c9c0c3d7011f9..c8ed288d52a02 100644
> --- a/drivers/mfd/hi6421-spmi-pmic.c
> +++ b/drivers/mfd/hi6421-spmi-pmic.c
> @@ -23,7 +23,8 @@ static const struct regmap_config regmap_config =3D {
>  	.reg_bits	=3D 16,
>  	.val_bits	=3D BITS_PER_BYTE,
>  	.max_register	=3D 0xffff,
> -	.fast_io	=3D true
> +	.fast_io	=3D true,
> +	.use_raw_spinlock =3D true,
>  };

[Severity: Medium]
Does switching this shared regmap to raw_spinlock_t disable local
hardware interrupts and preemption across off-chip SPMI polling on
CONFIG_PREEMPT_RT?

With .use_raw_spinlock =3D true, every PMIC regmap access takes
raw_spin_lock_irqsave(), including process-context regulator paths like
hi6421_spmi_regulator_enable() -> regmap_update_bits(), which holds the
raw lock across both the SPMI read and write transactions.

Each SPMI transfer calls spmi_controller_wait_for_done(), which
busy-waits with udelay(1) for up to SPMI_CONTROLLER_TIMEOUT_US (over
1 ms per transfer, or over 2 ms for a read-modify-write).  This causes
interrupt and scheduling latency spikes on CONFIG_PREEMPT_RT.

Instead of forcing raw spinlocks onto the shared PMIC regmap and SPMI
controller, converting hi6421v600-irq to regmap_irq_chip (or using
irq_bus_lock()/irq_bus_sync_unlock() with a threaded handler, as in
drivers/mfd/hi655x-pmic.c) would keep SPMI bus I/O preemptible.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212085118.6787=
5-1-shanshanzhang711@gmail.com?part=3D2
