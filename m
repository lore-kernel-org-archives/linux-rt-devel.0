Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950622;
	b=Fmnf7ScrOGSKKhr3h5JoIZckzLMoH9a50u5U9H95d7kQkDphHTF60AhTcnMuLR/dvFfy
	 X71A3+Z/rO0UiYEQU34uixyk8WXEClQ8V8ydPcRXp2nxVK+UN8WiuG0URVtIvGmCipl7z
	 D+HnmVp6ApFYtqlucEw/QdSuBJGvpp8PXcwLsip2j6VZ2ohMy0voIvBRnJuINnUVpJNmB
	 5LF2iuUxnDxUywrCyLkvtxHZRrOH9jLvo2rqXh9ibOOrsArEt/UHXO0ZLJfN2XiZF1fac
	 Dq/44CxusqRYrIDTTqwMzwAjy4K30brUtFhsyprO0ch3bmyjxJ+Ura8xGjZfS0QLvOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950622;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kDw29isNbWYvL6+enS7i+y59/PXHFrMcifnPY94bpWY=;
	b=BPEHkntGLDFbRI+VT8Z+5cCCil2SiXnOvDdWXm53E3aptnOKCq+ebTFXlB2ggOqd79FE
	 ZkNB768VYyptNtAxq5duGj36IH0NyQgCn3goQ177GY1WG3uogpXNq+QRdtnkihIXfLdn9
	 ITYgc/ZCbjvjV91Am1rp/1Ae3Nv/3DzMMbjVK8FGuvRBObN9e4fdOf912LSpof1lC2liP
	 5tuy2UdTrlfZRTS1BYG0GeLk2A+p2E4hMoir1Tyk3arEZnokKNg22Cc38PxukveRl5xqE
	 2jqR8TMdPz0RimUbcDj7YFVKHq+zpjN+98Zm7prkRSAn2cGHXYnZCcnQfHdhBiU//hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=XQAVIjFr;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=v2BBPJ3b;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633C560A3832
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 14:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 633C560A3832
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=XQAVIjFr;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=v2BBPJ3b
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950609; bh=kDw29isNbWYvL6+enS7i+y5
	9/PXHFrMcifnPY94bpWY=; b=XQAVIjFrSuCdYsK2kRj2EeSPmrs/h7nn7tt3/3reCbPASOahQr
	6w4w7EJ4QG1qSVaXg9DuIwZeHP2ucLZHyACw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950609; bh=kDw29isNbWYvL6+enS7i+y5
	9/PXHFrMcifnPY94bpWY=; b=v2BBPJ3bvJ8iM0IVfog84oBEjjHBiJJB7N7L9GDPZCJkQkKzip
	xW+UJsTd9flehJ1y/ZbRfsXjmGemr+ZLuQQUzl1Uvi67rmEUODkzbnyD3Gk+nHTFcrA3MpFq8uZ
	BuYtf5Q2paOnPHGWq61yjVn0l5CJtgdaWcj9AtutULPcXkVkS86CaR07CH4oSy5ol/f8tvkpqdD
	A5MiXZO+AFF1sXY/+M7z7cE/T+w8v8jNMBF0MSxUPq1U1Jkmb2E8u602sb3FARhRE9bb2FEDBaS
	poO2165FPZw3BsX77sb1ZucZiv1NykOFOFtdjQkT/axB1CDUFBU+XC82rMNOHAlabng==;
Message-Instance: m=1; h=sha256:ZBiVRZtTUDAFh4UeuihkyaUxJTWiN3apkgEBX4HG
	8AI=:/olUgq8rl4HCfelY7DgGbVYvwmhj2fDSb47AfSPvhLU=;
DKIM2-Signature: i=1; m=1; t=1797950609; d=mainlining.org; mf=PHNldG90YXVA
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
	cm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:90lGIf5J7Ov3vGfpNYZxwgXN
	jA6YtD+4cIemPNfMbOvk310FZdtCtrOej6Kp8hgmwG2JdWjXicuw4/HjsyDRCg==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAABEgKTU=|v2-rsa-20261206:rsa-sha256:Lri7/nm7mK4lJ6zVv8x2p4xX5GUd
	LtWnZYe0mYFQP3e9lQJmZjBimVo8eS3bm71k04pr8kWtyYf+ZGt1cb7c7Yznmy7HHizP8xPp
	9R4ptpBU0E2fiuZJjNzcXexbL854ykRKpGkMCR4akTlhG9H9gthr9M5thz+JDtp1LnyEHFzc
	F7aUoXgjoqM0ZbCvQFQ3oj/w9k9rfJhuenhr42r5/ynVIZmo5k8ULRJpLfRRSMs4tpBYJnkY
	bFR8gawAc/q+KJsxXCzHk2dHD5oUPoSZu4w6QckRPaepA+k4cnTFcNGehXmbjJ3h87jrgM0p
	43nJ0W2sstJJDNV0FDbd9xcAaw==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Tue, 22 Dec 2026 17:43:23 +0300
Subject: [PATCH v4 09/16] net: ipa: add support for IPA v2.x endpoints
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
Message-Id: <20261222-qcom-ipa2-support-v4-9-ac7b6601260d@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797950597; l=17456;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=/olUgq8rl4HCfelY7DgGbVYvwmhj2fDSb47AfSPvhLU=;
 b=oj8lDU0QbAkNTAnyjDqZgR691YdXtY3BzcaoHhCLJ541VmvJyGE49PSrU7LNiU3Cmhb+nHbPp
 t0Vmg4CIZTQCDH5oit4sKuq0IVdsCAfCL5ZfnvXyju6k/b+cBWB8j89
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
 drivers/net/ipa/ipa_endpoint.c | 193 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 175 insertions(+), 18 deletions(-)

diff --git a/drivers/net/ipa/ipa_endpoint.c b/drivers/net/ipa/ipa_endpoint.c
index dea536ccc953..76d1613afbce 100644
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
 
@@ -156,46 +163,86 @@ static u32 ipa_status_extract(struct ipa *ipa, const void *data,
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
+		/* IPA v2.x: the 48-bit tag is tag_f_2 (word 4, the high
+		 * 32 bits, which carries the cookie) plus tag_f_1 (word 3
+		 * bits 31:16, the low 16 bits).  This is not the v3+ tag
+		 * split shifted one word earlier: v2.x uses words 5 and 6
+		 * for entirely different fields (time of day; router and
+		 * NAT), so the tag placement is specific to v2.x hardware.
+		 */
+		if (version <= IPA_VERSION_2_6L)
+			return (le32_get_bits(word[4], GENMASK(15, 0)) << 16) |
+				le32_get_bits(word[3], GENMASK(31, 16));
 		return le32_get_bits(word[4], GENMASK(31, 16)) |
 			(le32_get_bits(word[5], GENMASK(15, 0)) << 16);
 	case STATUS_TAG_HIGH16:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[4], GENMASK(31, 16));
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
@@ -534,6 +581,13 @@ static void ipa_endpoint_suspend_aggr(struct ipa_endpoint *endpoint)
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
 
@@ -579,6 +633,10 @@ void ipa_endpoint_modem_pause_all(struct ipa *ipa, bool enable)
 {
 	u32 endpoint_id = 0;
 
+	/* Pausing is not supported on IPA v2.6L */
+	if (ipa->version <= IPA_VERSION_2_6L)
+		return;
+
 	while (endpoint_id < ipa->endpoint_count) {
 		struct ipa_endpoint *endpoint = &ipa->endpoint[endpoint_id++];
 
@@ -942,7 +1000,17 @@ static void ipa_endpoint_init_mode(struct ipa_endpoint *endpoint)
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
 
@@ -1407,7 +1475,8 @@ static void ipa_endpoint_replenish_enable(struct ipa_endpoint *endpoint)
 	set_bit(IPA_REPLENISH_ENABLED, endpoint->replenish_flags);
 
 	/* Start replenishing if hardware currently has no buffers */
-	if (gsi_channel_trans_idle(&endpoint->ipa->dma_subsys, endpoint->channel_id))
+	if (gsi_channel_trans_idle(&endpoint->ipa->dma_subsys,
+				   endpoint->channel_id))
 		ipa_endpoint_replenish(endpoint);
 }
 
@@ -1473,8 +1542,21 @@ static bool ipa_endpoint_skb_build(struct ipa_endpoint *endpoint,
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
@@ -1494,7 +1576,7 @@ ipa_endpoint_status_skip(struct ipa_endpoint *endpoint, const void *data)
 	u32 endpoint_id;
 
 	opcode = ipa_status_extract(ipa, data, STATUS_OPCODE);
-	if (!ipa_status_format_packet(opcode))
+	if (!ipa_status_format_packet(ipa, opcode))
 		return true;
 
 	endpoint_id = ipa_status_extract(ipa, data, STATUS_DST_ENDPOINT);
@@ -1513,8 +1595,12 @@ ipa_endpoint_status_tag_valid(struct ipa_endpoint *endpoint, const void *data)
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
@@ -1525,6 +1611,35 @@ ipa_endpoint_status_tag_valid(struct ipa_endpoint *endpoint, const void *data)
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
@@ -1552,8 +1667,11 @@ ipa_endpoint_status_drop(struct ipa_endpoint *endpoint, const void *data)
 
 	/* Drop the packet if it fails to match a routing rule; otherwise no */
 	rule = ipa_status_extract(ipa, data, STATUS_ROUTER_RULE_INDEX);
+	if (rule == (ipa->version <= IPA_VERSION_2_6L ? 0xff :
+		     IPA_STATUS_RULE_MISS))
+		return true;
 
-	return rule == IPA_STATUS_RULE_MISS;
+	return false;
 }
 
 static void ipa_endpoint_status_parse(struct ipa_endpoint *endpoint,
@@ -1572,9 +1690,13 @@ static void ipa_endpoint_status_parse(struct ipa_endpoint *endpoint,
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
 
@@ -1597,6 +1719,16 @@ static void ipa_endpoint_status_parse(struct ipa_endpoint *endpoint,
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
@@ -1616,6 +1748,11 @@ static void ipa_endpoint_status_parse(struct ipa_endpoint *endpoint,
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
 
@@ -1671,8 +1808,12 @@ void ipa_endpoint_default_route_set(struct ipa *ipa, u32 endpoint_id)
 	val = reg_encode(reg, ROUTE_DEF_PIPE, endpoint_id);
 	val |= reg_bit(reg, ROUTE_DEF_HDR_TABLE);
 	/* ROUTE_DEF_HDR_OFST is 0 */
+	/* Stock v2.5/2.6L routes fragments to the same pipe as the default
+	 * route and does not retain the header; v3+ retains it.
+	 */
 	val |= reg_encode(reg, ROUTE_FRAG_DEF_PIPE, endpoint_id);
-	val |= reg_bit(reg, ROUTE_DEF_RETAIN_HDR);
+	if (ipa->version > IPA_VERSION_2_6L)
+		val |= reg_bit(reg, ROUTE_DEF_RETAIN_HDR);
 
 	iowrite32(val, ipa->reg_virt + reg_offset(reg));
 }
@@ -1787,9 +1928,13 @@ static void ipa_endpoint_reset(struct ipa_endpoint *endpoint)
 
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
@@ -1818,7 +1963,8 @@ static void ipa_endpoint_program(struct ipa_endpoint *endpoint)
 		(void)ipa_endpoint_program_suspend(endpoint, false);
 	}
 	ipa_endpoint_init_cfg(endpoint);
-	ipa_endpoint_init_nat(endpoint);
+	if (endpoint->ipa->version > IPA_VERSION_2_6L)
+		ipa_endpoint_init_nat(endpoint);
 	ipa_endpoint_init_hdr(endpoint);
 	ipa_endpoint_init_hdr_ext(endpoint);
 	ipa_endpoint_init_hdr_metadata_mask(endpoint);
@@ -1831,8 +1977,10 @@ static void ipa_endpoint_program(struct ipa_endpoint *endpoint)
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
 
@@ -2197,13 +2345,18 @@ int ipa_endpoint_init(struct ipa *ipa, u32 count,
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
@@ -2231,6 +2384,10 @@ int ipa_endpoint_init(struct ipa *ipa, u32 count,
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
2.98.0

