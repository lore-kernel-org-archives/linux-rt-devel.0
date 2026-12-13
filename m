Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189282;
	b=rSVp4WXxl/cgKBVcjA3AMFAscLNikyNe1AwgKRCMVV/Phh7dI+Byf8+bzZbfDGXgsx4j
	 RK/QoOUsqtkV8O2jQUo0UgBJFXWXoOfZ4LbIdHR4CIXLcIBeuTtrCJEPfAuDTx0Ifi+g0
	 pHvN5K9BcNbUYlZqsRsHRj7EMBPe5yC6fjYJJux1U00mNgGI0Bi7GdaTAq0CzTfuVMFNi
	 Y/nM6CL9WCyyiZshX2ZDvBq3wR1X/AH1aIJDGK7bq4ATRBtTToID/mvXeYFi6l5+7Vmyy
	 YafS7HDNfqetZjuc993l5DFTPI0HTmWXIZ52Twx6+ML5KiEXZHSCfMZlPvXdsUbWG7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189282;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OhFb+wcmMCr+3/0IjUHTK5xbw6takk2UxZ6jRrPa4t4=;
	b=kwVBFHIDQfnz3isb7mmPib9JqgMDEm54feAaZftil4dCpgrmEq/0ZZI1woNlPzPOSbYJ
	 w8xtxbLuyIkKzmDZZ3yhmnx0agkeGgulVVoSmeykyvVcRV4oyghG/XQGrq8ofaISrMGo4
	 ESW0WyXIP1kSlWX1sUN1VACKemab6SK6RvRb3HZNDvMa8DsbmGIAlpMXRv0mwRSiR8jOs
	 GIfMIE17/ILuIdn5mp8UW77OHYMyPQ3phSemJkRY2UiEnmhaTcdrDUZLSqCQopcsM1Uod
	 QSgwO2df9xKtDX57SHrExSULmv++01G9mAnHXCjogvda+EopVTFZw5kNeOp2ygMaVXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=y7mzUslo;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=GLUAukzf;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A002B606A69B
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 19:14:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A002B606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=y7mzUslo;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=GLUAukzf
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189269; bh=OhFb+wcmMCr+3/0IjUHTK5x
	bw6takk2UxZ6jRrPa4t4=; b=y7mzUsloyjBlYRTjgnrAhAfUMH40y6LUapWLzblzNdAeK07PPx
	gtgWBA4VERjDFaeVLMyMBkXObvqkE9wjWNDw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189269; bh=OhFb+wcmMCr+3/0IjUHTK5x
	bw6takk2UxZ6jRrPa4t4=; b=GLUAukzfFKKhFcIROtyl0FjC2OYNcSorOFCLaIFPmcCHhbeHwJ
	oENjyTdBBvjxwCK0ou0NMBkJLfPMHj6l2aHQ6B6E3FZpoEQy8Q77cttanmKnskyXGktbyZpypMX
	osTvnwD62KSQNe5ZgbvLzYzu79Leiz9s0KXMWDOCA115OcsUz4TCM6LI3mgI/S6OMq4qnUY7ZQF
	ItCs2x4Cy6hYZdHbqBUgtV8kwBcJ5FWUrkhGlPHcKlUrxEymE9yIdebtXxOWKNhe6CmHv1Qn91+
	TkaiWvl82ggcFFZmnkpSvTXVjrKOVqWuEhImY9DZatCoD/3Z03Al2obzohucokdSeRw==;
Message-Instance: m=1; h=sha256:m4wWneLGTO7s9M8jpIP7ctzFTSfrEa+Xp2sD+AaT
	Qnk=:edqjr7gsSW5yhgE6KMdO8PDuoZGRFjmsIYDQuNdXqjo=;
DKIM2-Signature: i=1; m=1; t=1797189269; d=mainlining.org; mf=PHNldG90YXVA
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
	cm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:JMCGtp9fXgyiK+fff/s1gsTZ
	DUzvrV0MdmncGn74iBI8EQ1hP4m6UOZZrJ+vgqT0dSSe0zIXjJwRHmZrL39OAQ==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAABAcK0M=|v2-rsa-20261206:rsa-sha256:oIkAm1/F+NqHeJBae7ISlTk2GsUc
	28kcWTPSiuIqrs6fW/5eCJwCGOpcY6x/I+gQl1PMmUQzlfpdxQCb1D4DW633fdN1iIoLmJT5
	/weTOLY/LzQGDJAKwR2kBz/g36h8iso0zpkDlbPOBC0oKzRrkRxMIjQ6YzQmrANQkV9oBEeF
	C/+hadYaBfkE4OJzPqHDpzpWA0i+7BibzAAH6lIMAMWq0O73GmxmcPpDZI56j3ryLgva0xwE
	1xRqOFQpvAC9NkByPuYZdODH2vfnpseq/8QJ67k8fv/uIcJUBx1e//c1nvhkMLTNGZTNPZX9
	VCnHlmW7tIhDXRz3gj375kUy2A==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Sun, 13 Dec 2026 22:14:21 +0300
Subject: [PATCH v3 10/16] net: ipa: add support for IPA v2.x memory map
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
Message-Id: <20261213-qcom-ipa2-support-v3-10-1f3397d83fa1@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189253; l=18310;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=edqjr7gsSW5yhgE6KMdO8PDuoZGRFjmsIYDQuNdXqjo=;
 b=m/OAvvEcL90tqaaucqa0vz9Bug6+/k/PZwG5pBg3+0Axx2saM2onZSD3bTijB9Eo3reSCymX2
 h/47XIVgHwLA83b0GyAYR05Nc6MyqcF6ETNNheepfcE2xkluzPQFMea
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
 drivers/net/ipa/ipa_mem.c | 250 ++++++++++++++++++++++++++++++++++++++++------
 drivers/net/ipa/ipa_mem.h |   7 ++
 3 files changed, 231 insertions(+), 32 deletions(-)

diff --git a/drivers/net/ipa/ipa.h b/drivers/net/ipa/ipa.h
index f8dc1e8b51cf..d99b88d264d4 100644
--- a/drivers/net/ipa/ipa.h
+++ b/drivers/net/ipa/ipa.h
@@ -92,8 +92,8 @@ struct ipa_smp2p;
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
@@ -198,7 +198,7 @@ struct ipa {
 	size_t system_hdr_size;
 
 	/* Zeroed window mapped at the v2.x system table range */
-	struct page *system_window_page;
+	struct page **system_window_pages;
 
 	/* Bitmaps indicating endpoint state */
 	u32 endpoint_count;
diff --git a/drivers/net/ipa/ipa_mem.c b/drivers/net/ipa/ipa_mem.c
index 9a98dd6fee0c..90ce76142cd5 100644
--- a/drivers/net/ipa/ipa_mem.c
+++ b/drivers/net/ipa/ipa_mem.c
@@ -51,7 +51,7 @@ ipa_mem_zero_region_add(struct ipa_trans *trans, enum ipa_mem_id mem_id)
 	const struct ipa_mem *mem = ipa_mem_find(ipa, mem_id);
 	dma_addr_t addr = ipa->zero_addr;
 
-	if (!mem->size)
+	if (!mem || !mem->size)
 		return;
 
 	ipa_cmd_dma_shared_mem_add(trans, mem->offset, mem->size, addr, true);
@@ -89,12 +89,19 @@ int ipa_mem_setup(struct ipa *ipa)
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
+	 */
+	if (ipa->version <= IPA_VERSION_2_6L)
+		ipa_cmd_hdr_init_system_add(trans, ipa->system_hdr_addr);
+
 	/* Initialize IPA-local header memory.  The AP header region, if
 	 * present, is contiguous with and follows the modem header region,
 	 * and they are initialized together.
@@ -110,12 +117,17 @@ int ipa_mem_setup(struct ipa *ipa)
 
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
@@ -155,6 +167,11 @@ static bool ipa_mem_id_valid(struct ipa *ipa, enum ipa_mem_id mem_id)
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
@@ -194,20 +211,25 @@ static bool ipa_mem_id_required(struct ipa *ipa, enum ipa_mem_id mem_id)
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
@@ -226,6 +248,7 @@ static bool ipa_mem_valid_one(struct ipa *ipa, const struct ipa_mem *mem)
 	enum ipa_mem_id mem_id = mem->id;
 	struct device *dev = ipa->dev;
 	u16 size_multiple;
+	u16 offset_multiple;
 
 	/* Make sure the memory region is valid for this version of IPA */
 	if (!ipa_mem_id_valid(ipa, mem_id)) {
@@ -238,13 +261,23 @@ static bool ipa_mem_valid_one(struct ipa *ipa, const struct ipa_mem *mem)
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
@@ -336,11 +369,15 @@ int ipa_mem_config(struct ipa *ipa)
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
@@ -360,10 +397,32 @@ int ipa_mem_config(struct ipa *ipa)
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
+			dma_free_coherent(dev, ipa->zero_size, ipa->zero_virt,
+					  ipa->zero_addr);
+			ipa->zero_size = 0;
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
@@ -391,7 +450,7 @@ int ipa_mem_config(struct ipa *ipa)
 	return 0;
 
 err_dma_free:
-	dma_free_coherent(dev, IPA_MEM_MAX, ipa->zero_virt, ipa->zero_addr);
+	ipa_mem_deconfig(ipa);
 
 	return -EINVAL;
 }
@@ -405,6 +464,14 @@ void ipa_mem_deconfig(struct ipa *ipa)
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
@@ -428,10 +495,12 @@ int ipa_mem_zero_modem(struct ipa *ipa)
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
@@ -441,6 +510,7 @@ int ipa_mem_zero_modem(struct ipa *ipa)
 	ipa_mem_zero_region_add(trans, IPA_MEM_MODEM_HEADER);
 	ipa_mem_zero_region_add(trans, IPA_MEM_MODEM_PROC_CTX);
 	ipa_mem_zero_region_add(trans, IPA_MEM_MODEM);
+	ipa_mem_zero_region_add(trans, IPA_MEM_ZIP);
 
 	ret = ipa_trans_commit_wait(trans);
 out_unlock:
@@ -584,8 +654,14 @@ static int ipa_smem_init(struct ipa *ipa, size_t size)
 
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
@@ -610,6 +686,9 @@ static void ipa_smem_exit(struct ipa *ipa)
 	struct device *dev = ipa->dev;
 	struct iommu_domain *domain;
 
+	if (!ipa->smem_size)
+		return;	/* SMEM memory not used */
+
 	domain = iommu_get_domain_for_dev(dev);
 	if (domain) {
 		size_t size;
@@ -618,15 +697,41 @@ static void ipa_smem_exit(struct ipa *ipa)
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
+		for (n = 0; n < npages; n++)
+			iommu_unmap(domain, IPA_V2_SYSTEM_WINDOW +
+				    (n << PAGE_SHIFT), PAGE_SIZE);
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
@@ -650,23 +755,107 @@ int ipa_mem_init(struct ipa *ipa, struct platform_device *pdev,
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
+		/*
+		 * Map cacheably when the device is DMA-coherent, as the
+		 * DMA and IOMMU layers do; a non-coherent path would
+		 * need cache maintenance impossible at a fixed IOVA.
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
+				for (m = 0; m < n; m++) {
+					iommu_unmap(domain,
+						    IPA_V2_SYSTEM_WINDOW +
+						    (m << PAGE_SHIFT),
+						    PAGE_SIZE);
+					__free_pages(pages[m], 0);
+				}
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
@@ -705,6 +894,8 @@ int ipa_mem_init(struct ipa *ipa, struct platform_device *pdev,
 	ipa_imem_exit(ipa);
 err_unmap:
 	memunmap(ipa->mem_virt);
+err_window:
+	ipa_mem_window_exit(ipa);
 
 	return ret;
 }
@@ -712,6 +903,7 @@ int ipa_mem_init(struct ipa *ipa, struct platform_device *pdev,
 /* Inverse of ipa_mem_init() */
 void ipa_mem_exit(struct ipa *ipa)
 {
+	ipa_mem_window_exit(ipa);
 	ipa_smem_exit(ipa);
 	ipa_imem_exit(ipa);
 	memunmap(ipa->mem_virt);
diff --git a/drivers/net/ipa/ipa_mem.h b/drivers/net/ipa/ipa_mem.h
index b25babade787..f032e0a1557d 100644
--- a/drivers/net/ipa/ipa_mem.h
+++ b/drivers/net/ipa/ipa_mem.h
@@ -45,6 +45,12 @@ struct ipa_mem_data;
 /* The maximum allowed size for any memory region */
 #define IPA_MEM_MAX	(2 * PAGE_SIZE)
 
+/* Size of the IPA v2.x system (DRAM) header table */
+#define IPA_SYSTEM_HDR_SIZE	2048
+
+/* Base of the firmware-reserved IPA v2.x system table window in DRAM */
+#define IPA_V2_SYSTEM_WINDOW	0xfd900000
+
 /* IPA-resident memory region ids */
 enum ipa_mem_id {
 	IPA_MEM_UC_SHARED,		/* 0 canaries */
@@ -61,6 +67,7 @@ enum ipa_mem_id {
 	IPA_MEM_AP_HEADER,		/* 0 canaries, optional */
 	IPA_MEM_MODEM_PROC_CTX,		/* 2 canaries */
 	IPA_MEM_AP_PROC_CTX,		/* 0 canaries */
+	IPA_MEM_ZIP,			/* 1 canary (IPA v2.6L) */
 	IPA_MEM_MODEM,			/* 0/2 canaries */
 	IPA_MEM_UC_EVENT_RING,		/* 1 canary, optional */
 	IPA_MEM_PDN_CONFIG,		/* 0/2 canaries (IPA v4.0+) */

-- 
2.56.1

