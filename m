Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950650;
	b=XpqAG4PTwwabcN2kKshHGzSleL9p52bMhOmyWyCngd22y1QOTtK/3xt8I2d33R6foPyC
	 huOOjntPj7Tjct5CRxqpNYPgmTBvErnE+MT6avEylUFTjUJZ4DsIIyY5Xfnzc5txHD9FA
	 HaUpqXKagKTUMkiaRBifkxuh74yy1p/nmRJpuu5jVilgZ88nQvEkifN7kSRchb/NVtRuC
	 4wqiEvRvSZ41gmN8EgYvT2JTMdqD9a90s5hmmOE5a+sr9aCwtbCKA8NqkAiKJkrDYZ4er
	 K9I+zq8FUqJ8iz7iBZ0mIXiRyTfscGwp+HQhq5GomCHkJ6Eqs4YiNjJf6nD+QvQhBdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950650;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mjcgUI7gqn0fR6IFAAn+OFMn5PUr+nwqGK17PApBRk0=;
	b=JKKaqgwttQ+1rK9GaspNUfGLWHnVwzWHS182viYB4sUfAeICZVJOShWU6fAp+X6bp7ek
	 93J8UMcQW63NEXqcQ+BYRjzDZ60OMnDZzbFspXUEvohSkxIvqoOPpyymblNwlBoFO2Ndk
	 Yrrcun5fUHx1/EJOVvytSFlHdbh2Ry4tKxrp2fHcZ3SSeN8K9R58JQpdGXQus7Lq+686/
	 hstgz1iKz12AnO8iz9Stnnw0yQceoslpONDRSt9IEnXvfx5GHY9q31ZR+ON+lUFOX9Bf8
	 +/P1zgPk1WZR1vBBnqkW/s/ESSUc1Hpu0/tWNM7pd9tf3YT7pF5zDQ1aEHsmW6Ahp9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=fcyDhyrZ;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=SkExohWA;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D959606EED6
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 14:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D959606EED6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=fcyDhyrZ;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=SkExohWA
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950610; bh=mjcgUI7gqn0fR6IFAAn+OFM
	n5PUr+nwqGK17PApBRk0=; b=fcyDhyrZZO4vO29Yk7k336Rx5BQTS6ftrGBgVEveWoOZibqEkm
	g8hc8eC+D8z+HV4FtSccUgL2OWu9OEVzGvDw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950610; bh=mjcgUI7gqn0fR6IFAAn+OFM
	n5PUr+nwqGK17PApBRk0=; b=SkExohWARfqTSeXGDdHGtQnysn5hmAnqF63LVct3LfYwlQ8Zg2
	V47lMWYiB8b7qzmnziWhclVdJWkPY8VXupuUeqS8934Yg6+Cjt/XjoQfk81psifpWSY43Km7frW
	CpTrrznUGG/V4s/JyFjJoYri0k3/rMUXzZ+qFP4oUt/b2audpxxougIae9ut1U3r+vfMXtdAVK7
	mxBGW0N8ugvpO1PLoiAgChk7pgVRg4ps6+/jm034nqE83NFNh7Kfvs4CV7e/Nmbb1HTC9yBUROO
	y/Cyz+hR3Ij8y2qVandNXkeHhzCz+C5pIAkAKjHSai77uMqQsk/VdC19e8NM/a1/fRg==;
Message-Instance: m=1; h=sha256:TKBQ6EyS57sRV0n1TenuEE8cwWByZ0Fa4i3yd3XK
	huA=:mEz9b3DI1vOdDocqTVFDn1AUlJu0lCT92XHWBqwDiiw=;
DKIM2-Signature: i=1; m=1; t=1797950610; d=mainlining.org; mf=PHNldG90YXVA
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
	cm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:J/yLhC7PFxUdZUhcIg5t83eK
	+FHOPGsqEYNPr2xbkkdl5KbxiqtB0U9G1cqwcYpFGDurb8V8VOWiSpM2GorjCQ==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAAgWJDc=|v2-rsa-20261206:rsa-sha256:Z8XT3gfBu+mNeTs6Qc4gTVGp9+40
	Cw68XJYMJxPJkZ8FxRoluYDYpqwMDT8LtEbIG1dHCE8T6oo2aPWYbG7WpsOiPkhQgQaeL7Ny
	z9H/RYWk1o4S7dLANJHjaDfHwXLjuT3lic/JaSWhXDdE5ttudYuaHazpaZGMg3II/LLtO7Wb
	wRJVZMCxwIbl993prXNGQCGEKOcYL+peZFN/+cUm2x+sAsR6fGE9guUGURHJ0ZTAIwq+rbMk
	vmLrN1Jw1AFP7jcWfU/A/ySue8UtTJvXU3V0uLPHwHNC9zSAJI+VddVHl6eZg4pC4YsSbfTU
	fM/rzsdoWdBCDRGNiRZVyYt8SQ==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Tue, 22 Dec 2026 17:43:24 +0300
Subject: [PATCH v4 10/16] net: ipa: add support for IPA v2.x memory map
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
Message-Id: <20261222-qcom-ipa2-support-v4-10-ac7b6601260d@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797950597; l=19572;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=mEz9b3DI1vOdDocqTVFDn1AUlJu0lCT92XHWBqwDiiw=;
 b=Uh93nJwZ7h4sie9PxG7iCtWOtgc0r4zAIq57OmzXkFjjoqmPFOWiwMjGk6LXqAQllTD1Mkn2G
 sNQZQ1f3wOABXOupFQR/6okg8flsjRbdLvLNvgrdGRrbm7DqgrpMq91
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x keeps its system route/filter/header tables in system (DRAM)
memory and differs from later revisions in the shared-memory register
encoding, the set of required memory regions, and the absence of hashed
tables and (on v2.6L) the processing context area.  Add the v2.x
handling:

- Decode the SHARED_MEM_SIZE register fields in bytes rather than
  8-byte units, and validate region sizes and offsets as multiples of
  4 bytes (v2.x table entries are 32 bits wide) instead of 8.

- Use a 32-bit DMA mask on IPA versions without 64-bit addressing.

- Allocate the system (DRAM) header table early so its address is
  stable before setup, and tell the hardware where it is with the
  HDR_INIT_SYSTEM command before initializing local headers.

- Map the firmware-reserved IPA v2.x system table window into the
  device's IOMMU domain so the hardware can walk the system tables
  through the SMMU.  Only paging domains need the window (an identity
  domain leaves DMA untranslated), and it is mapped as individually
  mapped order-0 pages, since physical contiguity is not required and
  a high-order allocation can stall or fail on a fragmented system.
  Mark the mapping cacheable when the device is DMA-coherent, as the
  DMA and IOMMU layers do for their own mappings.

- The hashed filter and route tables exist only on v3.0+, and the
  processing context area does not exist on v2.6L; adjust the
  required-region and setup checks accordingly, and zero the v2.6L ZIP
  region at setup and on modem restart.

- IPA v2.x may run without an IOMMU; when no IOMMU domain is present,
  access the SMEM region by physical address.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/ipa.h     |   6 +-
 drivers/net/ipa/ipa_mem.c | 255 ++++++++++++++++++++++++++++++++++++++++------
 drivers/net/ipa/ipa_mem.h |  18 +++-
 3 files changed, 245 insertions(+), 34 deletions(-)

diff --git a/drivers/net/ipa/ipa.h b/drivers/net/ipa/ipa.h
index 4a379fdde58c..18cd9853f5e9 100644
--- a/drivers/net/ipa/ipa.h
+++ b/drivers/net/ipa/ipa.h
@@ -90,8 +90,8 @@ struct ipa_smp2p;
  * @system_hdr_addr:	DMA address of the IPA v2.x system header table
  * @system_hdr_virt:	Virtual address of the IPA v2.x system header table
  * @system_hdr_size:	Size (bytes) of the IPA v2.x system header table
- * @system_window_page:	Page for the zeroed window mapped at the IPA v2.x
- *			system table range
+ * @system_window_pages:	Pages for the zeroed window mapped at the IPA
+ *			v2.x system table range
  * @endpoint_count:	Number of defined bits in most bitmaps below
  * @available_count:	Number of defined bits in the available bitmap
  * @defined:		Bitmap of endpoints defined in config data
@@ -193,7 +193,7 @@ struct ipa {
 	size_t system_hdr_size;
 
 	/* Zeroed window mapped at the v2.x system table range */
-	struct page *system_window_page;
+	struct page **system_window_pages;
 
 	/* Bitmaps indicating endpoint state */
 	u32 endpoint_count;
diff --git a/drivers/net/ipa/ipa_mem.c b/drivers/net/ipa/ipa_mem.c
index 9a98dd6fee0c..2441be2c0899 100644
--- a/drivers/net/ipa/ipa_mem.c
+++ b/drivers/net/ipa/ipa_mem.c
@@ -51,7 +51,7 @@ ipa_mem_zero_region_add(struct ipa_trans *trans, enum ipa_mem_id mem_id)
 	const struct ipa_mem *mem = ipa_mem_find(ipa, mem_id);
 	dma_addr_t addr = ipa->zero_addr;
 
-	if (!mem->size)
+	if (!mem || !mem->size)
 		return;
 
 	ipa_cmd_dma_shared_mem_add(trans, mem->offset, mem->size, addr, true);
@@ -89,12 +89,23 @@ int ipa_mem_setup(struct ipa *ipa)
 	/* Get a transaction to define the header memory region and to zero
 	 * the processing context and modem memory regions.
 	 */
-	trans = ipa_cmd_trans_alloc(ipa, 4);
+	trans = ipa_cmd_trans_alloc(ipa,
+				    ipa->version <= IPA_VERSION_2_6L ? 6 : 4);
 	if (!trans) {
 		dev_err(ipa->dev, "no transaction for memory setup\n");
 		return -EBUSY;
 	}
 
+	/* IPA v2.x keeps a header table in system (DRAM) memory as well;
+	 * tell the hardware where it is before initializing local headers.
+	 * The WAN route (installed by ipa_table_setup()) uses this table
+	 * until the first filter-rule install, when ipa_hdr_table_setup()
+	 * re-arms with its own table - the same zeroed QMAP template, so
+	 * the handoff is content-neutral.
+	 */
+	if (ipa->version <= IPA_VERSION_2_6L)
+		ipa_cmd_hdr_init_system_add(trans, ipa->system_hdr_addr);
+
 	/* Initialize IPA-local header memory.  The AP header region, if
 	 * present, is contiguous with and follows the modem header region,
 	 * and they are initialized together.
@@ -110,12 +121,17 @@ int ipa_mem_setup(struct ipa *ipa)
 
 	ipa_mem_zero_region_add(trans, IPA_MEM_MODEM_PROC_CTX);
 	ipa_mem_zero_region_add(trans, IPA_MEM_AP_PROC_CTX);
+	ipa_mem_zero_region_add(trans, IPA_MEM_ZIP);
 	ipa_mem_zero_region_add(trans, IPA_MEM_MODEM);
 
 	ret = ipa_trans_commit_wait(trans);
 	if (ret)
 		return ret;
 
+	/* On IPA version <=2.6L (except 2.5) there is no PROC_CTX. */
+	if (ipa->version != IPA_VERSION_2_5 && ipa->version <= IPA_VERSION_2_6L)
+		return 0;
+
 	/* Tell the hardware where the processing context area is located */
 	mem = ipa_mem_find(ipa, IPA_MEM_MODEM_PROC_CTX);
 	offset = ipa->mem_offset + mem->offset;
@@ -155,6 +171,11 @@ static bool ipa_mem_id_valid(struct ipa *ipa, enum ipa_mem_id mem_id)
 	case IPA_MEM_END_MARKER:	/* pseudo region */
 		break;
 
+	case IPA_MEM_ZIP:
+		if (version != IPA_VERSION_2_6L)
+			return false;
+		break;
+
 	case IPA_MEM_STATS_TETHERING:
 	case IPA_MEM_STATS_DROP:
 		if (version < IPA_VERSION_4_0)
@@ -194,20 +215,25 @@ static bool ipa_mem_id_required(struct ipa *ipa, enum ipa_mem_id mem_id)
 	switch (mem_id) {
 	case IPA_MEM_UC_SHARED:
 	case IPA_MEM_UC_INFO:
-	case IPA_MEM_V4_FILTER_HASHED:
 	case IPA_MEM_V4_FILTER:
-	case IPA_MEM_V6_FILTER_HASHED:
 	case IPA_MEM_V6_FILTER:
-	case IPA_MEM_V4_ROUTE_HASHED:
 	case IPA_MEM_V4_ROUTE:
-	case IPA_MEM_V6_ROUTE_HASHED:
 	case IPA_MEM_V6_ROUTE:
 	case IPA_MEM_MODEM_HEADER:
-	case IPA_MEM_MODEM_PROC_CTX:
-	case IPA_MEM_AP_PROC_CTX:
 	case IPA_MEM_MODEM:
 		return true;
 
+	case IPA_MEM_V4_FILTER_HASHED:
+	case IPA_MEM_V6_FILTER_HASHED:
+	case IPA_MEM_V4_ROUTE_HASHED:
+	case IPA_MEM_V6_ROUTE_HASHED:
+		return ipa->version > IPA_VERSION_2_6L;
+
+	case IPA_MEM_MODEM_PROC_CTX:
+	case IPA_MEM_AP_PROC_CTX:
+		return ipa->version >= IPA_VERSION_3_0 ||
+		       ipa->version == IPA_VERSION_2_5;
+
 	case IPA_MEM_PDN_CONFIG:
 	case IPA_MEM_STATS_QUOTA_MODEM:
 		return ipa->version >= IPA_VERSION_4_0;
@@ -226,6 +252,7 @@ static bool ipa_mem_valid_one(struct ipa *ipa, const struct ipa_mem *mem)
 	enum ipa_mem_id mem_id = mem->id;
 	struct device *dev = ipa->dev;
 	u16 size_multiple;
+	u16 offset_multiple;
 
 	/* Make sure the memory region is valid for this version of IPA */
 	if (!ipa_mem_id_valid(ipa, mem_id)) {
@@ -238,13 +265,23 @@ static bool ipa_mem_valid_one(struct ipa *ipa, const struct ipa_mem *mem)
 		return false;
 	}
 
-	/* Other than modem memory, sizes must be a multiple of 8 */
-	size_multiple = mem_id == IPA_MEM_MODEM ? 4 : 8;
+	/* Other than modem memory, sizes must be a multiple of 8 (or 4 on
+	 * IPA v2.x, whose table entries are 32 bits wide).
+	 */
+	size_multiple = mem_id == IPA_MEM_MODEM ||
+			ipa->version <= IPA_VERSION_2_6L ? 4 : 8;
+
+	/* Offsets must be 4-byte aligned on IPA v2.x and 8-byte aligned
+	 * otherwise, including for modem memory.
+	 */
+	offset_multiple = ipa->version <= IPA_VERSION_2_6L ? 4 : 8;
+
 	if (mem->size % size_multiple)
 		dev_err(dev, "region %u size not a multiple of %u bytes\n",
 			mem_id, size_multiple);
-	else if (mem->offset % 8)
-		dev_err(dev, "region %u offset not 8-byte aligned\n", mem_id);
+	else if (mem->offset % offset_multiple)
+		dev_err(dev, "region %u offset not %u-byte aligned\n",
+			mem_id, offset_multiple);
 	else if (mem->offset < mem->canary_count * sizeof(__le32))
 		dev_err(dev, "region %u offset too small for %hu canaries\n",
 			mem_id, mem->canary_count);
@@ -336,11 +373,15 @@ int ipa_mem_config(struct ipa *ipa)
 	reg = ipa_reg(ipa, SHARED_MEM_SIZE);
 	val = ioread32(ipa->reg_virt + reg_offset(reg));
 
-	/* The fields in the register are in 8 byte units */
-	ipa->mem_offset = 8 * reg_decode(reg, MEM_BADDR, val);
-
-	/* Make sure the end is within the region's mapped space */
-	mem_size = 8 * reg_decode(reg, MEM_SIZE, val);
+	if (ipa->version <= IPA_VERSION_2_6L) {
+		/* On IPA v2.x the fields are in units of bytes */
+		ipa->mem_offset = reg_decode(reg, MEM_BADDR, val);
+		mem_size = reg_decode(reg, MEM_SIZE, val);
+	} else {
+		/* The fields in the register are in 8 byte units */
+		ipa->mem_offset = 8 * reg_decode(reg, MEM_BADDR, val);
+		mem_size = 8 * reg_decode(reg, MEM_SIZE, val);
+	}
 
 	/* If the sizes don't match, issue a warning */
 	if (ipa->mem_offset + mem_size < ipa->mem_size) {
@@ -360,10 +401,30 @@ int ipa_mem_config(struct ipa *ipa)
 	virt = dma_alloc_coherent(dev, IPA_MEM_MAX, &addr, GFP_KERNEL);
 	if (!virt)
 		return -ENOMEM;
+
 	ipa->zero_addr = addr;
 	ipa->zero_virt = virt;
 	ipa->zero_size = IPA_MEM_MAX;
 
+	/* IPA v2.x also keeps a header table in system (DRAM) memory; the
+	 * IPA needs to know where it is.  Allocate it now so the address is
+	 * stable before it is programmed during setup.
+	 */
+	if (ipa->version <= IPA_VERSION_2_6L) {
+		size_t size = IPA_SYSTEM_HDR_SIZE;
+
+		virt = dma_alloc_coherent(dev, size, &addr, GFP_KERNEL);
+		if (!virt) {
+			ipa_mem_deconfig(ipa);
+			return -ENOMEM;
+		}
+
+		memset(virt, 0, size);
+		ipa->system_hdr_addr = addr;
+		ipa->system_hdr_virt = virt;
+		ipa->system_hdr_size = size;
+	}
+
 	/* For each defined region, write "canary" values in the
 	 * space prior to the region's base address if indicated.
 	 */
@@ -391,7 +452,7 @@ int ipa_mem_config(struct ipa *ipa)
 	return 0;
 
 err_dma_free:
-	dma_free_coherent(dev, IPA_MEM_MAX, ipa->zero_virt, ipa->zero_addr);
+	ipa_mem_deconfig(ipa);
 
 	return -EINVAL;
 }
@@ -405,6 +466,14 @@ void ipa_mem_deconfig(struct ipa *ipa)
 	ipa->zero_size = 0;
 	ipa->zero_virt = NULL;
 	ipa->zero_addr = 0;
+
+	if (ipa->system_hdr_size) {
+		dma_free_coherent(dev, ipa->system_hdr_size,
+				  ipa->system_hdr_virt, ipa->system_hdr_addr);
+		ipa->system_hdr_size = 0;
+		ipa->system_hdr_virt = NULL;
+		ipa->system_hdr_addr = 0;
+	}
 }
 
 /**
@@ -428,10 +497,12 @@ int ipa_mem_zero_modem(struct ipa *ipa)
 	 */
 	mutex_lock(&ipa->cmd_lock);
 
-	/* Get a transaction to zero the modem memory, modem header,
-	 * and modem processing context regions.
+	/* Get a transaction to zero the modem memory, modem header, and
+	 * processing context regions; on IPA v2.6L also the compression
+	 * command region (ZIP), so a restarted modem finds no commands
+	 * left by the crashed session.  Absent regions are skipped.
 	 */
-	trans = ipa_cmd_trans_alloc(ipa, 3);
+	trans = ipa_cmd_trans_alloc(ipa, 4);
 	if (!trans) {
 		dev_err(ipa->dev, "no transaction to zero modem memory\n");
 		ret = -EBUSY;
@@ -441,6 +512,7 @@ int ipa_mem_zero_modem(struct ipa *ipa)
 	ipa_mem_zero_region_add(trans, IPA_MEM_MODEM_HEADER);
 	ipa_mem_zero_region_add(trans, IPA_MEM_MODEM_PROC_CTX);
 	ipa_mem_zero_region_add(trans, IPA_MEM_MODEM);
+	ipa_mem_zero_region_add(trans, IPA_MEM_ZIP);
 
 	ret = ipa_trans_commit_wait(trans);
 out_unlock:
@@ -584,8 +656,14 @@ static int ipa_smem_init(struct ipa *ipa, size_t size)
 
 	domain = iommu_get_domain_for_dev(dev);
 	if (!domain) {
-		dev_err(dev, "no IOMMU domain found for SMEM\n");
-		return -EINVAL;
+		/* IPA v2.x has no IOMMU: access SMEM by physical address */
+		if (ipa->version > IPA_VERSION_2_6L) {
+			dev_err(dev, "no IOMMU domain found for SMEM\n");
+			return -EINVAL;
+		}
+		ipa->smem_iova = qcom_smem_virt_to_phys(virt);
+		ipa->smem_size = size;
+		return 0;
 	}
 
 	/* Align the address down and the size up to a page boundary */
@@ -610,6 +688,9 @@ static void ipa_smem_exit(struct ipa *ipa)
 	struct device *dev = ipa->dev;
 	struct iommu_domain *domain;
 
+	if (!ipa->smem_size)
+		return;	/* SMEM memory not used */
+
 	domain = iommu_get_domain_for_dev(dev);
 	if (domain) {
 		size_t size;
@@ -618,15 +699,44 @@ static void ipa_smem_exit(struct ipa *ipa)
 		if (size != ipa->smem_size)
 			dev_warn(dev, "unmapped %zu SMEM bytes, expected %zu\n",
 				 size, ipa->smem_size);
-
-	} else {
-		dev_err(dev, "couldn't get IPA IOMMU domain for SMEM\n");
 	}
 
+	/* On IPA v2.x without an IOMMU the region is accessed by physical
+	 * address; there is nothing to unmap.
+	 */
+
 	ipa->smem_size = 0;
 	ipa->smem_iova = 0;
 }
 
+/* Release the IPA v2.x system window mapping, if present */
+static void ipa_mem_window_exit(struct ipa *ipa)
+{
+	struct device *dev = ipa->dev;
+	struct iommu_domain *domain;
+	size_t npages = SZ_1M >> PAGE_SHIFT;
+	size_t n;
+
+	if (!ipa->system_window_pages)
+		return;
+
+	domain = iommu_get_domain_for_dev(dev);
+	if (domain) {
+		size_t unmapped;
+
+		unmapped = iommu_unmap(domain, IPA_V2_SYSTEM_WINDOW, SZ_1M);
+		if (WARN_ON(unmapped != SZ_1M))
+			dev_err(dev, "only unmapped %zu of %zu bytes\n",
+				unmapped, (size_t)SZ_1M);
+	}
+
+	for (n = 0; n < npages; n++)
+		__free_pages(ipa->system_window_pages[n], 0);
+
+	kfree(ipa->system_window_pages);
+	ipa->system_window_pages = NULL;
+}
+
 /* Perform memory region-related initialization */
 int ipa_mem_init(struct ipa *ipa, struct platform_device *pdev,
 		 const struct ipa_mem_data *mem_data)
@@ -650,23 +760,107 @@ int ipa_mem_init(struct ipa *ipa, struct platform_device *pdev,
 	if (!ipa_table_mem_valid(ipa, true))
 		return -EINVAL;
 
-	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(64));
+	ret = dma_set_mask_and_coherent(dev, IPA_IS_64BIT(ipa->version) ?
+					 DMA_BIT_MASK(64) : DMA_BIT_MASK(32));
 	if (ret) {
 		dev_err(dev, "error %d setting DMA mask\n", ret);
 		return ret;
 	}
 
+	/* IPA v2.x keeps its system route/filter/header tables in DRAM
+	 * at a fixed, firmware-reserved range the hardware walks during
+	 * setup and at run time, so map a zeroed window covering it -
+	 * one order-0 page at a time (accessed through the IOMMU, so
+	 * the pages need not be contiguous, and a high-order
+	 * allocation can stall on a fragmented system).
+	 *
+	 * The device tree should reserve this range in the domain's IOVA
+	 * allocator (reserved-memory with an iommu-addresses property,
+	 * as the sdm630 DTS provides); without it a later DMA-API
+	 * mapping could be handed an overlapping IOVA.
+	 */
+	if (ipa->version <= IPA_VERSION_2_6L) {
+		struct iommu_domain *domain = iommu_get_domain_for_dev(dev);
+		size_t size = SZ_1M;
+		size_t npages = size >> PAGE_SHIFT;
+		struct page **pages;
+		size_t n;
+		int prot = IOMMU_READ | IOMMU_WRITE;
+
+		/* Map cacheably when the device is DMA-coherent, as the
+		 * DMA and IOMMU layers do; a non-coherent device would
+		 * need the zeroed pages cleaned out of the CPU caches
+		 * first.  That is possible (cache maintenance operates
+		 * on CPU addresses), but it is not done: no v2.x device
+		 * in tree is non-coherent.
+		 */
+		if (of_dma_is_coherent(dev->of_node))
+			prot |= IOMMU_CACHE;
+
+		/* An identity domain leaves DMA untranslated, so there is
+		 * nothing to map; a blocking domain cannot do DMA at all.
+		 * Only a paging domain needs the window.
+		 */
+		if (domain && (domain->type & __IOMMU_DOMAIN_PAGING)) {
+			pages = kmalloc_array(npages, sizeof(*pages),
+					      GFP_KERNEL);
+			if (!pages)
+				return -ENOMEM;
+
+			for (n = 0; n < npages; n++) {
+				struct page *page;
+
+				page = alloc_pages(GFP_KERNEL | __GFP_ZERO,
+						   0);
+				if (!page) {
+					ret = -ENOMEM;
+					break;
+				}
+
+				ret = iommu_map(domain,
+						IPA_V2_SYSTEM_WINDOW +
+						(n << PAGE_SHIFT),
+						page_to_phys(page), PAGE_SIZE,
+						prot, GFP_KERNEL);
+				if (ret) {
+					__free_pages(page, 0);
+					break;
+				}
+
+				pages[n] = page;
+			}
+
+			if (n < npages) {
+				/* Undo the partial window */
+				size_t m;
+
+				iommu_unmap(domain, IPA_V2_SYSTEM_WINDOW,
+					    n << PAGE_SHIFT);
+
+				for (m = 0; m < n; m++)
+					__free_pages(pages[m], 0);
+
+				kfree(pages);
+				return ret;
+			}
+
+			ipa->system_window_pages = pages;
+		}
+	}
+
 	res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "ipa-shared");
 	if (!res) {
 		dev_err(dev,
 			"DT error getting \"ipa-shared\" memory property\n");
-		return -ENODEV;
+		ret = -ENODEV;
+		goto err_window;
 	}
 
 	ipa->mem_virt = memremap(res->start, resource_size(res), MEMREMAP_WC);
 	if (!ipa->mem_virt) {
 		dev_err(dev, "unable to remap \"ipa-shared\" memory\n");
-		return -ENOMEM;
+		ret = -ENOMEM;
+		goto err_window;
 	}
 
 	ipa->mem_addr = res->start;
@@ -705,6 +899,8 @@ int ipa_mem_init(struct ipa *ipa, struct platform_device *pdev,
 	ipa_imem_exit(ipa);
 err_unmap:
 	memunmap(ipa->mem_virt);
+err_window:
+	ipa_mem_window_exit(ipa);
 
 	return ret;
 }
@@ -712,6 +908,7 @@ int ipa_mem_init(struct ipa *ipa, struct platform_device *pdev,
 /* Inverse of ipa_mem_init() */
 void ipa_mem_exit(struct ipa *ipa)
 {
+	ipa_mem_window_exit(ipa);
 	ipa_smem_exit(ipa);
 	ipa_imem_exit(ipa);
 	memunmap(ipa->mem_virt);
diff --git a/drivers/net/ipa/ipa_mem.h b/drivers/net/ipa/ipa_mem.h
index b25babade787..e712b1e83e52 100644
--- a/drivers/net/ipa/ipa_mem.h
+++ b/drivers/net/ipa/ipa_mem.h
@@ -36,8 +36,8 @@ struct ipa_mem_data;
  * - a region's offset is defined to be *past* all "canary" values
  * - offset must be large enough to account for all canaries
  * - a region's size may be zero, but may still have canaries
- * - all offsets must be 8-byte aligned
- * - most sizes must be a multiple of 8
+ * - all offsets must be 8-byte aligned (4-byte on IPA v2.x)
+ * - most sizes must be a multiple of 8 (4 on IPA v2.x)
  * - modem memory size must be a multiple of 4
  * - the microcontroller ring offset must be a multiple of 1024
  */
@@ -45,6 +45,19 @@ struct ipa_mem_data;
 /* The maximum allowed size for any memory region */
 #define IPA_MEM_MAX	(2 * PAGE_SIZE)
 
+/* Size of the IPA v2.x system (DRAM) header table */
+#define IPA_SYSTEM_HDR_SIZE	2048
+
+/* Base of the firmware-reserved IPA v2.x system table window in DRAM.
+ *
+ * Nothing in the vendor sources documents this address (all vendor
+ * tables are allocated dynamically), but it matches an SMMU context
+ * fault observed on SDM660 during the initial v2.x porting: the
+ * hardware walks this IOVA range, 0xfd900000 was the faulting
+ * address, and mapping the window here stopped the faults.
+ */
+#define IPA_V2_SYSTEM_WINDOW	0xfd900000
+
 /* IPA-resident memory region ids */
 enum ipa_mem_id {
 	IPA_MEM_UC_SHARED,		/* 0 canaries */
@@ -61,6 +74,7 @@ enum ipa_mem_id {
 	IPA_MEM_AP_HEADER,		/* 0 canaries, optional */
 	IPA_MEM_MODEM_PROC_CTX,		/* 2 canaries */
 	IPA_MEM_AP_PROC_CTX,		/* 0 canaries */
+	IPA_MEM_ZIP,			/* 1 canary (IPA v2.6L) */
 	IPA_MEM_MODEM,			/* 0/2 canaries */
 	IPA_MEM_UC_EVENT_RING,		/* 1 canary, optional */
 	IPA_MEM_PDN_CONFIG,		/* 0/2 canaries (IPA v4.0+) */

-- 
2.98.0

