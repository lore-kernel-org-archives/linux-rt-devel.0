Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784659;
	b=HVkhL3KXnvepgXg80q8NntGF1xn32hZQj69PjqSk8uB2XkaznRv+zeMsAGktOq7qJYcK
	 nivRPYWNLv9iEBhOI0QKqCY4NdsLR/b95R71b8EyL36JZASncp1div3tQJVp1A8SLw2SF
	 Q3297qdgZViCf3S/Q2C30gARJTacpL05q+Z4OzZhpvpr3Cnh0UF9qY5imzE6OUAXon308
	 qWk5PfTlzywDfrz4nrw3HDviYnRWSfZHBBG9NWO4oT2Dxv7CKzT1UL2JrinW7FVYuclEk
	 tLLRMhaK410txyX3eEMUxDE3KSVzND8q/OV4AMTH5CUzE8dw2Xs+WNB075cABGAZ49A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lp8S/7AAEn//zr9/EXv4nd1NBE8uVjCmH4mRTMZN9wY=;
	b=BQS8J8c5O5Afv3WDTcucPkB+W3G56bL1O0OxJjZecX1ss0y+Yk2OJjDHw9Qd5Gy6kIDG
	 GQMIoN9ifAbX4Bn9G//1CVHuzXfRAl18msjiY8oaextD4asDEIGW6q29P8e+Tl3uL8Ddp
	 WidxkO906kOcLdZdN0+fjHTzAv1oTJJHKs2x8emcUQaCgZ6iLwpnkMKHpCa9B5/sw+W7j
	 2p2oQY0Uf3nxCUCbKPnw2UM324KFTj29mvopSzM26jJRStAgZMdwcgy2NE7wL83u0fa9U
	 Uh4k24cjQh1t7o5ag0DPrHb0YL2Ze234gSzJkPOtB5gYfLEXi2ccxyAC3xHHDS/Wwww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hoEqcvO3;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FBD0606A336
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 02:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FBD0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hoEqcvO3
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso234900a91.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 08 Dec 2026 18:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784659; x=1797389459; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lp8S/7AAEn//zr9/EXv4nd1NBE8uVjCmH4mRTMZN9wY=;
        b=hoEqcvO3gjgc8tZe45ABLoXmVyw2qIZtvV5Z6MB38MDzbBhCd8hdqR9QT5AEb7Znt9
         /ixIJzpUiYgwWGdVkKBIaU2gad0OlNdwBrAA5V/VJubjs5rXcRMUyzYNQR49r/5sxTaa
         cMTS7o0FWSLfCu3XTYImDn/rRuzKYS0G8/VPDuoTMWTTjcDKjZ3lAiPgjBz1akYYJshd
         2/JIDWuHOdUH0mAs2Bu9ToMtbQ7lakWPhSsSQyFQKaTWEKJQIEuk3juBDAlR5ZWBWPfb
         ggS6likqKTq/aj0MwYp0Wq7c+E3n7hHuaDMf3CyNTI43ljnVzhyhXgIsc+syfegbGDZp
         ElBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784659; x=1797389459;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lp8S/7AAEn//zr9/EXv4nd1NBE8uVjCmH4mRTMZN9wY=;
        b=VgPtm4RrlGQqVqa6YyZMBtvm+Y/KClEzbr93atW3L8lps/Paamm7FVhASLVIHidXcJ
         Ec33n0veQOkuL7JYYec7iY844kLn0Vjd5fw87g/UlOZQB5Qfs2TmTP5I97z0aTLs0qki
         N+qMx+yeuJ3GqvS/LYhMKmcxLnIJVSCQbm3/T1SsNXWrZFr0x/rFeRwLSg9WwfRXe4s6
         fvr2bNWVvFzPmwD6lU+DVeQT3LgnuD0uhgilAzVwNQ/42PGDSZaFihbLRvoIh8cpropN
         FsHo+j4WQ6U+M+6iVo/KEBbhRmKVxNzslRXPOpfcbzyuFr+oCetdM/n5SePCP/rzAmTX
         9dvA==
X-Forwarded-Encrypted: i=1; AL+hErGMITzUiJba1P3AFKxvOjOAR8rX9GBC9kjFvwIzNU4HVHXk6rSEKAei1eNX23J9ApfO9V5HmfHqanFCWebdhg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHFZZkT/q9/BHDfP7Ny3E4sj4FAIH/oZe/rCKg9W0xv3DTwvfNN
	boVaDxCz3b1dklHiUVQGDLk4riqVR2j2OEyncck0cQqy1i4Bgqz98AkF
X-Gm-Gg: AZFdTZdfTf51wkLZwCGLUT7+HVKG37DSMNaaQo/d6Hu/06n6sh2Glhs0H5CZfiSEv0Q
	88IZM5P3pKeWj+Lz4z7JSzUYfFdea0JvqsqLcLEtKMRmUkyzReeC/8s/H87K+43cIIg9Bw23iDm
	h1M5pN/TSJbV8Sk4GLspk8VrpTJ2aCjCpbyr+UZqPjtcOb7kkOpcc+kEyHwNwqhKgecKIgpJuLF
	TET4fNjwCA9df0QheljCrtefS37wgAd9qHmssql+rIQoTzFNQbOAPzzd7MfzhJAnxsE2+/uwodT
	/V7thn51XWYOldHQe7s4dOl5PFGPdTUznzV22LP7WY4LI40OCRxfDbNBfF3sJ5KxOEaarXpt/dV
	/MsU2tLllbSlc7ozGV3zxTflySZM1DkP1ijvIXv9D5/czrtz3jolSwxuGfpQUItynpKBJbXMwfF
	q6Y5vMWpW2KIzzjNgkVAL7xEGNZmPFXxYlXi/BXur2mRtaoKpgKpbN4SFFBMsnh26XwUsoQBzdx
	PjSiNT/8NdgvDaG1wv64/DfSySe9Z0w//KOdrTfbEGGltKudpFwicXPpxC53oEkMDlZOqZuJUV+
	MsznD14b6c1hc/hSLRiMaM95dGA3ksUvWFDCxo5i
X-Received: by 2002:a17:90b:5383:b0:3b5:3606:510d with SMTP id 98e67ed59e1d1-3b86f0ef678mr1770353a91.4.1796784658815;
        Tue, 08 Dec 2026 18:50:58 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.160.121])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b870ade415sm1541566a91.14.2026.12.08.18.50.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:50:58 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Liu Ying <victor.liu@nxp.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH] drm/imx/dc: use raw spinlock for interrupt regmap
Date: Wed,  9 Dec 2026 10:50:46 +0800
Message-ID: <20261209025046.221514-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

dc_ic_irq_handler() is installed as a chained interrupt handler with
irq_set_chained_handler_and_data(). Chained handlers run in hardirq
context. It reads interrupt status and enable registers through a
fast_io regmap.

Regmap implements fast_io with spinlock_t by default. On PREEMPT_RT,
spinlock_t is sleeping, so regmap_read() can sleep in this atomic
context.

Set .use_raw_spinlock so regmap uses a raw spinlock. The protected
accesses are MMIO register reads and are atomic-safe. Behavior is
unchanged without PREEMPT_RT.

Fixes: 37571feb6c08 ("drm/imx: Add i.MX8qxp Display Controller interrupt controller")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/gpu/drm/imx/dc/dc-ic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/imx/dc/dc-ic.c b/drivers/gpu/drm/imx/dc/dc-ic.c
index 64f058a466e4..5357eed4cf3d 100644
--- a/drivers/gpu/drm/imx/dc/dc-ic.c
+++ b/drivers/gpu/drm/imx/dc/dc-ic.c
@@ -79,6 +79,7 @@ static const struct regmap_config dc_ic_regmap_config = {
 	.reg_stride = 4,
 	.val_bits = 32,
 	.fast_io = true,
+	.use_raw_spinlock = true,
 	.wr_table = &dc_ic_regmap_write_table,
 	.rd_table = &dc_ic_regmap_read_table,
 	.volatile_table = &dc_ic_regmap_volatile_table,
-- 
2.43.0

