Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851523;
	b=uIECVdA4tq2dQ18hkvi0vIFPHyquR24JOu2EQ8xmpq27O20Zy/8Ew4KGYYoBXUtRzcjS
	 GwHr/HvZjP6GVdEPrR79HbLdZoXofW00qvsqp8WBZYVi2otXlrFbD7N3tRIysRSnljBmj
	 T+lNmSum9Qg62oz3bzGGgvPCoeKqQLRm72ilqrgqr7AxvtWh9bM2hMz9k/5mezbQbFPq1
	 b77VjBOSvQyREnvVIHqV0WXI2Pc1XVPgiHK8xlNCzfY0yPhooPTvfwTmySRHpcmEzfK2V
	 EbS4TnFM0Tk9ZnapsWR9qjIDrapnsXOBD16L97z8P/K5hjGd8jrnUVq0ISUyU6vwGpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mUZFk/3ZRHGc3Vr2hstiTpG+yv3RbJTditWo8DxJbJ0=;
	b=pQLm0tuu+AysfM6/tYCiL+3ywVqnGiKG81Yerw2ZOtfPUvA3wljvhDGNVOnWftY0n+Ab
	 QrF7qtQa3h7JjSoJHwFK2O+/ByA0QSAA1gTe3s3wv9xsPJxZX5YWrPdTY8g8yhXSEeK0h
	 Nty93y6sx4Y0ssCssvQQWPobl3WERpp/41IPb1dyS7kL3iOFOg7KAPTVk45vWmrFLXmPF
	 sUvsrlM66y8xqiGlcuqpIpxM036WUnHIxp+AQAof5W8TU78Of93CAFfumQrWBWWxUsa1B
	 Jt4MhcduLc+kTU2hLRmt8XhxM2wrxzOTIrDklMYW5vO8JpXxy40z0VBoNGl3CvY0x/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hfMKV78l;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCB3606A323
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 21:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECCB3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hfMKV78l
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so987598f8f.3
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 13:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796851521; x=1797456321; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mUZFk/3ZRHGc3Vr2hstiTpG+yv3RbJTditWo8DxJbJ0=;
        b=hfMKV78lUrFa8+0MTeNIF/xFJc9oESPgrpIWT3pbf6Mm1ovIvOsVH1nm9e+kMDqwrv
         9r4v/AXBSIU/X5r/rmsFAR8oxfn+uahOWlQx01y/pL8UN3RzNfGWFpbZdXpDBQbTLiTp
         mLPWsZrY7ra4t7pCGFnFc3BKKIkzADr05Z+3Wb5FeDpzmtQX8wTNh0AizZmtV2XJJ1kq
         3wJGg4thcMCG21fFz6kqYpx/v5QGfmWT62XZg1J09zntFV9P4OW8A8NzagRH58iSk1zz
         Scgi4YzhxI+mrYCsfDlRI4oDqlgV1fs6KbRwEy/Wf/SJZLc4V9RmL0siyu45SjWrz85P
         uitA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851521; x=1797456321;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mUZFk/3ZRHGc3Vr2hstiTpG+yv3RbJTditWo8DxJbJ0=;
        b=G0iNRW/4V0u7O7kQYmkPDo/hvXq4tPy3mEH2KsfnxP9Zco7dfTuBXgJdXRGik5Y1F1
         uCFQy0zCu8T2ZFjqaDschwhel5NZUnao8S/g1FllM2+lEyd1f1y0vYHhiGwPZFUfJ+Na
         B1yNfbhSwjFxW2pcWWMLIbhDkYZFjQD/RQLzcn2gQTsGmc7mQbv/5xP6+uk55107ZTk0
         o1JWsycPy46z8oW6dHnp/uB9Xl216ULiaw4U0h7vVkGsBHaefx1WGqscTZXIZRsZV94m
         AMawMvqtvUvXKwwD+TfzpLnMicJOzdZoL5yIpBOdzhBPGzKxoGtPigheLVOTlH7kxCo6
         vYPQ==
X-Forwarded-Encrypted: i=1; AL+hErEnLQYhMPcb6zjDniNUEwGoMjo6Ov9wLg/16PQ5e8GXdPXFqpSj8oGXEyD7lHATlKPegnz47cJMv165bHVS8A==@lists.linux.dev
X-Gm-Message-State: APuU4Z8BFneHKaetxiYsTVEE0Eq8bMXl8Q/ef7f884mpfNHhy81A+SJO
	0kA6W6ob18WO5V5aBu9tRnEbQWvJTRVanK9JkuCohFnZsetFG/+Dw1EuExFqJK8LKi0=
X-Gm-Gg: AZFdTZeADfpsDPywL0gtWqyFtf7XdVkVohWg3zkZT+gh1Aws2JDLf7TFvbyEOTR+9KV
	T5JDfywrDU7iK1LPrXAS6XkzTEzjn2HA6gE7GWbqFzRaUKrg89GEiErf9sesuGX9bz+o0WAKUrV
	gzQAoDFIFSgmmQRn//6Q/cXwtvaV7k2DSGq20j6o3b36Y3dvKJrqGtuE6BVwUrhLsXyCyKwX8xC
	v7ovDHBXQgKZMWObv0ca1B9jb+7b9+/EAwBkdHpSBLFxyWfr9OsoOPs8HIeU06C/RCRy2td1BeX
	hgFwvZwRfiLEWD6i6OlV8lK9B729XdFwlrs2CK5SGNEAIAi+0VxYhvDQL4IOkzARttrm2Z2LZJs
	Pv9+5s+p2YHj1V1QgltXii9ZoAjxbNpfrd42T/B5wl5rorG2FxJjSYCuWwK8UkfmQ9b3iiZm2Uo
	+XYSkGkGb1sZkjpqrbTz83XKZq50LprVVTqF/R8L0KfFkm0KSaNomFaCAky2WwFUmp7ZQetehLd
	6l/fgiEuljNlx5X6vrNQGrmdqSq0Z05/GZecHbjTsi7gfHE0yEboTwi/Bc5wfStsyFMBh2qWUKU
	z7llI5zY+A7RcxmJNmrFQvoedSsUJ/O8sw==
X-Received: by 2002:a05:600c:3acb:b0:4bb:fb6e:bb1a with SMTP id 5b1f17b1804b1-4bc0ed3419emr72078345e9.24.1796851521369;
        Wed, 09 Dec 2026 13:25:21 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc1ad4125dsm3977995e9.4.2026.12.09.13.25.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:25:20 -0800 (PST)
Date: Wed, 9 Dec 2026 22:25:18 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Lee Jones <lee@kernel.org>, linux-kernel@vger.kernel.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Linus Walleij <linusw@kernel.org>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Benjamin Larsson <benjamin.larsson@genexis.eu>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, mfd@lists.linux.dev, linux-rt-devel@lists.linux.dev, 
	baijiaju1990@gmail.com
Subject: Re: [PATCH] mfd: airoha: add EN7581 GPIO system controller driver
Message-ID: <axnG1S3C390grrCm@monoceros>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="el4bikuzukvxbtgr"
Content-Disposition: inline
In-Reply-To: <20261209124817.322096-1-shanshanzhang711@gmail.com>


--el4bikuzukvxbtgr
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH] mfd: airoha: add EN7581 GPIO system controller driver
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 08:48:17PM +0800, ShanShanZhang wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please rely on <linux/platform_device.h> to provide of_device_id and
drop <linux/mod_devicetable.h>. The latter adds a bunch of unneeded
*_device_id (and thus unneeded build dependencies).

I'm working on removing <linux/mod_devicetable.h>, so I appreciate not
adding new users.

Best regards
Uwe

--el4bikuzukvxbtgr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZxzoACgkQj4D7WH0S
/k5xAgf6A+myxtNTvyGsrR26lxdCexWGapF3/NnBaIk8x/JZ2FF/HoVdFnTXycCn
LGiqqVSuVHEK49FViVfJSI1+zGLJwDUWHAZpzZY+WRDrHUjhABviJxbnRFvXzrH1
wEwBM3Dd67R/M7TF6kTZ39IZ+3ZP877A6o++p6wyTdXlZWbB7YsKlc/NPVX6Bvip
ldQTMCuT1aeRnnie7EIqaVUwPuQWfiR9Y1gfupoNzc19ZLkF8d/6Dm/G/bp5zuXw
IbA4b4VLR8b66eggM7IPVAcZldgmTmOxU1owutzE/setMFvSQkpMETlV6eyhVZpC
Ff9uwoFnmVIy0n4nRQcOYC11Ez3LEA==
=Rrz5
-----END PGP SIGNATURE-----

--el4bikuzukvxbtgr--
