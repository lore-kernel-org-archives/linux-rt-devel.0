Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338721;
	b=dDLV3vojZCPbug4hDhm6TuNDhQCzZG672LmPr6PYbFnOao7oXgK5RQuwni3Ncb5+4ljR
	 EQQRFr9QX564Nk1uqLNhZ1a9S3oGHdmbQyoh3ys9FZQuTSwnywhtXuxkFNAhWq7QCQbqK
	 xBmFOEn1pE50AHx14/r5o55D0KaIoVJvWtjwLpFHdqpMm4cOqCoQlQopUVZKWj1kbwb48
	 SOCR+/Y4EcLMfzQMfJy+M5eP9StzjlXfa5a2pDJ3qNVVU8WmSkTGTEfUth0YJ8IwlMNTm
	 DzRR3/etVZ3lCs/idzxxtLrgnj0O3iUceFTEYJfbo4WFUw1V1yP4dneDyeu3RhXv7hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1XmmZgZo1wNXyIoZC5UUdicybrFOe75GALzhTMuQ0zc=;
	b=MPfKKwssQPRcCrI4VYNaGPKxQ1txW1kfzGhF8IUWSA2EadcHEapUdfDgnqxqjwf4gM7f
	 A/lo/EcasUhNPkkIcJe8SJx7RWAZlLN5UDihxbIpy3WL+ER/eFnHgf5Lf1vUMIBU97SE3
	 rIWuwOBBTpZJHHP9pEmwGikrdyAGdYODGqzj1lKio2oj4lNwZFmIKTDP5WruZQmCDYCk/
	 icGIna/en7qFeFvKIGmEM6Iah/hNtGKAlZH/lJUlOuJq1vWmUCn6r0buLGRoemuZIU4cB
	 XN0oekr0u1Fsx3SKgxLIMb1dcyajen1nfkoafik6rfVbfrT7yTjfAPuyNYSjzDB/LPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uGsh7A2K;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B391606A330
	for <linux-rt-devel@lists.linux.dev>; Thu,  3 Dec 2026 22:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B391606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uGsh7A2K
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b2f59de176so274088b3a.2
        for <linux-rt-devel@lists.linux.dev>; Thu, 03 Dec 2026 14:58:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796338720; x=1796943520; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1XmmZgZo1wNXyIoZC5UUdicybrFOe75GALzhTMuQ0zc=;
        b=uGsh7A2KWTq6J5aCxiIQukbFp8b3W4fbiKL92/2sX9l/RZa9BjLyjZqppm02se3SFD
         kEa7AA0zHLwBuDHnBWHUuFe5WzD/CcJAmgkpwMmKqfB2/jHO51fUhYlKrDtBr1gcTgRJ
         ejKVmxZ4qbCqMc2XbTK28BeWY1bot4FE47n46cs/Wb5rcNoHSZmhhq4e49IaraTr6kTw
         RTf70NW9HE4C6xoMRF78DhC7spriuRiG80DPXCx5oJalKm5GtRaglv6hZeQzU9lYkijN
         luJsLZdgRR7Xf8m89optjaLr9ppj5QpUzyW95y1xahkWaHIQWC0KdDEtibYREtR8xncC
         OwVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338720; x=1796943520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1XmmZgZo1wNXyIoZC5UUdicybrFOe75GALzhTMuQ0zc=;
        b=c/e6p3G7Z9swuB0+dDe8tI5PtbnxhqsKaBvI7tjGoMOdIqMYodGxmnRqowGyOZ3vy0
         DtmVO18F9eWlYNfdRH/QWAi48BeYZm4NHr8eZX75gaAfPA+MiwnzsxIf+RLX5+y7Uogw
         hr/MxBauguoWD87DRDd5Sn7SfHIryGPWyVLRdBlT50Ouoo+FNYe8U5VXCceuqGx+C+BG
         Tom+DOEHjyB+naD28PHqsT0F86BoHM2tGow70QUPtMu7nUDXaKrDyk3C8tHKkZCPdDRS
         QwKF3qKYOmDOKndF55V53Jsu2J2sGYhcnbOFRNKq+SzGNA9awSZjxNFOmzx4LCMdFtVf
         HrUQ==
X-Forwarded-Encrypted: i=1; AL+hErGHxQwhklf9r3wZVsajmf17Xxd/zFnPywq44gYhglPoWYqco9HOqaKXAEeKtY01bz5cRY8zb+w9bx6zV2tmvw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/wWekS3O1q5FUq6uod4HrmvcumqOmk3X056ocrPA2VYVGOO3um
	I5jWoJ9R94N36Zdb1doRM+ag43InZK7WZxr92TV8wOz4yTxsEnSJ+B78
X-Gm-Gg: AZFdTZeDYEx6W6S4CEU/vwW1UvIh/OdrUsb1vfsr9DZ+RgiAHv58+f7WwAUPO/0fOJZ
	bAxJKhYiZUgpLU5+7OkOXYZrgpX+2JiAf0ErN0hKVAnddISJgViDh8HRvraSzBE0PlrV7elVMoL
	cuHdhB8rNs4sPMwGCQe1LP83VscB226vUja+BPj1Gymuf+p0kCppREsfrZR69koAsScOOuhdnz4
	QVRNlxUp/qo3I1iebwcZawd//OIBITpN39Q3TOe+XzN35NV1BwqGxaLe/F1AlfHHC7AuMM9YpBj
	ybJ9g09+Zn2cxWYV6PRk5LNFosUXIPlBQRDTkpfdVM+t9ocUCfEqgauNFxDAZ2GKVu/OCqdmvBF
	3QxyVeeEJS38nugzVqFsYodu6Lo/ARcG+mbL17qTEJl4lJZDMifu9xuwHLq0SwLlhrBiMzi1XOy
	rJ6OytqS511pFx3K+b6zGH8RvAeJ5lnmoLiFlqEah9OV78yWxEUcxop4buJad2TVt35IcKS1f9C
	AoCFIMzg/qLg5+agxEOVXt+g9LEZ+OmUF/QZNgOOXlPG4nM8uZoj1SDglYTdbkT9E6Nz+Ha9X2Y
	/d5O1avj5M55vvZ6nyjI1XVVJ1xukMh7qkPrxeHcNPX77chna6sRMVTewmOPaL36DLHF5QxIT0+
	KMvjFKg4B74zZPULkRBjjDHokxQ9R03bcpAaFlABSd9LXnr8V41owp0vMkPj26EkLEt6iX8TfNt
	0fIA==
X-Received: by 2002:a05:6a00:10ca:b0:869:84b4:4b36 with SMTP id d2e1a72fcca58-8de2cb4c4ecmr357956b3a.16.1796338720337;
        Thu, 03 Dec 2026 14:58:40 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1348e8a5sm301494b3a.47.2026.12.03.14.58.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:58:39 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Rosen Penev <rosenp@gmail.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH 2/2] gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too
Date: Thu,  3 Dec 2026 14:58:20 -0800
Message-ID: <20261203225820.83277-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203225820.83277-1-rosenp@gmail.com>
References: <20261203225820.83277-1-rosenp@gmail.com>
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

Commit 42269cdb3d3b ("gpio: mvebu: fix sleeping-while-atomic in
mvebu_gpio_level_irq_mask()") made the driver's MMIO regmaps use raw
spinlocks, because the irq_chip mask/unmask callbacks write the mask
registers while holding the generic chip's raw gc->lock.  That only
covers the regmaps the driver creates itself.  On Armada 7K/8K
("marvell,armada-8k-gpio") the GPIO block sits inside a system
controller and the driver uses the parent's syscon regmap, which syscon
creates with an ordinary spinlock.  On PREEMPT_RT that lock sleeps, so
masking or unmasking a GPIO interrupt there still sleeps in atomic
context.

The syscon regmap's lock cannot be changed from here, and nothing else
accesses the GPIO bank's registers at its offset, so the shared lock is
not protecting anything this driver needs.  Map the parent's register
range again and create a regmap of our own with the raw-locked
mvebu_gpio_regmap_config, as the non-syscon path already does.  The
mapping is not requested, as syscon does not request it either.

Fixes: b6730b20837e ("gpio: mvebu: Add support for the Armada 7K/8K SoCs")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index c202b946f595..a2974515b408 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -42,8 +42,8 @@
 #include <linux/irq.h>
 #include <linux/irqchip/chained_irq.h>
 #include <linux/irqdomain.h>
-#include <linux/mfd/syscon.h>
 #include <linux/of.h>
+#include <linux/of_address.h>
 #include <linux/pinctrl/consumer.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
@@ -1167,7 +1167,29 @@ static int mvebu_gpio_probe_raw(struct platform_device *pdev,
 static int mvebu_gpio_probe_syscon(struct platform_device *pdev,
 				   struct mvebu_gpio_chip *mvchip)
 {
-	mvchip->regs = syscon_node_to_regmap(pdev->dev.parent->of_node);
+	struct device_node *np = pdev->dev.parent->of_node;
+	void __iomem *base;
+	struct resource res;
+	int ret;
+
+	/*
+	 * The GPIO registers live inside the parent system controller, but
+	 * don't use its syscon regmap: that one is created with a normal
+	 * spinlock, which sleeps on PREEMPT_RT, and the irq_chip callbacks
+	 * write the mask registers under the raw gc->lock. This driver is
+	 * the only user of the registers at its offset, so map the parent's
+	 * range again and access it through a raw-locked regmap of our own.
+	 */
+	ret = of_address_to_resource(np, 0, &res);
+	if (ret)
+		return ret;
+
+	base = devm_ioremap(&pdev->dev, res.start, resource_size(&res));
+	if (!base)
+		return -ENOMEM;
+
+	mvchip->regs = devm_regmap_init_mmio(&pdev->dev, base,
+					     &mvebu_gpio_regmap_config);
 	if (IS_ERR(mvchip->regs))
 		return PTR_ERR(mvchip->regs);
 
-- 
2.56.1

