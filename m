Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420039;
	b=Gg3dcS1N1H4Rn74YZIhpvVBRhiBcc8KVZnTdtleFBniV851oJqDuJqe/mYD1FchWmf7h
	 538UjJ9x+A1oD5cOm0VoVAZMSIokbjLt4t7mRWq/0vLoO79tK8Y+7jMm24QCE0kfPoeh2
	 k0EOh3gSPXtZ74Rt5IB559TEnBWxmcFvyUKVmSGAAV1NbjNiddLGMxLgWQ7qa1dxBUxaH
	 BXvmWYJH66erH1bL5DWJPQ+gAl9QGX87xSwoAMr4y8T14uEj+ZPos0v2Iacj35Cazcd7N
	 nLFryFkjusOCrl2kMeTZEG7vJtStrUOy/74rEap6x/YDFIrZaoiVwPzp6beXdP6T0LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420039;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=kH5Dm4A2vsBRZ5yELp+KAhD6BrL46U1hZLG97ttcfx0=;
	b=3pdwgriVVTogV96Dx4g74Kk6wN8b90cUAQWPsRMPdcBlG7RkiEoyh+SLCNFM4u9G+zfP
	 xomA4wNDvZI58HCk1/JCAf/08lVXK5QzXPm1CHiI+HHszOSeHBdzHKg8RJSq0quApia+p
	 jbTyk6/AmLmjctHlpW+bLCn0sb6qjRc3I59nfjTRgWB5Zvyt2T2IXpgSyrmGSCUpI2A7e
	 kEp0uOufp9OVdNmf2EwmLqeo32Mr8uA2/IyIbB1CjG865RG+VNBWK25BX0i4trKpku0vB
	 TRQkAOHL1w+ssThu27N7lDQqZ3krrfn8/YBINboAOkiKGTW23OGl/4kzzgOaP8VJxhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=spL9a5Jx;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B21606A32C
	for <linux-rt-devel@lists.linux.dev>; Fri,  4 Dec 2026 21:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B21606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=spL9a5Jx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BEE2C4E418A1;
	Fri,  4 Dec 2026 21:33:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8C08F603C4;
	Fri,  4 Dec 2026 21:33:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DF0F211EA0CC9;
	Fri, 04 Dec 2026 22:33:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420036; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=kH5Dm4A2vsBRZ5yELp+KAhD6BrL46U1hZLG97ttcfx0=;
	b=spL9a5Jx7Cu0oY+iLLsadduXbfXscJy4kZTroKAZ0c6Q7TA9zO3BEYmLYIEvXgKx/6Fpbu
	ucOV9jabrW7UrWDjlFdrf1pDYKuFNb+xpGUNAnWb4pHe4Od+3gayWY52tc+Z4GJupbwfmU
	uld051E2k4qCpU9aDOhshpt3TePLkMba06osa8GAPw3lYeN3Z+/bIBIWpu6e9Ya1TIF7hu
	KoppGd/eTNsPHBOR4iHKHMCsvkyXhtUYjDWemndgckU4x4L/aMhUzuUOmOW9K0aA0PuBib
	DGBEKie9lkn0yqrt6w2FEJDzzeGQAB7c3kbYC0lsZVVgzCb5D8Cf/d8TYfVe5A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 Masahiro Yamada <yamada.masahiro@socionext.com>, 
 Brian Norris <computersforpeace@gmail.com>, linux-mtd@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
 devicetree@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261120-submit-sunxi-nand-vendor-oob-layout-v1-v11-0-9721b1905ef4@gmail.com>
References: <20261120-submit-sunxi-nand-vendor-oob-layout-v1-v11-0-9721b1905ef4@gmail.com>
Subject: Re: [PATCH v11 00/26] mtd: rawnand: sunxi: fix page transfers and
 controller error recovery
Message-Id: <179642002958.1379194.102509484660577348.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:49 +0100
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 20 Nov 2026 18:10:23 -0700, James Hilliard wrote:
> PIO reuses ECC slot zero for every step, but the protected OOB length
> belongs to the logical step. In DMA mode the controller can run out of
> user-data registers partway through a page. In both cases the driver
> can return or program OOB bytes for the wrong step.
> 
> A10 and A23 reserve a fixed number of protected OOB bytes per step.
> H616 can vary that number. The first patch selects the two layouts
> through controller match data so ECC strength selection and protected
> byte placement use the same rules. The next two patches compute OOB
> offsets from chip geometry and share ECC read handling between PIO
> and DMA.
> 
> [...]

Applied to nand/next, thanks!

[01/26] mtd: rawnand: sunxi: select the protected OOB layout from match data
        commit: d0819f70890a49e5e5666c862e7b18d5caf08441
[02/26] mtd: rawnand: sunxi: compute protected OOB offsets from page geometry
        commit: 56db1c432a39d431aab0e85b34756c2301ec3e46
[03/26] mtd: rawnand: sunxi: share ECC read handling between PIO and DMA
        commit: b2b9e59c8e4a151b7ca8e86a2bf64d833b77df65
[04/26] mtd: rawnand: sunxi: use the logical step's OOB length in PIO
        commit: 80c92c70612244f08fa7b3de8b7a6bf5d6a725d4
[05/26] mtd: rawnand: sunxi: reject ECC layouts that overwrite the bad-block marker
        commit: c2eb0a72e70d9b2caf4be4deaac980bf10c12acd
[06/26] mtd: rawnand: sunxi: use page reads to reposition small-page NAND
        commit: dbc26dd25909cd9c99485b1af772c6bc3d32bb72
[07/26] mtd: rawnand: sunxi: propagate page-setup and erased-check errors
        commit: bc8a27ea33d2257888289bb542885769ee301a0a
[08/26] mtd: rawnand: sunxi: drain interrupts before reusing the completion
        commit: 13077c9eed5123f28487efd9299d53861034d02b
[09/26] mtd: rawnand: sunxi: stop failed program operations and disable ECC
        commit: fac7e7be54ba9b31be236d1e39898248e86c0481
[10/26] mtd: rawnand: sunxi: select the pattern ID for the current ECC step
        commit: 4d9119a93c723e25fd723f88d5d0d1712df6017e
[11/26] mtd: rawnand: sunxi: preserve synthesized zero-pattern data and OOB
        commit: 4ad7f043bbbe0a27897cb4ba282a66424158be8b
[12/26] mtd: rawnand: sunxi: handle ECC results in the batch reader
        commit: 9969e59beea3ecea916846ea64a70fa24bac45f6
[13/26] mtd: rawnand: sunxi: propagate buffer and column transfer errors
        commit: 2fa3b4a2950e7a5ab0e339de9ff08f3354c71629
[14/26] mtd: rawnand: sunxi: avoid a second program confirm for OOB writes
        commit: cc0caeb9a537186e8ab85782acd819b4747c51fb
[15/26] mtd: rawnand: sunxi: bound DMA batches by the user-data register bank
        commit: 3529ca2468a40892c4df857ab5ead6408c293b98
[16/26] mtd: rawnand: sunxi: limit DMA subpage ECC results to the requested range
        commit: 7bdaaeefa34888cddcf5ac89b83fe6e882e34c84
[17/26] mtd: rawnand: sunxi: preserve bad-block markers on erased OOB reads
        commit: 1e620f1b274fb0b011801380a1134a9cf79a6087
[18/26] mtd: rawnand: sunxi: send all address cycles in split operations
        commit: 9b93f6e5f973a90cbcca38dc52d588b8c5c81ef4
[19/26] mtd: rawnand: sunxi: propagate chip clock setup errors
        commit: 431b4d47817fd3020efcc3d86eb3bd8cd841e3b1
[20/26] mtd: rawnand: sunxi: limit buffer transfers to the command byte count
        commit: 7561747ef3a5f7533c23bfd3ed50db14bac02595
[21/26] mtd: rawnand: sunxi: skip unavailable NAND child nodes
        commit: 8a498c04e4d75c5150f285e3b510ee7c7aa82fda
[22/26] mtd: rawnand: sunxi: scan all chips before registering MTD devices
        commit: 6eae51c4e867d907b4d27a1d7b4457df318c654e
[23/26] dt-bindings: mtd: sunxi: require the H616 AHB reset
        commit: 42af2ba8a1acac901aa152226d3976c5daab25af
[24/26] mtd: rawnand: sunxi: reset the H616 data path after DMA aborts
        commit: ed58cff6312729d3676791420e4f21d88c1b4e52
[25/26] mtd: rawnand: sunxi: reuse ECC status within each transfer
        commit: 4eabdba1fbb5ba4c1c20365145ef052f28971c79
[26/26] mtd: rawnand: sunxi: reduce user-data length register accesses
        commit: 05be7782c6fbf421898ce2a515a341d4597cdf55

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

