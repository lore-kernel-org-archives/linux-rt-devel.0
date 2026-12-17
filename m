Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472545;
	b=ZEBjjqr56hn2FNUuOWokwP4RDan7yr2JLDnX10oV75+l+WwmcFqxDKpxoA8jHie2ITNz
	 FEoCPHhopvtiMMoHZfEgzAfLvjPn/JPPFpMsUrD4I5+1rJxJjL/xuQ5gRbMXBw39q2z3O
	 YVzXCqYnFCVNZwtVVQjSnNBlr19DJWBTNWB4K0a0QJxi8q3bR2I12kucMhDpHZrdAtBBa
	 pHpXYMRwzOXV83duJKVBmdN/relLS7P2HUruTsGxC6nxpFKk5EC9UYV3bsozueao4XYMi
	 8MMz4tT6FFKny+UB2O6UK1cg7MLPvwxdBxOt4E4rL8MYVymmfkYh9H+0BvbWF931unw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=z7Ma/EpDXm2fOPNT16jwEMOXXqDPaX+/9S+prUMvYis=;
	b=lKoGnuEkOEazgnFXeXTndmtmUNy7VlVLdZfM2ckJmNVk0BlUc1uNPAOFsHxy90lReaNf
	 qLVGNr9kiIYEh/2IR1b1qgYzLXgQ14Cd+l9zhwmCPX6DGwUqffS283csOXXJB5necXF+7
	 48fInVe2XSumED6TDGtJGAorBl4iRkTGlli23I+yk2MQQyNw/LbM/TgFPWazZraGm+M9Y
	 /29PnJFoGjYQq6VQCeLo6zM+ep4p9PBWS5cEJaJY4W0NUGWd9VEHg3A1ixdqMC0BOXKEL
	 w5XA40aKcvD4psFCQzsaxfyhIHYwTRJpzdvP75CEDYyxQPgNOfBSYrBNQZTbpV39k4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BrFdLCu2;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC2E606A33B
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 01:55:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC2E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BrFdLCu2
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9213659143bso3471536d6.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 17:55:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797472544; x=1798077344; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z7Ma/EpDXm2fOPNT16jwEMOXXqDPaX+/9S+prUMvYis=;
        b=BrFdLCu21I/UDnWjVPptted+ggzbMS3XIhPJEQdQc25oFbrP1GcuVbLAMcXo03/GWo
         0v1PVUPrFAHHATfkBnhPwRgIVDl+Iw9HY9uCS2jIZNJpntiaQzDabFjy+lj7JMXb6o6u
         mrrxp3j5Qge9iUn+Qi6vM/tTi1P7I2Q/M9MZsiz0xwF/UJgY5sP2tKQWuaiFwdfMIsIS
         XUphZ9Wow/bJueCDUp4eHteeOHmiTFzKXHRhjbwEznszpEeLpw42aSYoO69jib04MuDV
         zzpkRo1doKV7NHBcD3RoIKdOw9U3JnsymI7JZSHaWJtRtbWavAOmPLF4CorVU7ccdIZ3
         aTyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472544; x=1798077344;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z7Ma/EpDXm2fOPNT16jwEMOXXqDPaX+/9S+prUMvYis=;
        b=sIEPGEksk5u0hOksGh9NzXB3ef6cMlp/2YfixTWdq0hVtRPxYCdWY428oxELZ8pnDF
         orAA8c5UmS+KzZxA6bxWAtqjGUlr1zSSJSJSejNS00GM6R1wwWF2GdT7t+tHn4jYaPTf
         8RUbufrkTBMXifXBJmN0yC6ovoIHt37djB2nvNzwYR0dxBU2oOStoC/gmlF0HjKesNK2
         3s99IJDZ9wctbl8ElBUTRjvL6snjvHTjU+TrtIosbkp5zwTjS8xC+xreA+jYy+orqdtf
         mmtyGEGImDV586DdRSbuYelo7YmjQ4EyyOhMDPL6ZZwEYk9c16o8ZdU0PRRDnW3Ropyk
         X/xA==
X-Forwarded-Encrypted: i=1; AL+hErFL+1eRlUK4PZmGzMQ5UJBSrdmmRbCBYsvQAUi3W2GgyruFFR8+PvsjccN37Jg0/sIT66m5Ah6XXuMwrEl3pg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEFDVSuXZwRu4kGySMH9AHr5yqSL9SAonRhLhcDM37c6A0li5CM
	TOGWyBokYpSSxQPGe6g+AA1xnGszzrJY5aDZjQAOBwLNXSKtI+fjjAAqCiaq0KrwAPp0F4/Z2aZ
	OTcb6IPh1vw==
X-Received: from qvbpz10.prod.google.com ([2002:ad4:550a:0:b0:923:f539:a9cc])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:19c7:b0:923:d2a4:9f2f
 with SMTP id 6a1803df08f44-9245336f797mr7292156d6.21.1797472544036; Wed, 16
 Dec 2026 17:55:44 -0800 (PST)
Date: Wed, 16 Dec 2026 20:55:43 -0500
In-Reply-To: <20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217015543.647889-1-willemb@google.com>
Subject: Re: [PATCH net v5 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
From: Willem de Bruijn <willemb@google.com>
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, lorenzo.bianconi@oss.qualcomm.com, 
	Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Serge Semin <fancer.lancer@gmail.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Russell King <linux@armlinux.org.uk>, Bartosz Golaszewski <brgl@kernel.org>, 
	Suraj Jaiswal <quic_jsuraj@quicinc.com>, netdev@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev, 
	Andrew Lunn <andrew@lunn.ch>, Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 14:38:11 +0800, Hongmei Xu wrote:
> This series contains 2 patches, both fixing regressions introduced by
> commit 5c2215167d12 ("net: stmmac: Add driver support for common safety
> IRQ"), which added a dedicated sfty_irq line to the stmmac driver.
>
> Patch 1 fixes a DMA soft reset hang in dwmac-qcom-ethqos. After a
> functional safety error, stmmac_reset_subtask() performs
> dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts
> down the SerDes. When dev_open() calls stmmac_reset() shortly after
> serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
> The fix registers a pre_reset hook that enables SGMII TX-to-RX loopback
> before each DMA reset, providing an internal clock reference independent
> of the external PHY. The loopback is cleared on subsequent link start
> via mac_finish(). This issue is reported from Qualcomm 8775 and 8255
> devices when performing FuSa error injecting test.
>
> Patch 2 fixes a watchdog crash on PREEMPT_RT kernels caused by an IRQ
> storm on the dedicated safety IRQ line. The XGMAC MAC fault hardware
> interrupt is enabled by default at power-on and stale status accumulates
> during boot. When stmmac_open() registers the safety IRQ, the interrupt
> fires immediately. On PREEMPT_RT, ifconfig is preempted repeatedly by the
> safety IRQ handle looping through stmmac_global_err() ->
> stmmac_reset_subtask() -> dev_close()/dev_open() again, leading to
> RCU stalls and a watchdog crash. The fix masks all FuSa interrupt enables
> and drains stale status registers in stmmac_hw_setup() before IRQ
> registration, and re-enables them after link is established. This issue is
> reported in Qualcomm 8797 device when performing device reboot loop test.
>
> Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> ---
> Changes in v5:
> - All changes are in patch 2, no changes in patch 1, patch 1 got
>   reviewed-by tag from Bartosz Golaszewski
> - Update bits 16,17,18,20,21,22 in dwxgmac3_mtl_errors[]
> - Add hdmaee to stmmac_safety_feature_cfg structure and guard HDMA ECC
>   error enablement
> - Skip safety configuration for stmmac_xdp
> - Move safety_lock to its own cacheline
> - Link to v4: https://patch.msgid.link/20261214-safety_fix-v4-0-46e0555123c9@oss.qualcomm.com
>
> Changes in v4:
> - Change in patch 1:
>   1. Replace fix_soc_reset with a new pre_reset hook in
>      plat_stmmacenet_data structure. And assign callback in the Qualcomm Ethqos
>      glue driver. The glue driver previously called stmmac_do_callback() via
>      fix_soc_reset, which is a core-internal macro not intended for platform
>      drivers. The pre_reset callback now only performs pre-reset setup, leaving
>      the DMA reset to the core.
>   2. Call pre_reset in stmmac_reset().
> - Change in patch 2:
>   1. Add drain of MAC_DPP_FSM_INT_STATUS in dwmac5_safety_feat_config() when
>      asp > 0x1
>   2. Add early return in stmmac_safety_feat_interrupt() when !dma_cap.asp to
>      skip spinlock acquisition on non-FuSa devices.
>   3. Remove unbalanced phylink_stop() from irq_error: in __stmmac_open(),
>      introduced by moving phylink_start() to after stmmac_request_irq().
>   4. Move safety_lock next to sfty_irq in stmmac_priv structure.
> - Link to v3: https://patch.msgid.link/20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com
>
> Changes in v3:
> - Update commit message for both patches with detail changes
> - Add disable and drain logic for dwmac5_safety_feat_config()
> - Add XGMAC_DCEIE back
> - Add a IRQ-safe spinlock to serializing safety status registers
>   accessing to avoid race between draining and hwirq safety reading
> - Move safety config call before phylink_start() to avoid safety being
>   re-enabled before IRQ registration.
> - Link to v2: https://patch.msgid.link/20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com
>
> Changes in v2:
> - Rebase onto net incorporating commit ed3135d0881a ("net: stmmac: program
>   the FSM timeout timer") and 9c9863f9b9f1 ("net: stmmac: re-enable on-chip
>   parity checkers for XGMAC ASP 0x2")
> - Change in patch 1:
>   1. Call stmmac_do_callback() directly in qcom_ethqos_dma_reset() instead of
>      dereferencing priv->hw->dma->reset
>   2. Remove plat_dat->core_type check before assigning the fix_soc_reset
>      callback
> - Change in patch 2:
>   1. Change error status clear to be based on RCWE
>   2. Add mrxfee field to struct stmmac_safety_feature_cfg and guard
>      XGMAC_RXFCEIE enable on mrxfee
>   3. Disable MTL_ECC_CONTROL in the XGMAC safety disable path
>   4. Enable MTL_ECC_CONTROL based on safety_cfg settings in the XGMAC safety
>      enable path
>   5. Add early return in dwmac4 safety config when safety_feat_cfg is non-NULL
>      but all-zero
>   6. Remove stmmac_safety_irq_configuration(); HW-level FuSa interrupt masking
>      ensures no spurious IRQ fires before requesting irq
>   7. Check asp in xgmac safety disable path, skip DPP/FSM settings if
>      asp = 0x4 to align with enable path
> - Link to v1: https://patch.msgid.link/20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com
>
> To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> To: Maxime Chevallier <maxime.chevallier@bootlin.com>
> To: Andrew Lunn <andrew+netdev@lunn.ch>
> To: "David S. Miller" <davem@davemloft.net>
> To: Eric Dumazet <edumazet@kernel.org>
> To: Jakub Kicinski <kuba@kernel.org>
> To: Paolo Abeni <pabeni@redhat.com>
> To: Maxime Coquelin <mcoquelin.stm32@gmail.com>
> To: Alexandre Torgue <alexandre.torgue@foss.st.com>
> To: Bartosz Golaszewski <brgl@kernel.org>
> To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
> To: Clark Williams <clrkwllms@kernel.org>
> To: Steven Rostedt <rostedt@goodmis.org>
> To: Russell King <linux@armlinux.org.uk>
> To: Serge Semin <fancer.lancer@gmail.com>
> To: Suraj Jaiswal <quic_jsuraj@quicinc.com>
> Cc: Andrew Lunn <andrew@lunn.ch>
> Cc: netdev@vger.kernel.org
> Cc: linux-arm-msm@vger.kernel.org
> Cc: linux-stm32@st-md-mailman.stormreply.com
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-rt-devel@lists.linux.dev
>
> ---
> Hongmei Xu (2):
>       net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
>       net: stmmac: fix MAC safety IRQ storm before handler registration
>
>  .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    |  15 +++
>  drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  39 +++++-
>  drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  10 ++
>  .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 134 +++++++++++++++++----
>  drivers/net/ethernet/stmicro/stmmac/hwif.c         |   3 +
>  drivers/net/ethernet/stmicro/stmmac/stmmac.h       |   2 +
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  75 ++++++++----
>  include/linux/stmmac.h                             |  21 ++--
>  8 files changed, 241 insertions(+), 58 deletions(-)
> ---
> base-commit: 83b32e3aedf0b12c2f07f35819d3c227132c17a5
> change-id: 20261202-safety_fix-3fb031b0f589
>
> Best regards,
> --
> Hongmei Xu <hongmei.xu@oss.qualcomm.com>

This series does not apply cleanly to the current net tree. As a result,
the NIPA checks could not run. Please rebase onto the latest net and
resend as v6.

-- 
pw-bot: cr
