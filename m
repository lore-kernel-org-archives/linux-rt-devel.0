Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497196;
	b=lEfuF9iSg3Gid6IRnMtOi9eo1kTjYmnSb42izcNZsO/WQ0GNnIFYO2wnYidEHFresf3e
	 qOZJBx+g3PW6bi/URIgSsYeUZof5jkiJiNVO/1HHsi5I1P1U3rkEGIp/az8p1kTRGJCmy
	 64ra5Mkfe59iT2l2gOwHNL0g8BLPeJ75GqyWDsbX5Xk1eKH0ggZn2hFMkchX0cIrMmD8m
	 nh8PUv++JTf4/K/wCGKo1Z1Jaz8Oic2TfmjltlH3FQQAcfKD0MXMkaS87++MCvgxqR5Qd
	 dsw0bGwOTxo42hfy1thnvdfZgSSFIcpCdUWsFAqRIvP+TCMvQKGBgI/gW/JiPVQtXuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497196;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sxwfAoLSsJQRabYVQiyegfJg52ph2CLgGeD6ONcJiRg=;
	b=JElMvhBfF1GX35bESHf7nEjkfgMh2psic+0IVefLhTou+fMV1fud7RyBKEiiUF5XliqB
	 lBuVIdcoZcjGJYRG//Icn9CtE4ON10oJOoVFwuLQoKKfRuQuH6/mGzl4kwaoG+Tp0O2jm
	 7ymcq6tHkv9jKQPKYlPilOkfvkwAnSg/36tt7cmOTWBJouNh69C6F8V8T+DrPWqwAyheJ
	 1kr6dUiygGgHddmu/UHOBxorwtw8ee7VMFNuI1Cz4acti06uf0zX0d1K9y7y2oaudHavf
	 7bFfgCFI3Id18qD3/LrcatfYKVzO5/pPc2RvsZmur5FblloanP/p7HPTQ1bsMN9P8kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NjIAjnwq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C25606A683;
	Thu, 17 Dec 2026 08:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NjIAjnwq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5DC01F0156A;
	Thu, 17 Dec 2026 08:46:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497195;
	bh=sxwfAoLSsJQRabYVQiyegfJg52ph2CLgGeD6ONcJiRg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NjIAjnwqee3l+f5d97Psx+0Tvp+Om9Mpw5RCpcZ79MPQCd0518Qas57HO8KbftqzO
	 8Ju4KGu/msrNrI720/XVfYDECq77PXERG0zWilJwqSMsEyhuncyqxf4B/cvPkbeUjs
	 gGmN1NNeSATQ/AP85z3xhnwCL6MW3BLOzuV69sw/DuOw6Ne2m0uzpcRYi5keLWG3kX
	 hmNxOp6O82ngI1okEW0b4XklfOPAYwba5r28myWoDBEicVWNhd1YNkVzadk6MEQ5AJ
	 ef9thnJTaFuC7ts3KkgCAf87jpm0zSIpFy4o8dx0Ls9iqdSqJe7whOaDKhAuUwZxEz
	 lijY4gmQkp3pw==
Message-ID: <sashiko-outbox-274814@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] iommu/vt-d: convert latency_lock to raw_spinlock_t
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yangxi Xiang" <xyangxi5@gmail.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261217083605.3841096-1-xyangxi5@gmail.com>
References: <20261217083605.3841096-1-xyangxi5@gmail.com>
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
Date: Thu, 17 Dec 2026 08:46:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iommu/vt-d: dmar_latency_snapshot() formats under raw_spinlock_t
--

commit 6479e3a326f1afc9578d0e1a67302ee1f4a33ec2
Author: Yangxi Xiang <xyangxi5@gmail.com>

iommu/vt-d: convert latency_lock to raw_spinlock_t

This commit converts latency_lock from spinlock_t to raw_spinlock_t and
moves the perf_statistic allocation in dmar_latency_enable() outside the
lock.

> diff --git a/drivers/iommu/intel/perf.c b/drivers/iommu/intel/perf.c
> index bec98dcbb9eca..d26e6acd35ccb 100644
> --- a/drivers/iommu/intel/perf.c
> +++ b/drivers/iommu/intel/perf.c

[ ... ]

> @@ -125,7 +129,7 @@ void dmar_latency_snapshot(struct intel_iommu *iommu,=
 char *str, size_t size)
>  		bytes +=3D scnprintf(str + bytes, size - bytes,
>  				  "%s", latency_counter_names[i]);
> =20
> -	spin_lock_irqsave(&latency_lock, flags);
> +	raw_spin_lock_irqsave(&latency_lock, flags);
>  	for (i =3D 0; i < DMAR_LATENCY_NUM; i++) {
>  		if (!dmar_latency_enabled(iommu, i))
>  			continue;
> @@ -160,5 +164,5 @@ void dmar_latency_snapshot(struct intel_iommu *iommu,=
 char *str, size_t size)
>  					  "%12lld", val);
>  		}
>  	}
> -	spin_unlock_irqrestore(&latency_lock, flags);
> +	raw_spin_unlock_irqrestore(&latency_lock, flags);
>  }

[Severity: Low]
Should dmar_latency_snapshot() hold latency_lock across the scnprintf() and
div_u64() formatting loop?

With latency_lock converted to raw_spinlock_t, reading dmar_perf_latency
(latency_show() -> dmar_latency_snapshot()) on CONFIG_PREEMPT_RT disables
hardware interrupts and preemption for up to 33 scnprintf() calls and 9
64-bit divisions per active IOMMU.

That introduces avoidable RT latency spikes and makes concurrent
qi_submit_sync() -> dmar_latency_update() callers such as modify_irte()
spin with interrupts disabled waiting for string formatting to finish.

Copying the fixed-size latency_statistic array under latency_lock and
formatting it after unlocking would keep the raw spinlock section short.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217083605.3841=
096-1-xyangxi5@gmail.com?part=3D1
