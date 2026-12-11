Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966262;
	b=aKfqiGzclaHGFGLbDtPCOZTILIIDKa6k28ecgP1oVFobcXOODA/+wrJc52chKNY1Edc3
	 bfOWlgmIIg7oUJxycCQ7xcjMHBxn97Z8mJjNLM5i4/pVu4UpgPQcMSJvrDk4ABI1N387U
	 JNHGZE7yGhPveTvHaL1zF2kemCuW6QH1S9seJmaMUe/I6Yot8jCdajEzYi9q43w3ieV5i
	 WFTWIQC2Tbtt6BY06+UYIzq5btqEtxxxaLbDDiyq1GxLhaOqCrVhExpgQ48Xs8chZrv6/
	 6baV4j+rFBW8hsXss9Dz79P5orPC31fwRwbI6Xv+H0qAy03l33VJS7cwRjJJvfq9LKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rLeMlzLUyH1B0BgIZOnGAvIKwFQpe46q6zRlnLQ0cXM=;
	b=5Qy2oT87I2ncDBAjH32lg8Vbjz1SZ3kUtEyzpvyxTiH0T5IVLEDrLZimLvdPSk2w/2ME
	 hJqrjlCRQk3fI4NTqxWeMdR6RsTyEa9V7OCzFTvv7+Y7PigU8QtG1zfXCqXB9mX5oVFzQ
	 pZNg4OZnog097ueaaS6d7UpGw5M01gJgNG+oozPd6339H8XsnIfaXBb83TXJz+cjPs3Ez
	 WMbQ5DwKmuPKjMpajFQN+Y7qKtbopLzaV1wm9IWVs6g9y2J81AxrcSqu9Y8R6b+1oo1cM
	 kuKjfbmPEsX/sAoWwFqgMX9WfMpEPtBalBKuzmcJ/k6lMq0At3ym1bQxouACZJXj6Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gs9E1V6x;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC2A606A31D
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 05:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC2A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gs9E1V6x
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-387362aa672so136950eec.0
        for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 21:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796966262; x=1797571062; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rLeMlzLUyH1B0BgIZOnGAvIKwFQpe46q6zRlnLQ0cXM=;
        b=Gs9E1V6xOucOqboEjwWtNPVJMZZR2r237ixmRKIGvms7GyFF277OmBqrv0JjhzuXZT
         ron1G9tlzJgmjq49mgzr16r7+y4JmRYTSV3Qb00rDoasnMloPP61FZdOXtVxIeKfJwH4
         C8CFArJsr0VcZiPAgGJLZlz4LBQ2Sea2hzFvzDsXjQewptW733b8i5sjwR+MW5t9lmQJ
         YnrJ7SDt5ekBLcQubPPlKxE4O6KtYpqa8eYw1/Cktc1Cif7a4NEgzHX5JQdC/+ydEnEu
         uERPXEp/dxe8A23T4Chu8QPC80rsPhk8GQ8jLKdIbAgB4sxOuKXTV7icn53vLxz9/h4q
         CKwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966262; x=1797571062;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rLeMlzLUyH1B0BgIZOnGAvIKwFQpe46q6zRlnLQ0cXM=;
        b=ek+6xfWxEXs8GIUWbG9Vz0CqcO+WQce9C+rZxusBoclprDnXsdw/oRii27UvRGK5Aj
         2kJMxoSbHgwjUgcxR++ca8WprFqcjDiSryxUjf10wmdtHcTP9GHhsCE3tf3HpB5XmZ3w
         H/5qd1O66cslUlLHSPGw04lD70VyQfVVGsgiQQ0bFfNoY9ciO5xaCw8h/IjLCUPw9wx1
         BqqTeyBTbK4WtVYKrTnyS0VkJWO+RqKah1jdF3fGPm2rXUufY9nSr+vqBH42JgrzE2iu
         LyKupp9ANG53LIQMraNfR5xG6Fbdb3AmgaCZn5Ko88eI44heuzzoFI+3Bhh1B9fRO0p3
         u5pQ==
X-Forwarded-Encrypted: i=1; AL+hErHXiLUFEL0gA4TV1N4Kib7YH24Cke6WFqA8jQyHAx4jrezu8NkT1+qgKRjfDmNEm4AdwD+ElqJ9aYlpxvdolA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+1RGNznqdVP+co0gIXY+p9qmMlguGYBtTX6eld/ghp72V9vrE/
	3NI74PEsDrQawaHEbjL7aXMMTI8WkVibGyjxj1YaOzoM9qa9gefBY5ll
X-Gm-Gg: AZFdTZeZv0ijgadBEWfZHTiifkcpXoBG2WOEaxOfahFwJliAJ/oAM0i6sRe3cLpkSQE
	7ME8BZRboueTnQmxuDntOwgO6J3JDkYWjnkL+rf7Z1nKKTa6fj8GT92kT61u92/ih+jGWi2q12M
	CSUzxyeelh4k59ZR+b4CraNtDs58H+qOkF2v/lPUxqByYbBtLAugfrLSCnOE80RXVCv6ojklsOy
	kMbG5sQcC2ZDchGHuXKhM/k8Jncly075aX2Kb+FA12cYF2QGiurBS3aBLpvJ/NEvfOUy+B5o8bA
	mixOQQOf1dLf5sT8hxaG2/x45x9sPlxqgLJBz+TcZzXEuLcq2iFWoakii/cbwkEr1P1GxcC5xNb
	qnmPR0V3vD4v2cTxCTUVRYZqnSgGTOqodanxmUQ/q5tB3sgDbaIqFmqwxdV9rPx7eiEN5l/vXuu
	Pir6h665pNnTq7pt4iY809eWkugUoDCnMc9vIubrDbvIQvfHD/ISBuO1SViqQI600mGiYl596d7
	3VBffHCP0vklnoyDnYh8kgge182Lvaa6snIVLaCbf7CMyXXIDBBS0Nge2XrPQjwcofNWRVJsKmg
	mrrMxFMnRvJ/1fPCn9m5XFGDAzyDLnWF+s9+eLT8SpHyAdCjmT6IGUtZ35Q9b0bRmo9eB7vKWK+
	XmPk9wCBHNZu2kq43dynkbsF8W7W/eA==
X-Received: by 2002:a05:701b:4203:20b0:1b5:49da:b969 with SMTP id a92af1059eb24-1b614e06fbbmr1445234c88.36.1796966261451;
        Thu, 10 Dec 2026 21:17:41 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-46-137-213-216.ap-southeast-1.compute.amazonaws.com. [46.137.213.216])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941210sm2221900c88.2.2026.12.10.21.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:17:41 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	linux-kernel@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodms.org>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	stable@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller provider
Date: Fri, 11 Dec 2026 13:17:29 +0800
Message-ID: <20261211051729.542007-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210074442.386124-1-shanshanzhang711@gmail.com>
References: <20261210074442.386124-1-shanshanzhang711@gmail.com>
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

Add a dedicated SoC provider driver and register a raw-spinlock regmap
before the pinctrl and PWM platform drivers probe. Force its probe to
be synchronous and select it from the EN7581 pinctrl so disabling the
provider cannot silently restore the broken generic map. Restrict the
driver to ARM64 Airoha platforms to avoid enabling it for unrelated
32-bit Airoha SoCs.

Keep the generic syscon DT ABI by accepting any reg window of at least
one 32-bit register and deriving max_register from its actual size
instead of requiring exactly 0xc0 bytes.

Cc: stable@vger.kernel.org
Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
Suggested-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v3:
- Accept DT reg windows other than 0xc0 bytes and derive max_register
  from the actual resource size.
- Move the regmap-only provider to drivers/soc/airoha/.
- Add HAS_IOMEM to the selected EN7581 pinctrl dependency.
- Include linux/ioport.h directly.

Link: https://lore.kernel.org/all/20261210074442.386124-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/sashiko-outbox-260471@kernel.org/
---
 drivers/pinctrl/airoha/Kconfig                |  2 +
 drivers/soc/Kconfig                           |  1 +
 drivers/soc/Makefile                          |  1 +
 drivers/soc/airoha/Kconfig                    | 13 +++
 drivers/soc/airoha/Makefile                   |  3 +
 .../soc/airoha/airoha-en7581-gpio-sysctl.c    | 87 +++++++++++++++++++
 6 files changed, 107 insertions(+)
 create mode 100644 drivers/soc/airoha/Kconfig
 create mode 100644 drivers/soc/airoha/Makefile
 create mode 100644 drivers/soc/airoha/airoha-en7581-gpio-sysctl.c

diff --git a/drivers/pinctrl/airoha/Kconfig b/drivers/pinctrl/airoha/Kconfig
index 0f0986c81219..172678e65d9f 100644
--- a/drivers/pinctrl/airoha/Kconfig
+++ b/drivers/pinctrl/airoha/Kconfig
@@ -33,7 +33,9 @@ config PINCTRL_AIROHA_AN7563
 config PINCTRL_AIROHA_AN7581
 	tristate "AN7581 pinctrl"
 	depends on ARM64 || COMPILE_TEST
+	depends on HAS_IOMEM
 	depends on PINCTRL_AIROHA
+	select AIROHA_EN7581_SYSCTL
 	help
 	  Say yes here to support pin controller and gpio driver
 	  on Airoha AN7581, AN7566, AN7551 and other compatible SoCs.
diff --git a/drivers/soc/Kconfig b/drivers/soc/Kconfig
index 483cbdcae153..5bf95fb61972 100644
--- a/drivers/soc/Kconfig
+++ b/drivers/soc/Kconfig
@@ -2,6 +2,7 @@
 menu "SOC (System On Chip) specific Drivers"
 
 source "drivers/soc/amlogic/Kconfig"
+source "drivers/soc/airoha/Kconfig"
 source "drivers/soc/apple/Kconfig"
 source "drivers/soc/aspeed/Kconfig"
 source "drivers/soc/atmel/Kconfig"
diff --git a/drivers/soc/Makefile b/drivers/soc/Makefile
index 5a3efd68355c..af315899dfed 100644
--- a/drivers/soc/Makefile
+++ b/drivers/soc/Makefile
@@ -4,6 +4,7 @@
 #
 
 obj-y				+= apple/
+obj-y				+= airoha/
 obj-y				+= aspeed/
 obj-$(CONFIG_ARCH_AT91)		+= atmel/
 obj-y				+= bcm/
diff --git a/drivers/soc/airoha/Kconfig b/drivers/soc/airoha/Kconfig
new file mode 100644
index 000000000000..587f805026fa
--- /dev/null
+++ b/drivers/soc/airoha/Kconfig
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+config AIROHA_EN7581_SYSCTL
+	bool "Airoha EN7581 GPIO system controller"
+	depends on OF && HAS_IOMEM && ((ARM64 && ARCH_AIROHA) || COMPILE_TEST)
+	select MFD_SYSCON
+	select REGMAP_MMIO
+	default ARM64 && ARCH_AIROHA
+	help
+	  Register the EN7581 GPIO system controller as a regmap provider
+	  before the pinctrl and PWM child drivers probe. The shared regmap
+	  uses a raw spinlock so it can also be reached from GPIO interrupt
+	  callbacks on PREEMPT_RT kernels.
diff --git a/drivers/soc/airoha/Makefile b/drivers/soc/airoha/Makefile
new file mode 100644
index 000000000000..2173aa01d0ff
--- /dev/null
+++ b/drivers/soc/airoha/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0
+
+obj-$(CONFIG_AIROHA_EN7581_SYSCTL) += airoha-en7581-gpio-sysctl.o
diff --git a/drivers/soc/airoha/airoha-en7581-gpio-sysctl.c b/drivers/soc/airoha/airoha-en7581-gpio-sysctl.c
new file mode 100644
index 000000000000..0223d2c28b3e
--- /dev/null
+++ b/drivers/soc/airoha/airoha-en7581-gpio-sysctl.c
@@ -0,0 +1,87 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Airoha EN7581 GPIO system controller
+ *
+ * Copyright (C) 2026 ShanShanZhang <shanshanzhang711@gmail.com>
+ */
+
+#include <linux/init.h>
+#include <linux/io.h>
+#include <linux/ioport.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+static int airoha_en7581_gpio_sysctl_probe(struct platform_device *pdev)
+{
+	const struct resource *res;
+	struct regmap *regmap;
+	void __iomem *base;
+	resource_size_t size;
+
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res)
+		return -EINVAL;
+
+	size = resource_size(res);
+	if (size < sizeof(u32))
+		return -EINVAL;
+
+	base = devm_ioremap_resource(&pdev->dev, res);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	const struct regmap_config config = {
+		.name = "airoha-gpio-sysctl",
+		.reg_bits = 32,
+		.reg_stride = 4,
+		.val_bits = 32,
+		.max_register = size - sizeof(u32),
+		.max_register_is_0 = size == sizeof(u32),
+		.fast_io = true,
+		.use_raw_spinlock = true,
+	};
+
+	regmap = devm_regmap_init_mmio(&pdev->dev, base, &config);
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
+/*
+ * Register before the pinctrl and PWM platform drivers probe. The forced
+ * synchronous probe type keeps the provider ahead of any child that can
+ * create a generic regmap for the same node.
+ */
+static int __init airoha_en7581_gpio_sysctl_init(void)
+{
+	return platform_driver_register(&airoha_en7581_gpio_sysctl_driver);
+}
+subsys_initcall(airoha_en7581_gpio_sysctl_init);
+
+MODULE_DESCRIPTION("Airoha EN7581 GPIO system controller");
+MODULE_AUTHOR("ShanShanZhang <shanshanzhang711@gmail.com>");
+MODULE_LICENSE("GPL");
-- 
2.43.0

