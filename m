Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189287;
	b=EJ0idGQ/PwUU7jov4sigqIEUqWQ9EwtBg3PAl8IvgXVB6AgCJvJ5TcuOG0NbX5wE832A
	 I7Mnc2q5l2hY8F9Tv22NRcK0Th7eZxhF7H+9EFAkMj1E1iKo9lBJK7tXBccoHGNfb2+np
	 G88Fq1nUBs/hRy8qzkn9HQnv537Q8kyRgVp63V846MNwl/Ua3Qdl++A+xL6Y2SJ2S6Nnu
	 IFb0Qpq68PqP7kOJNNTpOH69ztUJe2aNpSdu6Dyzr/qE5/9obekAbnjirYws6Tk/wBlby
	 n4ggOiiQg4T5ZWI7dondIGpZWfVjht3DvpVrJBMN+uk0INGd7MNtNJNsqLJWfeI8s/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189287;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=oXjDykTJQqedrSUEUCmm8kf5MsvGWsGnejTSaK6iUsw=;
	b=5W0HqEqquenP65MC39Q3JRu0BUm9y3XfKOfb/uwg8WTSp9RPrR6WMhVTQM3wCgksvtFz
	 geQtxws/8FXGrr9Q3pmfNdN1Uon4PsmcZAjuRuDeSGvpFmYvk+InhLWJTTrSI3y0kTpu8
	 yrPFX2mg3/MK/LYJA9Brc8+qr/UQF34IBHF/du7/OLOWv3dQfqK+W/Qvlxbs746c2HCNX
	 2kCG9OI6jCn16pO1cCIFv4wnSD0VAuHtlxLXj5PN2WlZMnRS0EXTLQHc5UbLdoLG0kVeQ
	 E6KQMAutf1pLR6Sr5VORcpxq4gCfq6wP6iEcoQMQfZc4aIM09B1eaKyG6g8UoL44ZRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=4Ki4mrZ4;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=BlQXgHKA;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B2660A262A
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 19:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B2660A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=4Ki4mrZ4;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=BlQXgHKA
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189276; bh=oXjDykTJQqedrSUEUCmm8kf
	5MsvGWsGnejTSaK6iUsw=; b=4Ki4mrZ44NLaJAPS9+HtELD44KKn/UgMnBj27N/i9Y6YNAPz8C
	l2cEwe+eYAy28P3c+5KShotDclPXnfXVehCQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189276; bh=oXjDykTJQqedrSUEUCmm8kf
	5MsvGWsGnejTSaK6iUsw=; b=BlQXgHKAcUmWyhrELL+WHJoDToDhXL9hbmGtEevzvNLllspr1L
	HyFdcp672M/yoS43dpkXSTuqqVq7F6XoFvuvR9JN2wLdeSsUcEAdDOyE/+OEtSmQdAAqARR1oba
	nHWqOW3Surytb9WnRK0jJ6NOTL7kBBOmwhr1L5OELdhU8rwuvHvUdHAXZ+TV+l6wVF2PW3GzVkx
	NdtwaACrhc1rP01mNbCOTEPjvlYnACJOMHZcJhk82Bkr+6E8+1IWaKSOQBwtushIKzas4LZUYB1
	LuXTn0U/W6MJbzLrYkA6OQC2n9TDDHnanRmzPPeudqk8AOJq/HOHSTh3MRaH+FFLGng==;
Message-Instance: m=1; h=sha256:g6CMAu47LOAJ6Fk5/iHpbSYHTfTaFQE1VC1cIlBK
	LfI=:fCUcb21byZZP22o8e/jeCy89RlVoxhNoFANwRTnibxU=;
DKIM2-Signature: i=1; m=1; t=1797189276; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PHJvc3RlZHRAZ29vZG1pcy5vcmc+,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,
	PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNscmt3bGxt
	c0BrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5v
	cmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lv
	QGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJv
	YmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGJpZ2Vhc3lAbGludXRyb25peC5k
	ZT4=,PGxpbnV4LXJ0LWRldmVsQGxpc3RzLmxpbnV4LmRldj4=,PGFuZHJldytuZXRkZXZAbHVu
	bi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3Jn
	Pg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJu
	ZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtl
	cm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:GNRIvFhVLiM4g2qK9V9qDBDT
	WOWDPPF6bpXy7FzrKRyv5f/L5tQQ9DYk3rvmkNzIwPqYbEfOe2511fa725XOCg==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAA4YLTs=|v2-rsa-20261206:rsa-sha256:e3PhAAe+Dbi9dbJ11nlrklep2Jau
	LB/VYifRQafEh4sF8txzHPSZeyfFPrSqFSiS8zM4Q2TDy3TZ0yAQqGa6vHWx35ZiNM2iug4L
	+dZUkGi4HPEYGg2q8xITQ7XXtMg/TthTrme4JRmvHZG47kBU6DRqp7Hl7lL4f0iF4hjoiSU1
	faqmmW8uWNEkBUrZjdVo8KgMOGczMptYmWaIPkT1OM16vOeb7vur5jLrjkMT7THszjlA6Tis
	dPOjTJsxI8828kGz6ZZed/adWA4FKgOv01y/1mevzrHKPRm4uhP51HECDkFDk48VR5NYttvd
	PxATUvSoagzCFf6JFWyoglw+aQ==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Sun, 13 Dec 2026 22:14:26 +0300
Subject: [PATCH v3 15/16] net: ipa: add hw config describing IPA v2.x
 hardware
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-qcom-ipa2-support-v3-15-1f3397d83fa1@mainlining.org>
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
In-Reply-To: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
 devicetree@vger.kernel.org, Nickolay Goppen <setotau@mainlining.org>, 
 linux-rt-devel@lists.linux.dev, Sireesh Kodali <sireeshkodali1@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189253; l=24744;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=fCUcb21byZZP22o8e/jeCy89RlVoxhNoFANwRTnibxU=;
 b=qxup2cbRODu789hSkvm3UCOFy+x3TSLn+ZMO9LjBCfd571+1QhC3NsEMXLQC5vX05jzUquI1J
 V4BlPhyPoEODnv5dHBBvXMdhze1kjQnOF8Uj0Ov5krpBIerEu/WQsVL
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

Add the config for IPA v2.5 and v2.6L.  IPA v2.5 is found on
msm8996. IPA v2.6L hardware is found on following SoCs: msm8920,
msm8940, msm8952, msm8953, msm8956, msm8976, sdm630, sdm660.  The
configuration is not SoC-specific; the driver changes needed to
support it are:

- Match the new "qcom,msm8996-ipa", "qcom,msm8953-ipa" and
  "qcom,sdm630-ipa" device tree compatibles to the v2.5 and v2.6L
  configuration data.

- Enable the "2x DCMP" clock along with the core clock in COMP_CFG,
  as the vendor stack does (it writes 0x11 rather than 0x01), so
  the IPA clocks match what the modem firmware expects.

- On IPA v2.6L, validate the channel IDs from the configuration data
  against the V2_ENABLED_PIPES register, which reports the number of
  IPA pipes implemented in hardware (the vendor stack reads it to
  obtain its ipa_num_pipes value), instead of trusting them blindly.

- Skip the per-endpoint TX_SUSPEND setup for all IPA versions <=3.0
  (IPA v2.x, like v3.0, has no IRQ_SUSPEND_EN register), while still
  tracking the endpoints and enabling the top-level TX_SUSPEND
  interrupt; extend the SUSPEND interrupt status clear workaround to
  those versions as well.

- Report the v2.x versions in the sysfs "version" attribute
  (including the "2.6L" suffix), and report "MAP" (plain MAP header,
  no checksum offload) from the rx_offload/tx_offload attributes for
  v2.x endpoints configured without checksum offload; reporting
  MAPv4 there would make the modem stack build an rmnet link that
  does not match the modem's data format.

- The v2.x endpoints use plain QMAP (MAP header only, no checksum
  offload) in both directions.  The uplink status endpoint must be
  the AP LAN consumer: v2.x firmware asserts "Unsupported" in
  ipa_dl_prdcr_status_gen_proc on the first uplink packet if it is
  MODEM_AP_RX as the v3.x data sets it.  AP_MODEM_RX parses the
  prepended statuses, which is also what makes the tag-process
  status packets (IPA_COOKIE) recognizable.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 .../ABI/testing/sysfs-devices-platform-soc-ipa     |  11 +-
 drivers/net/ipa/Makefile                           |   2 +-
 drivers/net/ipa/data/ipa_data-v2.5.c               | 247 +++++++++++++++++++++
 drivers/net/ipa/data/ipa_data-v2.6L.c              | 246 ++++++++++++++++++++
 drivers/net/ipa/ipa_data.h                         |   2 +
 drivers/net/ipa/ipa_interrupt.c                    |  33 +--
 drivers/net/ipa/ipa_main.c                         |  54 ++++-
 drivers/net/ipa/ipa_sysfs.c                        |  28 ++-
 8 files changed, 600 insertions(+), 23 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-devices-platform-soc-ipa b/Documentation/ABI/testing/sysfs-devices-platform-soc-ipa
index 3b3bae2369d4..16aa8f35b721 100644
--- a/Documentation/ABI/testing/sysfs-devices-platform-soc-ipa
+++ b/Documentation/ABI/testing/sysfs-devices-platform-soc-ipa
@@ -15,7 +15,8 @@ Contact:	Alex Elder <elder@kernel.org>
 Description:
 		The .../XXXXXXX.ipa/version file contains the IPA hardware
 		version, as a period-separated set of two or three integers
-		(e.g., "3.5.1" or "4.2").
+		(e.g., "3.5.1" or "4.2").  IPA v2.6L hardware reports the
+		version as "2.6L", with an "L" suffix.
 
 What:		.../XXXXXXX.ipa/feature/
 Date:		June 2021
@@ -34,7 +35,9 @@ Description:
 		The .../XXXXXXX.ipa/feature/rx_offload file contains a
 		string indicating the type of receive checksum offload
 		that is supported by the hardware.  The possible values
-		are "MAPv4" or "MAPv5".
+		are "MAP", "MAPv4", or "MAPv5".  "MAP" indicates that
+		the hardware uses the plain MAP header with no checksum
+		offload.
 
 What:		.../XXXXXXX.ipa/feature/tx_offload
 Date:		June 2021
@@ -44,7 +47,9 @@ Description:
 		The .../XXXXXXX.ipa/feature/tx_offload file contains a
 		string indicating the type of transmit checksum offload
 		that is supported by the hardware.  The possible values
-		are "MAPv4" or "MAPv5".
+		are "MAP", "MAPv4", or "MAPv5".  "MAP" indicates that
+		the hardware uses the plain MAP header with no checksum
+		offload.
 
 What:		.../XXXXXXX.ipa/endpoint_id/
 Date:		July 2022
diff --git a/drivers/net/ipa/Makefile b/drivers/net/ipa/Makefile
index f644dbe9242e..acb603e26a75 100644
--- a/drivers/net/ipa/Makefile
+++ b/drivers/net/ipa/Makefile
@@ -7,7 +7,7 @@ IPA_REG_VERSIONS	:=	2.6L 3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.5
 # Some IPA versions can reuse another set of GSI register definitions.
 GSI_REG_VERSIONS	:=	3.1 3.5.1 4.0 4.5 4.9 4.11 5.0
 
-IPA_DATA_VERSIONS	:=	3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.2 5.5
+IPA_DATA_VERSIONS	:=	2.5 2.6L 3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.2 5.5
 
 obj-$(CONFIG_QCOM_IPA)	+=	ipa.o
 
diff --git a/drivers/net/ipa/data/ipa_data-v2.5.c b/drivers/net/ipa/data/ipa_data-v2.5.c
new file mode 100644
index 000000000000..dc7e358eb9a5
--- /dev/null
+++ b/drivers/net/ipa/data/ipa_data-v2.5.c
@@ -0,0 +1,247 @@
+// SPDX-License-Identifier: GPL-2.0
+
+/* Copyright (c) 2012-2018, The Linux Foundation. All rights reserved.
+ * Copyright (C) 2019-2024 Linaro Ltd.
+ */
+
+#include <linux/array_size.h>
+#include <linux/log2.h>
+
+#include "../ipa_data.h"
+#include "../ipa_endpoint.h"
+#include "../ipa_mem.h"
+#include "../ipa_version.h"
+
+/* Endpoint configuration for the IPA v2.x hardware. */
+static const struct ipa_gsi_endpoint_data ipa_gsi_endpoint_data[] = {
+	[IPA_ENDPOINT_AP_COMMAND_TX] = {
+		.ee_id		= GSI_EE_AP,
+		.channel_id	= 3,
+		.endpoint_id	= 3,
+		.channel_name	= "cmd_tx",
+		.toward_ipa	= true,
+		.channel = {
+			.tre_count	= 256,
+			.event_count	= 256,
+			.tlv_count	= 20,
+		},
+		.endpoint = {
+			.config = {
+				.dma_mode	= true,
+				.dma_endpoint	= IPA_ENDPOINT_AP_LAN_RX,
+			},
+		},
+	},
+	[IPA_ENDPOINT_AP_LAN_RX] = {
+		.ee_id		= GSI_EE_AP,
+		.channel_id	= 2,
+		.endpoint_id	= 2,
+		.channel_name	= "ap_lan_rx",
+		.channel = {
+			.tre_count	= 256,
+			.event_count	= 256,
+			.tlv_count	= 8,
+		},
+		.endpoint	= {
+			.config	= {
+				.aggregation	= true,
+				.status_enable	= true,
+				.rx = {
+					.buffer_size	= 8192,
+					.pad_align	= ilog2(sizeof(u32)),
+					.aggr_time_limit = 500,
+				},
+			},
+		},
+	},
+	[IPA_ENDPOINT_AP_MODEM_TX] = {
+		.ee_id		= GSI_EE_AP,
+		.channel_id	= 4,
+		.endpoint_id	= 4,
+		.channel_name	= "ap_modem_tx",
+		.toward_ipa	= true,
+		.channel = {
+			.tre_count	= 256,
+			.event_count	= 256,
+			.tlv_count	= 8,
+		},
+		.endpoint	= {
+			.config	= {
+				.checksum	= false,
+				.qmap		= true,
+				.status_enable	= true,
+				.tx = {
+					/* v2.x firmware: status generation
+					 * to the AP LAN consumer only.
+					 */
+					.status_endpoint =
+						IPA_ENDPOINT_AP_LAN_RX,
+				},
+			},
+		},
+	},
+	[IPA_ENDPOINT_AP_MODEM_RX] = {
+		.ee_id		= GSI_EE_AP,
+		.channel_id	= 5,
+		.endpoint_id	= 5,
+		.channel_name	= "ap_modem_rx",
+		.toward_ipa	= false,
+		.channel = {
+			.tre_count	= 256,
+			.event_count	= 256,
+			.tlv_count	= 8,
+		},
+		.endpoint	= {
+			.config = {
+				.checksum	= false,
+				.qmap		= true,
+				.aggregation	= false,
+				/* Parse the prepended statuses; this also
+				 * recognizes tag-process (IPA_COOKIE) packets.
+				 */
+				.status_enable	= true,
+				.rx = {
+					/* Modem maximum aggregate (63 * 512). */
+					.buffer_size	= 32768,
+				},
+			},
+		},
+	},
+	[IPA_ENDPOINT_MODEM_LAN_TX] = {
+		.ee_id		= GSI_EE_MODEM,
+		.channel_id	= 6,
+		.endpoint_id	= 6,
+		.toward_ipa	= true,
+	},
+	[IPA_ENDPOINT_MODEM_COMMAND_TX] = {
+		.ee_id		= GSI_EE_MODEM,
+		.channel_id	= 7,
+		.endpoint_id	= 7,
+		.toward_ipa	= true,
+	},
+	[IPA_ENDPOINT_MODEM_LAN_RX] = {
+		.ee_id		= GSI_EE_MODEM,
+		.channel_id	= 8,
+		.endpoint_id	= 8,
+		.toward_ipa	= false,
+	},
+	[IPA_ENDPOINT_MODEM_AP_RX] = {
+		.ee_id		= GSI_EE_MODEM,
+		.channel_id	= 9,
+		.endpoint_id	= 9,
+		.toward_ipa	= false,
+	},
+};
+
+/* Interconnect bandwidths are in 1000 byte/second units */
+static const struct ipa_interconnect_data ipa_interconnect_data[] = {
+	{
+		.name			= "memory",
+		.peak_bandwidth		= 1200000,	/* 1200 MBps */
+		.average_bandwidth	= 100000,	/* 100 MBps */
+	},
+	{
+		.name			= "imem",
+		.peak_bandwidth		= 350000,	/* 350 MBps */
+		.average_bandwidth	= 0,		/* unused */
+	},
+	{
+		.name			= "config",
+		.peak_bandwidth		= 40000,	/* 40 MBps */
+		.average_bandwidth	= 0,		/* unused */
+	},
+};
+
+/* Clock and interconnect configuration data for IPA v2.x */
+static const struct ipa_power_data ipa_power_data = {
+	.core_clock_rate	= 200 * 1000 * 1000,	/* Hz */
+	.interconnect_count	= ARRAY_SIZE(ipa_interconnect_data),
+	.interconnect_data	= ipa_interconnect_data,
+};
+
+/* IPA-resident memory region data for an SoC having IPA v2.5 */
+static const struct ipa_mem ipa_mem_local_data_v2_5[] = {
+	{
+		.id		= IPA_MEM_UC_SHARED,
+		.offset		= 0x0000,
+		.size		= 0x0080,
+		.canary_count	= 0,
+	},
+	{
+		.id		= IPA_MEM_UC_INFO,
+		.offset		= 0x0080,
+		.size		= 0x0200,
+		.canary_count	= 0,
+	},
+	{
+		.id		= IPA_MEM_V4_FILTER,
+		.offset		= 0x0288,
+		.size		= 0x0058,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_V6_FILTER,
+		.offset		= 0x02e8,
+		.size		= 0x0058,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_V4_ROUTE,
+		.offset		= 0x0348,
+		.size		= 0x003c,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_V6_ROUTE,
+		.offset		= 0x0388,
+		.size		= 0x003c,
+		.canary_count	= 1,
+	},
+	{
+		.id		= IPA_MEM_MODEM_HEADER,
+		.offset		= 0x03c8,
+		.size		= 0x0140,
+		.canary_count	= 1,
+	},
+	{
+		.id		= IPA_MEM_MODEM_PROC_CTX,
+		.offset		= 0x0510,
+		.size		= 0x0200,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_AP_PROC_CTX,
+		.offset		= 0x0710,
+		.size		= 0x0200,
+		.canary_count	= 0,
+	},
+	{
+		.id		= IPA_MEM_MODEM,
+		.offset		= 0x0914,
+		.size		= 0x16a8,
+		.canary_count	= 1,
+	},
+};
+
+/* Memory configuration data for an SoC having IPA v2.5 */
+static const struct ipa_mem_data ipa_mem_data_v2_5 = {
+	.local_count	= ARRAY_SIZE(ipa_mem_local_data_v2_5),
+	.local		= ipa_mem_local_data_v2_5,
+	.smem_size	= 0x00002000,
+};
+
+/* Configuration data for an SoC having IPA v2.5 */
+const struct ipa_data ipa_data_v2_5 = {
+	.version		= IPA_VERSION_2_5,
+	/* The vendor v2 stack applies this BCR value for all versions >= v2.5 */
+	.backward_compat	= 0x1fff7f,
+	/* The modem owns route entries 0..6, the AP owns 7..14.  This is
+	 * IPA_MEM_v2_5_V4_MODEM_RT_INDEX_HI / V4_APPS_RT_INDEX_LO.
+	 */
+	.modem_route_count	= 7,
+	.endpoint_count		= ARRAY_SIZE(ipa_gsi_endpoint_data),
+	.endpoint_data		= ipa_gsi_endpoint_data,
+	.mem_data		= &ipa_mem_data_v2_5,
+	.power_data		= &ipa_power_data,
+};
+
diff --git a/drivers/net/ipa/data/ipa_data-v2.6L.c b/drivers/net/ipa/data/ipa_data-v2.6L.c
new file mode 100644
index 000000000000..fc28af32e604
--- /dev/null
+++ b/drivers/net/ipa/data/ipa_data-v2.6L.c
@@ -0,0 +1,246 @@
+// SPDX-License-Identifier: GPL-2.0
+
+/* Copyright (c) 2012-2018, The Linux Foundation. All rights reserved.
+ * Copyright (C) 2019-2024 Linaro Ltd.
+ */
+
+#include <linux/array_size.h>
+#include <linux/log2.h>
+
+#include "../ipa_data.h"
+#include "../ipa_endpoint.h"
+#include "../ipa_mem.h"
+#include "../ipa_version.h"
+
+/* Endpoint configuration for the IPA v2.x hardware. */
+static const struct ipa_gsi_endpoint_data ipa_gsi_endpoint_data[] = {
+	[IPA_ENDPOINT_AP_COMMAND_TX] = {
+		.ee_id		= GSI_EE_AP,
+		.channel_id	= 3,
+		.endpoint_id	= 3,
+		.channel_name	= "cmd_tx",
+		.toward_ipa	= true,
+		.channel = {
+			.tre_count	= 256,
+			.event_count	= 256,
+			.tlv_count	= 20,
+		},
+		.endpoint = {
+			.config = {
+				.dma_mode	= true,
+				.dma_endpoint	= IPA_ENDPOINT_AP_LAN_RX,
+			},
+		},
+	},
+	[IPA_ENDPOINT_AP_LAN_RX] = {
+		.ee_id		= GSI_EE_AP,
+		.channel_id	= 2,
+		.endpoint_id	= 2,
+		.channel_name	= "ap_lan_rx",
+		.channel = {
+			.tre_count	= 256,
+			.event_count	= 256,
+			.tlv_count	= 8,
+		},
+		.endpoint	= {
+			.config	= {
+				.aggregation	= true,
+				.status_enable	= true,
+				.rx = {
+					.buffer_size	= 8192,
+					.pad_align	= ilog2(sizeof(u32)),
+					.aggr_time_limit = 500,
+				},
+			},
+		},
+	},
+	[IPA_ENDPOINT_AP_MODEM_TX] = {
+		.ee_id		= GSI_EE_AP,
+		.channel_id	= 4,
+		.endpoint_id	= 4,
+		.channel_name	= "ap_modem_tx",
+		.toward_ipa	= true,
+		.channel = {
+			.tre_count	= 256,
+			.event_count	= 256,
+			.tlv_count	= 8,
+		},
+		.endpoint	= {
+			.config	= {
+				.checksum	= false,
+				.qmap		= true,
+				.status_enable	= true,
+				.tx = {
+					/* v2.x firmware: status generation
+					 * to the AP LAN consumer only.
+					 */
+					.status_endpoint =
+						IPA_ENDPOINT_AP_LAN_RX,
+				},
+			},
+		},
+	},
+	[IPA_ENDPOINT_AP_MODEM_RX] = {
+		.ee_id		= GSI_EE_AP,
+		.channel_id	= 5,
+		.endpoint_id	= 5,
+		.channel_name	= "ap_modem_rx",
+		.toward_ipa	= false,
+		.channel = {
+			.tre_count	= 256,
+			.event_count	= 256,
+			.tlv_count	= 8,
+		},
+		.endpoint	= {
+			.config = {
+				.checksum	= false,
+				.qmap		= true,
+				.aggregation	= false,
+				/* Parse the prepended statuses; this also
+				 * recognizes tag-process (IPA_COOKIE) packets.
+				 */
+				.status_enable	= true,
+				.rx = {
+					/* Modem maximum aggregate (63 * 512). */
+					.buffer_size	= 32768,
+				},
+			},
+		},
+	},
+	[IPA_ENDPOINT_MODEM_LAN_TX] = {
+		.ee_id		= GSI_EE_MODEM,
+		.channel_id	= 6,
+		.endpoint_id	= 6,
+		.toward_ipa	= true,
+	},
+	[IPA_ENDPOINT_MODEM_COMMAND_TX] = {
+		.ee_id		= GSI_EE_MODEM,
+		.channel_id	= 7,
+		.endpoint_id	= 7,
+		.toward_ipa	= true,
+	},
+	[IPA_ENDPOINT_MODEM_LAN_RX] = {
+		.ee_id		= GSI_EE_MODEM,
+		.channel_id	= 8,
+		.endpoint_id	= 8,
+		.toward_ipa	= false,
+	},
+	[IPA_ENDPOINT_MODEM_AP_RX] = {
+		.ee_id		= GSI_EE_MODEM,
+		.channel_id	= 9,
+		.endpoint_id	= 9,
+		.toward_ipa	= false,
+	},
+};
+
+/* Interconnect bandwidths are in 1000 byte/second units */
+static const struct ipa_interconnect_data ipa_interconnect_data[] = {
+	{
+		.name			= "memory",
+		.peak_bandwidth		= 1200000,	/* 1200 MBps */
+		.average_bandwidth	= 100000,	/* 100 MBps */
+	},
+	{
+		.name			= "imem",
+		.peak_bandwidth		= 350000,	/* 350 MBps */
+		.average_bandwidth	= 0,		/* unused */
+	},
+	{
+		.name			= "config",
+		.peak_bandwidth		= 40000,	/* 40 MBps */
+		.average_bandwidth	= 0,		/* unused */
+	},
+};
+
+/* Clock and interconnect configuration data for IPA v2.x */
+static const struct ipa_power_data ipa_power_data = {
+	.core_clock_rate	= 200 * 1000 * 1000,	/* Hz */
+	.interconnect_count	= ARRAY_SIZE(ipa_interconnect_data),
+	.interconnect_data	= ipa_interconnect_data,
+};
+
+/* IPA-resident memory region data for an SoC having IPA v2.6L */
+static const struct ipa_mem ipa_mem_local_data_v2_6L[] = {
+	{
+		.id		= IPA_MEM_UC_SHARED,
+		.offset		= 0x0000,
+		.size		= 0x0080,
+		.canary_count	= 0,
+	},
+	{
+		.id		= IPA_MEM_UC_INFO,
+		.offset		= 0x0080,
+		.size		= 0x0200,
+		.canary_count	= 0,
+	},
+	{
+		.id		= IPA_MEM_V4_FILTER,
+		.offset		= 0x0288,
+		.size		= 0x0058,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_V6_FILTER,
+		.offset		= 0x02e8,
+		.size		= 0x0058,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_V4_ROUTE,
+		.offset		= 0x0348,
+		.size		= 0x003c,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_V6_ROUTE,
+		.offset		= 0x0388,
+		.size		= 0x003c,
+		.canary_count	= 1,
+	},
+	{
+		.id		= IPA_MEM_MODEM_HEADER,
+		.offset		= 0x03c8,
+		.size		= 0x0140,
+		.canary_count	= 1,
+	},
+	{
+		.id		= IPA_MEM_ZIP,
+		.offset		= 0x0510,
+		.size		= 0x0200,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_MODEM,
+		.offset		= 0x0714,
+		.size		= 0x18e8,
+		.canary_count	= 1,
+	},
+	{
+		.id		= IPA_MEM_END_MARKER,
+		.offset		= 0x2000,
+		.size		= 0,
+		.canary_count	= 1,
+	},
+};
+
+/* Memory configuration data for an SoC having IPA v2.6L */
+static const struct ipa_mem_data ipa_mem_data_v2_6L = {
+	.local_count	= ARRAY_SIZE(ipa_mem_local_data_v2_6L),
+	.local		= ipa_mem_local_data_v2_6L,
+	.smem_size	= 0x00002000,
+};
+
+/* Configuration data for an SoC having IPA v2.6L */
+const struct ipa_data ipa_data_v2_6L = {
+	.version		= IPA_VERSION_2_6L,
+	/* Unfortunately we don't know what this BCR value corresponds to */
+	.backward_compat	= 0x1fff7f,
+	/* The modem owns route entries 0..6, the AP owns 7..14.  This is
+	 * IPA_MEM_v2_6L_V4_MODEM_RT_INDEX_HI / V4_APPS_RT_INDEX_LO.
+	 */
+	.modem_route_count	= 7,
+	.endpoint_count		= ARRAY_SIZE(ipa_gsi_endpoint_data),
+	.endpoint_data		= ipa_gsi_endpoint_data,
+	.mem_data		= &ipa_mem_data_v2_6L,
+	.power_data		= &ipa_power_data,
+};
diff --git a/drivers/net/ipa/ipa_data.h b/drivers/net/ipa/ipa_data.h
index dc744d46d31a..c84507a84b95 100644
--- a/drivers/net/ipa/ipa_data.h
+++ b/drivers/net/ipa/ipa_data.h
@@ -247,6 +247,8 @@ struct ipa_data {
 	const struct ipa_power_data *power_data;
 };
 
+extern const struct ipa_data ipa_data_v2_5;
+extern const struct ipa_data ipa_data_v2_6L;
 extern const struct ipa_data ipa_data_v3_1;
 extern const struct ipa_data ipa_data_v3_5_1;
 extern const struct ipa_data ipa_data_v4_2;
diff --git a/drivers/net/ipa/ipa_interrupt.c b/drivers/net/ipa/ipa_interrupt.c
index 7a2d94367ec6..b67fcd83ecd3 100644
--- a/drivers/net/ipa/ipa_interrupt.c
+++ b/drivers/net/ipa/ipa_interrupt.c
@@ -61,8 +61,8 @@ static void ipa_interrupt_suspend_clear_all(struct ipa_interrupt *interrupt)
 		reg = ipa_reg(ipa, IRQ_SUSPEND_INFO);
 		val = ioread32(ipa->reg_virt + reg_n_offset(reg, unit));
 
-		/* SUSPEND interrupt status isn't cleared on IPA version 3.0 */
-		if (!val || ipa->version == IPA_VERSION_3_0)
+		/* SUSPEND interrupt status isn't cleared on IPA version <=3.0 */
+		if (!val || ipa->version <= IPA_VERSION_3_0)
 			continue;
 
 		reg = ipa_reg(ipa, IRQ_SUSPEND_CLR);
@@ -215,25 +215,28 @@ static void ipa_interrupt_suspend_control(struct ipa_interrupt *interrupt,
 
 	WARN_ON(!test_bit(endpoint_id, ipa->available));
 
-	/* IPA version 3.0 does not support TX_SUSPEND interrupt control */
-	if (ipa->version == IPA_VERSION_3_0)
-		return;
-
 	weight = bitmap_weight(interrupt->suspend_enabled, ipa->endpoint_count);
 	if (weight == 1 && !enable)
 		ipa_interrupt_disable(ipa, IPA_IRQ_TX_SUSPEND);
 
-	reg = ipa_reg(ipa, IRQ_SUSPEND_EN);
-	offset = reg_n_offset(reg, unit);
-	val = ioread32(ipa->reg_virt + offset);
+	/* IPA v2.x and v3.0 have no per-endpoint IRQ_SUSPEND_EN register;
+	 * skip the per-endpoint update, but still track the endpoint and
+	 * manage the top-level TX_SUSPEND interrupt.
+	 */
+	if (ipa->version > IPA_VERSION_3_0) {
+		reg = ipa_reg(ipa, IRQ_SUSPEND_EN);
+		offset = reg_n_offset(reg, unit);
+		val = ioread32(ipa->reg_virt + offset);
 
-	if (enable)
-		val |= mask;
-	else
-		val &= ~mask;
-	__change_bit(endpoint_id, interrupt->suspend_enabled);
+		if (enable)
+			val |= mask;
+		else
+			val &= ~mask;
 
-	iowrite32(val, ipa->reg_virt + offset);
+		iowrite32(val, ipa->reg_virt + offset);
+	}
+
+	__change_bit(endpoint_id, interrupt->suspend_enabled);
 
 	if (!weight && enable)
 		ipa_interrupt_enable(ipa, IPA_IRQ_TX_SUSPEND);
diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
index a29c416d901f..59afb9f365a3 100644
--- a/drivers/net/ipa/ipa_main.c
+++ b/drivers/net/ipa/ipa_main.c
@@ -4,6 +4,7 @@
  * Copyright (C) 2018-2024 Linaro Ltd.
  */
 
+#include <linux/bitmap.h>
 #include <linux/bug.h>
 #include <linux/firmware.h>
 #include <linux/io.h>
@@ -495,6 +496,7 @@ static void ipa_hardware_dcd_deconfig(struct ipa *ipa)
 static void ipa_hardware_config(struct ipa *ipa, const struct ipa_data *data)
 {
 	const struct reg *reg;
+	u32 val;
 
 	/* IPA v2.x requires a software reset and the core clock enabled */
 	if (ipa->version <= IPA_VERSION_2_6L) {
@@ -502,8 +504,13 @@ static void ipa_hardware_config(struct ipa *ipa, const struct ipa_data *data)
 		iowrite32(1, ipa->reg_virt + reg_offset(reg));
 		iowrite32(0, ipa->reg_virt + reg_offset(reg));
 
+		/* The vendor stack enables both the core and the 2x DCMP
+		 * clock here, i.e. it writes 0x11 rather than 0x01.
+		 */
 		reg = ipa_reg(ipa, COMP_CFG);
-		iowrite32(1, ipa->reg_virt + reg_offset(reg));
+		val = reg_encode(reg, COMP_CFG_ENABLE, 1);
+		val |= reg_encode(reg, IPA_DCMP_FAST_CLK_EN, 1);
+		iowrite32(val, ipa->reg_virt + reg_offset(reg));
 
 		ipa_hardware_config_bcr(ipa, data);
 
@@ -539,6 +546,38 @@ static void ipa_hardware_deconfig(struct ipa *ipa)
 		ipa_hardware_dcd_deconfig(ipa);
 }
 
+/* On IPA v2.6L the V2_ENABLED_PIPES register reports the number of IPA
+ * pipes implemented in hardware; the vendor stack reads it to obtain its
+ * ipa_num_pipes value.  Validate the channel IDs from configuration data
+ * against it instead of trusting them blindly.
+ */
+static void ipa_v2_pipe_count_check(struct ipa *ipa)
+{
+	const struct reg *reg;
+	u32 endpoint_id;
+	u32 pipe_count;
+	u32 channel_id = 0;
+
+	if (ipa->version != IPA_VERSION_2_6L)
+		return;
+
+	reg = ipa_reg(ipa, V2_ENABLED_PIPES);
+	pipe_count = ioread32(ipa->reg_virt + reg_offset(reg));
+	if (!pipe_count)
+		return;
+
+	for_each_set_bit(endpoint_id, ipa->defined, ipa->endpoint_count) {
+		u32 id = ipa->endpoint[endpoint_id].channel_id;
+
+		if (id > channel_id)
+			channel_id = id;
+	}
+
+	if (channel_id >= pipe_count)
+		dev_warn(ipa->dev, "channel %u out of range (hardware has %u pipes)\n",
+			 channel_id, pipe_count);
+}
+
 /**
  * ipa_config() - Configure IPA hardware
  * @ipa:	IPA pointer
@@ -551,6 +590,7 @@ static int ipa_config(struct ipa *ipa, const struct ipa_data *data)
 	int ret;
 
 	ipa_hardware_config(ipa, data);
+	ipa_v2_pipe_count_check(ipa);
 
 	ret = ipa_mem_config(ipa);
 	if (ret)
@@ -663,6 +703,18 @@ static int ipa_firmware_load(struct device *dev)
 }
 
 static const struct of_device_id ipa_match[] = {
+	{
+		.compatible	= "qcom,msm8996-ipa",
+		.data		= &ipa_data_v2_5,
+	},
+	{
+		.compatible	= "qcom,msm8953-ipa",
+		.data		= &ipa_data_v2_6L,
+	},
+	{
+		.compatible	= "qcom,sdm630-ipa",
+		.data		= &ipa_data_v2_6L,
+	},
 	{
 		.compatible	= "qcom,msm8998-ipa",
 		.data		= &ipa_data_v3_1,
diff --git a/drivers/net/ipa/ipa_sysfs.c b/drivers/net/ipa/ipa_sysfs.c
index 8b805a9d49e6..b78683777f23 100644
--- a/drivers/net/ipa/ipa_sysfs.c
+++ b/drivers/net/ipa/ipa_sysfs.c
@@ -13,6 +13,12 @@
 static const char *ipa_version_string(struct ipa *ipa)
 {
 	switch (ipa->version) {
+	case IPA_VERSION_2_0:
+		return "2.0";
+	case IPA_VERSION_2_5:
+		return "2.5";
+	case IPA_VERSION_2_6L:
+		return "2.6L";
 	case IPA_VERSION_3_0:
 		return "3.0";
 	case IPA_VERSION_3_1:
@@ -67,8 +73,24 @@ const struct attribute_group ipa_attribute_group = {
 	.attrs		= ipa_attrs,
 };
 
-static const char *ipa_offload_string(struct ipa *ipa)
+static const char *ipa_offload_string(struct ipa *ipa, bool rx)
 {
+	struct ipa_endpoint *endpoint;
+	enum ipa_endpoint_name name;
+
+	/* Report the offload mode each modem endpoint is actually
+	 * configured for.  With checksum offload disabled the hardware uses
+	 * the plain (legacy) MAP header, and reporting MAPv4 would make the
+	 * modem stack build an rmnet link that does not match the modem's
+	 * data format.
+	 */
+	name = rx ? IPA_ENDPOINT_AP_MODEM_RX : IPA_ENDPOINT_AP_MODEM_TX;
+	endpoint = ipa->name_map[name];
+
+	if (!endpoint ||
+	    (ipa->version <= IPA_VERSION_2_6L && !endpoint->config.checksum))
+		return "MAP";
+
 	return ipa->version < IPA_VERSION_4_5 ? "MAPv4" : "MAPv5";
 }
 
@@ -77,7 +99,7 @@ static ssize_t rx_offload_show(struct device *dev,
 {
 	struct ipa *ipa = dev_get_drvdata(dev);
 
-	return sysfs_emit(buf, "%s\n", ipa_offload_string(ipa));
+	return sysfs_emit(buf, "%s\n", ipa_offload_string(ipa, true));
 }
 
 static DEVICE_ATTR_RO(rx_offload);
@@ -87,7 +109,7 @@ static ssize_t tx_offload_show(struct device *dev,
 {
 	struct ipa *ipa = dev_get_drvdata(dev);
 
-	return sysfs_emit(buf, "%s\n", ipa_offload_string(ipa));
+	return sysfs_emit(buf, "%s\n", ipa_offload_string(ipa, false));
 }
 
 static DEVICE_ATTR_RO(tx_offload);

-- 
2.56.1

