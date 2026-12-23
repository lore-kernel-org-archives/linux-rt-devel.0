Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037067;
	b=HM2Epi9NN8aW/6w+a1HlxU6fnyH23GiAB6e0TL87vPG9TZERUxJmUM8xh4Z3SfWf1hig
	 m+8YG9FJRwQ3h7MS11fPSuAG+5d6Dt0IMsbzcLDuJMjp0VbYLFynPztNBETRx2uqw9I7s
	 wDbMlwyrfHhETJisZge4DAUeNPH8eC7SsntQZWr36lK6vpGiuZzSiaLhCa2NBuAiY4Q57
	 cXXN5nRodtYipbUXFnaJLS+DOgNtzYPyQzq71mArsTI2/Qq/hVF7/uyV4Sl7LTZYLMQUw
	 ytSwd3PgDCgnkd4qtGmHLJW3BUjOwrC9ZcjiJ9nVOTt4kTSDwJPwDr5+4ZNaRvW9bPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037067;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eCP6zMcPi8MvPZBouGn3BqjBY8LYXAD5ZL/Fe4jwt74=;
	b=WtzftKnzYjft8hhGvHJ4ZOV3vPa3Pg5di5tacDr1I/REUQBGSRLdS5RaWDf0QJf7dOHb
	 oCbFeWtKI7HBr+mL6PMGXdk0Zx4SrSGPooQNX+d44K1obHNbPwFqJecpYRP38el/b6wJd
	 GC508yq4CA6ohGBG4sOHLhsl6a7wq7RZ2QPQwHFHOkDedaP1x0+2h8YassV+IoyAi3kow
	 IHtK3NfBHyBQ7djyjTdWQz7DOVy7siE24paza17/mB8GporiKZSCh8zMZoZ6CvxFGbawR
	 B8icFj9yO84Ue+R0xeuaLk8hHCRUYTVHdZf8gwHpQLTwASo4H3cabt4ZEsE4EF2nyDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwX3YoAs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAAF606A6AF;
	Wed, 23 Dec 2026 14:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwX3YoAs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0047A1F000E8;
	Wed, 23 Dec 2026 14:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037066;
	bh=eCP6zMcPi8MvPZBouGn3BqjBY8LYXAD5ZL/Fe4jwt74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WwX3YoAs3zRNIvKi5w99itGklsDKHbYK0Oe2Ewwmv/lNKaV19HjPsspj5dlAN7B1y
	 evBo5a6PuYDfrwvFDhP+WxEQaQHfSi9Y7w46W9zeR7cC6EN39cwlsYtFRD1K0mWrnd
	 92xnowrXk1EeETFLn823z6vt/IP67BfmIUQ7HvfQSK227tvgxMLGM/cg5NwAyUGR5x
	 BR4/cYZv8gNf4Gz3Ni2BjrxAglRI50TriCPLMZ5vpahU4Z5ngGl2fXkTHj/LpiLQvq
	 MYD1l5BsGvgqC/9xUWSjMc9xfDzez4QE+WXTCRySk2p44VEsze80quArHYpeNiWkaG
	 NRUZTYvX6JTPg==
Message-ID: <sashiko-outbox-286304@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 09/16] net: ipa: add support for IPA v2.x endpoints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261222-qcom-ipa2-support-v4-9-ac7b6601260d@mainlining.org>
References: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
 <20261222-qcom-ipa2-support-v4-9-ac7b6601260d@mainlining.org>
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
Date: Wed, 23 Dec 2026 14:44:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: ipa: commit message contradicts
  ipa_endpoint_default_route_set()
--

commit a6ba9799d7ab36e57f9f3cb3c126b4e7d36432b3
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add support for IPA v2.x endpoints

This commit adds IPA v2.x endpoint handling for status decoding, tagged
transfers, aggregation, filter maps, and register programming, and fixes
the endpoint count check in ipa_endpoint_init().

> - Register programming: in BASIC mode the v2.x ENDP_INIT_MODE
>   destination pipe is the fallback for packets matching no rule (route
>   them to the AP LAN consumer); the default route sends fragments to
>   the AP's modem TX pipe and does not retain the header; NAT,
>   resource group, and sequence number initialization are skipped;
>   endpoint reset just resets the BAM pipe.

[Severity: Low]
Is the commit message accurate about where the default route sends
fragments?

ipa_endpoint_default_route_set() keeps programming ROUTE_FRAG_DEF_PIPE
with endpoint_id (the same pipe as ROUTE_DEF_PIPE) and only skips
ROUTE_DEF_RETAIN_HDR on IPA v2.x.  Its caller in ipa_setup() passes
IPA_ENDPOINT_AP_LAN_RX, not the AP's modem TX pipe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qcom-ipa2-=
support-v4-0-ac7b6601260d@mainlining.org?part=3D9
