Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189281;
	b=z2BZg8DNbvAZS7mCIlk9B2Mr1RWnPHQ88CNsCkp0qwMSfttZnbYDUoL34RtX9RhOUQB6
	 ha1ZDKPKgHPss2Lsh+r9/gn9uDUgcDy/wHBK9hHOrLdElqopxpXzmZ6yzHWUgf6/K7NTh
	 sUWwBfExu0hJ6Gtm3E9wHTahVxQ3fbXo9QnKVI2EbAm/1ypkgsXoXZ1xfbQJRbe2pjjTO
	 +a19XefnWkN2JqTJKrz7xTiVuFpkG9fUpJzZqBza2Hfqd+UzsJSwAkIgYNXg4lrkrGzaK
	 WyD8rW2VvtmytiWUBnG1Q1Xn0QFmFhuNgTHzYmyZkMJ3YmvZ425Kdl3aaOrt298xECg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189281;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FrJZIWq5/YSd9JSFgmyEjzGVyJIjGqEa8envjiya56M=;
	b=SXhAxZS0EX0aeekausWQkr5Ogp8RH4bOLTjMiVp5Ow7UdfGpDEe1EmaK1IbOVsNorU6y
	 9sBDkOyxKQLI+e82NenfU6Knm874nkw66sXBxlJmH3lhWCW4woIgGvAXcOayTskkFGb24
	 koaL+mKUkloUnpQMvoAAiKQN9eC1wfHOU/HMTJgLlmvETsRp29LaXy3BUS+NQvGYu3k2d
	 GhiMYdrXxFEXdnTVTfAhAKag4vQh5XHsATHb3HAZ8KOhEipXFOyX4fPzHHOa3iSt+G7R8
	 MfCWDTDrQ+/M1OKIAsfG9bvQ/pXKLUp+eTAQRAUcgzDO0RG6AqkCkShkWjGKNjhtheQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=3PsPDg3W;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=Xw6C7hvD;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A5B460A3810
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 19:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A5B460A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=3PsPDg3W;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=Xw6C7hvD
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189256; bh=FrJZIWq5/YSd9JSFgmyEjzG
	VyJIjGqEa8envjiya56M=; b=3PsPDg3WuwGLUcdFgZPQw+0CtZwZ/n35NJZ/pmUKX24iJ8B59d
	b7+FrfVlQevMkdTBSNr78MHQTM4Q18eiQhCg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189256; bh=FrJZIWq5/YSd9JSFgmyEjzG
	VyJIjGqEa8envjiya56M=; b=Xw6C7hvDUCCInL5ZLRe9Dke6+1LcRS1aScJ3kX4k3GBMIbAXZ7
	Vq3hMJzoOGlmwJmJfOOZAtmngJYNor2txK6XpQb5qhOS5B7JRYkNmqHFAtP1fDZl2hLgOc8/OIe
	MSA64wGtevOWTPVeOb9GnRu7Pz/O6hIex9SWhVHxJD9X5DPG8P4bLp/QF5QdVi1EMLXNbnZD6JS
	yQP4WSi8TIQWLHRD/kMrALLMEo0nxGr/fHLy4WzdZE8P0wanzAbKnfY2rMVR4hfRIEDUdDTZ32n
	bHPxN8/7TQNg4XHupAUbeZJKWhuYRPXbKZVuWyh3DV2zbS/EiLSYaJLQHCUMdg1NPQg==;
Message-Instance: m=1; h=sha256:aOInugaQ/PVvBy77PFFMz+KVWchJYBc0JlT3Phuu
	1U4=:LNC8l7Z8DNF7BUuZPZFZU0/98Y5NWr+dw6ifXBleXBc=;
DKIM2-Signature: i=1; m=1; t=1797189256; d=mainlining.org; mf=PHNldG90YXVA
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
	ed25519-sha256:6URKoL6UrPumDJQDNdkqthDAifQ9owUDii18uFVVjkP4TNY6PEOo6U56IFbB
	CHwjx4E8YloworipsHjVwYqrBw==|v2-mldsa44-20261206:mldsa44:QvBf41dzyokaOtXV
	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|v2-rsa-20261206:rsa-sha256:
	HiM3ws79Vwsr99gpCQjTWYKxCiIClQK9qNTKIK/wEGSsEvg3r0R91YfoJnGmLhWIcaR9Nh2J
	MDTlRDzj9b8omIOOmNKOsTOURki2NZoLiCWDrRAZOtlnWV5W/8l5v10g7bLFNyYNo03sy2cu
	wz3giovEdMgfcIqIHnz7wE1POpFHh/KIeTTR4W4f5u/HRnbUWwtKFwHY0uy3IkXFYZtfT5HY
	lcGSymeev7ivh720IIK5BUUadOK0WqFbygnAAEZzpm4pXxqdFwfyJiKH3ERWrIOoa2h7OXUK
	buiZSLNQCuLaPwA7IPrbki1hy1wCKJKmRI2G0NCs5SjQFe8fbvOcjg==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Sun, 13 Dec 2026 22:14:12 +0300
Subject: [PATCH v3 01/16] net: ipa: add IPA v2.x version definitions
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
Message-Id: <20261213-qcom-ipa2-support-v3-1-1f3397d83fa1@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189253; l=7356;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=LNC8l7Z8DNF7BUuZPZFZU0/98Y5NWr+dw6ifXBleXBc=;
 b=P+uc0XKVywC70pFkYw8uu07G/V+HTOqN3F7/BHSdusw1oA6rw1MvHEst5vuxeqxRfWafPXpca
 1TgvdKcdKluDmTlcZf1HH1Plqj0dgVCwEJuHImc8J/e7fIoM7TqHgoU
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x hardware uses BAM rather than GSI as its DMA transport, and its
IPA-resident table entries and command fields are 32 bits wide, unlike
the 64-bit GSI hardware that follows.

Add IPA_VERSION_2_0, IPA_VERSION_2_5 and IPA_VERSION_2_6L to enum
ipa_version, together with predicate macros to tell the two apart.
Extend struct ipa with the table and rule bookkeeping the v2.x table
setup will need: separate filter and route tables (including IPv6 filter
tables), per-IP-version uplink filter rule sets, a downlink match-all
rule, a WAN route rule, a system header table and processing context,
and a zeroed system window. Document the new struct ipa members with
kernel-doc.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/ipa.h         | 75 +++++++++++++++++++++++++++++++++++++++++++
 drivers/net/ipa/ipa_version.h | 15 +++++++++
 2 files changed, 90 insertions(+)

diff --git a/drivers/net/ipa/ipa.h b/drivers/net/ipa/ipa.h
index 7ef10a4ff35e..2cdba687dcb1 100644
--- a/drivers/net/ipa/ipa.h
+++ b/drivers/net/ipa/ipa.h
@@ -33,6 +33,40 @@ struct ipa_smp2p;
  * @power:		IPA power information
  * @table_addr:		DMA address of filter/route table content
  * @table_virt:		Virtual address of filter/route table content
+ * @filter_table_addr:	DMA address of IPA v2.x IPv4 filter table content
+ * @filter_table_virt:	Virtual address of IPA v2.x IPv4 filter table content
+ * @filter_table_size:	Size (bytes) of IPA v2.x IPv4 filter table content
+ * @filter_table_addr_v6:	DMA address of IPA v2.x IPv6 filter table content
+ * @filter_table_virt_v6:	Virtual address of IPA v2.x IPv6 filter table content
+ * @filter_table_size_v6:	Size (bytes) of IPA v2.x IPv6 filter table content
+ * @ap_filter_rule_addr:	DMA address of the AP's match-all filter rule
+ * @ap_filter_rule_virt:	Virtual address of the AP's match-all filter rule
+ * @modem_flt_rule_virt:	Filter rule sets installed for the AP's uplink
+ *				pipe, indexed by IP version
+ * @modem_flt_rule_addr:	DMA addresses of the filter rule sets, indexed
+ *				by IP version
+ * @modem_flt_rule_size:	Sizes (bytes) of the filter rule sets, indexed
+ *				by IP version
+ * @dl_flt_rule_virt:	Virtual address of the match-all rule for the
+ *			modem's TX pipe
+ * @dl_flt_rule_addr:	DMA address of the match-all rule for the modem's
+ *			TX pipe
+ * @dl_flt_rule_size:	Size (bytes) of the match-all rule for the modem's
+ *			TX pipe
+ * @wan_route_rule_addr:	DMA address of the route rule that delivers
+ *				downlink traffic to the AP WAN pipe
+ * @wan_route_rule_virt:	Virtual address of the route rule that delivers
+ *				downlink traffic to the AP WAN pipe
+ * @proc_ctx_virt:		Virtual address of the processing context for
+ *				the QMAP mux
+ * @proc_ctx_addr:		DMA address of the processing context for the
+ *				QMAP mux
+ * @proc_ctx_size:		Size (bytes) of the QMAP processing context
+ * @route_table_addr:	DMA address of IPA v2.x route table content
+ * @route_table_virt:	Virtual address of IPA v2.x route table content
+ * @route_table_size:	Size (bytes) of IPA v2.x route table content
+ * @ap_route_rule_addr:	DMA address of the AP's match-all route rule
+ * @ap_route_rule_virt:	Virtual address of the AP's match-all route rule
  * @route_count:	Total number of entries in a routing table
  * @modem_route_count:	Number of modem entries in a routing table
  * @filter_count:	Maximum number of entries in a filter table
@@ -54,6 +88,11 @@ struct ipa_smp2p;
  * @zero_addr:		DMA address of preallocated zero-filled memory
  * @zero_virt:		Virtual address of preallocated zero-filled memory
  * @zero_size:		Size (bytes) of preallocated zero-filled memory
+ * @system_hdr_addr:	DMA address of the IPA v2.x system header table
+ * @system_hdr_virt:	Virtual address of the IPA v2.x system header table
+ * @system_hdr_size:	Size (bytes) of the IPA v2.x system header table
+ * @system_window_page:	Page for the zeroed window mapped at the IPA v2.x
+ *			system table range
  * @endpoint_count:	Number of defined bits in most bitmaps below
  * @available_count:	Number of defined bits in the available bitmap
  * @defined:		Bitmap of endpoints defined in config data
@@ -82,6 +121,34 @@ struct ipa {
 
 	dma_addr_t table_addr;
 	__le64 *table_virt;
+	/* Separate filter/route table content used on IPA v2.x */
+	dma_addr_t filter_table_addr;
+	void *filter_table_virt;
+	size_t filter_table_size;
+	dma_addr_t filter_table_addr_v6;
+	void *filter_table_virt_v6;
+	size_t filter_table_size_v6;
+	dma_addr_t ap_filter_rule_addr;
+	void *ap_filter_rule_virt;
+	/* Rule sets installed for the AP's uplink pipe, indexed by IP version */
+	void *modem_flt_rule_virt[2];
+	dma_addr_t modem_flt_rule_addr[2];
+	size_t modem_flt_rule_size[2];
+	/* Match-all rule set for the modem's TX (downlink to AP) pipe */
+	void *dl_flt_rule_virt;
+	dma_addr_t dl_flt_rule_addr;
+	size_t dl_flt_rule_size;
+	dma_addr_t wan_route_rule_addr;
+	void *wan_route_rule_virt;
+	/* Processing context for the QMAP mux */
+	void *proc_ctx_virt;
+	dma_addr_t proc_ctx_addr;
+	size_t proc_ctx_size;
+	dma_addr_t route_table_addr;
+	void *route_table_virt;
+	size_t route_table_size;
+	dma_addr_t ap_route_rule_addr;
+	void *ap_route_rule_virt;
 	u32 route_count;
 	u32 modem_route_count;
 	u32 filter_count;
@@ -110,6 +177,14 @@ struct ipa {
 	void *zero_virt;
 	size_t zero_size;
 
+	/* System (DRAM) header table used by IPA v2.x */
+	dma_addr_t system_hdr_addr;
+	void *system_hdr_virt;
+	size_t system_hdr_size;
+
+	/* Zeroed window mapped at the v2.x system table range */
+	struct page *system_window_page;
+
 	/* Bitmaps indicating endpoint state */
 	u32 endpoint_count;
 	u32 available_count;
diff --git a/drivers/net/ipa/ipa_version.h b/drivers/net/ipa/ipa_version.h
index c157c72a5bad..b89210b6c2bb 100644
--- a/drivers/net/ipa/ipa_version.h
+++ b/drivers/net/ipa/ipa_version.h
@@ -10,6 +10,9 @@
 
 /**
  * enum ipa_version
+ * @IPA_VERSION_2_0:	IPA version 2.0
+ * @IPA_VERSION_2_5:	IPA version 2.5
+ * @IPA_VERSION_2_6L:	IPA version 2.6L
  * @IPA_VERSION_3_0:	IPA version 3.0/GSI version 1.0
  * @IPA_VERSION_3_1:	IPA version 3.1/GSI version 1.0
  * @IPA_VERSION_3_5:	IPA version 3.5/GSI version 1.2
@@ -29,8 +32,14 @@
  *
  * Defines the version of IPA (and GSI) hardware present on the platform.
  * Please update ipa_version_string() whenever a new version is added.
+ *
+ * IPA v2.x hardware uses BAM rather than GSI as its DMA transport, and its
+ * IPA-resident table entries and command fields are 32 bits wide.
  */
 enum ipa_version {
+	IPA_VERSION_2_0,
+	IPA_VERSION_2_5,
+	IPA_VERSION_2_6L,
 	IPA_VERSION_3_0,
 	IPA_VERSION_3_1,
 	IPA_VERSION_3_5,
@@ -49,6 +58,12 @@ enum ipa_version {
 	IPA_VERSION_COUNT,			/* Last; not a version */
 };
 
+/* IPA v2.x uses BAM; v3.0+ uses GSI as its DMA transport */
+#define IPA_HAS_GSI(version)		((version) > IPA_VERSION_2_6L)
+
+/* IPA v2.x hardware is 32-bit; v3.0+ is 64-bit */
+#define IPA_IS_64BIT(version)		((version) > IPA_VERSION_2_6L)
+
 /* Execution environment IDs */
 enum gsi_ee_id {
 	GSI_EE_AP		= 0x0,

-- 
2.56.1

