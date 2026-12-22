Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950612;
	b=PggWNDq16UMaVY/AjZReO1yqiDitR1KXboFAXC5QQb2brUXGQPujQ8gNR1gflBbePqGN
	 ojtlnBGL07s8gYucfKelQg/dWH6X8ofk0IAJNkd1gsreZxb5yn37HV5PBJtdLkfFGNXWr
	 hKEFHs+c+6Y1mugWR+9bvauo+qSWu6MqKVAQO8UrgQQtokIWky9wPF7S2YYJZkdMYC9js
	 6TcRSNPQh5/tgA7oYP7ZzqTlvSyQq/oYWRJ1zHu3CNLGgCLwX27y8VC6lNh1CiqGKdUiD
	 O9j4sic+DeRIyK319xM1JTRK8lSpWbqgDG/5LvFC3SSNTmiCNLiFeAvdMx4JMBbS1EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950612;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=f+eimBD2gLrgUgdyDuqlKojyxRk6Lex09Wfjb4ikAJE=;
	b=FTNZBl5APY2D/TPKn46bBy4SeJweU3tCEG9cnU8gRf41eC7+kfzj9KqqirGo6MXdUxa7
	 cLz9Ny4DebY/SYubVA6N4+GctGf9JUf/l5PSmA9ny1BElWrDf3DmEmdxKM2N48gijGxg1
	 e/NNFSqM9+XUepYde4krth9Tnc+smkBCK+q2kiNpa95m8/6MFVTnw45W6yG2XzmCZnpLu
	 2NagpvqAB4I+C0dXS+wtwWCS0ZaksqMBA4QKi41UUom1xiIz3/Y77eWPEstjfjBwY2kMN
	 aii7W+FCQNGIzNq0mKf+R2b+uVjZC4D7Yz2po+ERGIQIJPQRrkF6O7+IOWIK8GA+gyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b="/6IJ3UZR";
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=mLkCP8Hx;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC6C606A6A9
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 14:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DC6C606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=/6IJ3UZR;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=mLkCP8Hx
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950599; bh=f+eimBD2gLrgUgdyDuqlKoj
	yxRk6Lex09Wfjb4ikAJE=; b=/6IJ3UZRa+yIuUP+q2cNYrofPhZ6yeI+HiW289jk0miA6VY1ie
	h2xp4Q1tKJxoqa+2JWG3KlpIhUB9eJREc5CA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950599; bh=f+eimBD2gLrgUgdyDuqlKoj
	yxRk6Lex09Wfjb4ikAJE=; b=mLkCP8Hx1SNEH+/MqmozJmnZ/2fXejal01bhsOPau6lbeZiKGc
	h8k4gz45zdJvMrMDMJKWCIDh8q2KeNq3+7xv1MdJw1e/vizU2yhhQxxtnVYa+OahwsFdaKzYz+V
	iTJDobN8vbUOXU4MfXLEdB1yX8G8UIg5EeztlGBaoLwDf2Axm4WE1XuG9JeypasXKtAdWeyo5Do
	mnHorC6AK10I0vCFV/9GPcrIIslb5IwdmO+AnFNJ3GdmaowLU7hWp9bCmMYsRTRjy8LENnqhYQ3
	y2KSfZsAmYCAMtiI1lvp6AoF89z5zpHBRK4Ug0eKBBHjJ9q0rblem/rFxg0DWJF2/Cw==;
Message-Instance: m=1; h=sha256:GbF3aZLh+09PCEu7e1xaif0mAD7ePyjXiGG4gpe8
	/mM=:+2nlx2YllHCSKZIgJY8ih9m+o+uWGCnQE5ad8RVW01k=;
DKIM2-Signature: i=1; m=1; t=1797950599; d=mainlining.org; mf=PHNldG90YXVA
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
	ed25519-sha256:yK6kg4J0mx2fnHMRP5VRdjIELhYTFKZKtsBY8CXcVAWFHTc1HaAb0UpRkFhz
	MwETyMEkMd1dL1FO7NKu5uS8BA==|v2-mldsa44-20261206:mldsa44:KfCcRYJmOZx7ORbA
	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|v2-rsa-20261206:rsa-sha256:
	mVMwgQAoq+WcEHkr7mXUm4oQE87yNonQ3zXw0ui0aLwCqA3bDaPd0e5YJIgMbzixkZ16yn8J
	hZZXfXwBAzT//mmxuERlB4atF1plwIMSU3jC+NkaJ+e6osbseGVDQl1uB9nUbjkcjc80CpCU
	RMLR0gUd9BZkZR10Mxr3Cg+DLwhHXjzt4KWPAwQIL4UoqBh2ogyIi9USf93HnKfdOLlinSfu
	dmQ7CiPVhUueXgRRoDSxEnl70ZGj1aOTUF15x9bxbc3OE7CsFCBiTkwrwnADso2HPAOzU3Rs
	yix3/K6RHqolDET3qN64+ALwzQ3fKAex55ZM+luUWtaXVRhMQVyVIQ==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Tue, 22 Dec 2026 17:43:15 +0300
Subject: [PATCH v4 01/16] net: ipa: add IPA v2.x version definitions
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
Message-Id: <20261222-qcom-ipa2-support-v4-1-ac7b6601260d@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797950597; l=7356;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=+2nlx2YllHCSKZIgJY8ih9m+o+uWGCnQE5ad8RVW01k=;
 b=eXXxwE0QrK+TdOhEwnT4KT0LGF6sqkCB9oWfi3XxpJdckRH6Wlro3boRmBhNZtB8RGnB+KRRP
 QhqG3B0op9uBwAoaegyxVNwBI1pQy6NA02NPzh4K8RP2FKRwjZafFS5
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
2.98.0

