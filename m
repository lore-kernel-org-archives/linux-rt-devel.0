Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189288;
	b=0k9sHeue4PyvZwOj0EBByyaYbmnQDv7c28uabjzvxoVt+ltU8V5T5w7Ip3Nv+lGjT245
	 Nzw29qaj8S/shKgYEe1Z6r9f1EeOh4ApnGBThsrQ33tmxyhYaoQDc5kLDSkaiVInUpBG4
	 f8x8gscZzRFI4Cnn5XkX7orw5OmuEyZLl6dztQwxpSvlobzDKO26LpyVZ9pSJazlgjgLo
	 PetqqC3v+i7EgN6ZOSKinu9jJxE4O3feVDJiU2yD4uTGCTPx/Z5V8CKzlLzP6RU0SqC/7
	 YzHXVDZQXLPKTh9nhYwQ1xMl78kfayXBR6Q8Lnj7vG78wkGxwXavvQP9SLTU1Da3GWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189288;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fmNbVXd2gYR3K69x1opoE4iceZo0tpva4QsKtd3nxQY=;
	b=CY9peLJG2rs17JZHfr1N0nXjzepAudF62oMAcZBzHpriXdoAAfQU1at8eT0dge3h/mo6
	 j3yJ7okvjh3N5Q91jDWOJwFZ4LYi/m3J3tTs7wu7079FJ752pgG1pPOkDiDr5ZkGaXI20
	 5ykoI+TJ+a3pXUHRm9iDftMdEX5NAWVw8cYYfJIYgEIDGxf9A/GmowYhZbs1BruQ1gX60
	 XndhfZmVj1XcCTDJyBCkS92iwfaGCG5TH/YKKa1xuPyeLDq7K5OM23c8CKXClx524GdQT
	 jPDBKAu/ePuvhnrx0a/YeV6/qkykDygXSVRSrQsxTwWX3ZB6e1j0tx5CeN0dEOKgVrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=uoFn8hNm;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=HKN2j3KF;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE9660A2626
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 19:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADE9660A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=uoFn8hNm;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=HKN2j3KF
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189259; bh=fmNbVXd2gYR3K69x1opoE4i
	ceZo0tpva4QsKtd3nxQY=; b=uoFn8hNm3GJHLEWVGB9ruuCc4sqh2JoaPAlcS1rfeQQTTglbTA
	dmpzaN+D+T/ZWTx8L2kNsAVqkuw04c+aDJCQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189259; bh=fmNbVXd2gYR3K69x1opoE4i
	ceZo0tpva4QsKtd3nxQY=; b=HKN2j3KFJfkUEZUs9kpfNywUv94lZVNqQr4oKVX2XVUc7Eqn6Z
	HU0bZ/RqNafP8ek1B4TbGMI9pu58ZZmICatff0WZ4lmON8tWJS3XoLHEocv75Ce9+TfLVJ0uBHM
	Jb+7xcK0kDDa+5r1+Jae6WIYx6UE2VWOdoT5kj7UDx6DAHlH66jD6LmdGyIXcervQ8DKzlFY9KU
	5ukKKyG6xWj20yzJ7SJzcz/F90MtWVZ++jIBmyzCKGcV/zyRV6IS8Ob2Ru9S6EkCWUmJbx+z0dc
	AvjTJHRTI0g1JswI5kbwz1RaWv8LvW3BxOlifuB4/lc+zGxSXrFgxnF1k9JS9J7ouMA==;
Message-Instance: m=1; h=sha256:kKzOw761S06Zh0neigqw0k9FBnRKG6nMj1jkJFts
	3DU=:qAtAu4FSIWvMlSinVpq9wq48PpJAA6QyT/TYhtK7A+g=;
DKIM2-Signature: i=1; m=1; t=1797189259; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PHJvc3RlZHRAZ29vZG1pcy5vcmc+,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,
	PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNscmt3bGxt
	c0BrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5v
	cmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lv
	QGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJv
	YmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGJpZ2Vhc3lAbGludXRyb25peC5k
	ZT4=,PGxpbnV4LXJ0LWRldmVsQGxpc3RzLmxpbnV4LmRldj4=,PGFuZHJldytuZXRkZXZAbHVu
	bi5jaD4=,PHNldG90YXVAbWFpbmxpbmluZy5vcmc+,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRl
	dmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,
	PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtl
	cm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:
	ed25519-sha256:guKJgdgyqSHiwsb3SzbMJuGTEL0tmj09OeyUo3QRLe1LvMJUVSrNFm3hKgeH
	ECdU5ZCUEOJf5g8+aPn869bHDQ==|v2-mldsa44-20261206:mldsa44:XyV/QDIcnskV1rKY
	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|v2-rsa-20261206:rsa-sha256:
	fygpVE8nvTk4Xsi+n9+dlUNmDA58nVXDWcaLINiTMI6o0myY7k8EYADTEKNZoRctEuqspYKG
	SREqy2hasMNH/BYwwnw07a0mDvCQ5wPnIiHdE2K+Lbrk8ZTuH9Irg3nm+KmqARhDwTya+8F5
	/VaA184e0ogAJ1RpfR3G7lcV0IjQ3a6cT/QryvSG+ymdrrpE7oqAqkTkwi461vCigoSuXWHS
	orZVurxNoLltpNpL35YGHjij0JA4yanR5ZH4XXa9Vsj+e8CghucPvbfalv80BRtTwe0EqVdP
	j7CAJXOmFmyrE+TYsuVAEp2ObhkKOQRryF3uG4mO0cGPraN6D5W5SQ==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Sun, 13 Dec 2026 22:14:14 +0300
Subject: [PATCH v3 03/16] net: ipa: add IPA v2.x register definitions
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
Message-Id: <20261213-qcom-ipa2-support-v3-3-1f3397d83fa1@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189253; l=14401;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=qAtAu4FSIWvMlSinVpq9wq48PpJAA6QyT/TYhtK7A+g=;
 b=djOBQdAzAbHS2eBt6996v0mgwuwR+1M/j3OKZTpUHnDbyGAQUc0YBWkkEfdMRvn+lxiYf6swf
 09JEcJcveUpAo3VYekNi6u5w2NXyq2kaEsMdeLlTDUsiw4qLFosZU5y
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x hardware uses a different register layout from the v3.0+
hardware the driver already supports: the per-endpoint ENDP_INIT
registers are 32-bit strided registers starting at 0x0070 instead of
blocks at 0x0800, and a few registers are new or absent.  Add a
register table for IPA v2.x, shared by the v2.5 and v2.6L variants
whose layouts are identical, based on the vendor register headers.

Extend ipa_reg_id_valid() accordingly: COMP_SW_RESET and
V2_ENABLED_PIPES exist only on v2.x hardware (the latter only on
v2.6L), and several existing cases describing v3.0+ registers (e.g.,
the resource group types and the hashed-table configuration) need
explicit lower bounds so that they are rejected on v2.x rather than
silently resolving to offset 0.

STATE_AGGR_ACTIVE and AGGR_FORCE_CLOSE are deliberately not defined
for v2.x: their v3.x offsets (0x10c and 0x1ec) fall inside the v2.x
ENDP_INIT_CFG and ENDP_INIT_HDR_EXT register blocks, so they cannot
be carried over; the aggregation suspend workaround that uses them
is made GSI-only later in the series.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/Makefile            |   2 +-
 drivers/net/ipa/ipa_reg.c           |  57 ++++++---
 drivers/net/ipa/ipa_reg.h           |   3 +
 drivers/net/ipa/reg/ipa_reg-v2.6L.c | 232 ++++++++++++++++++++++++++++++++++++
 4 files changed, 276 insertions(+), 18 deletions(-)

diff --git a/drivers/net/ipa/Makefile b/drivers/net/ipa/Makefile
index 7bfab02b27b9..681f9fb1e71b 100644
--- a/drivers/net/ipa/Makefile
+++ b/drivers/net/ipa/Makefile
@@ -2,7 +2,7 @@
 #
 # Makefile for the Qualcomm IPA driver.
 
-IPA_REG_VERSIONS	:=	3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.5
+IPA_REG_VERSIONS	:=	2.6L 3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.5
 
 # Some IPA versions can reuse another set of GSI register definitions.
 GSI_REG_VERSIONS	:=	3.1 3.5.1 4.0 4.5 4.9 4.11 5.0
diff --git a/drivers/net/ipa/ipa_reg.c b/drivers/net/ipa/ipa_reg.c
index 30bd69f4c147..cc9bc7233fac 100644
--- a/drivers/net/ipa/ipa_reg.c
+++ b/drivers/net/ipa/ipa_reg.c
@@ -16,11 +16,32 @@ static bool ipa_reg_id_valid(struct ipa *ipa, enum ipa_reg_id reg_id)
 	enum ipa_version version = ipa->version;
 
 	switch (reg_id) {
+	case COMP_SW_RESET:
+		return version <= IPA_VERSION_2_6L;
+
+	/* The vendor register header lists this under 2.6/2.6L only */
+	case V2_ENABLED_PIPES:
+		return version == IPA_VERSION_2_6L;
+
+	case CLKON_CFG:
+	case QSB_MAX_WRITES:
+	case QSB_MAX_READS:
+	case SRC_RSRC_GRP_01_RSRC_TYPE:
+	case SRC_RSRC_GRP_23_RSRC_TYPE:
+	case DST_RSRC_GRP_01_RSRC_TYPE:
+	case DST_RSRC_GRP_23_RSRC_TYPE:
+	case ENDP_INIT_NAT:
+	case ENDP_INIT_RSRC_GRP:
+	case ENDP_INIT_SEQ:
+		return version >= IPA_VERSION_3_0;
+
 	case FILT_ROUT_HASH_EN:
 		return version == IPA_VERSION_4_2;
 
 	case FILT_ROUT_HASH_FLUSH:
-		return version < IPA_VERSION_5_0 && version != IPA_VERSION_4_2;
+		return version >= IPA_VERSION_3_0 &&
+		       version < IPA_VERSION_5_0 &&
+		       version != IPA_VERSION_4_2;
 
 	case FILT_ROUT_CACHE_FLUSH:
 	case ENDP_FILTER_CACHE_CFG:
@@ -43,39 +64,40 @@ static bool ipa_reg_id_valid(struct ipa *ipa, enum ipa_reg_id reg_id)
 
 	case SRC_RSRC_GRP_45_RSRC_TYPE:
 	case DST_RSRC_GRP_45_RSRC_TYPE:
-		return version <= IPA_VERSION_3_1 ||
+		return (version >= IPA_VERSION_3_0 &&
+			version <= IPA_VERSION_3_1) ||
 		       version == IPA_VERSION_4_5 ||
 		       version >= IPA_VERSION_5_0;
 
 	case SRC_RSRC_GRP_67_RSRC_TYPE:
 	case DST_RSRC_GRP_67_RSRC_TYPE:
-		return version <= IPA_VERSION_3_1 ||
+		return (version >= IPA_VERSION_3_0 &&
+			version <= IPA_VERSION_3_1) ||
 		       version >= IPA_VERSION_5_0;
 
 	case ENDP_FILTER_ROUTER_HSH_CFG:
-		return version < IPA_VERSION_5_0 &&
-			version != IPA_VERSION_4_2;
+		return version >= IPA_VERSION_3_0 &&
+		       version < IPA_VERSION_5_0 &&
+		       version != IPA_VERSION_4_2;
 
 	case IRQ_SUSPEND_EN:
 	case IRQ_SUSPEND_CLR:
 		return version >= IPA_VERSION_3_1;
 
+	/* Not defined for IPA v2.x: the v3.x offsets (0x10c, 0x1ec) fall
+	 * inside the v2.x ENDP_INIT_CFG and ENDP_INIT_HDR_EXT register
+	 * blocks, so they cannot be carried over to the v2.x table.
+	 */
+	case STATE_AGGR_ACTIVE:
+	case AGGR_FORCE_CLOSE:
+		return version >= IPA_VERSION_3_0;
+
 	case COMP_CFG:
-	case CLKON_CFG:
 	case ROUTE:
 	case SHARED_MEM_SIZE:
-	case QSB_MAX_WRITES:
-	case QSB_MAX_READS:
-	case STATE_AGGR_ACTIVE:
 	case LOCAL_PKT_PROC_CNTXT:
-	case AGGR_FORCE_CLOSE:
-	case SRC_RSRC_GRP_01_RSRC_TYPE:
-	case SRC_RSRC_GRP_23_RSRC_TYPE:
-	case DST_RSRC_GRP_01_RSRC_TYPE:
-	case DST_RSRC_GRP_23_RSRC_TYPE:
 	case ENDP_INIT_CTRL:
 	case ENDP_INIT_CFG:
-	case ENDP_INIT_NAT:
 	case ENDP_INIT_HDR:
 	case ENDP_INIT_HDR_EXT:
 	case ENDP_INIT_HDR_METADATA_MASK:
@@ -84,8 +106,6 @@ static bool ipa_reg_id_valid(struct ipa *ipa, enum ipa_reg_id reg_id)
 	case ENDP_INIT_HOL_BLOCK_EN:
 	case ENDP_INIT_HOL_BLOCK_TIMER:
 	case ENDP_INIT_DEAGGR:
-	case ENDP_INIT_RSRC_GRP:
-	case ENDP_INIT_SEQ:
 	case ENDP_STATUS:
 	case IPA_IRQ_STTS:
 	case IPA_IRQ_EN:
@@ -110,6 +130,9 @@ const struct reg *ipa_reg(struct ipa *ipa, enum ipa_reg_id reg_id)
 static const struct regs *ipa_regs(enum ipa_version version)
 {
 	switch (version) {
+	case IPA_VERSION_2_5:
+	case IPA_VERSION_2_6L:
+		return &ipa_regs_v2_6L;
 	case IPA_VERSION_3_1:
 		return &ipa_regs_v3_1;
 	case IPA_VERSION_3_5_1:
diff --git a/drivers/net/ipa/ipa_reg.h b/drivers/net/ipa/ipa_reg.h
index 61b7c441ae95..77696478f7dd 100644
--- a/drivers/net/ipa/ipa_reg.h
+++ b/drivers/net/ipa/ipa_reg.h
@@ -53,6 +53,7 @@ struct ipa;
 /* enum ipa_reg_id - IPA register IDs */
 enum ipa_reg_id {
 	COMP_CFG,
+	COMP_SW_RESET,				/* IPA v2.x */
 	CLKON_CFG,
 	ROUTE,
 	SHARED_MEM_SIZE,
@@ -68,6 +69,7 @@ enum ipa_reg_id {
 	COUNTER_CFG,					/* Not IPA v4.5+ */
 	IPA_TX_CFG,					/* IPA v3.5+ */
 	FLAVOR_0,					/* IPA v3.5+ */
+	V2_ENABLED_PIPES,				/* IPA v2.6L */
 	IDLE_INDICATION_CFG,				/* IPA v3.5+ */
 	QTIME_TIMESTAMP_CFG,				/* IPA v4.5+ */
 	TIMERS_XO_CLK_DIV_CFG,				/* IPA v4.5+ */
@@ -629,6 +631,7 @@ enum ipa_reg_ipa_irq_uc_field_id {
 	UC_INTR,
 };
 
+extern const struct regs ipa_regs_v2_6L;
 extern const struct regs ipa_regs_v3_1;
 extern const struct regs ipa_regs_v3_5_1;
 extern const struct regs ipa_regs_v4_2;
diff --git a/drivers/net/ipa/reg/ipa_reg-v2.6L.c b/drivers/net/ipa/reg/ipa_reg-v2.6L.c
new file mode 100644
index 000000000000..41b4f96ff4cc
--- /dev/null
+++ b/drivers/net/ipa/reg/ipa_reg-v2.6L.c
@@ -0,0 +1,232 @@
+// SPDX-License-Identifier: GPL-2.0
+
+/* Copyright (C) 2022-2024 Linaro Ltd. */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/types.h>
+
+#include "../ipa_reg.h"
+#include "../ipa_version.h"
+
+static const u32 reg_comp_cfg_fmask[] = {
+	[COMP_CFG_ENABLE]				= BIT(0),
+	[GSI_SNOC_BYPASS_DIS]				= BIT(1),
+	[GEN_QMB_0_SNOC_BYPASS_DIS]			= BIT(2),
+	[GEN_QMB_1_SNOC_BYPASS_DIS]			= BIT(3),
+	[IPA_DCMP_FAST_CLK_EN]				= BIT(4),
+						/* Bits 5-31 reserved */
+};
+
+REG_FIELDS(COMP_CFG, comp_cfg, 0x00000038);
+
+/* Software reset and endpoint availability registers (IPA v2.x) */
+REG(COMP_SW_RESET, comp_sw_reset, 0x0000003c);
+
+REG(V2_ENABLED_PIPES, v2_enabled_pipes, 0x000005dc);
+
+static const u32 reg_route_fmask[] = {
+	[ROUTE_DIS]					= BIT(0),
+	[ROUTE_DEF_PIPE]				= GENMASK(5, 1),
+	[ROUTE_DEF_HDR_TABLE]				= BIT(6),
+	[ROUTE_DEF_HDR_OFST]				= GENMASK(16, 7),
+	[ROUTE_FRAG_DEF_PIPE]				= GENMASK(21, 17),
+						/* Bits 22-23 reserved */
+	[ROUTE_DEF_RETAIN_HDR]				= BIT(24),
+						/* Bits 25-31 reserved */
+};
+
+REG_FIELDS(ROUTE, route, 0x00000044);
+
+static const u32 reg_shared_mem_size_fmask[] = {
+	[MEM_SIZE]					= GENMASK(15, 0),
+	[MEM_BADDR]					= GENMASK(31, 16),
+};
+
+REG_FIELDS(SHARED_MEM_SIZE, shared_mem_size, 0x00000050);
+
+REG(IPA_BCR, ipa_bcr, 0x000005b0);
+
+static const u32 reg_local_pkt_proc_cntxt_fmask[] = {
+	[IPA_BASE_ADDR]					= GENMASK(16, 0),
+						/* Bits 17-31 reserved */
+};
+
+/* Offset must be a multiple of 8 */
+REG_FIELDS(LOCAL_PKT_PROC_CNTXT, local_pkt_proc_cntxt, 0x000005e0);
+
+static const u32 reg_counter_cfg_fmask[] = {
+	[EOT_COAL_GRANULARITY]				= GENMASK(3, 0),
+	[AGGR_GRANULARITY]				= GENMASK(8, 4),
+						/* Bits 5-31 reserved */
+};
+
+REG_FIELDS(COUNTER_CFG, counter_cfg, 0x000005e8);
+
+static const u32 reg_endp_init_ctrl_fmask[] = {
+	[ENDP_SUSPEND]					= BIT(0),
+	[ENDP_DELAY]					= BIT(1),
+						/* Bits 2-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_CTRL, endp_init_ctrl, 0x00000070, 0x0004);
+
+static const u32 reg_endp_init_cfg_fmask[] = {
+	[FRAG_OFFLOAD_EN]				= BIT(0),
+	[CS_OFFLOAD_EN]					= GENMASK(2, 1),
+	[CS_METADATA_HDR_OFFSET]			= GENMASK(6, 3),
+						/* Bit 7 reserved */
+	[CS_GEN_QMB_MASTER_SEL]				= BIT(8),
+						/* Bits 9-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_CFG, endp_init_cfg, 0x000000c0, 0x0004);
+
+static const u32 reg_endp_init_hdr_fmask[] = {
+	[HDR_LEN]					= GENMASK(5, 0),
+	[HDR_OFST_METADATA_VALID]			= BIT(6),
+	[HDR_OFST_METADATA]				= GENMASK(12, 7),
+	[HDR_ADDITIONAL_CONST_LEN]			= GENMASK(18, 13),
+	[HDR_OFST_PKT_SIZE_VALID]			= BIT(19),
+	[HDR_OFST_PKT_SIZE]				= GENMASK(25, 20),
+	[HDR_A5_MUX]					= BIT(26),
+	[HDR_LEN_INC_DEAGG_HDR]				= BIT(27),
+	[HDR_METADATA_REG_VALID]			= BIT(28),
+						/* Bits 29-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_HDR, endp_init_hdr, 0x00000170, 0x0004);
+
+static const u32 reg_endp_init_hdr_ext_fmask[] = {
+	[HDR_ENDIANNESS]				= BIT(0),
+	[HDR_TOTAL_LEN_OR_PAD_VALID]			= BIT(1),
+	[HDR_TOTAL_LEN_OR_PAD]				= BIT(2),
+	[HDR_PAYLOAD_LEN_INC_PADDING]			= BIT(3),
+	[HDR_TOTAL_LEN_OR_PAD_OFFSET]			= GENMASK(9, 4),
+	[HDR_PAD_TO_ALIGNMENT]				= GENMASK(13, 10),
+						/* Bits 14-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_HDR_EXT, endp_init_hdr_ext, 0x000001c0, 0x0004);
+
+REG_STRIDE(ENDP_INIT_HDR_METADATA_MASK, endp_init_hdr_metadata_mask,
+	   0x00000220, 0x0004);
+
+static const u32 reg_endp_init_mode_fmask[] = {
+	[ENDP_MODE]					= GENMASK(2, 0),
+						/* Bit 3 reserved */
+	[DEST_PIPE_INDEX]				= GENMASK(8, 4),
+						/* Bits 9-11 reserved */
+	[BYTE_THRESHOLD]				= GENMASK(27, 12),
+	[PIPE_REPLICATION_EN]				= BIT(28),
+	[PAD_EN]					= BIT(29),
+	[HDR_FTCH_DISABLE]				= BIT(30),
+						/* Bit 31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_MODE, endp_init_mode, 0x000002c0, 0x0004);
+
+static const u32 reg_endp_init_aggr_fmask[] = {
+	[AGGR_EN]					= GENMASK(1, 0),
+	[AGGR_TYPE]					= GENMASK(4, 2),
+	[BYTE_LIMIT]					= GENMASK(9, 5),
+	[TIME_LIMIT]					= GENMASK(14, 10),
+	[PKT_LIMIT]					= GENMASK(20, 15),
+	[SW_EOF_ACTIVE]					= BIT(21),
+	[FORCE_CLOSE]					= BIT(22),
+						/* Bit 23 reserved */
+	[HARD_BYTE_LIMIT_EN]				= BIT(24),
+						/* Bits 25-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_AGGR, endp_init_aggr, 0x00000320, 0x0004);
+
+static const u32 reg_endp_init_hol_block_en_fmask[] = {
+	[HOL_BLOCK_EN]					= BIT(0),
+						/* Bits 1-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_HOL_BLOCK_EN, endp_init_hol_block_en,
+		  0x000003c0, 0x0004);
+
+/* Entire register is a tick count */
+static const u32 reg_endp_init_hol_block_timer_fmask[] = {
+	[TIMER_BASE_VALUE]				= GENMASK(31, 0),
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_HOL_BLOCK_TIMER, endp_init_hol_block_timer,
+		  0x00000420, 0x0004);
+
+static const u32 reg_endp_init_deaggr_fmask[] = {
+	[DEAGGR_HDR_LEN]				= GENMASK(5, 0),
+	[SYSPIPE_ERR_DETECTION]				= BIT(6),
+	[PACKET_OFFSET_VALID]				= BIT(7),
+	[PACKET_OFFSET_LOCATION]			= GENMASK(13, 8),
+	[IGNORE_MIN_PKT_ERR]				= BIT(14),
+						/* Bit 15 reserved */
+	[MAX_PACKET_LEN]				= GENMASK(31, 16),
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_DEAGGR, endp_init_deaggr, 0x00000470, 0x0004);
+
+static const u32 reg_endp_status_fmask[] = {
+	[STATUS_EN]					= BIT(0),
+	[STATUS_ENDP]					= GENMASK(5, 1),
+						/* Bits 6-7 reserved */
+	[STATUS_LOCATION]				= BIT(8),
+						/* Bits 9-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_STATUS, endp_status, 0x000004c0, 0x0004);
+
+/* Valid bits defined by enum ipa_irq_id; only used for GSI_EE_AP */
+REG(IPA_IRQ_STTS, ipa_irq_stts, 0x00001008 + 0x1000 * GSI_EE_AP);
+
+/* Valid bits defined by enum ipa_irq_id; only used for GSI_EE_AP */
+REG(IPA_IRQ_EN, ipa_irq_en, 0x0000100c + 0x1000 * GSI_EE_AP);
+
+/* Valid bits defined by enum ipa_irq_id; only used for GSI_EE_AP */
+REG(IPA_IRQ_CLR, ipa_irq_clr, 0x00001010 + 0x1000 * GSI_EE_AP);
+
+static const u32 reg_ipa_irq_uc_fmask[] = {
+	[UC_INTR]					= BIT(0),
+						/* Bits 1-31 reserved */
+};
+
+REG_FIELDS(IPA_IRQ_UC, ipa_irq_uc, 0x0000101c + 0x1000 * GSI_EE_AP);
+
+/* Valid bits defined by ipa->available */
+REG_STRIDE(IRQ_SUSPEND_INFO, irq_suspend_info,
+	   0x00001098 + 0x1000 * GSI_EE_AP, 0x0004);
+
+static const struct reg *reg_array[] = {
+	[COMP_CFG]			= &reg_comp_cfg,
+	[COMP_SW_RESET]			= &reg_comp_sw_reset,
+	[V2_ENABLED_PIPES]		= &reg_v2_enabled_pipes,
+	[ROUTE]				= &reg_route,
+	[SHARED_MEM_SIZE]		= &reg_shared_mem_size,
+	[IPA_BCR]			= &reg_ipa_bcr,
+	[LOCAL_PKT_PROC_CNTXT]		= &reg_local_pkt_proc_cntxt,
+	[COUNTER_CFG]			= &reg_counter_cfg,
+	[ENDP_INIT_CTRL]		= &reg_endp_init_ctrl,
+	[ENDP_INIT_CFG]			= &reg_endp_init_cfg,
+	[ENDP_INIT_HDR]			= &reg_endp_init_hdr,
+	[ENDP_INIT_HDR_EXT]		= &reg_endp_init_hdr_ext,
+	[ENDP_INIT_HDR_METADATA_MASK]	= &reg_endp_init_hdr_metadata_mask,
+	[ENDP_INIT_MODE]		= &reg_endp_init_mode,
+	[ENDP_INIT_AGGR]		= &reg_endp_init_aggr,
+	[ENDP_INIT_HOL_BLOCK_EN]	= &reg_endp_init_hol_block_en,
+	[ENDP_INIT_HOL_BLOCK_TIMER]	= &reg_endp_init_hol_block_timer,
+	[ENDP_INIT_DEAGGR]		= &reg_endp_init_deaggr,
+	[ENDP_STATUS]			= &reg_endp_status,
+	[IPA_IRQ_STTS]			= &reg_ipa_irq_stts,
+	[IPA_IRQ_EN]			= &reg_ipa_irq_en,
+	[IPA_IRQ_CLR]			= &reg_ipa_irq_clr,
+	[IPA_IRQ_UC]			= &reg_ipa_irq_uc,
+	[IRQ_SUSPEND_INFO]		= &reg_irq_suspend_info,
+};
+
+const struct regs ipa_regs_v2_6L = {
+	.reg_count	= ARRAY_SIZE(reg_array),
+	.reg		= reg_array,
+};

-- 
2.56.1

