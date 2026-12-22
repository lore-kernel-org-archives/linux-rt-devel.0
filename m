Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950643;
	b=drhuAYFZR0B3B1V6kGLo2K992YSBC7GgEQ8F6TYW9jvlVNQEillTlKHxcSS8bjLofYwJ
	 57ApL42oe7ruXeNFitDMo9eqzxU0pVbKLMv/4ZbvFb7DmXEK7hLmRGGWmNS5tIcUSIVGk
	 IpKJZHVqsPKsB/MdljfYjNjq8+6KJRvrDBFzb+BYNA7srHmQcwKmSRFX6YNIDfPJdwA4e
	 i0km6ODy0XlMdDw/9NxZsHLna5P1is06IKZBQsMIptY1NUX5X4qGpnvZ8sxsx6tMbipEx
	 N20IgRqNv/YsC8/+rI2JCCUu1yf/rXrJb3+UtS8w/Hm3MjCFGPdZAL4o4xGPzq37CZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950643;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=D7sqlWfjDB2HNjsyWvRMrNni0c4mYFxwSVtdDdYd1C8=;
	b=j86ppVHCKK4sq1zRMPoCswur5EqcGsnC9t0CmDt0lmdNRWLER1SH/kGHEP4mJhKPZxDt
	 9s9LcR0aBS6U4K5b3Vw4+UrWkvBnkTut1FJl5/biqzFMO0X7j9rDcPIq8/FT6JJzrcImZ
	 bi+TfHHBXTvzzq006UbGmep9g61LKRbYAr7uWwDzweq7OPlTEvjn1oKY94KzdxWuPlLps
	 lixi9k02pywT/XMCzj0EG2kAEAnzzD79r2PnA0TC0BuEZ43IDwzni0Kf2u2We4os90F+5
	 Rnu89FTuORBSUoKqHHKAwx8Hupwrt9ysDr0j4AB2bPTE/7bXL3LJFl7Nuz5b+k8lZ0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=a30JXUZI;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=GdxencWA;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 639E3606AB99
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 14:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 639E3606AB99
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=a30JXUZI;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=GdxencWA
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950611; bh=D7sqlWfjDB2HNjsyWvRMrNn
	i0c4mYFxwSVtdDdYd1C8=; b=a30JXUZIWFQZvJVwI6LLvEFz2wR0VzvCZQ8pn6kosSAkAhglEY
	ncOaRMxCqHenOewU3uq7NTFFDrbSSoXgO6AQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950611; bh=D7sqlWfjDB2HNjsyWvRMrNn
	i0c4mYFxwSVtdDdYd1C8=; b=GdxencWA4hoVst4WqWrZYaABdVOhXj0svpnPIpb0zQyjTUoOZW
	/AdmRzbDAd+7JRK64b3mNbMatze4gcWi9sQRF9cmdZ8NXDRli5z2P8YeVGCVwRdZgcdiAOE4Oar
	di0F3fQZ+nNi44PBN7h2ZX//Hj3AKgCOWHDg8awyUocjmi4I3LVgo+0/d89Bch2cBVQAobIXfiK
	mayQlMjeeS+DllawZjixL7dBrnVyByyvYhak9LcBtU6WyhijECXLIL8N1JoRlRbJBmuQ8nKedRp
	jzi+cKmfEN5qm812HSzoywmuXmLUPWGu9gKvmfS5Ad01TQxvBglx6A9Vm7y6tg2gqPQ==;
Message-Instance: m=1; h=sha256:Pe/SNFVYc2kM8xyFxHJOU16Ucmgf3fIZZJgi2IAQ
	UjU=:nCL4/5fSbNDL8pTVxR9BtMAEnnhs1UGxRwmuihrQ4QM=;
DKIM2-Signature: i=1; m=1; t=1797950611; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PHZsYWRpbWlyLmx5cGFrQGdtYWlsLmNvbT4=,PHJvc3RlZHRAZ29vZG1p
	cy5vcmc+,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVy
	c3NvbkBrZXJuZWwub3JnPg==,PGNscmt3bGxtc0BrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtl
	cm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5r
	LkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVs
	Lm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5l
	bC5vcmc+,PGJpZ2Vhc3lAbGludXRyb25peC5kZT4=,PGxpbnV4LXJ0LWRldmVsQGxpc3RzLmxp
	bnV4LmRldj4=,PGFuZHJldytuZXRkZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,
	PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5v
	cmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2Vy
	Lmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:
	ed25519-sha256:TPRUWT7mY3xg1O/k5kMYptGRadBR1rFj9JlnT3ytkg34ZqQ0wccOC30DWBke
	1KUUS2Oge2FlPrBSDoUoOO/yCg==|v2-mldsa44-20261206:mldsa44:nEhE8achZ7UseuPQ
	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|v2-rsa-20261206:rsa-sha256:
	dszonkDf5O/A9ulvcLn56dWv8UrT9kAytkceTYRX+mCEdd8RvXNSfkN47BYTJipUBwtj5csV
	PkJdqHCv0sQ5oeYd5Xm0ALe7a7BX3rzqCtBhTe9sTACu1pdNWVrDyizwaWcRAOKLhaugbMcj
	5Vxw8fzr1+65SMSy6j+cpdkxpIg6DCAo5GOHJ3T0NqXP7nqd7XmU8OqcKjQFb3Jki12wvaRU
	UF370nitYRrXzFsEtPbs55LdR2tICFtEuyW2O/PKl5t9somOHjGbqiAhXY7GX9fFOnTiwkdy
	ywe11sbdRTSu19go6/pRN3R+z3o4e7G9vhdJ+66okmMvxbOycDz79g==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Tue, 22 Dec 2026 17:43:25 +0300
Subject: [PATCH v4 11/16] net: ipa: add support for IPA v2.x in the
 driver's QMI interface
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
Message-Id: <20261222-qcom-ipa2-support-v4-11-ac7b6601260d@mainlining.org>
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
 linux-rt-devel@lists.linux.dev, Sireesh Kodali <sireeshkodali1@gmail.com>, 
 Vladimir Lypak <vladimir.lypak@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797950597; l=5681;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=nCL4/5fSbNDL8pTVxR9BtMAEnnhs1UGxRwmuihrQ4QM=;
 b=HmqfZAPsI4pbnQX/DPnVZgslA7a42g7o3vaSrVLyluluhKOAuyl03chDXc5n5COoxyC79rgrg
 LTajjq7AP2+CiegQzLediP/pXYJXTj79xlFy2gMwc/dHWbWnUG8GW21
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

On IPA v2.x, the modem doesn't send a DRIVER_INIT_COMPLETED, so we have
to rely on the uc's IPA_UC_RESPONSE_INIT_COMPLETED to know when its
ready. We add a function here that marks uc_ready = true. This function
is called by ipa_uc.c when IPA_UC_RESPONSE_INIT_COMPLETED is handled
(the caller is added in the "add support for IPA v2 microcontroller"
patch).

Several contexts set the handshake flags (the QMI handle workqueues,
the system workqueue and the IPA UC interrupt thread), and each setter
immediately calls ipa_qmi_ready() to check all of them.  Use
smp_store_mb() for those stores: on a weakly ordered CPU a setter
could otherwise check the other flags before its own store is visible,
and two concurrent setters could both return early and stall the
handshake.

The INIT_DRIVER request also has to tell the modem where the compression
(ZIP) table is.  IPA v2.6L keeps one in memory; report its location from
the memory map instead of hardcoding "nothing to report", so versions
without a ZIP region simply don't report it.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Co-developed-by: Vladimir Lypak <vladimir.lypak@gmail.com>
Signed-off-by: Vladimir Lypak <vladimir.lypak@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/ipa_qmi.c | 38 ++++++++++++++++++++++++++++++++------
 drivers/net/ipa/ipa_qmi.h | 11 +++++++++++
 2 files changed, 43 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index 383120970993..6d0aeaae4a71 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -140,7 +140,7 @@ static void ipa_server_init_complete(struct ipa_qmi *ipa_qmi)
 /* If requested (and not already sent) send the INIT_COMPLETE indication */
 static void ipa_qmi_indication(struct ipa_qmi *ipa_qmi)
 {
-	if (!ipa_qmi->indication_requested)
+	if (!smp_load_acquire(&ipa_qmi->indication_requested))
 		return;
 
 	if (ipa_qmi->indication_sent)
@@ -164,7 +164,8 @@ static void ipa_qmi_ready(struct ipa_qmi *ipa_qmi)
 	int ret;
 
 	/* We aren't ready until the modem and microcontroller are */
-	if (!ipa_qmi->modem_ready || !ipa_qmi->uc_ready)
+	if (!smp_load_acquire(&ipa_qmi->modem_ready) ||
+	    !smp_load_acquire(&ipa_qmi->uc_ready))
 		return;
 
 	/* Send the indication message if it was requested */
@@ -257,7 +258,8 @@ static void ipa_server_indication_register(struct qmi_handle *qmi,
 				IPA_QMI_INDICATION_REGISTER_RSP_SZ,
 				ipa_indication_register_rsp_ei, &rsp);
 	if (!ret) {
-		ipa_qmi->indication_requested = true;
+		/* Order the store against concurrent setters */
+		smp_store_mb(ipa_qmi->indication_requested, true);
 		ipa_qmi_ready(ipa_qmi);		/* We might be ready now */
 	} else {
 		dev_err(ipa->dev,
@@ -286,7 +288,8 @@ static void ipa_server_driver_init_complete(struct qmi_handle *qmi,
 				IPA_QMI_DRIVER_INIT_COMPLETE_RSP_SZ,
 				ipa_driver_init_complete_rsp_ei, &rsp);
 	if (!ret) {
-		ipa_qmi->uc_ready = true;
+		/* Order the store against concurrent setters */
+		smp_store_mb(ipa_qmi->uc_ready, true);
 		ipa_qmi_ready(ipa_qmi);		/* We might be ready now */
 	} else {
 		dev_err(ipa->dev,
@@ -696,7 +699,12 @@ init_modem_driver_req(struct ipa_qmi *ipa_qmi)
 			req.hdr_proc_ctx_tbl_info.start + mem->size - 1;
 	}
 
-	/* Nothing to report for the compression table (zip_tbl_info) */
+	mem = ipa_mem_find(ipa, IPA_MEM_ZIP);
+	if (mem && mem->size) {
+		req.zip_tbl_info_valid = 1;
+		req.zip_tbl_info.start = ipa->mem_offset + mem->offset;
+		req.zip_tbl_info.end = req.zip_tbl_info.start + mem->size - 1;
+	}
 
 	mem = ipa_mem_find(ipa, IPA_MEM_V4_ROUTE_HASHED);
 	if (mem && mem->size) {
@@ -793,7 +801,8 @@ static void ipa_client_init_driver_work(struct work_struct *work)
 		dev_err(dev, "error %d awaiting init driver response\n", ret);
 
 	if (!ret) {
-		ipa_qmi->modem_ready = true;
+		/* Order the store against concurrent setters */
+		smp_store_mb(ipa_qmi->modem_ready, true);
 		ipa_qmi_ready(ipa_qmi);		/* We might be ready now */
 	} else {
 		/* If any error occurs we need to cancel the transaction */
@@ -931,6 +940,23 @@ int ipa_qmi_setup(struct ipa *ipa)
 	return ret;
 }
 
+/* With IPA v2.x the modem is not required to send a DRIVER_INIT_COMPLETE
+ * request to the AP.  We start operation as soon as the
+ * IPA_UC_RESPONSE_INIT_COMPLETED interrupt is triggered.
+ */
+void ipa_qmi_signal_uc_loaded(struct ipa *ipa)
+{
+	struct ipa_qmi *ipa_qmi = &ipa->qmi;
+
+	/* This is needed only on IPA v2.x */
+	if (ipa->version > IPA_VERSION_2_6L)
+		return;
+
+	/* Order the store against concurrent setters */
+	smp_store_mb(ipa_qmi->uc_ready, true);
+	ipa_qmi_ready(ipa_qmi);
+}
+
 /* Tear down IPA QMI handles */
 void ipa_qmi_teardown(struct ipa *ipa)
 {
diff --git a/drivers/net/ipa/ipa_qmi.h b/drivers/net/ipa/ipa_qmi.h
index 139b2bd2167c..876fae686226 100644
--- a/drivers/net/ipa/ipa_qmi.h
+++ b/drivers/net/ipa/ipa_qmi.h
@@ -64,6 +64,17 @@ struct ipa_qmi {
  */
 int ipa_qmi_setup(struct ipa *ipa);
 
+/**
+ * ipa_qmi_signal_uc_loaded() - Signal that the UC has been loaded
+ * @ipa:		IPA pointer
+ *
+ * This is called when the microcontroller indicates that it is ready.
+ * On IPA v2.x the modem does not send a DRIVER_INIT_COMPLETED request,
+ * so the microcontroller's INIT_COMPLETED response is used to determine
+ * when the IPA is ready.
+ */
+void ipa_qmi_signal_uc_loaded(struct ipa *ipa);
+
 /**
  * ipa_qmi_teardown() - Tear down IPA QMI handles
  * @ipa:		IPA pointer

-- 
2.98.0

