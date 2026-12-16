Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424867;
	b=xc3sL5q6wkCnMQYxj7AHT9iBG/ndNPX8warayLShY2dQbGt6g1LtVBDzJzZTyFlYcSlu
	 sz1wWDYTfySO/mUM7G2NpqKVa8oIs3dk/cfczfe9UPLTIi2+4EslnjMI4dSEe7p+7H8Fn
	 QkfDztu8fpj978bbr98XfVpifLbg7YubCdEnAwPmlPiwTGrYobSc3QH5AuWR3EUMwR82t
	 LG/evABAT+gvMqERNVmWSjIfr8DNgDoSdQZ8qhEVEFMq0Jj4Oh4J73cFr3B1lV3oQ/FMk
	 tH8UsGySS8nY+EbTg9Kn4e4xONLOq+OPJr0cndNVqVSNNu0weSFbn/TIIY6cgenZhyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424867;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=LhJWjPPGTl/m05qFRfK+cJe3urFf1zmQ79owzKP/8Nk=;
	b=Q3DudPInaf1qeMuH3gyDbdibAjo1SyoeYo2pYUoiXEJmVAcLzg5wqE8FOp3KzzkqABpy
	 YzOveANuIypUkF0MzVoB9ExA0mWaDr/+FT0DGi9/2Uaqgde7XcQftCOz0pLeMqB007y6z
	 tBAwN3g8sYpBIFSCzMgqEja0ine/8RGisJFVt0peEktgFQEN96i6Bq+nQVAO2wmn7gmMw
	 9OuihJRf6fp7Pil9T5XdCzMA9nkKkM2rsKxdiPTOTKehoRs5ejfRomNntmCcBpSabZGLY
	 an4kkEJmpNPa2EhBM/2h2q09IfQq8gHunDSWDTcTxpWFaxVFEP9dB2w+7C9nnLbqVxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrgMX1Db;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5D8606A31D;
	Wed, 16 Dec 2026 12:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrgMX1Db
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B049B1F00936;
	Wed, 16 Dec 2026 12:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424866;
	bh=LhJWjPPGTl/m05qFRfK+cJe3urFf1zmQ79owzKP/8Nk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=hrgMX1DbqLUgBbPDtfDoYjgeQnchesm64nFEyppxM3BUgS5bGpljavCHUIUCDBZjS
	 xf8UEA6vVAuxUcVzgZ2Zng94IrvTkHNWO9sAi7A42u++eFnkqKSHWKMl+isdBoaHFB
	 F2RJH9J5weZ1P6v0IjbOUupUtd3gpiwGUkAoJn/SVg4BhiA6Su5XMUfYIXW3YQbRnI
	 MukvgjvSQ2RE6zVrefpjX9tq5HIC4/5ZvTKoQpWWh3T33Xk8u5X6GXa3uhKkF0ug8n
	 o6MXXNV5Anz5PyXd04HX1/McISybDOSnM/UEPMd36XM/2sQv1roSA+G1AHQSBy+4R3
	 C2HieT3knwR5w==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, mfd@lists.linux.dev, 
 ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Jonathan Cameron <jic23@kernel.org>, Denis Carikli <denis@eukrea.com>, 
 Markus Schneider-Pargmann <msp@baylibre.com>, 
 Juergen Borleis <jbe@pengutronix.de>, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev, 
 baijiaju1990@gmail.com
In-Reply-To: <20261209114750.283399-1-shanshanzhang711@gmail.com>
References: <20261209114750.283399-1-shanshanzhang711@gmail.com>
Subject: Re: (subset) [PATCH] mfd: fsl-imx25-tsadc: use raw spinlock for
 regmap
Message-Id: <179742486197.58988.14369998934164467532.b4-ty@b4>
Date: Wed, 16 Dec 2026 12:41:01 +0000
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
X-Mailer: b4 0.17-dev-80538

On Wed, 09 Dec 2026 19:47:50 +0800, ShanShanZhang wrote:
> mx25_tsadc_irq_handler() is installed as a chained interrupt handler
> with irq_set_chained_handler_and_data(). Chained handlers run in
> hardirq context. The handler reads interrupt status through regmap.
> 
> The driver uses MMIO regmap, whose bus is marked fast_io. Regmap
> implements fast_io with spinlock_t by default. On PREEMPT_RT,
> spinlock_t is sleeping, so regmap_read() can sleep in this atomic
> context.
> 
> [...]

Applied, thanks!

[1/1] mfd: fsl-imx25-tsadc: use raw spinlock for regmap
      https://git.kernel.org/lee/mfd/c/00eee36b5b2e

--
Lee Jones [李琼斯]

