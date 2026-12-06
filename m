Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549029;
	b=UxjnxbtXY4O3ZWkTUmYe1GbhTwi+XGAloEFz0exUXakpVQSnMIAfYclGF2ySQoBFNt1z
	 CDmEDpKw0qC4Zkn5w7Ckhd2WJ7JXWTBImrfL53MVJi9/ZKOxMFc+fOaP3cvoblDrrZ4eW
	 qfMFjpUmPdKlPJxCZz82yLSCzwfLrqVAUbZDRRCOswr9JY1VFrVvAXOYoyTAYJZdjJFvr
	 OCYPkLNYhcJPrPd8vt8gYPAdPAPPkcWXZwRZKJcIPebcQn8sn2XmBENu7CumSak0AG41a
	 17SbJmwd5KSPf9Od6tvHmIRPs+tF0DJaZcHUcqG5Z29ikWcKOEY7dvzPSu769FOn8sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q0zlHM8uTs4DlzEmG3c5PizBI4mww0puRugCkBHvIBQ=;
	b=Vavk5HHy7r1zkJ+IghSk8oKOcTSK3Sgx7vm23LRLAmJIQ1dnM3AgQuf0eEyswQARrn7E
	 QLosUCy0vdCRc+5vOQt+1lPOrcWxvu7uEpECf3RUitVee3JYR6oMP4v/1DN0avMjf5wX9
	 TuBQuHnSXTN49ujUuImtkOxG1g4e6npdt3xLEqXjJcfPqaIvrrZI318Yea0jBnEcKYqiF
	 BTDvvKvX3535ZcooeIwVNByCrCJr6KZQhzzJzV+pzKbTWVymSTM+xMmnVaYIPsUIC4Ic5
	 r4vMFnwvkx+sE3/XMcNTBxoDxMUuVJDpSOucrUgmGfQIdn0thWbUs8EeUY7id5h2efQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m4B38L/1";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5ED606A337
	for <linux-rt-devel@lists.linux.dev>; Sun,  6 Dec 2026 09:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC5ED606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m4B38L/1
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1283796a91.0
        for <linux-rt-devel@lists.linux.dev>; Sun, 06 Dec 2026 01:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549028; x=1797153828; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q0zlHM8uTs4DlzEmG3c5PizBI4mww0puRugCkBHvIBQ=;
        b=m4B38L/1H8mEmtnintHR9wmFmWXk+DtzIoXYvRoY6c1M0wwDjI3dqGb2ObxSqaI89w
         Sv0lajjpuAaHZJhMlSOfOG69l2eu52LkXY47MDNvjQ5dy4L7XRRLopFJ51Wme+pN1iQR
         +h1TSQoDY5e2/yuLLWdMrYjzHDfp4lcUEheJJjN68FHkoTkFKSMUeGlgPCDzbyUkE9yy
         3PXwti9XoAgjiCiYpu5QDy/F7tfx9oAkobOGHOHlS2/SLDF9OGsxi0WqtDTyjC5DaVTg
         tDltufGdWJ+hBWIg6YP9XgPeGWUt4qD82zMeIOLziOlp35sWMYq1BsTh7A25bAQAVPQZ
         JlWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549028; x=1797153828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q0zlHM8uTs4DlzEmG3c5PizBI4mww0puRugCkBHvIBQ=;
        b=BLtfKa98ML7jqgEXBi9cVd6iKFzmfIAvgn2dynjc4sjbpjykSJ8yOhmJOGYuAX/ZDQ
         UqDAVGX572jCweKJa7drxuBfokr8tuHGz8lZYROE/2OBR8gtbsalxv2mbsrugVuiTJa2
         wp1jN2wlnenCe9pDwlOz17oe7MbYnVn1pbM/ySOIVlXpbqsRvIp3WtZTZVHt8DfyIq0l
         Daq/M2g6RUGmS17h9rCNyHDAdIdYqU2A+zal4mjYI7oYQwpNwqSXPfGR51taWZb+mbaA
         ESVrD7xTL+1XBmTbnn1ZT/k67biuK6pZb/wy8/suqihBPlbydhrENR80OhhMU4DZMsE+
         l7ZA==
X-Forwarded-Encrypted: i=1; AL+hErFHq+CxmKr01Wxzt/UKCTDVXLlCnV3RqGpRjnaa4u6iunv/4o25cC8BqpJP8KUZbiifZx19BUSxmAfgxd2lkw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHS05d/qIC8iNFFsC+iXJaWvLAJM22ioG4BBWsfAZNyoNvNnzPt
	2WtirMDZd1MG0UUOagh4Lniwe/TNcTIYI/HQpRDV/WJGSWMdGl0MfMbA
X-Gm-Gg: AZFdTZfXozQ34pjsdpEPFAbNmeCPxWyFjoaUGiSmVfxKTiiXzHTwNRrM0LJidO69gfH
	gPh3bWK7IvZHl1Ugo0DbaIp1vefqOP2xN1g9bqiWqDWNAJnRkq2Nla7Hl00YeivpLzPuLkJgDDP
	8Ufm5KtQk0ISVB5YbCjhi6QvFHPyvo9iCvENDQXrKlndmp5nwuwu6A4N9BEj1McX5V72uRtPjIj
	iJEaPdBB63c9A4mzSQldHXffCwexBgqWTWHyefxu98LD36cyDzj5bwZnjCbF3TYISDg2J/alNSv
	I4eexyJBGJimU2Lps/ezZJ/PvQp3R+i1SLvrM5QJCkAc6+Qjk3MqhPvezJtm+4YuGGMK6BsoMrm
	3IFnGlp0A6T6cj7QBryGOoOflJsAhjyLxWcWhzpiWO74o5+RDDJfQcwfbtBvn3oGnh6MBxaSYcx
	zLLn5cbm0WGcfdjlryjaZ/O5+1jCjFbkhVSxxSizAx7+An8ZlfPgWp3DKpQUH7ppPwpt6DVJVmv
	wwfkQrAxCmwEBv6Un6763KGikEK3J3L+5yjiA7rL0hNhqumJ6Y0YM8kWynsoamlw3bQw1lFBwN4
	pR7R4kwB85WCaV579K/57niemOUzlunEW0RsQGXqP5dsnI9P9vBVfGjxQwLcApwP9bpPpCCnkKc
	6FADVAoow09Wm6KyTMdx/vDyd5/NQZzJteM+EEdP/p/E3ZqlRUu3ALX6AKg40Li76+HiFPkDKw1
	7B8w==
X-Received: by 2002:a17:90b:53c3:b0:3b0:9a1b:b709 with SMTP id 98e67ed59e1d1-3b5e06de08bmr6729898a91.54.1796549028272;
        Sun, 06 Dec 2026 01:23:48 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm4475512a91.3.2026.12.06.01.23.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:23:47 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Rosen Penev <rosenp@gmail.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Rob Herring <robh@kernel.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Ralph Sennhauser <ralph.sennhauser@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v3 1/5] gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too
Date: Sun,  6 Dec 2026 01:23:37 -0800
Message-ID: <20261206092341.951083-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206092341.951083-1-rosenp@gmail.com>
References: <20261206092341.951083-1-rosenp@gmail.com>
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
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/gpio/gpio-mvebu.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 6c2bcc5d749c..ab350c8686e3 100644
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
@@ -1163,7 +1163,29 @@ static int mvebu_gpio_probe_raw(struct platform_device *pdev,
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

