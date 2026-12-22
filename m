Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950623;
	b=vgIxQJ07HTTmQBf3Kg+hwlv3hT5O5cf1h1BEwXp9EMlPi1jlMDGYVHZ4h/twPp72LHiE
	 9/jNvkKw3u6Fcbap+HXDzP5A89InTmSEFumWC3p96/6rM1FQ5aym+FA2mKPSwT1G3PYyk
	 ZIBeX3BMbAANIsx3FGqYHkHtgmSeeojlfsh/0hDnED2XZ94kRfLL4CqgOBXXkMQLmYA51
	 F8S5207Ovo7jtwO0jVPcNtQ5yJa/A5FW6QzjhyohjSga9rccfG82tpxLupgne/aXSSzD3
	 OVB2WOnLz1WVSinlYcrA5ojuoWSGrf2ibXQ/nmutgT84wtNyDPK79FVLpUAaUsQE7+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950623;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=heZnzzpcGbt3G26Vz6q4yd40uuZCPTFWHm3vxrRNC/s=;
	b=uxH5Lc8r3n/fbeXi15jHlzZeQ6ZLsQOj/Mxl1BTyiPMN8GGgVDQGukKl+3RjujL4F5/f
	 QeJde68pGTdavMVmYL19xKuhEPjdiSWX8W8U8tS4IktuBkgSRu1Ft6q/3L3U+KHIz5UhO
	 M3tyQ61lryCaskaqISiM+30uHnra8nx+gzc1gKlAGUIMGxPqDQmPPzKFQS/g1uNTJ9ROQ
	 M9BpI5RCMF7E4/vjp6LQrl9uG24PZ8osxvaGwx0NleKuILm+2RNTlIR4CE1DcSXW3I86S
	 3JHYuU4Y2tSFCPtVIFGfzAS4raKFBhBuRGq/A1tnWFZ7i7ftz1LCUB8slWWLU8mECaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=bUJdIqtD;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=XbMpFkMW;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DD960A5BC5
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 14:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42DD960A5BC5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=bUJdIqtD;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=XbMpFkMW
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950616; bh=heZnzzpcGbt3G26Vz6q4yd4
	0uuZCPTFWHm3vxrRNC/s=; b=bUJdIqtD8UuSYnILvtu2d5n7RPb8jbo01oVHoA9TG2MNi0jAlb
	G9kvRwXXqx9LjRS6xRszvCz0RTblxHLV9MCQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950616; bh=heZnzzpcGbt3G26Vz6q4yd4
	0uuZCPTFWHm3vxrRNC/s=; b=XbMpFkMW0koQ0Ckm0MGULkm7zSnkGOjUQNdR+LCSeZCY5BZ2bS
	Oixdy6WBZMoXDAEH1N4aVFW3zao/iGidUokN/r+B7yIQSRcPEwxq7WI4Y6GGdC/Y/gbQTZuqt6m
	XwQSMm29Uul2DfYvGj9trTe2XbcYknwrP24Wsaqwjve0wrztA1t/RnWQk94JHX17CRRMQWZTOFO
	gi3AaSfx6KhrbUjbtqHJVbh85bH0ae0Dc1NOfz9pGOVVwxjsqW7BOK5o5eeGHQ5cLpHPCydmOgK
	Rz6iT8R6jLKjf1pYl3zjHq/UdmXTz3UWp6hg4uCs01h0GwJL0w41X72piV48fRLAbUQ==;
Message-Instance: m=1; h=sha256:Ph0g4srxq7Q9mzfdssrsJonS1P2augTVQZ7EPYBs
	3zU=:rdH++7KVu0YBE9ddR2QWHtBSfS/+M+4pkxM+OPmmplk=;
DKIM2-Signature: i=1; m=1; t=1797950616; d=mainlining.org; mf=PHNldG90YXVA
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
	cm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:5A3s7L5fDG9AqLRiVJ5VYx3h
	fkfXt/XDxtJQgFpc0ZsjOknifJtv+E/U/jBg64yJt0H7BtytBqQ8cWonX/PrDw==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAABQiLDk=|v2-rsa-20261206:rsa-sha256:U3YeFtvrQyejBFBfRzcCD4IzWICW
	Ma6Vr8HsBxOPia5bB3w8f2Qkc4ECXyEdfg4NjHljvElx97oHPjVugUvKAIrB9NnMu5cQsksd
	fUPSqPkf8ufwffNUSyQrK8iJUDbBvRVKpkXH5MPVQnRqQ4AMmuhmndlEMfW2Xq9AnAWlLM6Y
	NBflB9k0lK/tziecDFNn5UggNnX/X0vczbVDmw0pVd/JD2maUmSCPfYccvGSn2yKeepl+9l3
	NLFFvdgHgu3zHi1oXQM5y5FTGZoJXDpl6Azb3Sr0DjozR3rLTC4urVW/URfkudpq1MQ34wNQ
	WvEqld35DQcJye/Xx78pQKqFFQ==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Tue, 22 Dec 2026 17:43:29 +0300
Subject: [PATCH v4 15/16] net: ipa: add hw config describing IPA v2.x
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
Message-Id: <20261222-qcom-ipa2-support-v4-15-ac7b6601260d@mainlining.org>
References: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
In-Reply-To: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797950597; l=25568;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=rdH++7KVu0YBE9ddR2QWHtBSfS/+M+4pkxM+OPmmplk=;
 b=reJl6FbD54WL61rVnSvleJ5YJEKMotpKN0+oKoDU3CP5hywCQGqPEabPm9prN3bPoy61qoUjQ
 kVOtjdv4lLZD8q/rMXRX71y6XiT5IqWCmwIIe1TVUDnq4g1l5sRKBkq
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

- On IPA v2.6L, validate the endpoint IDs from the configuration data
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
 drivers/net/ipa/data/ipa_data-v2.5.c               | 253 +++++++++++++++++++++
 drivers/net/ipa/data/ipa_data-v2.6L.c              | 252 ++++++++++++++++++++
 drivers/net/ipa/ipa_data.h                         |   2 +
 drivers/net/ipa/ipa_interrupt.c                    |  33 +--
 drivers/net/ipa/ipa_main.c                         |  68 +++++-
 drivers/net/ipa/ipa_sysfs.c                        |  28 ++-
 8 files changed, 625 insertions(+), 24 deletions(-)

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
index babf4aef8dee..310d9a2ee7e9 100644
--- a/drivers/net/ipa/Makefile
+++ b/drivers/net/ipa/Makefile
@@ -7,7 +7,7 @@ IPA_REG_VERSIONS	:=	2.5 2.6L 3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.5
 # Some IPA versions can reuse another set of GSI register definitions.
 GSI_REG_VERSIONS	:=	3.1 3.5.1 4.0 4.5 4.9 4.11 5.0
 
-IPA_DATA_VERSIONS	:=	3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.2 5.5
+IPA_DATA_VERSIONS	:=	2.5 2.6L 3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.2 5.5
 
 obj-$(CONFIG_QCOM_IPA)	+=	ipa.o
 
diff --git a/drivers/net/ipa/data/ipa_data-v2.5.c b/drivers/net/ipa/data/ipa_data-v2.5.c
new file mode 100644
index 000000000000..6d6d02a97011
--- /dev/null
+++ b/drivers/net/ipa/data/ipa_data-v2.5.c
@@ -0,0 +1,253 @@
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
+					 * The vendor stack consumes these
+					 * statuses as TX completions;
+					 * this driver discards them
+					 * harmlessly (its TX completion
+					 * accounting runs through the
+					 * channel event path instead).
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
index 000000000000..a0c76340b0ab
--- /dev/null
+++ b/drivers/net/ipa/data/ipa_data-v2.6L.c
@@ -0,0 +1,252 @@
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
+					 * The vendor stack consumes these
+					 * statuses as TX completions;
+					 * this driver discards them
+					 * harmlessly (its TX completion
+					 * accounting runs through the
+					 * channel event path instead).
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
index bc48970d05d2..2d49156d7722 100644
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
@@ -502,9 +504,13 @@ static void ipa_hardware_config(struct ipa *ipa, const struct ipa_data *data)
 		iowrite32(1, ipa->reg_virt + reg_offset(reg));
 		iowrite32(0, ipa->reg_virt + reg_offset(reg));
 
+		/* The vendor stack enables both the core and the 2x DCMP
+		 * clock here, i.e. it writes 0x11 rather than 0x01.
+		 */
 		reg = ipa_reg(ipa, COMP_CFG);
-		iowrite32(reg_bit(reg, COMP_CFG_ENABLE),
-			  ipa->reg_virt + reg_offset(reg));
+		val = reg_encode(reg, COMP_CFG_ENABLE, 1);
+		val |= reg_encode(reg, IPA_DCMP_FAST_CLK_EN, 1);
+		iowrite32(val, ipa->reg_virt + reg_offset(reg));
 
 		ipa_hardware_config_bcr(ipa, data);
 
@@ -540,6 +546,48 @@ static void ipa_hardware_deconfig(struct ipa *ipa)
 		ipa_hardware_dcd_deconfig(ipa);
 }
 
+/* On IPA v2.6L the V2_ENABLED_PIPES register reports the number of IPA
+ * pipes implemented in hardware; the vendor stack reads it to obtain its
+ * ipa_num_pipes value.  Validate the endpoint IDs from configuration data
+ * against it instead of trusting them blindly.
+ */
+static int ipa_v2_pipe_count_check(struct ipa *ipa)
+{
+	const struct reg *reg;
+	u32 endpoint_id;
+	u32 pipe_count;
+	u32 max_id = 0;
+	int ret = 0;
+
+	if (ipa->version != IPA_VERSION_2_6L)
+		return 0;
+
+	reg = ipa_reg(ipa, V2_ENABLED_PIPES);
+	pipe_count = ioread32(ipa->reg_virt + reg_offset(reg));
+	if (!pipe_count) {
+		dev_err(ipa->dev, "IPA reports zero pipes implemented\n");
+		return -EINVAL;
+	}
+
+	for_each_set_bit(endpoint_id, ipa->defined, ipa->endpoint_count) {
+		u32 id = ipa->endpoint[endpoint_id].endpoint_id;
+
+		if (id > max_id)
+			max_id = id;
+	}
+
+	/* Per-pipe registers are indexed by endpoint ID, so that is
+	 * what must fit within the hardware pipe count.
+	 */
+	if (max_id >= pipe_count) {
+		dev_err(ipa->dev, "endpoint %u out of range (hardware has %u pipes)\n",
+			max_id, pipe_count);
+		ret = -EINVAL;
+	}
+
+	return ret;
+}
+
 /**
  * ipa_config() - Configure IPA hardware
  * @ipa:	IPA pointer
@@ -553,6 +601,10 @@ static int ipa_config(struct ipa *ipa, const struct ipa_data *data)
 
 	ipa_hardware_config(ipa, data);
 
+	ret = ipa_v2_pipe_count_check(ipa);
+	if (ret)
+		goto err_hardware_deconfig;
+
 	ret = ipa_mem_config(ipa);
 	if (ret)
 		goto err_hardware_deconfig;
@@ -664,6 +716,18 @@ static int ipa_firmware_load(struct device *dev)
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
2.98.0

