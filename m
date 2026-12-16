Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409442;
	b=2CQezcwDF0S55Qsn4VeFd/CTdzCTjS3GHiM7PJ5V1K2QY9Q+XvR3Q4Wm8BITDyCZtVbM
	 PZGcPnbg2Etm6ERbvwBMz9I7zAaDoUnqLSOicx4es0gvNuwcmHRZSAOAhLZZfIBvKNcMR
	 dcH80vFwI23el/fvfORJ33ozoSZUy0Tpk63GBo5TEdMvl8PTVG97++ZcAhYAlOquErfmz
	 Cd1tZsaYkHksxb+fsu7Wf2TgeywJTLyA+UpeFLhE/ZJlUpD4j1WmejGYDYZySIYKybItj
	 FMZI5Nmv3LLQXCBKLEME5jsnKw1CnP4FsEMn9zDuUtGbD1buVjEwBtOEyZytxKvrkug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409442;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FM/YeVzjtcv3c0IuY+uoP175yJ4XGMKvkR7Q40iSqmE=;
	b=nAmlgxTGcUiXwkrC1P3Xz28iW0phHTQJymkjtkgJRhfTviBuovme5lMLazg6lJ2zIxVa
	 Ag+K/IAg1p58t8ZVnhWpsiSp/Ss1+qaQwDrd0bg3y8e+Q5/4N1j91sQBqh6tg8B+rT5nQ
	 tPjE5hCgHgllTClGX14aIb0Wuhdk53b2Vjy5+8NoPbc9jh1M6/MmFfUT1pfbVaPZ/7DBT
	 PIrDL3GNu6Et9eiZJCHeciF5Pt4TtMloUQlZu7uhDKLyL6XaJnu/e2LMbIZ6O6WumvnF8
	 RVvDvXwyNr8RaazBtsOiFSnljZllX0LoNGzWDzJEqUrJ2KujQ8HJbIWcfF/8gwESQUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KP1chlXA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BACDB606A31F;
	Wed, 16 Dec 2026 08:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KP1chlXA
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 915341F00936;
	Wed, 16 Dec 2026 08:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409442;
	bh=FM/YeVzjtcv3c0IuY+uoP175yJ4XGMKvkR7Q40iSqmE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KP1chlXAd/f2VkRJKoB1YxdPFsPyKsfE650DTu7RZ7spKfr0Jw73V0F2t+YdrIdVW
	 cScOf3Ec5b0Cvic4rbT+s7KECSF1gF7iYLwDWS0pcyOpIufrZ7caDWYdHhhwHImvE5
	 WAepK101QCoDIxtIMMlcLNeLEhlrnV0as0U6UAHnERiVbv2Nnu+XQdjm6+5CJcQj0s
	 gRf0UA6PdOzlieDPReEZSMy094dRkRd7UL+hPIjV9eaul1aPwcR9UtBGMyu9O2/zbl
	 nanqKc+CvCsgIU/o+xt2UOx4O7GgeFdT93Jy6ieXwFOojMtDnFKCCjEo9UPTmG6bZD
	 06CzB7wATNUxw==
Date: Wed, 16 Dec 2026 09:23:55 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
	lorenzo.bianconi@oss.qualcomm.com, Maxime Chevallier <maxime.chevallier@bootlin.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Serge Semin <fancer.lancer@gmail.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Russell King <linux@armlinux.org.uk>, 
	Suraj Jaiswal <quic_jsuraj@quicinc.com>, netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, linux-arm-kernel@lists.infradead.org, 
	linux-rt-devel@lists.linux.dev, Andrew Lunn <andrew@lunn.ch>, 
	Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Subject: Re: [PATCH net v5 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
Message-ID: <ohyalu6463onih6gdhfx66ubeofmntrkk6mffh7dzy2tgslkk4@e7h4eybtohbg>
References: <20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com>
 <20261216-safety_fix-v5-1-29d639b506a1@oss.qualcomm.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-safety_fix-v5-1-29d639b506a1@oss.qualcomm.com>

On Wed, Dec 16, 2026 at 02:38:12PM +0800, Hongmei Xu wrote:
> After a functional safety error (TXUES), stmmac_reset_subtask() performs
> dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
> the SerDes. When dev_open() calls stmmac_reset() shortly after
> serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
> 
> Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
> in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loopback
> and function clock enable), and performing the pre-reset check in
> stmmac_reset() before the actual DMA reset in stmmac core.
> 
> Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback during DMA reset on sa8775p-ride-r3")
> Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> ---

I've given my R-b under v4[1]. Please carry over the tags even when
using b4.

Bart

[1] https://lore.kernel.org/all/cd5w2hj662q4u57dvnsih7zgjv4vsbvny76urui5fp7rgyldyn@wss2madr4xrd/
