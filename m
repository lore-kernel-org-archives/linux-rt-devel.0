Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189284;
	b=b1J73I0LQ+WbmQEfMP8ESTfTOA9nxG2WFKbeuZ6B6wVDVCp6zSapz1Y1jeMo2spuQq7v
	 OEFNM/353vMhY1SHMbDKcMy6Uf6VgB1qpnuA8UsVEmLSCTpj+XWNIUCbsyYbJjvIBgUbf
	 42RIeilSomLYggAWfqgKgvDDNWV/sWS3fc3CEIOz9tUn3PSCRyzgpovtABiq7dbyKPXkQ
	 QSWr2hTlCMICISMTh729Sq1VVCibrZgJziuPKgv7vYTeaQvibozYTLtZnFgY3yAVFd/o8
	 espNnCLSBtgUBipzYEyTKAYYnz0jrrH3WigMEoQn9nLwO1u5lea67RJiE8tZJviYo3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189284;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CuIdTWdcyTwYJeUzH9ZQmySsu4UHQsvS3+Mf2ptfWQI=;
	b=h3zZ5VUvEfUbx8SZ+nwt88dfFAkmmOb50piQAndSWaTU65B7NFKS3Y9fkXHZLeTW8IlR
	 u9CHpyA1tsWnlBSOQQzZTXs8YEcrpKJiYKBKZsgdGyxcNGjMi4fnzBZGJ8a4dxVGQthH2
	 ujzgEvNWgR7ni0dQ0vfK4J/3mnVPTdj9LiBAzjemMXRllfwHDhR1EsrJJsLrO57bpwIyV
	 X8lIs0//WBFUshVSdbR7NFcJ0W1Ya9tMnBvXapoOjM5+B+pggPuwJqOtKuneNz8ZJUMa2
	 cFw5E2B4bUbMZPGIf0K5upYyLbLtVO7kY3xA8sEUV15ycaIMlo94QJz51qHBypYCPfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=QkNFkqdS;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=AMji07jD;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E33D606A6A2
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 19:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E33D606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=QkNFkqdS;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=AMji07jD
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189270; bh=CuIdTWdcyTwYJeUzH9ZQmyS
	su4UHQsvS3+Mf2ptfWQI=; b=QkNFkqdSxu+mkvcqEhMVIU3Fh+xAsJhB/NoZG9vaIdzl1Ihafa
	blgA81Og7Sg2g06VTy/X3H2NBtBc9Rxk5FBg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189270; bh=CuIdTWdcyTwYJeUzH9ZQmyS
	su4UHQsvS3+Mf2ptfWQI=; b=AMji07jD27Yaz1e261hHnxMCwGhZX2JSmlfrXAvMpvEAY2fNS0
	YR29RMVbpNda+LBqOjiIHjZeLptw0lTmB2zVA7AK53/BF1OpBya7gw+vFo898Fvqi5MH3/QQyWG
	bFgHdOsoyV2O0YvcWWcst4Zr3dGNne7/Y2ZXeCvFU7Va2eNOBJD/Z53JxxKrgZk+bmB1DXHJ4O4
	kLeiYf2KZxuzU71jHYJx+k0unzWNYmYucPaANa4YykJZs2QZVW4tQKF5biU0LoBwuaSE3jn7Lxl
	IvlskaYmFo9/1Cl+1j6y3wnebOx7FPtvzjkqv0Su4EHKVr4H0Yh3NALBSurZLn9el5g==;
Message-Instance: m=1; h=sha256:wOE8kqbD7nL1AwvFHHyWZL2wPVGYj98tQOYqGM1m
	At0=:XD/DqNH4GDZ7PRvOjXydH9OsJt06vGuVb+y1eQPdbT8=;
DKIM2-Signature: i=1; m=1; t=1797189270; d=mainlining.org; mf=PHNldG90YXVA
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
	ed25519-sha256:dbgFMZ74UQSdLlKNWT6Vgo55BYXkp89kKZvS4FnK+z0cq6VWdYkSg9f4uNW4
	h3/NYkusoY6XXSHPUrkZYUPLBg==|v2-mldsa44-20261206:mldsa44:LCpqvQfq2YpXe6vS
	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|v2-rsa-20261206:rsa-sha256:
	VscMEWLgWuN95OifIDK2v3dmOwJ/9WmeHD164ZPBVpo4w4OREv7U6ZTdLwKwqA8PxgiEvBvZ
	8Q4k4hEmSYKHvIwZ/XZ/s7zWoC2U+Opy3upuGIciV9X9ydPc8UM7McEsdH3wznPHfW3UZU8E
	7vfVsmhw+dzXXnZmGOsvZYeY9KaaiIdV+f8z1fBiyEw/ZeYeB+jGs06pWwU7lHigDugDOJRV
	wEXIvcFViQuWO1Cto+PVg1w+M3rGIL7kBvJEJHNzIAk06BK/DlezyDj8zPuIrnodVPlCfso1
	WgC4HXI7GoODbZJ06gNtbnW+tsx3UNUZw4tVf+VTmSsuljCrC4e/Sw==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Sun, 13 Dec 2026 22:14:22 +0300
Subject: [PATCH v3 11/16] net: ipa: add support for IPA v2.x in the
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
Message-Id: <20261213-qcom-ipa2-support-v3-11-1f3397d83fa1@mainlining.org>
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
 linux-rt-devel@lists.linux.dev, Sireesh Kodali <sireeshkodali1@gmail.com>, 
 Vladimir Lypak <vladimir.lypak@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189253; l=4935;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=XD/DqNH4GDZ7PRvOjXydH9OsJt06vGuVb+y1eQPdbT8=;
 b=/GIdm9XAXrruO1nqE9adZxUzjCVrcpT+Aeni/IT/mhQ1YjYQzZY3y6zFA8RiF+ofa3saZxDKn
 YzhnLM6vcDfC7wkbxKT17kRR7HGpe2aejJeb00L9X0j7skMUuAHPHII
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
 drivers/net/ipa/ipa_qmi.c | 33 +++++++++++++++++++++++++++++----
 drivers/net/ipa/ipa_qmi.h | 11 +++++++++++
 2 files changed, 40 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index 445d79a70979..a8565f4ced64 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -224,7 +224,8 @@ static void ipa_server_indication_register(struct qmi_handle *qmi,
 				IPA_QMI_INDICATION_REGISTER_RSP_SZ,
 				ipa_indication_register_rsp_ei, &rsp);
 	if (!ret) {
-		ipa_qmi->indication_requested = true;
+		/* Order the store against concurrent setters */
+		smp_store_mb(ipa_qmi->indication_requested, true);
 		ipa_qmi_ready(ipa_qmi);		/* We might be ready now */
 	} else {
 		dev_err(ipa->dev,
@@ -253,7 +254,8 @@ static void ipa_server_driver_init_complete(struct qmi_handle *qmi,
 				IPA_QMI_DRIVER_INIT_COMPLETE_RSP_SZ,
 				ipa_driver_init_complete_rsp_ei, &rsp);
 	if (!ret) {
-		ipa_qmi->uc_ready = true;
+		/* Order the store against concurrent setters */
+		smp_store_mb(ipa_qmi->uc_ready, true);
 		ipa_qmi_ready(ipa_qmi);		/* We might be ready now */
 	} else {
 		dev_err(ipa->dev,
@@ -613,7 +615,12 @@ init_modem_driver_req(struct ipa_qmi *ipa_qmi)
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
@@ -710,7 +717,8 @@ static void ipa_client_init_driver_work(struct work_struct *work)
 		dev_err(dev, "error %d awaiting init driver response\n", ret);
 
 	if (!ret) {
-		ipa_qmi->modem_ready = true;
+		/* Order the store against concurrent setters */
+		smp_store_mb(ipa_qmi->modem_ready, true);
 		ipa_qmi_ready(ipa_qmi);		/* We might be ready now */
 	} else {
 		/* If any error occurs we need to cancel the transaction */
@@ -844,6 +852,23 @@ int ipa_qmi_setup(struct ipa *ipa)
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
index 3bd3dfcecee6..21ec125f279d 100644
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
2.56.1

