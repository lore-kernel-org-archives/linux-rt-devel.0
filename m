Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189275;
	b=C/q0XJJC8Ge7p47CNjf27Zt2/Y7f1kU7uSEzDJFue++fUjoI3X4xjst5pCnG/VG7KBin
	 B+0RWhcA6U7ktRMJEJsn+ygl8v18wY25SnuV0HR4FuXNN/pV58MYLq8TPWGvo9ZZsBWY1
	 E4RrJ5YAAPaRivj+obl68wkKWhkJRSetDvkg/p+ZXrgAOWsfRaf2slvvAsKjuM9XmDqYD
	 KNDenXq3NDjUuG2H19X1HN3qCZKHbkhLQ1f/sr6RC74JD00e6UXNhglZRpURP3UxcegYL
	 oui2RVNdljViKyB49dqZ4eYutz0vWgpsiDqojBITu1UJtLaztTw+DwN4P+I/Dhd79NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189275;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8jeKYc04e4fXLTARZPCkgGjoooGoO1upDvbV+Yj11YE=;
	b=zja1akNkGQzIoxe0k6cpsPhouB7GVpJseHr9q1gPxuAbc7JdN2G9XtXenmDhr27FmhVB
	 twrKU2LoBsuy/fg39PW/waD8nqrCiLEqL+hS33QLX2bav5EHBvE/qtyt2siAJ7BFc2EaM
	 tOjaDpH7F9WzGgfw6XVkaNvodYjmKAYexkJISGyKeX1srgvgsOnT+XKR9ZfpwhKRLz534
	 K1tJOe7CgzqcjjeIKZ5fAhfgR71/xBxbZRHLfJTVL9FTuPrrQfuDl4OO4LQimL1wkYvDd
	 ApMPmgNIRnDLnt1ieXcYA8EnhrJTVXWFgdeCIPZ36FKWd7vVzDu8qPfMoWHNyxnFnRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=skfrQSCW;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=yF5YJhkk;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F239606A698
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 19:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F239606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=skfrQSCW;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=yF5YJhkk
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189263; bh=8jeKYc04e4fXLTARZPCkgGj
	oooGoO1upDvbV+Yj11YE=; b=skfrQSCW/GfXKw28EhnekS9MN/PFkM9zcuXp6z7JA6Ew00iMTn
	qKTm9TdJhPZtsCFpnmuboibw5s1LZTMiX4AQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189263; bh=8jeKYc04e4fXLTARZPCkgGj
	oooGoO1upDvbV+Yj11YE=; b=yF5YJhkkEg1rYWPeKGfwz8V4c4cnVEXptBviQ6BRy1SI+WvCv7
	H91X0ppKK1Xw+GEQuICRKBuYzAgiSsJSrv8fPHHOqyuVzxf1oOuQtuQP86kMeG9wqVeyEzdlLj2
	uf4oNtgAcZPHuDkHfCpFj78vb5YvfljHX1L7c4qRMh8j9hh8ot7ZTm+Fw8qGYT6CxHLbGPw8tM3
	fkdmztqXVtXqs/Bs5Z4mUDfmrUFt0KXl3IsluUKg2ADlubNINSPgCL4EQNKaxtwYQ5OuoY2upcK
	H+pAf3HovhhfAF4uT/d/goKY8ya9hPMWuELh7s1ueEZDpHUE888aXf1Fa4sPQYmOh7w==;
Message-Instance: m=1; h=sha256:eRJTMyyPlQ/Sdw3I2CDiKd5mMiTZc5OolepxXDbz
	Iiw=:TFxQiusGL202n7dVd5UZ7XECoav1oGvvyrws5WWLHmY=;
DKIM2-Signature: i=1; m=1; t=1797189263; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHJvc3RlZHRAZ29vZG1p
	cy5vcmc+,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVy
	c3NvbkBrZXJuZWwub3JnPg==,PGNscmt3bGxtc0BrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtl
	cm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5r
	LkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVs
	Lm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5l
	bC5vcmc+,PGJpZ2Vhc3lAbGludXRyb25peC5kZT4=,PGxpbnV4LXJ0LWRldmVsQGxpc3RzLmxp
	bnV4LmRldj4=,PGFuZHJldytuZXRkZXZAbHVubi5jaD4=,PHNldG90YXVAbWFpbmxpbmluZy5v
	cmc+,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,
	PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwu
	b3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtlcm5l
	bC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:KTbQXG/plTJhATKRZdGHvqAbEmvx
	SUTDC4gUcDPoch3dY3NqW6j7q/AocyiteuAZ1AJbjQj/v4eDWBqjXFyhCQ==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAA4eKTk=|v2-rsa-20261206:rsa-sha256:W1Y0rBrS9ujoqk9/X6EBtWuQXvO0
	U4mw5PZzMo/0uitC7rjyQrg23ZbrAJpSiIsTcKHBqKG5u1hG0ohz6iS/68nuCm8+r7xn6ab2
	l75b2zlpChy9NPJxJEy6QXp7reMzOPjslmveKKlQqURcONuvHm4Hcn1shDpEsqkYSOx212Sy
	7Puv3+SZlm36b1l/4Frzi4B5NZWf1mglqELr0CV99y6bKAinD9l+ZyYvGzlpCGBtwdWxoy3A
	HFza0UYxXk4cuB2clofpI+NXthz46/9pg1Dea9lRkGwss64cro1+68vs1lSMT066Udvj0bIe
	mxTZmOdWYROtl7ait+/Uty3ILw==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Sun, 13 Dec 2026 22:14:17 +0300
Subject: [PATCH v3 06/16] dmaengine: qcom: bam_dma: implement
 device_synchronize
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
Message-Id: <20261213-qcom-ipa2-support-v3-6-1f3397d83fa1@mainlining.org>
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
 linux-rt-devel@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189253; l=2236;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=TFxQiusGL202n7dVd5UZ7XECoav1oGvvyrws5WWLHmY=;
 b=XkUeeeG4OayzHHw0R2uVEuszTgnZ1umFByO/L732aI0jJA7uYUvfNCM9MchdqMds+Xo+ZO3jC
 zBVawS3m6uYDWptcjMBf9syHSIM8278xZdfn4krMTkDHazX1ealyC1A
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

The dmaengine core documents that dmaengine_terminate_sync()
guarantees that all of a channel's completion callbacks have finished
running when it returns.  virt-dma runs those callbacks in a
per-channel tasklet, and bam_dma neither drains the tasklet on
termination nor implements device_synchronize, so the guarantee is
silently void for BAM: a client that frees memory referenced by its
callbacks after terminating can be raced by a still-running tasklet.

Wire vchan_synchronize() up as the driver's device_synchronize
callback, which kills the channel's tasklet (and frees its terminated
cyclic descriptor).  Clients that terminate a channel before
releasing it now get the documented behavior: no completion callback
can run after dmaengine_terminate_sync() returns.

The IPA BAM DMA transport relies on this guarantee when it frees its
transaction pools after terminating a channel.

Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/dma/qcom/bam_dma.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index d0314cf22f93..c4d4f7b025c0 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -1189,6 +1189,19 @@ static enum dma_status bam_tx_status(struct dma_chan *chan, dma_cookie_t cookie,
 	return ret;
 }
 
+/*
+ * The dmaengine core guarantees that dmaengine_terminate_sync() does not
+ * return until the channel's completion callbacks have finished running.
+ * virt-dma runs those callbacks in the channel's tasklet, so synchronize
+ * it here.
+ */
+static void bam_dma_synchronize(struct dma_chan *chan)
+{
+	struct bam_chan *bchan = to_bam_chan(chan);
+
+	vchan_synchronize(&bchan->vc);
+}
+
 /**
  * bam_apply_new_config
  * @bchan: bam dma channel
@@ -1558,6 +1571,7 @@ static int bam_dma_probe(struct platform_device *pdev)
 	bdev->common.device_terminate_all = bam_dma_terminate_all;
 	bdev->common.device_issue_pending = bam_issue_pending;
 	bdev->common.device_tx_status = bam_tx_status;
+	bdev->common.device_synchronize = bam_dma_synchronize;
 	bdev->common.dev = bdev->dev;
 
 	ret = dma_async_device_register(&bdev->common);

-- 
2.56.1

