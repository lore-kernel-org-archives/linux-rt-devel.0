Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329720;
	b=gcUZv8/yUw8sDhuwhdyVBW3RQX3MVaY4NlqDstJiVHYCGLsHIA3BJ24JVrEJ7pgBPABi
	 QqlCrZdQQssvrbcK5T01b4+99RgFLP3yDfM8lbJgs2vSC0DiE4wB5B+x1YSzNozAvVKC6
	 FnOrXPU8SJ1YdZ3yj2e6Tg1tVE+q8hZg+s4IA5luOOO4aZrpfqxdoSeeJ/4fvJYcQg1TZ
	 xSkzKiBydCGTY5BQ/e4f85EZ+2YYQiAp77EAP4N0JdTWNGniwU/tHcO0OxDdd5atu77iT
	 VfsJJWsPGFXU9+44K5f0ovB9DUtbojo1dyz2wQX5EnqPY04C5598r74o9TS4Cn0makA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329720;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xqzT2vLkwf72slFfzWSfc3LgX/0EbkCt8dYe9izEuoU=;
	b=RzdZFZbBDX2mELmYX1wnmhkPiYGVNcc0YC+2Ftwj0FJuqpV/kfnMteUztI1xnao0tVTg
	 sEOKvlUjhIWXx31KRNemwMWayA9NN+IJa8m6xFhrc5CCZnGb2TlZKZcyJlzRF/vukaNdV
	 BdQJLA2XKTcnmH83Yflgu5H7eTOV2EFsuwltthONJmK90ImaNHfrzoVi53VvABUuZ49e8
	 3f4zV8hDwRIkM0BOIYMEypFDNC4mYics3+6DprCBisur4aQtc3Ladb2AS9Rfn/j3bKpP1
	 QrDwFHCeMClzuGPLbak0LEwzt414z6GlsENhkyFo74SR4jzb54e2kFX/6cPi7Vbsdfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktXUQSXI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 36209606A31F;
	Tue, 15 Dec 2026 10:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktXUQSXI
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2423E1F00936;
	Tue, 15 Dec 2026 10:15:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797329719;
	bh=xqzT2vLkwf72slFfzWSfc3LgX/0EbkCt8dYe9izEuoU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ktXUQSXI5oE/qlZQO0yKSHKXgZVVqk0EaQSvc0SOm+lk8PSnveiE2GfdG9RnmLA/j
	 YvxHs+oWl88OmA3yjQQK4X4ga32/Ozoa1//nX695jCUjLXSzY++FybRP4YnXPCBzem
	 5PXBLsRISdASEU6XZog5XuqfP6Nv4jS7eeSEgxdmBHJp0fAn35y/rqQ8R62/QCRF/i
	 rajpKJXey6ugoVT6+kiU1FQIew0kK7d+4Kpg1UsKocb7XZdgYHgnD/BttZu8PSNYu7
	 LCISWOmYkvVoZh6TgA+TtU4lv4IbKyN0ZZ2Wwh7DsSMqxyRKT89TFt3sSFeRY8eMzm
	 b0rd2QbwzddCA==
Date: Tue, 15 Dec 2026 11:15:16 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
	Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Suraj Jaiswal <quic_jsuraj@quicinc.com>, Serge Semin <fancer.lancer@gmail.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev, Andrew Lunn <andrew@lunn.ch>, 
	Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Subject: Re: [PATCH net v4 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
Message-ID: <cd5w2hj662q4u57dvnsih7zgjv4vsbvny76urui5fp7rgyldyn@wss2madr4xrd>
References: <20261214-safety_fix-v4-0-46e0555123c9@oss.qualcomm.com>
 <20261214-safety_fix-v4-1-46e0555123c9@oss.qualcomm.com>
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
In-Reply-To: <20261214-safety_fix-v4-1-46e0555123c9@oss.qualcomm.com>

On Mon, Dec 14, 2026 at 01:41:44PM +0800, Hongmei Xu wrote:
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

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> 
