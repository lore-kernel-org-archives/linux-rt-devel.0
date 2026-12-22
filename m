Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950646;
	b=3eX0y4L3whl3grnm40B8rMMjgqzxe3HkRE5xEp0DP+Vv9CGVKASn4pN0etlkFoYEyRKR
	 /owOMo/nf8VGUs+MnN0PZrg+9Lyp3rCdRSwXK0UiyCtuGs+9Pf2YNaBHSAS4TuAIjoLao
	 1y3nJ3Nz4ZlfPiqj9nt5sfcaDYJ+dt/FpKz+EAGKH1OC1EZh4PGkxVn4uuSG5BDZ2uukI
	 aLrJ3/0mDDjARpPoaDWBp8HmtHwHxGSUD3V9aUty+1VG5mM5v54YTDcw5Joq4DdHsbisp
	 14ey/AXLev2CObKvLfSB750P1Hd5G5shtif148o5e2rwAJFWr3yIpjwlCUFkgtOl1Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950646;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iu0Ci+Oyf5R0/f01JJ1vVTytbNvyVwv61OLPJbXYeBs=;
	b=tMuetW2bEXPWpuWiZYKKXsFA3G9boEXEeSCogUv1VmtLiv/SnqDkx+MZfnPbDuTCZcMM
	 xjvz1EQVpt7EDWRLMpF609UDtZT8IIWz02jHdftfWQFFEUSQ6b68g6ZQNMV2mgaWKEZAz
	 fcz9rju114KGyURFovm0CSigUDlO9ayPUAGAtxlehVOP8dgY6TezUgxZPCNSkGfYgudSk
	 oWfuATCHeUBaxcCm31MsG4lBhNegDmiudCkd7fUzpZh0CH7KgWNnNvwLLLv6hcC26qAqy
	 0yepb5rifeXCTDMWEWYi8olXGspCUv1nRorp4FGGphhHDVCUyX4TlpeGyct6hRhm0cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=vzqATlvb;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=duWpy+N0;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E72D606ABB4
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 14:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E72D606ABB4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=vzqATlvb;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=duWpy+N0
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950602; bh=iu0Ci+Oyf5R0/f01JJ1vVTy
	tbNvyVwv61OLPJbXYeBs=; b=vzqATlvbd/JOnK7EeWTVwel/Gahaxr2jFkWBL2nfg/QXk1x9Gh
	OXI2zjQ8aYYcKwI9jrkk80gdYb+fauGkgMBw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950602; bh=iu0Ci+Oyf5R0/f01JJ1vVTy
	tbNvyVwv61OLPJbXYeBs=; b=duWpy+N0MY80wMnPuUIhbOaiUPocTAodadFGlVHUMaYqnk53hU
	aBbg+7Wh3ea8gP5CLJG2P+SPu0WoLDSsAdVVgMSO8ItUFs3qmRIbKXyP0koyhiZegGSrpO0Lq7q
	BzoCVTph4X0hpF+1pWI/YiGVjHYvmB7mct3lwM0h+qbwvwEWra5k8GAOGEj5bCl01fLh7CEH5nD
	IgPFsXCBKEYeJPvcNKyhURLkinH93EzSiun0KY6qFrAgP83Wa48W2940x/eAPnjhQ3wvEtPVu5c
	nwtqUacVsrNpPJ85ettB4S9cFlvkoJneEQb5DcgD1x1aX/cO/V1LUsdb0oNpC3et7Bg==;
Message-Instance: m=1; h=sha256:ZhAco67/j7eZzzuVxlmGyBOJgT6yvbD7Jy3+Hbgf
	XkI=:zHZZSqZZacdrBADqzgjjHx6m+UfOxjK8I91TAR1lp6Y=;
DKIM2-Signature: i=1; m=1; t=1797950602; d=mainlining.org; mf=PHNldG90YXVA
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
	ed25519-sha256:sxpSCR/MpFqSfVFYSdVISTMMd4rLR1OoHcsyrgejZzaCJqqKQBihrQYzCPAd
	QqK8TZAmUaz9nd+0Pk8I9f0EAg==|v2-mldsa44-20261206:mldsa44:3rG3IhphuTS1L3s7
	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|v2-rsa-20261206:rsa-sha256:
	Z8T1RJIgU0R15ZnAVxAvo0eHfPiipZlbt4qJyt9WV6DAK8ApHspj5tk0fnEhUi8/d1SV5Kf8
	P/Rp7LgMvBf+cCwoeSbBl8wWs81grUo+M9B/ci8iBjlNUtzkQ803CDg3pxFv2foq2ipnVLkZ
	G0mPRqix7714qP7KtpFPI95U18O2OQjhylukvnwfdoAXyIumXWJZsv3OjLYbZB6GaAdd/E1x
	iqpksBpfKR32FzsclPLQTWvxc35//oLsJzMBre9s7lQ3ugbjq9W3dAgugjW0DebN0Mfh78eY
	DvRzPZkKnY2ckOog0FZtkDixOVaET067wDDt+cNY7DwYDu1OJMHfrg==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Tue, 22 Dec 2026 17:43:17 +0300
Subject: [PATCH v4 03/16] net: ipa: add IPA v2.x register definitions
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
Message-Id: <20261222-qcom-ipa2-support-v4-3-ac7b6601260d@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797950597; l=22312;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=zHZZSqZZacdrBADqzgjjHx6m+UfOxjK8I91TAR1lp6Y=;
 b=U4zp7WZnusuBi8W1NeoFC9XATVd2GoTqKgr8VEF0QxyTzbTkhNgOJWTe2n/0pD+SYTZ9MZTks
 mFFiFdo2hEbCL8iyfNGy5V43q9yrztF3fD7Y1Uf/BTPmpfRAhfb3OqK
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x hardware uses a different register layout from the v3.0+
hardware the driver already supports: the per-endpoint ENDP_INIT
registers are 32-bit strided registers starting at 0x0070 instead of
blocks at 0x0800, and a few registers are new or absent.  Add a
register table for each of the v2.5 and v2.6L variants, based on the
vendor register headers; the two layouts are identical except that
v2.6L adds the V2_ENABLED_PIPES register.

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
 drivers/net/ipa/ipa_reg.c           |  58 ++++++---
 drivers/net/ipa/ipa_reg.h           |   4 +
 drivers/net/ipa/reg/ipa_reg-v2.5.c  | 229 +++++++++++++++++++++++++++++++++++
 drivers/net/ipa/reg/ipa_reg-v2.6L.c | 232 ++++++++++++++++++++++++++++++++++++
 5 files changed, 507 insertions(+), 18 deletions(-)

diff --git a/drivers/net/ipa/Makefile b/drivers/net/ipa/Makefile
index 7bfab02b27b9..6ab1f5bd942a 100644
--- a/drivers/net/ipa/Makefile
+++ b/drivers/net/ipa/Makefile
@@ -2,7 +2,7 @@
 #
 # Makefile for the Qualcomm IPA driver.
 
-IPA_REG_VERSIONS	:=	3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.5
+IPA_REG_VERSIONS	:=	2.5 2.6L 3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.5
 
 # Some IPA versions can reuse another set of GSI register definitions.
 GSI_REG_VERSIONS	:=	3.1 3.5.1 4.0 4.5 4.9 4.11 5.0
diff --git a/drivers/net/ipa/ipa_reg.c b/drivers/net/ipa/ipa_reg.c
index 30bd69f4c147..3e982afd255d 100644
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
@@ -110,6 +130,10 @@ const struct reg *ipa_reg(struct ipa *ipa, enum ipa_reg_id reg_id)
 static const struct regs *ipa_regs(enum ipa_version version)
 {
 	switch (version) {
+	case IPA_VERSION_2_5:
+		return &ipa_regs_v2_5;
+	case IPA_VERSION_2_6L:
+		return &ipa_regs_v2_6L;
 	case IPA_VERSION_3_1:
 		return &ipa_regs_v3_1;
 	case IPA_VERSION_3_5_1:
diff --git a/drivers/net/ipa/ipa_reg.h b/drivers/net/ipa/ipa_reg.h
index 61b7c441ae95..d95b6ec256ce 100644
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
@@ -629,6 +631,8 @@ enum ipa_reg_ipa_irq_uc_field_id {
 	UC_INTR,
 };
 
+extern const struct regs ipa_regs_v2_5;
+extern const struct regs ipa_regs_v2_6L;
 extern const struct regs ipa_regs_v3_1;
 extern const struct regs ipa_regs_v3_5_1;
 extern const struct regs ipa_regs_v4_2;
diff --git a/drivers/net/ipa/reg/ipa_reg-v2.5.c b/drivers/net/ipa/reg/ipa_reg-v2.5.c
new file mode 100644
index 000000000000..f16504d2b917
--- /dev/null
+++ b/drivers/net/ipa/reg/ipa_reg-v2.5.c
@@ -0,0 +1,229 @@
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
+/* Software reset register (IPA v2.x) */
+REG(COMP_SW_RESET, comp_sw_reset, 0x0000003c);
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
+const struct regs ipa_regs_v2_5 = {
+	.reg_count	= ARRAY_SIZE(reg_array),
+	.reg		= reg_array,
+};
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
2.98.0

