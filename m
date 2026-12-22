Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950639;
	b=QDqPP3Rxh+i0v9qKrs8Lq4PsGFi8nb5Mt9vf2VPXoeODfBnko+rDJ6Pl+rQGnWFJvsw0
	 9/IfnCNzyPeH89t+K43YBbQ4NmiuO7AlZoUf2zAdJxkjiWEO5VHM/Xl8JhGm36CQgEBdf
	 TUNTvT2z88cpAWa8OAWF4D8vfH8iY1pg7kL03YA46OQpAhEkkKa3g+HOkthGzPSghXVL2
	 3yL6/mWU0mHpTxsTjZMcP4MeFJQ+fven9uJMwWJdMRF6t9FohyvKheWmD34ZuuS7f5v2b
	 NNWM/3AFr4FKqgjGePf7lrKpwzmK5pnghQ7yJ/o6nbIDzlgKuJk7FANM8YABc4ZHlSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950639;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8QViUH28cRZ/NjwTnR7g2RPJ3X6DdFIMXCBpdVQgMV0=;
	b=2qFUi/fOkFGepoqUMYvnUSvfTD6vNA4ZGM6nP/8AmWO8wg1nil4OCoaqUn30UfkKb26a
	 7iPCEMhueeJey+R4zxn02aw+RWJgoXvkHoHHPb/XtTSOTAFgAjgR1bEtwBny1i5+mwe2O
	 wha6GnZqFLN2/R2rZJsJeTVsjyhPuvi+PThCke6rEKVDft84l/6VgBx0X4H6p1+d0Wtp/
	 knhBLehEVi4kyA+ff4zxRSIKKwR3auBnhQdgcZyoIRbY1ed7n5x+GDUUevG6kHFl86aD5
	 mT76BO+ufmIGX9Aa9xTRtGi58deLoybhwa/+o5jhMjt26CI5PL1K1dmtCgu/M1JsB5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=h+eJ0VPZ;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=uekh10jA;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4FD606A33A
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 14:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F4FD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=h+eJ0VPZ;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=uekh10jA
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950605; bh=8QViUH28cRZ/NjwTnR7g2RP
	J3X6DdFIMXCBpdVQgMV0=; b=h+eJ0VPZ/UCJ9AjwqYM64f6+KVou1ow81+jHm2nrzHZ4+npB6t
	8f31JGgMT0xIjW6eSff/WPexC5IXelPZ+TAw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950605; bh=8QViUH28cRZ/NjwTnR7g2RP
	J3X6DdFIMXCBpdVQgMV0=; b=uekh10jA27dpa8ZBuJS4B1lPT7KXCkFu2fn/qTUWXix35M7E0W
	hSBCFxtJ4wEBgCTy2dxgh4q0RY9ecWM1FZuDvuhJ4D5Ml4Rja3g3ay0vNojufw0EnQ8kRdTcOdm
	LYsroI9Yosneoxq3aZQ1MguIFT+pm+Lc7/6LnzfWbDXq42HB2fBCcfCQfK8B7OlP6ckam4ma5sw
	KYtpDVEbCWUagrxWtSnlRoWK8P+6ps97/mwKZ7FDuRMMdxXNgQcBVStLtmGy+mYjj8z1dibX7C7
	/KPnG7ZdstIEDIGiZXSy1gxbgQjsURJ8P5pzPl5z+x4rzlaIpvk6VShZBmRgrjN4PWA==;
Message-Instance: m=1; h=sha256:2BImN/WTAhiM7ZdrKrhO8PIbiK1c4JyYAboA22H2
	moA=:/AAESSOG9EITdUxG9XiKzEx8WjP+jcO+97PE26RAIZ0=;
DKIM2-Signature: i=1; m=1; t=1797950605; d=mainlining.org; mf=PHNldG90YXVA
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
	bC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:04JDLnOyUCgVXd4hBuWh5iSnMu5E
	pTYqGy1uQWWulzY5pEVuaYaNFb7yXbZcxmNoLbAl0Kdq1Azk2xdzIm7yCg==|
	v2-mldsa44-20261206:mldsa44:w+OgNGlrpYcK/idNGAYhLegZVSUXlOShEJdpXITQQKuC
	LBTFgzBwZbqFLpho9mjzY3LWj713KR8bz/0NwfOBWl+fKt00Lt7SwBe3h8ej+qx5YHGkW/SQ
	mt4nKLBt2mY1yAYDnCIeDkNoPax0lP2lR4AnNWTw6/Y8i76Py2kqsWImdTS5bS7rCQF0p4kg
	YmxuqfgEmp2lGVcDtfLVXQVdiSwtp75VOQY6HAlUersy8qTrkp8vwlJ+WFYlEetoULvQAmjg
	MKMNIaPCms5xlpsQmPveZ1ziBgD6hxLHvSzs8esVSje+ZNLMwP7LIglitb/1d5PsSwEnIhOV
	8t/6IZUW4EKnSF6Wz2QWUSQ6hjbyV8lpEX3dfpsxiflju2As1PT3Y0/hh3/Vk7JHWsS+hGuM
	jDnjv9ZMtDVFY87bXK3HDyWe5OdYBFoZlWKNyNCNMHANG3QD406jC2HVauVqbr9WWGWVr1es
	MR7v6XlB7o5HKRRbT2/x2LYmliWBiVrdGeepPNDi3dNMAgv8G/F4ua9/iIZ43Mmmbf83hF/s
	oWqiAYWW9yTQB7GiXreIapf0XFFIpah6EtGX+juq5mFQeKyVpOG+w6Th6oBBpca/19yklauI
	W89OslqOlUaSRb0DSZd5PFiirhJZcISrBuTzmQaz9L2ykMGPOmuMw+qd8GFS7auVqAjEE/yZ
	lL81+a6cbkOjG0wLVjZYp12I7k5cs7BwJfBaFE6e0NdTKmeKfAQkO4+hGusGn8/O2IAxdYtq
	K0zxICVuqchLts9gQEldRj7xsaA5WXtAu7jcuCGdR4PpqJqT1goHk0spGZw+kZGCBPF1KxMZ
	C1AzEnga0nigjqDJraKqcxkB/jcm0OHEqOWHgL0roamQ/MoaTcde8AF9yt+LaD6MRp7060wc
	lNm92y2NRwl2te3xbSkB6OiD03bXSS3asE/+/p2sGDxD61rZhmoZ+D36id7s6laFaxb9Cf2O
	9vVCQS3qwnk7imdSOrVEXOq0MiLQ2iN/gdS2CpxsT7OlcRHqR1fkltdojmTcX8n2DATc+115
	qZ5Vq31I/DOWev9g/69FZyYjbPtYuavbX/MKILBxBXxYzM2X7kNM0G5z+Y57SZQeZgDP0DqZ
	4+kLrjwtIxp/tLJUzRMnnmQY76nLo7XNC0irJXNLPMKJHZGzmm5VL8uJOR7rgNpGSyPAazlS
	gk2rbwBeU0keo6yv55fdpv6qadt5LtpBRd6YYlE72ca9GHG4u1TzcePLwQTlHFx3jpwCXAy6
	etf99oCAmmk9MtZFp5jXHXd/EoRB0plviwRxrCJFmkfBkPqMg+Tga0DynKnw3UP/dma6zLK5
	2cyD4iZvqXNpfI1heoFQcYFbvDpl/kOEwRRUfC+15rt7/RsvaqHAzzHgPi1S1EfgCykNcFkV
	Q3x/wUBaIpQUQyeJu0diwneF7xLHfb4Al56h4fxsnWl1frLKvoWU+q/wSFxUpsDE4ZacAIUb
	VuvdvRwtA5HLNJy9RYV1f4C/SOSUCe3/PxoaSls9rfmzXRvvTm1d6IfWhrIjiAG7s2fNUO/h
	y2dgSMxMqoMBniMH3NNOlkZvVCuzcYIIiKRiO9psl8E2pFW3q/fEW+7FGCEhM4gJSzq7G5xU
	19nUG3k40+GtXgF4+x4tnVqkiI5TKsZYGSGDofLXcd+AK+F1TgwcE2Qggtd/OUN18zz8Ke1p
	j6h8BIJ0v85uYMYP1btihpY7jaG6MFOjWTztp+kXprhZuMgcfTiar1yTAScj0pVac8WzV5xg
	HksF9FfGHnaBXQfCpMrV+XYxdg1Z5+5TKGnn7nDRBj0gDk0DUojdKOW4dulDOEJB8e0MQdUz
	eF06t5rcRJbRj2p4CcR1CyMy0gD/p5C2aDIPvZ2TmM4H+/sSYxlHjZRhr/eDhit/p8Pb6kdm
	nPXKUFoKWbFzbhjjbH/mLXXSB5PNACKaAWvG+DX9GlZHAoaoRTRmQDeA8tI2m55CSKKMg2of
	phjiXMtDUBhlU+KY9AXOZP0NKTDbIwHGICcxaD0GpRtd6dqh9E3Juwe/d/33x63dvKZ9tM93
	OCOPc9z+dtbOxELLbEZBj6x8HOyY/KoD8UWZdq6LqZOR3rM+mcdkBcb1l0BLW1oAJdCG/KjV
	rf4TsYPk4oJKI3xeoKPGGqnEIOA60IrZT8clUc8KUUb8/U9yhHPERBGdkw+f6rmqyzNqKQXl
	A6JPxLBtx9L/Fy3g1n/3mY03FJOQwqi4uDd6k+5Zw64Gwdqu1lPSeq530xtq/vNTS99DJCpg
	06UhtoQ+q2pJ+8rlaQ8vCpXjuj6r/1dBAanTxYibQF6EeeUzbcUbVgb8zieZMhwYszdsIbje
	9JcNu0z83VhgkukvwQmN5PSQ3QJhpak1mLUkWz5ve/kaXJiVZ6nhotUQRm2xYPFAKK6s9RFH
	IUKDLZTRU+fBDbEMEnYx7rH7abqVwmKG7WDbc9kRWstHNS5obkzLW7iGdpm9Yj7L1Q3+OwX2
	OPAvmIyBTm0vKQqMKpSunB8jo+mIKa04gYBt6YYhhdkVXxIrEb2FyRUHSZbG3TzFUhx8STyK
	dDGFqd8zY4NjCYlITzT5Kw/LBgpDwhuoLmy4wIAFfaLvcSFXUhBR5f+H9cL/2o08wuPu3fY3
	mx5I6YEKL3Szfnn5NiZb0JHOsgY8H89RazvzWG/cqwKzkPOhTT3jIASeMx01wdyj52yin6G9
	hDBl+rguRaMSpTU8Ztu5aomrQj9Akg/Aou/Q3pmesAaLILF31BU+wACIlUllIFpBYyLRd5zR
	F5j6+r9w9r5y9eMM/YE0VR2kq9mwXaYqh9sqhBY/nkJMP9exrrOsa5CKTI0apJ3Z/hBy6y7v
	XEJvLI6LiH89wUUv5L9tnzA2Yadnebtbh/lgAgBW7KmLDCYErUOEUjOs9tujLy9573+H/wmd
	zf0vc+SFvFcSJxXSyCm54NVpJit8EO5qJPit2J2f9/BdbUWgI5lh+gfEftDFReMKae37g0ra
	vmxRgvxg5atSlvOmcYVck+6lYuIp328OOSdwQWArUeMByNiPVV4BOyzEzHQojj8ynj1SZx2B
	3BZ1PAJzJ2sBf+lT9dcy5gI7fr35Lf0RF7KiZUcsX2rR4DAQFBccITNfZmx4ipKbvtfk7AEF
	ESs8RkpSW1xscI2QlZagtbe5y9c8PUxYaHSlsNrnGCAsWmFif4GWnLO61dnb3OAAAAAAAAAA
	AAAAAAAAABEnMUI=|v2-rsa-20261206:rsa-sha256:XZcOafGyj3kFZzQfvYFlsQEXhu0j
	ogIfVlW7qHsvi8K/+aW2pzKxt2rsXEirqJLIe5t3EX570/mrL+2vxiHqTt9VA155c04U+wd/
	4EwB7/pBu6A+qekJ7XQgyfuJVvIwiuQAJ+QmhqWBIYd9Db/V/BvzL8OSG25IOtqlHB6Ox5No
	afhQHY+TqselctnXbRhcjCo6ZPBhWu5fA3M+lXVYosSBs9wUA5aBiLObIEW//+7Um1CZcLZ7
	aori8triBrAKcVaygTnnKPaGdQRnfZ5HL79Cocy25X90+Y1gzExzJSUB6FMRcB73fn/w9KtL
	X2tlx23BXUvgX2OQ26sxfEgT5A==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Tue, 22 Dec 2026 17:43:20 +0300
Subject: [PATCH v4 06/16] dmaengine: qcom: bam_dma: implement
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
Message-Id: <20261222-qcom-ipa2-support-v4-6-ac7b6601260d@mainlining.org>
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
 linux-rt-devel@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797950597; l=2236;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=/AAESSOG9EITdUxG9XiKzEx8WjP+jcO+97PE26RAIZ0=;
 b=ys+wZa3LJ+WKI3zuZ6VwF4EGBEGfRiVtKsZEtEB8rO9Dq1/M7q4p1jEoVV0lz39Ib6C13uBCV
 oUo9aXCynyrDMRExtXjm4x6K7PmuIuL2xqLY8h4pLepyjfRbzLAH7Bi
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
index 22d45e5774e0..164fa2c18b73 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -1199,6 +1199,19 @@ static enum dma_status bam_tx_status(struct dma_chan *chan, dma_cookie_t cookie,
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
@@ -1568,6 +1581,7 @@ static int bam_dma_probe(struct platform_device *pdev)
 	bdev->common.device_terminate_all = bam_dma_terminate_all;
 	bdev->common.device_issue_pending = bam_issue_pending;
 	bdev->common.device_tx_status = bam_tx_status;
+	bdev->common.device_synchronize = bam_dma_synchronize;
 	bdev->common.dev = bdev->dev;
 
 	ret = dma_async_device_register(&bdev->common);

-- 
2.98.0

