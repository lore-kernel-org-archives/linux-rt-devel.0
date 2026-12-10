Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897373;
	b=V1UCBk/qFka7LqGU1EmTDiDpzw/OvZKGFYVnWrDw85xyZzBCKZacPr1VNe2wJnDHyTKv
	 jHy80/vFysa5O3WcYlctquvRO4Y12wp49HKU7N/GyTTovRkqKRlycNqGQx4fJ51clWlAo
	 ml/TEQJRNSCKV/a6q0UxuJ+M3/9TB5iyJfFJ+wGXTR1h6DYv+86Dp1nftNTIZ10y0g+AD
	 g4qS17ZOGNoHykaXJ6s4xd7TUx9R+dkwNOx/wvgYOX+XXQdHZjOfyaV8owm65u3SNMcyC
	 DTEyM1XXRj9a/Hz8aFIHV2vPRkuLRGPiss0GULL3jynzFTrIb7sVfkJAs0qVRKXoYRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jCejdIvNFpiUkhn3jOS64UJQnE7lMqmYB2Z21Frbm3Q=;
	b=TVJ24tUErhfS0HIAfd6a7KCt0eS3bCch2sXh8gyJShaRy+A8YmGwSaSmEgpustgr7iXt
	 5wroLkog1Xyf60mM848XR1koqk+dUkbOzx8beUMuiagV0xNh5YM5piSdOoNFeO5auzwE/
	 kotDBsbw2fZRo7fVYferDQti8zj3XLB+D3L4pBxvJiE7vs9RGUoTxk0eObfs8GAcw6dWz
	 wQMwwcDamgzrUtP0MT/C8B8cDUZ6hcp6Tdp8yJszdWmV/MtHmFOzxpFq/cuKIbtLPbHeu
	 AxdkpOGQ8qinmN/9fWfaW0YZgsrWFC23+r4NNYzmJqOEPinWUSacaujNqyuIjiWrqiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V67hsO8m;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C62606A69A
	for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 10:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C62606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V67hsO8m
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-389abda70cbso2612371eec.0
        for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 02:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897365; x=1797502165; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jCejdIvNFpiUkhn3jOS64UJQnE7lMqmYB2Z21Frbm3Q=;
        b=V67hsO8m6GS2fFPpPvrW+bqadlt1eICozu6GvOWhKZULsJfuuEXRysCjotEPHjGaLo
         4/hqIwd8fBQQlBThb4ZOmmPf9CnUKoCToiIXDXeKvDqi7RXv2qBUYvOdjCCYJZ7Kgvmz
         SgNmyjUykF8v59g1zvmTojtVLRE0fAEvb8HpTkiYKREoJk6WF4eWJPoS45xJz4w7GcEW
         3hOcDnbvOs84+ci50bmyMH94eEymasuOnsYAqIEoqNDvnRGZZDHL5uohoNiMyMg3L4Ug
         v0R+ikzWbMEmjpf9fClHDdeql8CRC9J8i38FofUwGj7wJ/jt9CEw+gUQPKotAJQ4WMSy
         tYLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897365; x=1797502165;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jCejdIvNFpiUkhn3jOS64UJQnE7lMqmYB2Z21Frbm3Q=;
        b=sROal9H9QghFQ43PR+K77iUcuHnJz5A/thG0xRzJ6QHX12ktF75BfGSvDH+jk1yyzB
         B+prpcB9FmCX/gcZAzFtFyJQAz0F/ZVqVq+EZp7cfotQ3hAKorx89OR1kwNW/jbxC0me
         jsbkYWix1m4abZd/ow0OIrg2svp0whE6Jf3EcJeMUQzRcA0fi6+VaqeKfrf8o7DmPas6
         dWMCgnpgiiEUawxAVGe7bpInTO4d0YTFlFeVDPe0HamnMWVJQKNmgy2eZYi2c4gxp/9S
         OF1pL4mKCCAClRLRGcA3zI67O2A6vY103Yutl/2cVscRxLu1mxnhLF0TaLoQAWqFRz8k
         qAFw==
X-Forwarded-Encrypted: i=1; AL+hErFaB6EaDj5k8UIlrADzfPvU5hVwbsAlE7UxS4ClSAlTnX8bOgWjzMgwHfgtGUZRb+0g0K60F5uW/Wj2jAZGDw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFjH86pA8J+NSaE+PtcTZemeeJisDIclcTmT46TT+zLZKjBT7nE
	gyTv+K5WJXrwM+7Gmd4WIXAzgO6C0rvb2xb20Vg/MsEin21jDeYBhAzf
X-Gm-Gg: AZFdTZeVzyyqLCsoT6yH0hXNIaMjTIgubJhA6FEqIMl4nG/R2mlBlZ2FkwmNDjzBTt9
	B9ufF+9R77wMWGMDJdczEkBceeM5UpAOO9zXQ8YDLRxySyj99SHkzCjTt8G3p/Lc166C9FH8Q7c
	bcGOZZPYVEgBylxVb97ZBoDT5DM3/egnT8o9Mzo9k1xklsPa+Bz1adz5ot/hdBxVCmv0k7Z5ld9
	+GjhjzEVTRocF79dqZQDSXwNqFPnFBuvI9W2d6MLxAw1cUQeKIhV/oetCHbMY7ln3h3Nk+UQAT/
	GzriQJx2iX+TVAIDSp8RY1IxVqRevhmEdy0GElSSTd7Gnq8dYfEXvGgH8Y0nwt//ZhIpoJaGSSf
	l/XloPr+k0w0ciNewgF4ZTSyIbFbMpltx2cszBPw2oqYBi/Du29wxSKV3kx3179rTvIOETkgQoN
	J8Xg/f5FK1dosQn0F4ZqZZmvDLcWwG4zJP7gweK0Lmzu1stCh+0CvOi/9QGnD/ra87zEk47fan+
	c0SKilwp6BB7oUKI7kCCk2MMe5Xtp9UQPHBqL0tlZQIEm6eV+/0Z0TLngXaxemWPVQ2EaI42uOG
	S0O1ab6zVAOgP9Y8FYrwdI9imEFnXZI+FxX8sGEf
X-Received: by 2002:a05:7300:a191:b0:389:cc12:c59b with SMTP id 5a478bee46e88-389cc12c9ecmr2979673eec.24.1796897364537;
        Thu, 10 Dec 2026 02:09:24 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm19172661eec.15.2026.12.10.02.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:09:24 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-gpio@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] pinctrl: ingenic: Use raw spinlock for regmap
Date: Thu, 10 Dec 2026 18:09:13 +0800
Message-ID: <20261210100914.417267-1-shanshanzhang711@gmail.com>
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

The Ingenic GPIO irqchip callbacks run in atomic context: irq_mask(),
irq_unmask(), irq_enable(), irq_disable(), irq_ack() and irq_set_type()
are invoked by genirq with the raw interrupt descriptor lock held, and
the chained parent handler enters the same raw context before calling
the GPIO domain.

These callbacks reach the MMIO regmap through ingenic_gpio_set_bit()
and ingenic_gpio_read_reg().  On PREEMPT_RT, the default regmap
spinlock_t is sleeping, so regmap_write(), regmap_update_bits() and
regmap_read() can sleep in this raw atomic context.

Because the MMIO bus uses fast I/O, setting .use_raw_spinlock makes
regmap use a raw spinlock.  The protected sections only perform short
MMIO accesses; behavior on non-RT builds is unchanged.

Fixes: e72394e2ea19 ("pinctrl: ingenic: Merge GPIO functionality")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/pinctrl/pinctrl-ingenic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-ingenic.c b/drivers/pinctrl/pinctrl-ingenic.c
index f4ad9bda92f2..37adf3e126fa 100644
--- a/drivers/pinctrl/pinctrl-ingenic.c
+++ b/drivers/pinctrl/pinctrl-ingenic.c
@@ -4394,6 +4394,7 @@ static const struct regmap_config ingenic_pinctrl_regmap_config = {
 	.reg_bits = 32,
 	.val_bits = 32,
 	.reg_stride = 4,
+	.use_raw_spinlock = true,
 };
 
 static const struct of_device_id ingenic_gpio_of_matches[] __initconst = {
-- 
2.43.0

