Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189283;
	b=ObqUvLpiOnp8QA+Fh9EIbhraFzKiqKHPt4CtwVKrnG0Tk/jRvX4IKmaSRDT7rX6aPXsD
	 e0NfkJEBxfMTJETay0cLnEFTo00WdKHdqodUibNjHLArPfrOe6UyHIQ+SDjCtOmquA73K
	 NX1MbXUkHZ6OZLMFalk2gmFfyCySYCXiGZZyChIkae37BieYx3Lifnu5WQXX2kX5vMkpA
	 Iwy7vp2RYjD4LidN2o8s7vf3ffK8gFji7aHBV5ilZWV2q1ZQX32Xc72xmU3Ai2WwlcKH3
	 S5GKoj+EW/+YH+OrI+7ihrGoWmPCwh6C3blDezqUeZYqk3/4ispHMnrS9W7/i4dpVhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189283;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UfVufJyFrm/7Wm7muUF4YBHW5sFIXD6wgSq8LggpUTw=;
	b=xh6klsn/D58NMxr0lqynd1JsAjUV/K3ZNKUw4Y+5cgtJ5zWKjEZCLmS+TVrjqQYxEF7Z
	 Yqjr12xCeBoqrmq10UTN8h4YWVOeTxL2LCxgDKeIvHwKnHep54AralwTYyQA9gg3/Z6Ov
	 CsFNNZXRkKUmSe/YFlIbccu/tI5KuOOZ6FYVVpJuRhCDU1MVkySRzM7SAT5zQpSoXeMtA
	 KR83g8Txz9mfNjagxOm2NwdnQSw1qShBurmvdnkZOFR0a3x8l9Wj7fMObyH7IWiwOWHYv
	 MZSRcwiTUJKYXO6aPUlkln/bvHznusTG83ZoQpS7J6G3oBHdCqNHfDQ6d9P4aaYhcng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=P0WeHKy6;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=tfTNIfjx;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6414D606A32C
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 19:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6414D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=P0WeHKy6;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=tfTNIfjx
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189267; bh=UfVufJyFrm/7Wm7muUF4YBH
	W5sFIXD6wgSq8LggpUTw=; b=P0WeHKy6o6iWl+w2BmqmlEVgnGAsKrY3A1gulmF32Mf0a4PWul
	MyMk8g3mG0hzC7nBeaEKvzWc3Q/JNl3XhDCg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189267; bh=UfVufJyFrm/7Wm7muUF4YBH
	W5sFIXD6wgSq8LggpUTw=; b=tfTNIfjxUmQq9CDUgIozPir6nHSOjjeILRGScrUFLCwIgU2yYO
	uHxXTEEB7OMzT0HfKhtuiE+xCoS2BunkI6m9dXb1CiTBbG42PhcgMpm+rSiaQXTsKJ/7xQi0SR8
	qrR2Nq9KOxhzt7UQ8CzB/+9KNauA9P4iw4fClGPxmbor+kc1a40E0dNIgQMLAWdmIlw9SD3TVLe
	l9gs/t/7ZEQPNCxfvIU0tmkonvvfoKrwTGr/kEggpO+EpscwwSXKXWMA4lC6LayKqFRRlHNF4uw
	JK8o4z9fLGHxuSbsEhoEbcgTZ+edNWIN1HCA5uqeYGRuBQ2PQVGJg3gwLjAmts+wU7g==;
Message-Instance: m=1; h=sha256:4dyFptQYupfvyCEvoAoXpk4kVl+y4T/x4s3mZCAx
	2fk=:qXISL1NQTLl/fBF4xViNFQgB4L31T+yyqlRbkZG9ACQ=;
DKIM2-Signature: i=1; m=1; t=1797189267; d=mainlining.org; mf=PHNldG90YXVA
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
	cm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:jO1MxJ3rGK9CjAsLcG5ceiPP
	2JsVGY17Q0Qi7ks+z/5Z75ToY/yHQRFs87UXQzShhD1n6tsKoLYP973PS0XxAQ==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAAsgL0I=|v2-rsa-20261206:rsa-sha256:EwAuflP4BEoGkgnmlvS0uDjD4t1W
	0ZOACjwc5DElg8Lngs23nT8mTo6yBtFsXbq1OUJftAVSBXWp2dXDzipUGXbo5gcBVjlJ5y2l
	TZBwSeDryJkWOZ0iPhvsHL1G0tbiTzSKoOd+o0+WqEP5CBj7D8/5MIBfTGeQ+p4du3bFeT0J
	Aw9Potd1cvNaHkLCjmzxwov/aFj2/gHmrCOk5vF3+rwhmFlr4VAXVfX3Vz9jaEiXeLGz4I1E
	EQJ0ItXbe8FGNQ4lO9GAeM3XmRQZoV+G4x3euLnflyvHHAXfMmS69hCAl0obzVrIQRMJx8BQ
	RK9TIHK1nrYEvLvxRLrbJq0Tuw==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Sun, 13 Dec 2026 22:14:20 +0300
Subject: [PATCH v3 09/16] net: ipa: add support for IPA v2.x endpoints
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
Message-Id: <20261213-qcom-ipa2-support-v3-9-1f3397d83fa1@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189253; l=17671;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=qXISL1NQTLl/fBF4xViNFQgB4L31T+yyqlRbkZG9ACQ=;
 b=3lKiPWVRmVA3VUav7Ilj+y3XaESHV3xMo6JWP3pEXEneaiaFzEjguuOgmj0jLfZ50lK4V1oMK
 Snf2Ug6ulYQD39tIVxNg1x98cXFZpm+V+tQ/MmDBpycYA0PJcnyw1Ys
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x endpoints are largely the same as the endpoints on later
versions.  The status structure layout, the aggregation machinery, and
several register programming details differ, so add the v2.x handling:

- Status decoding: the v2.x status words place the filter fields in
  word 3, the router/NAT fields in word 6, the full 32-bit time of day
  in word 5, and the 48-bit tag in word 3 bits 16-31 plus word 4;
  there is no sequence number, and a routing rule miss is reported as
  rule index 0xff.  Status parsing gains v2.x sanity checks: an
  invalid RX status length stops parsing with an error, and a trailing
  status-sized block is treated as padding rather than a packet;
  ipa_status_format_packet() interprets the v2.x opcode values (small
  integers) rather than the v3+ bitmask values.

- Tagged transfers: v2.x signals a valid tag with a status mask bit;
  the IPA tag process stores IPA_COOKIE in the tag to mark pipeline
  synchronization, and v2.6L firmware tags ordinary WAN downlink data,
  which must be delivered rather than dropped.

- Aggregation: the suspend workaround and the special RX reset sequence
  apply to GSI hardware only (the v2.x register tables have no
  aggregation state registers); modem pause is not supported on v2.x.

- Filter map: IPA v2.x uses a fixed filter map (0x1fffff) rather
  than one derived from the endpoint data.

- Register programming: in BASIC mode the v2.x ENDP_INIT_MODE
  destination pipe is the fallback for packets matching no rule (route
  them to the AP LAN consumer); the default route sends fragments to
  the AP's modem TX pipe and does not retain the header; NAT,
  resource group, and sequence number initialization are skipped;
  endpoint reset just resets the BAM pipe.

While at it, fix the endpoint count computation in ipa_endpoint_init(): a
zero maximum from ipa_endpoint_max() means the endpoint data was
rejected, but adding one to it produced a bogus endpoint_count of 1
that passed the zero check, letting the driver silently continue
with a nonsense endpoint set.  Check the maximum directly and fail
with -EINVAL instead.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/ipa_endpoint.c | 201 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 182 insertions(+), 19 deletions(-)

diff --git a/drivers/net/ipa/ipa_endpoint.c b/drivers/net/ipa/ipa_endpoint.c
index eff6d9770de6..ece8ffa97f2d 100644
--- a/drivers/net/ipa/ipa_endpoint.c
+++ b/drivers/net/ipa/ipa_endpoint.c
@@ -84,6 +84,13 @@ enum ipa_status_mask {
 	IPA_STATUS_MASK_BYTE_LIMIT		= BIT(15),
 };
 
+/* Cookie stored in the status tag_f_2 field by the IPA tag process
+ * (IPA_IP_PACKET_TAG_STATUS command).  The tag process is used to
+ * flush/synchronize the IPA pipeline, and its status packets carry
+ * this cookie in the 48-bit tag.
+ */
+#define IPA_COOKIE				0x57831603
+
 /* Special IPA filter/router rule field value indicating "rule miss" */
 #define IPA_STATUS_RULE_MISS	0x3ff	/* 10-bit filter/router rule fields */
 
@@ -156,46 +163,85 @@ static u32 ipa_status_extract(struct ipa *ipa, const void *data,
 	case STATUS_FILTER_LOCAL:
 		return le32_get_bits(word[3], GENMASK(0, 0));
 	case STATUS_FILTER_HASH:
+		if (version <= IPA_VERSION_2_6L)
+			return 0;	/* Not present on IPA v2.x */
 		return le32_get_bits(word[3], GENMASK(1, 1));
 	case STATUS_FILTER_GLOBAL:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[3], GENMASK(1, 1));
 		return le32_get_bits(word[3], GENMASK(2, 2));
 	case STATUS_FILTER_RETAIN:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[3], GENMASK(7, 7));
 		return le32_get_bits(word[3], GENMASK(3, 3));
 	case STATUS_FILTER_RULE_INDEX:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[3], GENMASK(15, 8));
 		return le32_get_bits(word[3], GENMASK(13, 4));
 	/* ROUTER_TABLE is in word 3, bits 14-21 (IPA v5.0+) */
 	case STATUS_ROUTER_LOCAL:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[6], GENMASK(16, 16));
 		if (version < IPA_VERSION_5_0)
 			return le32_get_bits(word[3], GENMASK(14, 14));
 		return le32_get_bits(word[1], GENMASK(27, 27));
 	case STATUS_ROUTER_HASH:
+		if (version <= IPA_VERSION_2_6L)
+			return 0;	/* Not present on IPA v2.x */
 		if (version < IPA_VERSION_5_0)
 			return le32_get_bits(word[3], GENMASK(15, 15));
 		return le32_get_bits(word[1], GENMASK(28, 28));
 	case STATUS_UCP:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[6], GENMASK(23, 23));
 		if (version < IPA_VERSION_5_0)
 			return le32_get_bits(word[3], GENMASK(16, 16));
 		return le32_get_bits(word[7], GENMASK(31, 31));
 	case STATUS_ROUTER_TABLE:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[6], GENMASK(21, 17));
 		if (version < IPA_VERSION_5_0)
 			return le32_get_bits(word[3], GENMASK(21, 17));
 		return le32_get_bits(word[3], GENMASK(21, 14));
 	case STATUS_ROUTER_RULE_INDEX:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[6], GENMASK(31, 24));
 		return le32_get_bits(word[3], GENMASK(31, 22));
 	case STATUS_NAT_HIT:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[6], GENMASK(0, 0));
 		return le32_get_bits(word[4], GENMASK(0, 0));
 	case STATUS_NAT_INDEX:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[6], GENMASK(13, 1));
 		return le32_get_bits(word[4], GENMASK(13, 1));
 	case STATUS_NAT_TYPE:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[6], GENMASK(15, 14));
 		return le32_get_bits(word[4], GENMASK(15, 14));
 	case STATUS_TAG_LOW32:
+		/* IPA v2.x: word 5 is the full 32-bit time of day, and the
+		 * 48-bit tag is in word 3 bits 16-31 (high) and word 4 (low).
+		 * This is not the v3+ tag split shifted one word earlier:
+		 * v2.x uses words 5 and 6 for entirely different fields
+		 * (time of day; router and NAT), so the tag placement is
+		 * specific to v2.x hardware.
+		 */
+		if (version <= IPA_VERSION_2_6L)
+			return le32_to_cpu(word[4]);
 		return le32_get_bits(word[4], GENMASK(31, 16)) |
 			(le32_get_bits(word[5], GENMASK(15, 0)) << 16);
 	case STATUS_TAG_HIGH16:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[3], GENMASK(31, 16));
 		return le32_get_bits(word[5], GENMASK(31, 16));
 	case STATUS_SEQUENCE:
+		if (version <= IPA_VERSION_2_6L)
+			return 0;	/* Not present on IPA v2.x */
 		return le32_get_bits(word[6], GENMASK(7, 0));
 	case STATUS_TIME_OF_DAY:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_to_cpu(word[5]);
 		return le32_get_bits(word[6], GENMASK(31, 8));
 	case STATUS_HEADER_LOCAL:
 		return le32_get_bits(word[7], GENMASK(0, 0));
@@ -534,6 +580,13 @@ static void ipa_endpoint_suspend_aggr(struct ipa_endpoint *endpoint)
 {
 	struct ipa *ipa = endpoint->ipa;
 
+	/* The aggregation suspend workaround applies to GSI hardware
+	 * only; IPA v2.x (BAM) register tables have no aggregation
+	 * state registers.
+	 */
+	if (!IPA_HAS_GSI(ipa->version))
+		return;
+
 	if (!endpoint->config.aggregation)
 		return;
 
@@ -579,6 +632,10 @@ void ipa_endpoint_modem_pause_all(struct ipa *ipa, bool enable)
 {
 	u32 endpoint_id = 0;
 
+	/* Pausing is not supported on IPA v2.6L */
+	if (ipa->version <= IPA_VERSION_2_6L)
+		return;
+
 	while (endpoint_id < ipa->endpoint_count) {
 		struct ipa_endpoint *endpoint = &ipa->endpoint[endpoint_id++];
 
@@ -936,7 +993,17 @@ static void ipa_endpoint_init_mode(struct ipa_endpoint *endpoint)
 		val = reg_encode(reg, ENDP_MODE, IPA_DMA);
 		val |= reg_encode(reg, DEST_PIPE_INDEX, dma_endpoint_id);
 	} else {
+		/* In BASIC mode DEST_PIPE_INDEX is the fallback destination
+		 * used when no filter or routing rule matches.  Stock routes
+		 * these to the AP LAN consumer (endpoint 2); see ipa2-lite's
+		 * REG_IPA_EP_MODE and downstream ipa2_cfg_ep_mode().
+		 */
 		val = reg_encode(reg, ENDP_MODE, IPA_BASIC);
+		if (ipa->version <= IPA_VERSION_2_6L) {
+			u32 lan_rx_id = ipa->name_map[IPA_ENDPOINT_AP_LAN_RX]->endpoint_id;
+
+			val |= reg_encode(reg, DEST_PIPE_INDEX, lan_rx_id);
+		}
 	}
 	/* All other bits unspecified (and 0) */
 
@@ -1401,7 +1468,8 @@ static void ipa_endpoint_replenish_enable(struct ipa_endpoint *endpoint)
 	set_bit(IPA_REPLENISH_ENABLED, endpoint->replenish_flags);
 
 	/* Start replenishing if hardware currently has no buffers */
-	if (gsi_channel_trans_idle(&endpoint->ipa->dma_subsys, endpoint->channel_id))
+	if (gsi_channel_trans_idle(&endpoint->ipa->dma_subsys,
+				   endpoint->channel_id))
 		ipa_endpoint_replenish(endpoint);
 }
 
@@ -1467,8 +1535,21 @@ static bool ipa_endpoint_skb_build(struct ipa_endpoint *endpoint,
  /* The format of an IPA packet status structure is the same for several
   * status types (opcodes).  Other types aren't currently supported.
  */
-static bool ipa_status_format_packet(enum ipa_status_opcode opcode)
-{
+static bool ipa_status_format_packet(struct ipa *ipa, u32 opcode)
+{
+	if (ipa->version <= IPA_VERSION_2_6L) {
+		/* IPA v2.x uses enum values, not the v3+ bitmask values. */
+		switch (opcode) {
+		case 0:	/* packet */
+		case 2:	/* dropped */
+		case 3:	/* suspended */
+		case 6:	/* packet, second pass */
+			return true;
+		default:
+			return false;
+		}
+	}
+
 	switch (opcode) {
 	case IPA_STATUS_OPCODE_PACKET:
 	case IPA_STATUS_OPCODE_DROPPED_PACKET:
@@ -1488,7 +1569,7 @@ ipa_endpoint_status_skip(struct ipa_endpoint *endpoint, const void *data)
 	u32 endpoint_id;
 
 	opcode = ipa_status_extract(ipa, data, STATUS_OPCODE);
-	if (!ipa_status_format_packet(opcode))
+	if (!ipa_status_format_packet(ipa, opcode))
 		return true;
 
 	endpoint_id = ipa_status_extract(ipa, data, STATUS_DST_ENDPOINT);
@@ -1507,8 +1588,12 @@ ipa_endpoint_status_tag_valid(struct ipa_endpoint *endpoint, const void *data)
 	u32 endpoint_id;
 
 	status_mask = ipa_status_extract(ipa, data, STATUS_MASK);
-	if (!status_mask)
+	if (ipa->version <= IPA_VERSION_2_6L) {
+		if (!(status_mask & IPA_STATUS_MASK_TAG_VALID))
+			return false;	/* No valid tag */
+	} else if (!status_mask) {
 		return false;	/* No valid tag */
+	}
 
 	/* The status contains a valid tag.  We know the packet was sent to
 	 * this endpoint (already verified by ipa_endpoint_status_skip()).
@@ -1519,6 +1604,35 @@ ipa_endpoint_status_tag_valid(struct ipa_endpoint *endpoint, const void *data)
 	command_endpoint = ipa->name_map[IPA_ENDPOINT_AP_COMMAND_TX];
 	if (endpoint_id == command_endpoint->endpoint_id) {
 		complete(&ipa->completion);
+	} else if (ipa->version <= IPA_VERSION_2_6L) {
+		u32 tag_low32;
+		u32 tag_high16;
+
+		tag_low32 = ipa_status_extract(ipa, data, STATUS_TAG_LOW32);
+		tag_high16 = ipa_status_extract(ipa, data, STATUS_TAG_HIGH16);
+
+		/* The IPA tag process (IPA_IP_PACKET_TAG_STATUS) stores
+		 * IPA_COOKIE in tag_f_2, the high 32 bits of the 48-bit
+		 * tag.  Such a status is a pipeline flush/synchronization
+		 * marker, not an unexpected packet: consume it without
+		 * treating it as an error.
+		 */
+		if (tag_high16 == (IPA_COOKIE >> 16) &&
+		    (tag_low32 >> 16) == (IPA_COOKIE & 0xffff)) {
+			dev_dbg(ipa->dev,
+				"IPA tag process status from endpoint %u\n",
+				endpoint_id);
+			return true;	/* pipeline sync marker, drop it */
+		}
+
+		/* IPA v2.6L firmware tags ordinary WAN downlink data with a
+		 * non-cookie tag.  Dropping those packets leaves the modem
+		 * netdev with RX == 0 even though the downlink arrives.
+		 */
+		dev_dbg_ratelimited(ipa->dev,
+				    "tagged data from endpoint %u, delivering\n",
+				    endpoint_id);
+		return false;
 	} else {
 		dev_err(ipa->dev, "unexpected tagged packet from endpoint %u\n",
 			endpoint_id);
@@ -1546,8 +1660,11 @@ ipa_endpoint_status_drop(struct ipa_endpoint *endpoint, const void *data)
 
 	/* Drop the packet if it fails to match a routing rule; otherwise no */
 	rule = ipa_status_extract(ipa, data, STATUS_ROUTER_RULE_INDEX);
+	if (rule == (ipa->version <= IPA_VERSION_2_6L ? 0xff :
+		     IPA_STATUS_RULE_MISS))
+		return true;
 
-	return rule == IPA_STATUS_RULE_MISS;
+	return false;
 }
 
 static void ipa_endpoint_status_parse(struct ipa_endpoint *endpoint,
@@ -1566,9 +1683,13 @@ static void ipa_endpoint_status_parse(struct ipa_endpoint *endpoint,
 		u32 len;
 
 		if (resid < IPA_STATUS_SIZE) {
-			dev_err(dev,
-				"short message (%u bytes < %zu byte status)\n",
-				resid, IPA_STATUS_SIZE);
+			if (ipa->version <= IPA_VERSION_2_6L)
+				dev_dbg(dev, "short RX status transaction (%u bytes)\n",
+					resid);
+			else
+				dev_err(dev,
+					"short message (%u bytes < %zu byte status)\n",
+					resid, IPA_STATUS_SIZE);
 			break;
 		}
 
@@ -1591,6 +1712,16 @@ static void ipa_endpoint_status_parse(struct ipa_endpoint *endpoint,
 		if (endpoint->config.checksum)
 			len += sizeof(struct rmnet_map_dl_csum_trailer);
 
+		if (ipa->version <= IPA_VERSION_2_6L &&
+		    (len > resid || length > buffer_size)) {
+			u32 word0 = le32_to_cpu(*(__le32 *)data);
+
+			dev_err_ratelimited(dev,
+					    "invalid RX status length %u (resid %u, word0 0x%08x)\n",
+					    length, resid, word0);
+			break;
+		}
+
 		if (!ipa_endpoint_status_drop(endpoint, data)) {
 			void *data2;
 			u32 extra;
@@ -1610,6 +1741,11 @@ static void ipa_endpoint_status_parse(struct ipa_endpoint *endpoint,
 		/* Consume status and the full packet it describes */
 		data += len;
 		resid -= len;
+
+		/* A trailing status-sized block is padding, not a packet. */
+		if (ipa->version <= IPA_VERSION_2_6L &&
+		    resid <= IPA_STATUS_SIZE)
+			break;
 	}
 }
 
@@ -1665,8 +1801,19 @@ void ipa_endpoint_default_route_set(struct ipa *ipa, u32 endpoint_id)
 	val = reg_encode(reg, ROUTE_DEF_PIPE, endpoint_id);
 	val |= reg_bit(reg, ROUTE_DEF_HDR_TABLE);
 	/* ROUTE_DEF_HDR_OFST is 0 */
-	val |= reg_encode(reg, ROUTE_FRAG_DEF_PIPE, endpoint_id);
-	val |= reg_bit(reg, ROUTE_DEF_RETAIN_HDR);
+	if (ipa->version <= IPA_VERSION_2_6L) {
+		/* Stock v2.5/2.6L: fragments go to the AP's modem TX pipe
+		 * and the default route does not retain the header.
+		 * ipa_endpoint_default_route_clear() passes endpoint_id 0,
+		 * which also clears the fragment pipe.
+		 */
+		if (endpoint_id)
+			val |= reg_encode(reg, ROUTE_FRAG_DEF_PIPE,
+					  ipa->name_map[IPA_ENDPOINT_AP_MODEM_TX]->endpoint_id);
+	} else {
+		val |= reg_encode(reg, ROUTE_FRAG_DEF_PIPE, endpoint_id);
+		val |= reg_bit(reg, ROUTE_DEF_RETAIN_HDR);
+	}
 
 	iowrite32(val, ipa->reg_virt + reg_offset(reg));
 }
@@ -1781,9 +1928,13 @@ static void ipa_endpoint_reset(struct ipa_endpoint *endpoint)
 
 	/* On IPA v3.5.1, if an RX endpoint is reset while aggregation
 	 * is active, we need to handle things specially to recover.
-	 * All other cases just need to reset the underlying GSI channel.
+	 * All other cases just need to reset the underlying channel.
+	 * The special sequence reads a byte through a GSI TRE, so it
+	 * only applies to GSI-based hardware; BAM (IPA v2.x) just gets
+	 * its pipe reset.
 	 */
-	special = ipa->version < IPA_VERSION_4_0 && !endpoint->toward_ipa &&
+	special = IPA_HAS_GSI(ipa->version) &&
+			ipa->version < IPA_VERSION_4_0 && !endpoint->toward_ipa &&
 			endpoint->config.aggregation;
 	if (special && ipa_endpoint_aggr_active(endpoint))
 		ret = ipa_endpoint_reset_rx_aggr(endpoint);
@@ -1812,7 +1963,8 @@ static void ipa_endpoint_program(struct ipa_endpoint *endpoint)
 		(void)ipa_endpoint_program_suspend(endpoint, false);
 	}
 	ipa_endpoint_init_cfg(endpoint);
-	ipa_endpoint_init_nat(endpoint);
+	if (endpoint->ipa->version > IPA_VERSION_2_6L)
+		ipa_endpoint_init_nat(endpoint);
 	ipa_endpoint_init_hdr(endpoint);
 	ipa_endpoint_init_hdr_ext(endpoint);
 	ipa_endpoint_init_hdr_metadata_mask(endpoint);
@@ -1825,8 +1977,10 @@ static void ipa_endpoint_program(struct ipa_endpoint *endpoint)
 			ipa_endpoint_init_hol_block_disable(endpoint);
 	}
 	ipa_endpoint_init_deaggr(endpoint);
-	ipa_endpoint_init_rsrc_grp(endpoint);
-	ipa_endpoint_init_seq(endpoint);
+	if (endpoint->ipa->version > IPA_VERSION_2_6L) {
+		ipa_endpoint_init_rsrc_grp(endpoint);
+		ipa_endpoint_init_seq(endpoint);
+	}
 	ipa_endpoint_status(endpoint);
 }
 
@@ -2161,13 +2315,18 @@ int ipa_endpoint_init(struct ipa *ipa, u32 count,
 {
 	enum ipa_endpoint_name name;
 	u32 filtered;
+	u32 max;
 
 	BUILD_BUG_ON(!IPA_REPLENISH_BATCH);
 
-	/* Number of endpoints is one more than the maximum ID */
-	ipa->endpoint_count = ipa_endpoint_max(ipa, count, data) + 1;
-	if (!ipa->endpoint_count)
+	/* Number of endpoints is one more than the maximum ID.  A zero
+	 * maximum means the configuration was rejected; fail loudly rather
+	 * than silently running with endpoint_count == 1.
+	 */
+	max = ipa_endpoint_max(ipa, count, data);
+	if (!max)
 		return -EINVAL;
+	ipa->endpoint_count = max + 1;
 
 	/* Initialize endpoint state bitmaps */
 	ipa->defined = bitmap_zalloc(ipa->endpoint_count, GFP_KERNEL);
@@ -2195,6 +2354,10 @@ int ipa_endpoint_init(struct ipa *ipa, u32 count,
 			ipa->modem_tx_count++;
 	}
 
+	/* IPA v2.x uses a fixed filter map */
+	if (ipa->version <= IPA_VERSION_2_6L)
+		filtered = 0x1fffff;
+
 	/* Make sure the set of filtered endpoints is valid */
 	if (!ipa_filtered_valid(ipa, filtered)) {
 		ipa_endpoint_exit(ipa);

-- 
2.56.1

