Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260021;
	b=taSrry46Sv7I6RcdY0d5wMqyV6Q7YWdMlN1aqwyOpUmNxr0OdxoUGSW83ZoIvD60fAF/
	 3ocCaWyNE6knWutErDJKOVM2xry71NYNWti8zA/gjRa8oqt3k9FoV+MeUA0X7JMiAR0dn
	 6jChG0CYE+LivgihdpGYXa5x17iOCpsBLq5qCn3XN+DyHc8W31Ofhq5PU+jVx/G3iSRnG
	 kPw09nzEWXi8lmkBhkbYxdBAHKa1FF8msbFvxlnn2LsnBbCwH/Cz6l2xT2/+vXNlF1i8S
	 TrlK3vtooC2JrEYmT6Vk6HdGd0IFVv93sSU5Dm7riBUMRBY8pEGWmD3S62WB1sZsOrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=J8CJT6Kw3ogeqcxfC3YO6gLIcl1K0Pizr/9/fL+kMwI=;
	b=L1sfeOte3H1wvn5HBez/Xez6PMSuveI+uhb6017abCJbOeLDbi+f6pSzRN5MWC7K0Nw4
	 X/ENFEtEpobszk3kcPJqQNLrqGpVst7bSojVgQX8cJYTazjgwPxqq251F24/kQiqIxz+7
	 KoQFh0zkuz1u+VVOGEIGftXHwTHNMyjM25B5bEJnE0QeWW14jLH6AkPPfMQfq9hmTjG6G
	 7nuy1KUBQ2H9btF4PBdNJuXLkoSgnl+Lfy7Wg6Y7ah1JZ9Pl1O7MX4f7rogtQovxvk8Z7
	 ktxJjBEImTJszkiVRXG/fmn9WjR9sn2eqC0Qo09aZzCRsk/+yaSEBgIwkixQh3qUvPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cmr3P3gw;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31107606A697
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 14:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31107606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cmr3P3gw
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso24975345e9.2
        for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 06:53:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797260019; x=1797864819; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J8CJT6Kw3ogeqcxfC3YO6gLIcl1K0Pizr/9/fL+kMwI=;
        b=cmr3P3gwvJywhuLLU32nnEd7mupq6A4dGIU2bOfyD3DE50XcApGSBBFiQggjGSGd9Q
         1QLhBdkOribE2f8zLKOSvccl5oxA8PR++REht3us3eDG4XYeeztBb879dKK3N6dp8o1q
         I/OenkaZ1LnneAf9B6T8pS7Je/4HPSAZyasTag8jM3B0pIhGRBlPsmOk/B51opxqq/lT
         JenyRomJmqgTG6JAfioPNYPA7saiwieyfBIioCWqS1dSK13844n/tge2rqPkR8P0xGIu
         q4E5zKiFSpfqIe+ny7wDPVNDPkhGnWUl+lr8QyPiH5iNQkl6xO0fpJ5qiFfg4jYPj6EU
         uhig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260019; x=1797864819;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J8CJT6Kw3ogeqcxfC3YO6gLIcl1K0Pizr/9/fL+kMwI=;
        b=fQxYQyyTFcX9M3PupAloMe86DPTtcQuwzPWUhu8nMt2zcEhMzN791bwAMndQxCnw3A
         L73tQx4LEIUHLI9AzV/J5Aw6K76VoaNj6BTCDtfu6sHtSS0EKygd00/uWjlo/vcr0MrU
         Qiv/NO+ydVGiiv6faoLwJMrVWAz/4IvLKt2DzjnZ0r5U4L6MWX5MMlkM2mExn0BEtPMm
         HrNNPCMBYp8nvL/8Dm3igI02lXRkVoA2rmYPWirXvLN4in9L8NFrArVo/x/48y3xyOAF
         FBsvKDqkRv4w1imQ50cp4n55A8BMqvELPZsQpyDl8x74y2rn7qwQSlYj4Ehh4Df4AiLJ
         WwVQ==
X-Forwarded-Encrypted: i=1; AL+hErFvEdVoaqNkxeDWmBeSxkCM+a+4l8oFUDyCjPQRx65EPosAhq6M8RqA4HSCAs2Jhv6uy0Jz7YtYxgEXecLB5A==@lists.linux.dev
X-Gm-Message-State: APuU4Z9Gid7CMIWoCDnqPln2doFXH+qb31i+1TTVFCnhjOmVrr7iSt7J
	+8LVIqMomgqPFSdsMrqdtwEnZbQAJ2rnhu1thfbsV0IJ1h4Rwf0d1RYa/zzRExKB0dQ=
X-Gm-Gg: AZFdTZeaQmMTrYc0BIGbJfbpdgzUG7QtFkQyu8ogZf+37TwmDL4cUCTMjrQHkBWaSdl
	KJOzdkVzs2tqTkOR1IYfxNBR63WS7e+RmZpW7dF/uIV07PduNKAUNvujqs00SNwWNSg5UDxz/18
	CQnZEeiLPcVuUZl+BlEGJ3KalsQTcvdlK33uHEI7eNIPxtRhxz9j9e8PJHBpIzRWAA8rIYxwNmC
	lY7QhTaVOS4trCgOMjqUc4/VIn3hpvj45EkTo+3cCOsuim4UmuCUUhujX+21ApVx35wpIDt3AC9
	Ag57d25jJEyc+5UFnK+KmtMqpXBlH9oy6P+Zk7nIiy2pgyn3eRunuDYY3lTvtcbiYWL2Gnn794l
	FsOPPB5BPXOJNNXb8z+n4CevwADWC1y2IKIbyw5w1JRLOXYPkmbbdXXp7GsYSDcHVaro7w+uLFH
	4KNOu5r2xNqoG23N49eegKnX5ymdBEL/RHV1Wvqt9A3Ck6EC0EHsTP+iZERSGjhIxIaIEUX32It
	bR+zkm3R+MJYHw22KNFWsh9QkqP3Z8Q4F04KIf/7Lg/Mm99RVeuYZBUJLs7BeSU5DHwuGqgV7wf
	MJvSjw50GRjXz3Xw/xwm5SPV71XB/KrKONWhUqAvZ4uvEGajngPGbu28
X-Received: by 2002:a05:600c:3e0f:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bc34d69851mr127258605e9.35.1797260018583;
        Mon, 14 Dec 2026 06:53:38 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm3902185e9.11.2026.12.14.06.53.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:37 -0800 (PST)
Date: Mon, 14 Dec 2026 15:53:34 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	linux-kernel@vger.kernel.org, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodms.org>, 
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, Christian Marangi <ansuelsmth@gmail.com>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Benjamin Larsson <benjamin.larsson@genexis.eu>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, stable@vger.kernel.org, mfd@lists.linux.dev, 
	linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller
 provider
Message-ID: <ayACBAA_RyujMvu7@monoceros>
References: <20261210074442.386124-1-shanshanzhang711@gmail.com>
 <20261211051729.542007-1-shanshanzhang711@gmail.com>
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
	protocol="application/pgp-signature"; boundary="y7rlf3l6ifef2cit"
Content-Disposition: inline
In-Reply-To: <20261211051729.542007-1-shanshanzhang711@gmail.com>


--y7rlf3l6ifef2cit
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller
 provider
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 01:17:29PM +0800, ShanShanZhang wrote:
> The EN7581 GPIO system controller is described as a generic syscon.
> The pinctrl and PWM children fetch their shared regmap from the parent
> DT node. Child probe order therefore determines which driver creates
> the regmap.
>=20
> The pinctrl driver calls device_node_to_regmap() on its parent node.
> The IRQ core holds the raw interrupt descriptor lock and then calls
> the GPIO irq_chip callbacks. Those callbacks use regmap update, clear
> and write helpers, so the access path is:
>=20
>   raw desc->lock
>     -> airoha_irq_unmask()/airoha_irq_mask()/airoha_irq_ack()
>       -> regmap helpers
>         -> generic syscon regmap lock
>=20
> The pinctrl GPIO IRQ callbacks run in atomic context, but the generic
> syscon regmap uses a sleeping lock under PREEMPT_RT. Creating the raw
> regmap only in the pinctrl probe is not robust: any child can create
> the generic regmap first, in which case
> of_syscon_register_regmap() fails with -EEXIST.
>=20
> Add a dedicated SoC provider driver and register a raw-spinlock regmap
> before the pinctrl and PWM platform drivers probe. Force its probe to
> be synchronous and select it from the EN7581 pinctrl so disabling the
> provider cannot silently restore the broken generic map. Restrict the
> driver to ARM64 Airoha platforms to avoid enabling it for unrelated
> 32-bit Airoha SoCs.
>=20
> Keep the generic syscon DT ABI by accepting any reg window of at least
> one 32-bit register and deriving max_register from its actual size
> instead of requiring exactly 0xc0 bytes.
>=20
> Cc: stable@vger.kernel.org
> Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
> Suggested-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Did I earn that Suggested-by: because I requested to not include
<linux/mod_devicetable.h> for v1? If so, that feels wrong. If it's
something different, I suggest to add a Link: footer to prove the claim
(and to remind me what I actually did suggest :-)

Best regards
Uwe

--y7rlf3l6ifef2cit
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsgAusACgkQj4D7WH0S
/k6Txgf/VwuPpjvElIvx+iSes0piPfWzJaHBUOwdCVQy/NI3FgeVaQAQYHzRQOWx
mZ4bAtOoewEM+KcP0+VlSWWc2y17iZ8SGZpSGKi8DDw+kswvZHKNFFd3mFaExuyz
vhzkdWTZC3AakNsaotWGM/AW0EBTcJg2J7UsScWqcKkwZZQCLvecGfDZvORPfqds
21vorIlKLVP03lZj5PAmhtd1BeFXYf3wEkoVxycnVQjn2vfGF/aYSC/ef1GkLPlo
2ddSxKftd/PDekogoQZwQWHJB2blM2k95FYtiiDsBfmNxj46ZDEnvhjhvshgxHEh
v20B+DcKuxREYjbHdoCzdXd9shIV4Q==
=8rP2
-----END PGP SIGNATURE-----

--y7rlf3l6ifef2cit--
