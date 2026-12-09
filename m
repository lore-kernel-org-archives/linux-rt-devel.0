Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788027;
	b=z18o/e8+Y1GKSHzPvbiBERKR0i7SQAtR65T4sXQGDwUIzAYjMNQZn/DpsY9hYZalZJjg
	 nl9W1ijROZehLwJeokzpQslyZaiCwW9XE891skw4Q0nar54o03Rz2LqdpIDgGEkwoUDIw
	 FI5X05WO7QxgRLAas1IdRs1ct3xbi5aciAnTbGNUO7wqp9Qxnu+5aeSFLS/QvHZf2CAiY
	 QIySqpWp0AMSSbrfusLrrLEBg6IUFOQADxH+4RXbL0+5pxhtaOZSPzICUA9hr7iEGPMe4
	 IKYEdjCY3j4ZOGpodhfOgV0jQdbkWWjsetLMLHTsdP0DKhNBvUXGMHzvN06i6x1IT4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oaKb4wVARVcdcqUrAoso27Tl2fhtuC3ugYnblQp5cEc=;
	b=pf4He/oUPSDxmHfVwpIWN8YHTR8Rzh1U/mEPvm6LrokoO9xnOxpmDVFBMgLqPEJ21oAy
	 r/O/k1fZT6M6324CmkiqL5IbJRSSfVFpJkPW8O0Bh4KDFr65UKJLVdeLeo6rPmEM9O917
	 DyumHConZqf8mU7t+AYxL5dwcsJ6IEaWuGECnXCiHdrN8J/sTkuzVhfk7+/NsN9Ni6Hyn
	 FDxYo5SwVVKokpF09CRIbBdHwi9LQHhxoP+1JGLX9mat1vYUHctzbfQnMpJZGVwATg7SU
	 DaB6BqDaiMTJXWe/5zaOclnpjlg1Igxo2cM8L+eLuPoT2mBNrUe0BVCUmFlceGDpsOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mmgtSF17;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D377606A320
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 03:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D377606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mmgtSF17
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so239458a91.1
        for <linux-rt-devel@lists.linux.dev>; Tue, 08 Dec 2026 19:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796788027; x=1797392827; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oaKb4wVARVcdcqUrAoso27Tl2fhtuC3ugYnblQp5cEc=;
        b=mmgtSF17Sh2+KOKR05FGkEcng90K/v4SbEo52tqHDEI59XhRtcNk5ANlEBtilbLfXz
         BU9ZKqLUrmF5e3qsJGTOBw+4hgzJRKreAPYO+WGlhCrSF60dfhcW7G3pbC9FsJrZ35OX
         gzeuYrvpH7FknFdF2uzY+ivskq3H9IqBZ/94M7h5wrixc1NzUI/MyCmyLmYtcM3qYop2
         CECAtR/NBBzyA5OUbvjtHstd1ZBQbO5KHomO0xSS6bHo2FqV3z90sN/B+po4nZKGZDHK
         iXjZf7Rhc6WLI0WrLeyx66M+/hioCIaea8d7AKuZWj6jITDqZ1qlW0vIKIGb17ka3oDe
         b3IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788027; x=1797392827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oaKb4wVARVcdcqUrAoso27Tl2fhtuC3ugYnblQp5cEc=;
        b=CleGg2b5xs10CN4dhWxw98xphY4WHaZK3SVNFDSmb69jRC5FMpFhkhjOO+LTLFclNr
         QONNLQu6gKrgFAIjGhfXhXXKPJaqkEiO9Yn3yp/Df2p3w43k8Al2DSLxwPFiTL5mwcCM
         wS2rqDOilEt+iSsa7beIdQ2y8B1qcVHCJ632wzEWaGJCm9BrResgYeVIWCPzWWCaRo3y
         r47W/Ot8Rcus/9pXitbCoTg0rGxQpc9sH+hRoxvkVNQ0gsKtsTlT/hkBk9tKwJc59p8G
         VlDtR7+tI2He2c2US+Y0SmsbE5O5lXvfS6578E4i15wbYuwojWMjfY3Q4QFGu0qz0gI/
         Am2w==
X-Forwarded-Encrypted: i=1; AL+hErENSs0IhQuRDDGXWBMCbDPUWfbHy4SodZoAE6HGQWuFvbsYaDl69v6gbFNiL0N/ivADDxwxLasNohQ2J4eVvA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFMzZYVe00wiicReu7zii54f5bpIwZH1JVDTv0its0kiOpwpX2i
	r/BURaN+Wn4gUbAFrdz/faRSve3hu/ePx/WDhpYul+pOyoAnAmLHuvpn
X-Gm-Gg: AZFdTZdFp3sZ75t4La+fjSXPy+xoJzR83u3XdVZpwEOFdVAe8dYvg4pMhwf0nhgMRfQ
	NGljcgD9b7WCkLgiU5EOdoSTCVPFYtmIUSe60iXUW0uRAPPwXE9oyg0NuPKDipm8a0+hOA+LkH6
	5cQyEs/22N7h5YvapqFSNJBOSMHFi3OCmeoZf2Ylk02I7SjwiGi+dGnGCqMYZYrmB9ue+wtoq/K
	+XH7eCGNGVNeq44CIClEvkOrYkUVmeY5VPo6BgelRbz3Ce38cHtbqLfKKcdQYKrSmx+/ZAVnMxC
	6QgJaxYy3xyxJ2uny0ZknDX6asS7GgYSNd6M5ZFDENjIcW28tn5t4+Q+aOARqfdxEJYa0zm8ksN
	xUjQQ7fpF5QYygtMCI7MWRQAqn4SkfTDXa+wvUStCjfdcFruAV2FKVmW6OfT5GDQyiAGXnerGLz
	Dj8UUTmsYUrt0vCDfKRIah0zrqwsUrayKieolj2M9LLhZhQavpZ+PZVmYKE9y1umIfVwVAUu3PB
	W3Cghp3ZkFC6NhvqsiclL4EMrOSVXexNW2wf+VYFU+Qicj1GlcTOldG1FSzlJTyZV6AFYL1sBYI
	yPXASoia/bGT6aCGNzFmq7/3Kg==
X-Received: by 2002:a17:90b:1345:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b86f59470bmr1565223a91.22.1796788026759;
        Tue, 08 Dec 2026 19:47:06 -0800 (PST)
Received: from shan-YTG-XXX.. ([2a14:4900:2208:6a2::642])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8845fa8cfsm84835a91.8.2026.12.08.19.46.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:47:06 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH] mmc: meson-mx-sdhc: use raw spinlock for the regmap
Date: Wed,  9 Dec 2026 11:46:54 +0800
Message-ID: <20261209034654.237594-1-shanshanzhang711@gmail.com>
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

meson_mx_sdhc_irq() is registered as the primary handler with
IRQF_ONESHOT. Handlers of such irqactions are not force-threaded on
PREEMPT_RT, so it runs in hardirq context.

The handler reads ICTL and ISTA through an MMIO regmap. MMIO regmaps
use a spinlock_t by default, which can sleep under PREEMPT_RT.

Set use_raw_spinlock so these atomic-context reads use a raw spinlock.
There is no functional change without PREEMPT_RT.

Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mmc/host/meson-mx-sdhc-mmc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea71289e..059a5f2b2949 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -62,6 +62,7 @@ static const struct regmap_config meson_mx_sdhc_regmap_config = {
 	.reg_bits = 8,
 	.val_bits = 32,
 	.reg_stride = 4,
+	.use_raw_spinlock = true,
 	.max_register = MESON_SDHC_CLK2,
 };
 
-- 
2.43.0

