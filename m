Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065506;
	b=O5v9A8NgzfCd1cSAY45uo1Y6s0ML1sC0k2IVwCkNLa0M2rA5jPjoUPmlSl1aPjbDOQco
	 2KcOPAX4sY2qxvAP2RqnyeMf1HGKm7tWCi/3tSi+FCkOjFTKc1hPg0BtG9GxkSpW9P9AP
	 dkUx9/Smuvuv3jFWBZm31pfSeH4uywtoD2OvQAXlZoeCOlnDI9SY3/pZwaGKEWixkeePx
	 2/KqQi9Zi2v57w0wrxKZp9ODmMKEei/SZQV/RNEx1ujRJ24Pkd1O5/jSZLzn45JUIQgif
	 HYgkTKiNiHZIdJZeA5rNu6901WhpHt1iN/r0tszaJZLIWC6O9nCIL9cUre/9IO4plFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pslJ9urWmV2BL4WSe7wwadVZBor2Dx4BVqA3zgXWWcM=;
	b=bsZLaBEbdN2qmS+RXLGkOjFXk+fyT9qrugwlVBl+u5yOgw+Un3CMi2kZFpXEuBWzkkdh
	 aMlw9aGwh8aY7B5MzEUuiOoUmzJ1LYAr2+L1asfFGpF5W6m8HPlIa4aKTl974N/XS94J8
	 m6y0Ggu1nMJgNsLUKeX9BTE3fKmEPdIofEeKW15QPf5Drh2dhfuWCm0JqNFpQUFiM/uVe
	 sAfjb6AuMDsHQ1gkpEWWDI9Mpozg1J8OXzFTwUBqaHDPCC4t+E1zCGtO62nbe2RIZifCc
	 +qZV85vWikbTk/wED0Fz851sqFqZSAEtBrejIWeomjZCZ5CFSpk5FXhPygJottnJPWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jx3MMIq8;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29609606A682
	for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 08:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29609606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jx3MMIq8
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0481b35c9so9619955ad.0
        for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 00:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797065505; x=1797670305; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pslJ9urWmV2BL4WSe7wwadVZBor2Dx4BVqA3zgXWWcM=;
        b=jx3MMIq8jlMgAYJA/O+v24Kdwrw9jjMAQ5smsTHVIW/fnsrS79IOCTSLQATEGEWbgH
         5+eCeQ8GgWR1HRwV5uYbbMczZ8HcZNnRhOG73ApetgCRAztLQATM68kO4dU1UA9F41i9
         XChn6ZZKPf9hU4npzBLNUpHiVbuoUuN7x/PZPRMgT++LEElqlkxV0vGeEKMBEojzCS2H
         aZb7rE7nqjqpuRSgGfBlPWp/GNEnD714uTUaUIkHcHBroNuqeDPCeSL1OqWe++/hyjRf
         SinQ6axbnPORvxDTk4goioRleJo1WTzwto51ZHCVbnEQ1L2WbKv2vdUGvxl8qgH8KPxj
         +qqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065505; x=1797670305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pslJ9urWmV2BL4WSe7wwadVZBor2Dx4BVqA3zgXWWcM=;
        b=coOrDRlb70HAQqhhAsEPahZzsCkzk8QjeBQ7FAgQ/iPfDWHtoVPBtfnv/Yw2h86v7y
         rPyStVPp6vaMzOk6Wb7rxe2jtpza3sVzk6O8tHBGvl7yGS6J3QvrKW14wNvndoKWNxXx
         0d8Z96qlgtnKwO57j98cDTg8Wp2UWWYh0EHJiHw861yOJhE+8llaaCynwW8LC/qra+IV
         3tlzgtM/Ai9ANo70f1iLxrt3r9Z/p6MNYLF5W3DvjtJmYZ2pmM5e6xaTaABhVsEBLxCP
         kICw2entAFDf+ZBU8J6YQAaYMKWFxEAC/dro6lZPtJyusfUfbtLbwKWGVSiv9xsFLBBv
         S52Q==
X-Forwarded-Encrypted: i=1; AL+hErHogNbAOctQXkdqNdwv4y9fyfz0mvM4Pl+YbLONYS/9zwLB875YQu5IPQKDhOJJTLZVGZ6U7VFU/6O87uG7ww==@lists.linux.dev
X-Gm-Message-State: AB4q+uFye8ri3pMR+RNzUu6NhRJukDpNwrHi14rDb/v9gP+/Nu3lG+YL
	yoezNxUMhkP2odMib5QsEYpqjwgJIiGzSQjY8+nTVlxn3AWiSKc5ajMI
X-Gm-Gg: AZFdTZel54EE15mmiL7mA8fWUWI9BYXQmmA6c2t/0NXDJPMzplJ+fmUK+8/givKNqEK
	TElbh3YJd+ynoEZpSGNg0FdyHbabyjgc23NGszuSzD/MnGj0C5mdnghb+/fq6EIYb3tTFao/C0D
	VM/dHtT8zUMdPtz3LV7N9KoypPEHCZFsiGY0ZnOt1HRNIPQA7VkPwNjVK/zWHoepjIJU4P8UToH
	Er94a17i2Akri4+YDoT5D07pK351nkVhI5J/dX1xKHOYoHQ3VQqQDPDrrbLgyRGaUc83UbhWpDs
	ck6/CYc4Qu4iEJASVrEPS43ezbVOnBGYWXLtnhzADb6G8AZSCW5sC4S72sLpZBY34Id+B5wqDSo
	UsAlCo+t2RqOZB9U7PDe+cKuHnxgKJerELJ2Od4rwVbw4Kf8eBQ0rkRPsz1muLma9TMrcMG/MBH
	06IXPDVpMzk0yMFrRgA6gw1BT6WYpP7iDkzTQ+7wxcp4fReKeFqzVWOOE0a4nScSr/uIm9VIQcA
	90eWijdXNULzWH1nj+gu18Qv+wJ7XAg3kHakz7mWFvc9LLyydmcIJ5p7pjygyv0H+Uo8xsoe9XB
	MNovOKYfYODYLqDqDkdS/FTdhzZfGN9gsqcXtNPlYt8k9jNLZm12qItGVZW42v4=
X-Received: by 2002:a17:902:f609:b0:2f1:8fcd:80d5 with SMTP id d9443c01a7336-2f49f38930fmr8887115ad.2.1797065505411;
        Sat, 12 Dec 2026 00:51:45 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4ad4943ffsm1806125ad.6.2026.12.12.00.51.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:51:44 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	mfd@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH 2/3] mfd: hi6421-spmi-pmic: Use raw spinlock for regmap
Date: Sat, 12 Dec 2026 16:51:17 +0800
Message-ID: <20261212085118.67875-3-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212085118.67875-1-shanshanzhang711@gmail.com>
References: <20261212085118.67875-1-shanshanzhang711@gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Hi6421v600 PMIC IRQ chip callbacks are invoked from genirq with the
interrupt descriptor raw spinlock held.  They perform read-modify-write
operations through the PMIC regmap, whose fast_io lock is a plain
spinlock_t.  On PREEMPT_RT that lock can sleep, so masking or unmasking
an IRQ from these callbacks is invalid.

Use a raw regmap lock so the atomic IRQ-chip path can safely serialize
register access.  The child IRQ driver is updated separately; the SPMI
controller transfer lock is made raw first to preserve an atomic-safe
lock hierarchy.

Fixes: 9bd9e0de1cf5 ("mfd: hi6421-spmi-pmic: move driver from staging")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mfd/hi6421-spmi-pmic.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/hi6421-spmi-pmic.c b/drivers/mfd/hi6421-spmi-pmic.c
index c9c0c3d7011f..c8ed288d52a0 100644
--- a/drivers/mfd/hi6421-spmi-pmic.c
+++ b/drivers/mfd/hi6421-spmi-pmic.c
@@ -23,7 +23,8 @@ static const struct regmap_config regmap_config = {
 	.reg_bits	= 16,
 	.val_bits	= BITS_PER_BYTE,
 	.max_register	= 0xffff,
-	.fast_io	= true
+	.fast_io	= true,
+	.use_raw_spinlock = true,
 };
 
 static int hi6421_spmi_pmic_probe(struct spmi_device *sdev)
-- 
2.43.0

