Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820511;
	b=hhuQb+XQ9yiccZCgOKeIk8SkR/OrGV7DlndMxhSBzKehjxtQNzgnCEZzJYjRRE0QwAmL
	 rsdg8sYASZnhHmJV5vjfivGtpL9KpWMZ5Bfv7E/jF1J89zbz2BarksLB5Zd0M+XJckQNV
	 w3/AUlx2YqsN4I/6zVK0CfSoz98oGqYsKzcZLFe73QWDhkUI9Tvj8k1Qad7J8mtkl/Vlj
	 9UJ1vv/XmHvo1zs4JWpkbA8RAURJfflU2Bz8zv5mQwT/r9uXbuQ0Op3SYQGtXn0aUbLwy
	 +5jYRgmt2gJiQqElWSZK2dwQ5TdR0yvHHk/0u8FTzv8SXi5F/Y5g1IQI1YHKis+VxBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1ISXVGIaDaFxP/W/e5R82qqJBI8rKhmiQJamoLcR2XY=;
	b=0pQ3KCHB+fGaoGtTxkp1YCJMmvk+q8dejmfjo85CcmM6CRlyYNFgaCJKDePX11tW35kQ
	 6WJHRmU292nrWfeVKXdAzFVHVyNF7pok1Xooqa0k4l2hIwZxcWQqKFHjQGAkOb2IgEQnC
	 buc2iDi2a2f6bJp6V0GxMX8kvY0r9HuSjlTIpilhE+7qs5B3SZP9il5QBY4nlFAh3ycbe
	 ywhTP085hsEyQwV51FVMB36COJ6Lm03s8HIKx6GYudT+r7/RqOiI4dKixwa4qdf8nthbY
	 RTJu686IyyltgH0FdT6AcDYzhHe5K0eiDXLl2yYLcK07TqtLLd0jutjHmtb96OSHJXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQGptICd;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 697CE606A31D
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 12:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 697CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQGptICd
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso468052a91.2
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 04:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820511; x=1797425311; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1ISXVGIaDaFxP/W/e5R82qqJBI8rKhmiQJamoLcR2XY=;
        b=vQGptICdsE3tw4xFCfAgh4VQ/246tRskqbTmzbV3zaGQexZdcTshjgDpWR6p9QDMO/
         7gmgusnP41ZAm/AYZUdn/SiRtR48J7gBPEbzwSKFcHFiX4j/AbIUlLPOudIBGnHlKuue
         /KczSzeV3Tl0LHUSBTzZAzNDh7kv9O57vaRtzsRfhRaiqSSGNLfogY8CC0makAzsoDC9
         vUI+4ZxcJZKf76vHadNBP+h0aHP9VK23BsJcpVIcIPO7AeCQO0UXHUUmCwkap+CN0867
         s6WGvPWMzO/LJG2q3T2QXjj86wBk3Jy9ffecIHuwM4b+t6aKmx0rGJaJ56PWd1e0vKIE
         2P8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820511; x=1797425311;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ISXVGIaDaFxP/W/e5R82qqJBI8rKhmiQJamoLcR2XY=;
        b=RpDykM+fX6vNr6sLWnr7InQ5O0+VU53vXVq+VyjLhdSYpcFTYgjnzaPt9M7kKPpI4E
         qkeFSwFR4cQtduN7wvh5f07wx2xD2C22bnX9SPZ+yCKeZjFBsg/Qfhd8yOHmVK8XtTlo
         Ssz5acnKe4Dd95Yq58k7Si8dYBl6ZzHmc0oobLXrR8J/AhILf0WWfG8YkPfyzB7r8cfd
         ZKK9ygZkxQyOuSxbly4JF4natu5P830qqM3OzsTExAVUEWZ7M5qR0dnJU4N0BSasYMDh
         go2ZzOWLChScYhCRSPWX+gE3ZB9NsQ6eRnmYawOBPO2oVeSbHxyEYX23tloziSaNYKqK
         /isw==
X-Forwarded-Encrypted: i=1; AL+hErGMUwKCeuN/gx9Nr+JfsUoKYlfKdg1h3lHB7/SM5qXG5rde0O8jqLfhmEKZFXLm1T77BLNGw7AIkYJlE4r6XA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGeE+PtjMhlNNwRCg9U9GXsQioONxxk4FiLdA0E2znzP7KBuDpH
	VFSt68DnLk56KWBC6n7eEoNJRcB8JTaLc/ThVyP3JYiPsZ8mdiFmh/bZdFIwqg==
X-Gm-Gg: AZFdTZe9Bd9KBdUHfROXCw9xy/VNEiQ/i3O9hSUu7R6AxGOP7W5BDtuTYUbqqVRKB1m
	FI/xPQQ33Ss05EU7TcuKfsTe4Mus9llEh2grjS3VB5DP53hzIvXxhZ+CkAKc+ZrQCJGEC4FJnk2
	M+7dIGa9oEIcta34yeJEdiTT24n7M9duMWSwGLCoIAnqno/Q6pwnig0ZC10raJJoJEAMGm9AVdt
	lzxxpCsL8wDzVPK51bvEG+obO6odHAJ+t93zzMIAtPZm/LQDBeOmiR8CQyr0L5/bQ8aSGtJoBfJ
	1GlgZFcWrpPa1YABeRHB8W2OYflFhQycpwSwoV8hTdXmfLSV1tEQA1iExaBEka9bH+0QR1PmMGe
	KDqyRk6zQVWV+WoGLQ6+7+eI7Avg1ASv4bYGY3cnfRKrR8kS/ociHX608QG6CTbNtabnkTyeAT5
	bmUznQNY8PQNX4jAzZp5ebquth5RjnNKgF5LX26+bSKGJrrjXua5MzfsOFZ7H+a+tJ/mUkhstxG
	205M1LFHi3EnN+VZkSfshb+xq7smna3hTGQ1VpXJzG49gwcsqiog5gRdR7eKSOCKatO3qAEyPu+
	08SsZsNVWLvrufEc4m1ywKIudf9wPNT9or0hBuZiWQ==
X-Received: by 2002:a17:90a:51e6:b0:3b3:c675:d923 with SMTP id 98e67ed59e1d1-3b86f3130fbmr2223988a91.28.1796820510661;
        Wed, 09 Dec 2026 04:48:30 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.136.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8845fa45bsm2133808a91.7.2026.12.09.04.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:48:30 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Lee Jones <lee@kernel.org>,
	linux-kernel@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Linus Walleij <linusw@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	mfd@lists.linux.dev,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] mfd: airoha: add EN7581 GPIO system controller driver
Date: Wed,  9 Dec 2026 20:48:17 +0800
Message-ID: <20261209124817.322096-1-shanshanzhang711@gmail.com>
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

The EN7581 GPIO system controller is described as a generic syscon.
The pinctrl, PWM and MDIO children fetch their shared regmap from the
parent DT node. Child probe order therefore determines which driver
creates the regmap.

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
the generic regmap first, in which case of_syscon_register_regmap()
fails with -EEXIST.

Add a dedicated provider driver registered at subsys_initcall level so
it probes before the OF platform children. It creates one MMIO regmap
with .fast_io and .use_raw_spinlock set, publishes it for the parent
node, and lets pinctrl, PWM and MDIO all consume the same atomic-safe
map regardless of probe order.

Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mfd/Kconfig                     | 12 ++++
 drivers/mfd/Makefile                    |  1 +
 drivers/mfd/airoha-en7581-gpio-sysctl.c | 83 +++++++++++++++++++++++++
 3 files changed, 96 insertions(+)
 create mode 100644 drivers/mfd/airoha-en7581-gpio-sysctl.c

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 87ed55c155f0..3db1e379d85d 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -11,6 +11,18 @@ config MFD_CORE
 	select IRQ_DOMAIN
 	default n
 
+config MFD_AIROHA_EN7581
+	bool "Airoha EN7581 GPIO system controller"
+	depends on OF && (ARCH_AIROHA || COMPILE_TEST)
+	select MFD_SYSCON
+	select REGMAP_MMIO
+	default ARCH_AIROHA
+	help
+	  Register the EN7581 GPIO system controller as a regmap provider
+	  before the pinctrl, PWM and MDIO child devices probe. The shared
+	  regmap uses a raw spinlock so it can also be reached from GPIO
+	  interrupt callbacks on PREEMPT_RT kernels.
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
index 000000000000..ce457e49ac5d
--- /dev/null
+++ b/drivers/mfd/airoha-en7581-gpio-sysctl.c
@@ -0,0 +1,83 @@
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
+#include <linux/mod_devicetable.h>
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
+	 * The pinctrl, PWM and MDIO children all fetch the parent regmap.
+	 * Registering it here makes the lock type independent of child probe
+	 * order and lets the GPIO interrupt callbacks run on PREEMPT_RT.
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
+ * Register before OF platform device creation so the parent is probed before
+ * the DT-populated children.
+ */
+MODULE_DESCRIPTION("Airoha EN7581 GPIO system controller");
+MODULE_AUTHOR("ShanShanZhang <shanshanzhang711@gmail.com>");
+MODULE_LICENSE("GPL");
-- 
2.43.0

