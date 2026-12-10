Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888695;
	b=0ajX0R7cK5/cyYv0f8UJuGTYBHJq6HqGWDAj/bFzAOV8rPM5eOiHNamLbAz+b0xChCev
	 YELW+2yZTEAzIo3qzM5Mv2V8X6h1ale9m3n8/y9jVdUH1D6nnkMWcVT8SMCBt4xCtOVvP
	 DHGAQzY+TS56a/JfwYg26xXbBajC00PsBIRw52DFUXpPfrzB7zDUKxFYooII0qcBsoYCp
	 I98gDYxBi+Yoff3FqzH8YjVs6k3Yo9dYHf1cSRXoypQha+HFcHdPulOs2tD5CdWG9QfG2
	 UxU9+rxGvZe1D2vB+2ENS4LXzJFr97yXQbeHaXZl7PJEun8wCbbYOmrL2TSnSqWUjyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aiypjWXOJCoNrxJaXyM2mKMzrNE4aJhTaCgP03f2R8A=;
	b=cP4ARADhIP0TbvhjJNHgoGf1Npimmos3AUiapMe+F8iHt53yRmDYGiUDVgXmY+DT53Nb
	 0F2BeMgNV+NngZqySZ2buWquP1m5ute2NhfzKj3x0cn8nUg3ADvRj7pAS4+05LtPDn2lf
	 XGq0l6wcar9qRrGNwyBNPotPnOzFOY0SYNNEhOrwnFRz8R+R+wsehc/mRzxk12br4sDqw
	 CcHURC5zq13kxv/wB9/kIhgpJ5FhytAXCBWeGgjqY20cZqyuVesaDOuassHor2WbyziMT
	 dixuN8T/LF/myDL8RI9UXPkOAb/dfPPeaEDxEwAUY/P6O1YW/KPx+bVdb7uGxXncvNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zgtiID7/";
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532DE606A323
	for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 07:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 532DE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgtiID7/
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b532dd0fb2so48625a91.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 23:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796888694; x=1797493494; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aiypjWXOJCoNrxJaXyM2mKMzrNE4aJhTaCgP03f2R8A=;
        b=zgtiID7/derOODNkPYYWfv7XrcOa57c3JPiubkIMqPsRE8TI8JYneVqeQ4i/D6/hdM
         0TnVO8s9iYVlyLngGQ8UDIZJJ8S/5eAaAzCz+aqM/fYcISNFvwfwQ2UgDXBw3dHgbz6u
         LYtug2gWtxgqz+FOMQ8lpy/9fz5NX8ATJYD5g0i/ooxJ8kAcild6oaU1yXIZdr6LgsEH
         RGYNcM60IfEcL/SdZs5Nu5OWrKvAGHP8eNP4ejzCRr1QJv0BoKw/6tJPpkifQbBoovER
         TrcUQs6gjppwkn8dgCGOyYuTXV/ranKjxvjxOET+hxdE+RkbBWtXgusxIj88pnYLpDId
         kCCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888694; x=1797493494;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aiypjWXOJCoNrxJaXyM2mKMzrNE4aJhTaCgP03f2R8A=;
        b=M8Cu/EeybX1yDaLiuHja//98W1kiU7D6T3e5tD/24vG9bJAKJy+0sB9PcBTi4j8EKT
         fjtDhtJqEvf4zqqQyfkJeZOpvTOnmWvNRp5xVXAbIUq2olw895J/e/MgEQjr2KVIu2U/
         W1oJnmj9TFzPULS9GTInDTy3eLUHM7WWkaE9ls9F6ETtxkBw3vJ4bhg4FcT2AGPjniLM
         8FQ4y3drvzbDsSbb6OHbP4hNIwm7KhIVAFjo3hCjRkvF708kpUAAlZNdIswwPGC68dlt
         7JwqP+XICY2MXthee7uU1HYKhhfZNmsoBKqh6XIhVRWmR2F3T7yeNp1l0sJ3RC1daGVN
         rFZQ==
X-Forwarded-Encrypted: i=1; AL+hErGm8O8lbsRGempOAwUfBV/6PSTRUYe6f5m8fbpgqVdjDBmGHwW6WVkzkDyezDgn7h5AWcqa1htak+AM/qWBnQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFyAZ9av5smlftrn/rEOuC7k9smqkXagwdMlFoS96+NYA7dl3D1
	tYrPWECL+pd/tOsG3mYBtYy2IOWgw1gyL5KABHtE6OAQbIbMWofhOO9G
X-Gm-Gg: AZFdTZf1D6LodjEhM37/bCcyuoZLzksap/N8ViXfIgON+hgW1TXU0uu0eQTUM7NEiwy
	gGg+mFtCWwDnb8mf2o+PfzdWLsOzcBlZJcwRG89FeWwh61E9Nmkh2FfGFjoDsDjWzC6HXrTWHDO
	l6AcoF/HypAX03XKn6bScwN6a3ILHNj/V7DQ4n6aW+j2fZTuLjdYQtIsCkPfNMzyjtElv8nBdWc
	ydwE/QfEJrbuM8NXXJzlUzWswg1JymrdXaB8UK8u8kl8abek2Tng214/Fz/LLEFDmpC+1R1QBJJ
	0w51lpXlEPTVD4EhQyICGMHREFhMjjs2jfiaETfwPAhtYiK5OIFv/47Fgk0WEIa2a5Z12bAHJ2d
	GqIWq2XrgBkgoeMZ5H3c62Bra494Jlz2zovVyEgftDmstryxmJltemUmHYWwduApTDLRbhfx8ks
	jQmxz+H4Ez4xz5XAFwRixkKAoiTn1SD9vB4NpK0kbhXy69YZwcB+4/Jq8BNbOJYwKMEMDO+rr3Q
	nZL4/0T7dD7eWP2mb4IixS4DCTJtupCxQXEOk8Mv0WzHVSzHPNSngOSUuTNj012O6MGFgTw3y6R
	mJVMYou6FIumzueGQQu8t6bqk4z/OLTxubNFJeJrT6X6enGk5SxnqkZcPFVa6GyNjXFt0jS3NMH
	20kVXXn7vEvnnkfVNo/M=
X-Received: by 2002:a17:90b:53c7:b0:3ae:6fda:78b1 with SMTP id 98e67ed59e1d1-3b86f72739fmr4981436a91.43.1796888693354;
        Wed, 09 Dec 2026 23:44:53 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-18-166-118-38.ap-east-1.compute.amazonaws.com. [18.166.118.38])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc2760e3sm3369970b3a.38.2026.12.09.23.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:44:53 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Lee Jones <lee@kernel.org>,
	linux-kernel@vger.kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	mfd@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2] mfd: airoha: Add EN7581 GPIO system controller driver
Date: Thu, 10 Dec 2026 15:44:42 +0800
Message-ID: <20261210074442.386124-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209124817.322096-1-shanshanzhang711@gmail.com>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The EN7581 GPIO system controller is described as a generic syscon.
The pinctrl and PWM children fetch their shared regmap from the parent
DT node. Child probe order therefore determines which driver creates
the regmap.

The pinctrl driver calls device_node_to_regmap() on its parent node.
The IRQ core holds the raw interrupt descriptor lock and then calls
the GPIO irq_chip callbacks. Those callbacks use regmap update, clear
and write helpers, so the access path is:

  raw desc->lock
    -> airoha_irq_unmask()/airoha_irq_mask()/airoha_irq_ack()
      -> regmap helpers
        -> generic syscon regmap lock

The pinctrl GPIO IRQ callbacks run in atomic context, but the generic
syscon regmap uses a sleeping lock under PREEMPT_RT. Creating the raw
regmap only in the pinctrl probe is not robust: any child can create
the generic regmap first, in which case
of_syscon_register_regmap() fails with -EEXIST.

Add a dedicated provider driver and register a raw-spinlock regmap
before the pinctrl and PWM platform drivers probe. Force its probe to
be synchronous and select it from the EN7581 pinctrl so disabling the
provider cannot silently restore the broken generic map. Restrict the
driver to ARM64 Airoha platforms to avoid enabling it for unrelated
32-bit Airoha SoCs.

Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
Suggested-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Select MFD_AIROHA_EN7581 from PINCTRL_AIROHA_AN7581 so disabling the
  provider cannot leave the generic sleeping syscon regmap in place.
- Force the provider probe to run synchronously to close the async probe
  race with children that may create a generic regmap.
- Restrict the EN7581-only provider to ARM64 Airoha platforms instead of
  defaulting it on every ARCH_AIROHA build, including 32-bit EN7523.
- Correct the consumer list to the pinctrl and PWM children and remove
  the inaccurate MDIO claim.
- Drop linux/mod_devicetable.h; linux/platform_device.h already provides
  of_device_id.
- Capitalize the patch subject per the MFD subtree convention.

Keep the sysctl provider under drivers/mfd for now. The parent binding is
an MFD/simple-mfd device and drivers/mfd/syscon.c is a precedent for a
regmap provider in this directory. A move to drivers/soc/airoha/ can be
discussed separately if the maintainers prefer it.

Leave support for other Airoha SoCs out of this EN7581-specific fix.

Link: https://lore.kernel.org/all/20261209124817.322096-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/sashiko-outbox-258771@kernel.org/
Link: https://lore.kernel.org/all/axnG1S3C390grrCm@monoceros/
---
 drivers/mfd/Kconfig                     | 12 ++++
 drivers/mfd/Makefile                    |  1 +
 drivers/mfd/airoha-en7581-gpio-sysctl.c | 84 +++++++++++++++++++++++++
 drivers/pinctrl/airoha/Kconfig          |  1 +
 4 files changed, 98 insertions(+)
 create mode 100644 drivers/mfd/airoha-en7581-gpio-sysctl.c

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 87ed55c155f0..411501640c8c 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -11,6 +11,18 @@ config MFD_CORE
 	select IRQ_DOMAIN
 	default n
 
+config MFD_AIROHA_EN7581
+	bool "Airoha EN7581 GPIO system controller"
+	depends on OF && ((ARM64 && ARCH_AIROHA) || COMPILE_TEST)
+	select MFD_SYSCON
+	select REGMAP_MMIO
+	default ARM64 && ARCH_AIROHA
+	help
+	  Register the EN7581 GPIO system controller as a regmap provider
+	  before the pinctrl and PWM child drivers probe. The shared regmap
+	  uses a raw spinlock so it can also be reached from GPIO interrupt
+	  callbacks on PREEMPT_RT kernels.
+
 config MFD_CS5535
 	tristate "AMD CS5535 and CS5536 southbridge core functions"
 	select MFD_CORE
diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
index f8101d2a9ce9..9579d0bd720f 100644
--- a/drivers/mfd/Makefile
+++ b/drivers/mfd/Makefile
@@ -8,6 +8,7 @@ obj-$(CONFIG_MFD_88PM860X)	+= 88pm860x.o
 obj-$(CONFIG_MFD_88PM800)	+= 88pm800.o 88pm80x.o
 obj-$(CONFIG_MFD_88PM805)	+= 88pm805.o 88pm80x.o
 obj-$(CONFIG_MFD_88PM886_PMIC)	+= 88pm886.o
+obj-$(CONFIG_MFD_AIROHA_EN7581)	+= airoha-en7581-gpio-sysctl.o
 obj-$(CONFIG_MFD_ACT8945A)	+= act8945a.o
 obj-$(CONFIG_MFD_SM501)		+= sm501.o
 obj-$(CONFIG_ARCH_BCM2835)	+= bcm2835-pm.o
diff --git a/drivers/mfd/airoha-en7581-gpio-sysctl.c b/drivers/mfd/airoha-en7581-gpio-sysctl.c
new file mode 100644
index 000000000000..4ed717bacfb4
--- /dev/null
+++ b/drivers/mfd/airoha-en7581-gpio-sysctl.c
@@ -0,0 +1,84 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Airoha EN7581 GPIO system controller
+ *
+ * Copyright (C) 2026 ShanShanZhang <shanshanzhang711@gmail.com>
+ */
+
+#include <linux/init.h>
+#include <linux/io.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/resource.h>
+
+#define AIROHA_EN7581_GPIO_SYSCTL_SIZE	0xc0
+
+static const struct regmap_config airoha_en7581_regmap_base_config = {
+	.name = "airoha-gpio-sysctl",
+	.reg_bits = 32,
+	.reg_stride = 4,
+	.val_bits = 32,
+	.max_register = AIROHA_EN7581_GPIO_SYSCTL_SIZE - 4,
+	.fast_io = true,
+	.use_raw_spinlock = true,
+};
+
+static int airoha_en7581_gpio_sysctl_probe(struct platform_device *pdev)
+{
+	const struct resource *res;
+	struct regmap *regmap;
+	void __iomem *base;
+
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	base = devm_ioremap_resource(&pdev->dev, res);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	if (resource_size(res) != AIROHA_EN7581_GPIO_SYSCTL_SIZE)
+		return -EINVAL;
+
+	regmap = devm_regmap_init_mmio(&pdev->dev, base,
+				       &airoha_en7581_regmap_base_config);
+	if (IS_ERR(regmap))
+		return PTR_ERR(regmap);
+
+	/*
+	 * The pinctrl and PWM children fetch the parent regmap. Registering
+	 * it here makes the lock type independent of child probe order and
+	 * lets the GPIO interrupt callbacks run on PREEMPT_RT.
+	 */
+	return of_syscon_register_regmap(pdev->dev.of_node, regmap);
+}
+
+static const struct of_device_id airoha_en7581_gpio_sysctl_of_match[] = {
+	{ .compatible = "airoha,en7581-gpio-sysctl" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, airoha_en7581_gpio_sysctl_of_match);
+
+static struct platform_driver airoha_en7581_gpio_sysctl_driver = {
+	.probe = airoha_en7581_gpio_sysctl_probe,
+	.driver = {
+		.name = "airoha-en7581-gpio-sysctl",
+		.probe_type = PROBE_FORCE_SYNCHRONOUS,
+		.of_match_table = airoha_en7581_gpio_sysctl_of_match,
+		.suppress_bind_attrs = true,
+	},
+};
+
+static int __init airoha_en7581_gpio_sysctl_init(void)
+{
+	return platform_driver_register(&airoha_en7581_gpio_sysctl_driver);
+}
+subsys_initcall(airoha_en7581_gpio_sysctl_init);
+
+/*
+ * Register before the pinctrl and PWM platform drivers probe. The forced
+ * synchronous probe type keeps the provider ahead of any child that can
+ * create a generic regmap for the same node.
+ */
+MODULE_DESCRIPTION("Airoha EN7581 GPIO system controller");
+MODULE_AUTHOR("ShanShanZhang <shanshanzhang711@gmail.com>");
+MODULE_LICENSE("GPL");
diff --git a/drivers/pinctrl/airoha/Kconfig b/drivers/pinctrl/airoha/Kconfig
index 0f0986c81219..51e62707c41e 100644
--- a/drivers/pinctrl/airoha/Kconfig
+++ b/drivers/pinctrl/airoha/Kconfig
@@ -34,6 +34,7 @@ config PINCTRL_AIROHA_AN7581
 	tristate "AN7581 pinctrl"
 	depends on ARM64 || COMPILE_TEST
 	depends on PINCTRL_AIROHA
+	select MFD_AIROHA_EN7581
 	help
 	  Say yes here to support pin controller and gpio driver
 	  on Airoha AN7581, AN7566, AN7551 and other compatible SoCs.
-- 
2.43.0

