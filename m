Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496581;
	b=H0++4fXH06XaOp04E1Snj0LnrZsU1mFC90Rgd5AfamlECeXAUMHr2FuvxlKoeE2OGXJ2
	 PCgVn7ze20G2UJcsDH5/BuulT1pb/HEDEiI9f8ciYDgSUE40j46mgOhyLrMcO5uryFtx0
	 AXQGrkDIViHr8CA4hVUw3amvstds7cJ0CGfpFh8gn1dC53DBUVquQlwfCBBx0h1Tmop26
	 LNysjgpEhaSky4Vzq6pHGuR+n/aRzfa2cpI0+ECRL5gEYJ1qPocR9f8cVV71wc6esj7el
	 4rcMc/UmhQiFY9tVh5ECtPkyd/ydvpB8me++ConjZieYqOoFFHUcjP+hFsTnrH/Z01w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XIJ9o9Owe7HW6VTE3iFb9q9oaa3UdRJoeua3Ga8+iK8=;
	b=EGZg8m5YPSSkeZwjRUqhCSxgQqH1llodBaQV/rIUFA7VApjVs7HlE+I+K0mBPxW/6f08
	 hXVTr7egv9t0Y7pERxEnDg9h0uQqxShn+7gsnBGYleITmHH6/vGOF0Z8YFQFNmWHjV97w
	 rxJV9rX1D/amahzH+zO+5tmspze8umTSHjVoTJjOzPrCVYQQNl/Z6yCRPbeuZUlUC9wKN
	 HXfB1gwfSAGHa++3qLWwV3lB9UTsjJq71Bq5IjUJBCNf4sak5e8sifSUr0hZOsk9PW/Qk
	 cb7qGyBPhl0br9LIzlzW7J6KGb8aymZp9NerrxavxYcOTBNQaxMlH2adeZJSxH7ZW/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D3K7pZlO;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800CB606A6AF
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 08:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 800CB606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D3K7pZlO
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so558942c88.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 00:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496580; x=1798101380; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XIJ9o9Owe7HW6VTE3iFb9q9oaa3UdRJoeua3Ga8+iK8=;
        b=D3K7pZlOIixf8XJnfV8KyErdWnhX2vh52KAWecp/1sgWlhjvY4mOu91kuazE7xPVAs
         gV5dVbSFfAsctjFXQnnFNvdzrKHiUzReMsCGk024Td+PT/BT4f2bM99ed1L/NG4E2A0W
         QHLvfwzkcawmMnj7Djm/MnZROYLpAmL2nvpQU58W4TSezWk0XzBwuw4F12G+xXT4xsYh
         L14DwOfcGpGRCxYbH06JeHNYlDGWktiQTnOLCPhNwdRPnbeTn+uRgIznUZHEDiKs4Zza
         BmD26zGSdRKsMAKeiIs+yUAKibMNqZuvwug/WcUDabTcBIv6LrywpQQk0F6Y5hpLIaNe
         GVEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496580; x=1798101380;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XIJ9o9Owe7HW6VTE3iFb9q9oaa3UdRJoeua3Ga8+iK8=;
        b=Dm3c54qUN8SZBqDH+9/2tAJ6T5cEv0x+5MyUQrCPpm6gsL5iqYFT9HxfpStN0G4iyG
         ofDTijhS0m69vWKzYVazWR5Pueba9lPo9NyJKbtCOTXhXbBvVIIY/Gq2Ma1untg+vECT
         GRCAZEYgXcnP2dUlvN3iPBQRAi4b9blWAZajS2BbEzGFT3+gL0qLudw3SBTe4jLJX8Kt
         bbOZ40WuRNQK53Lp1OUB5CrYnrKJEzyb41oS9szJzx+0VwVFNiHcX2VUbZIhgW164dHm
         I+rJ4drGqD0h5LUOOE8KvRJmiXIHFlh9F9NF9bkd3pzDWbkdSJNio8mqzV8mLiKDibVZ
         RH9A==
X-Forwarded-Encrypted: i=1; AL+hErEktRxLsOBG9O8XCrSjhdr8LUPaRF36X9dfKb7Ec6kowiQaU4oxClmakH4Xqj/gIWEqZSNOy3bqttQeNEARCg==@lists.linux.dev
X-Gm-Message-State: AB4q+uG875PC8ifVdp8N36P5PvHGvyqEttr/8qkS44Ty30Hcs+TCiQNN
	xDiI/46StZcusOkunNH16TV3EX/LplOwA8k/fUZVLhd/X/1Mdmhsqi5m
X-Gm-Gg: AZFdTZelLV3faitDY8KMZf41yYHiXzVz02cT3Erv4MdKlRotb4pigSRxSfvuHAHlpZN
	bSvZgcdyKCkzZbttNMW04HTH4WiG0nOeyahc2++PwkaSNARAYhCwU48FTp4J22462ZITUdUTYaX
	az1L47PjWX0z7P/5RZaLMJktmOMGqWEMyOOuZm3UYcy3AcNBIF8IS5/wlBWd0r2J+WXbCTCzaPE
	pMe2FWmvL+aLnRHah40/tZeM1QbD1ns3ir1Of/hpXGkpgAUwQ4eS0oebFq+f21X+nFiphCphc2L
	9EAgVWCUAlokqoyvszOKKQqdiNXOK238WVN4UJA9vS6mIG6yT+DI7UXMlcqPauOcgu3sXXZGskx
	U0Dawjde/1pGE9VwdPoHlPifVdFcXpU2B7wr7wIfz2khKAt/z/GIu23JaOyJK+Tk5lm3088Z7zd
	mBXGdTSfPrEdDK+8a/vAZS7xh99zhb9WvZoumSLLF7nNld2kUff4XyvrW2SZrutD3b6oMpxGRbc
	ziEjmm+dBbKwpiEJaKXMF5KdSGX7dMFinmemirEuafBNTtev5LA416FRaZOcJD+y2y1qZyo+wiY
	n1jO0ZIkIvA/tSL2Ym3FF229n15C0xXDm5NVgWSg1AJ3GU2LjiTQa7tVdtc=
X-Received: by 2002:a05:7023:c9c7:10b0:1b5:f642:c9ac with SMTP id a92af1059eb24-1bc09484698mr1016449c88.19.1797496579156;
        Thu, 17 Dec 2026 00:36:19 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm16439235c88.8.2026.12.17.00.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:36:18 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Joerg Roedel <joro@8bytes.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	David Woodhouse <dwmw2@infradead.org>
Cc: Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Fenghua Yu <fenghua.yu@intel.com>,
	iommu@lists.linux.dev,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] iommu/vt-d: convert latency_lock to raw_spinlock_t
Date: Thu, 17 Dec 2026 16:36:05 +0800
Message-Id: <20261217083605.3841096-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

modify_irte() and intel_free_irq_resources() hold raw_spinlock_t
irq_2_ir_lock while calling qi_flush_iec() -> qi_submit_sync() ->
dmar_latency_update(), which acquires latency_lock. Because latency_lock
is a sleeping spinlock_t on PREEMPT_RT kernels, enabling DMAR latency
monitoring and changing IRQ affinity triggers an invalid wait context bug:

  [ BUG: Invalid wait context ]
  init/104 is trying to lock:
  (latency_lock){....}-{3:3}, at: dmar_latency_update+0x33/0xe0
  locks held by init/104: 3, on CPU#0:
   #0: (sb_writers#3){.+.+}-{0:0}, at: ksys_write+0x66/0xe0
   #1: (&irq_desc_lock_class){-.-.}-{2:2}, at: irq_set_affinity+0x29/0x60
   #2: (irq_2_ir_lock){....}-{2:2}, at: modify_irte.isra.0+0x3f/0x160
  Call Trace:
   dmar_latency_update+0x33/0xe0
   qi_submit_sync+0xb62/0xc00
   modify_irte.isra.0+0xf8/0x160
   intel_ir_set_affinity+0x94/0xb0

Convert latency_lock to raw_spinlock_t and move the GFP_ATOMIC
perf_statistic allocation in dmar_latency_enable() outside the raw
spinlock (callers in debugfs.c hold rcu_read_lock()). All remaining
critical sections under latency_lock only update or format a small
fixed-size statistics array.

Fixes: 55ee5e67a59a ("iommu/vt-d: Add common code for dmar latency performance monitors")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/iommu/intel/perf.c | 38 +++++++++++++++++++++-----------------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/drivers/iommu/intel/perf.c b/drivers/iommu/intel/perf.c
index bec98dc..d26e6ac 100644
--- a/drivers/iommu/intel/perf.c
+++ b/drivers/iommu/intel/perf.c
@@ -13,7 +13,7 @@
 #include "iommu.h"
 #include "perf.h"
 
-static DEFINE_SPINLOCK(latency_lock);
+static DEFINE_RAW_SPINLOCK(latency_lock);
 
 bool dmar_latency_enabled(struct intel_iommu *iommu, enum latency_type type)
 {
@@ -24,21 +24,24 @@ bool dmar_latency_enabled(struct intel_iommu *iommu, enum latency_type type)
 
 int dmar_latency_enable(struct intel_iommu *iommu, enum latency_type type)
 {
-	struct latency_statistic *lstat;
+	struct latency_statistic *lstat, *new_lstat = NULL;
 	unsigned long flags;
 	int ret = -EBUSY;
 
 	if (dmar_latency_enabled(iommu, type))
 		return 0;
 
-	spin_lock_irqsave(&latency_lock, flags);
+	if (!READ_ONCE(iommu->perf_statistic)) {
+		new_lstat = kzalloc_objs(*new_lstat, DMAR_LATENCY_NUM,
+					 GFP_ATOMIC);
+		if (!new_lstat)
+			return -ENOMEM;
+	}
+
+	raw_spin_lock_irqsave(&latency_lock, flags);
 	if (!iommu->perf_statistic) {
-		iommu->perf_statistic = kzalloc_objs(*lstat, DMAR_LATENCY_NUM,
-						     GFP_ATOMIC);
-		if (!iommu->perf_statistic) {
-			ret = -ENOMEM;
-			goto unlock_out;
-		}
+		WRITE_ONCE(iommu->perf_statistic, new_lstat);
+		new_lstat = NULL;
 	}
 
 	lstat = iommu->perf_statistic;
@@ -48,8 +51,9 @@ int dmar_latency_enable(struct intel_iommu *iommu, enum latency_type type)
 		lstat[type].counter[COUNTS_MIN] = UINT_MAX;
 		ret = 0;
 	}
-unlock_out:
-	spin_unlock_irqrestore(&latency_lock, flags);
+	raw_spin_unlock_irqrestore(&latency_lock, flags);
+
+	kfree(new_lstat);
 
 	return ret;
 }
@@ -62,9 +66,9 @@ void dmar_latency_disable(struct intel_iommu *iommu, enum latency_type type)
 	if (!dmar_latency_enabled(iommu, type))
 		return;
 
-	spin_lock_irqsave(&latency_lock, flags);
+	raw_spin_lock_irqsave(&latency_lock, flags);
 	memset(&lstat[type], 0, sizeof(*lstat));
-	spin_unlock_irqrestore(&latency_lock, flags);
+	raw_spin_unlock_irqrestore(&latency_lock, flags);
 }
 
 void dmar_latency_update(struct intel_iommu *iommu, enum latency_type type, u64 latency)
@@ -76,7 +80,7 @@ void dmar_latency_update(struct intel_iommu *iommu, enum latency_type type, u64
 	if (!dmar_latency_enabled(iommu, type))
 		return;
 
-	spin_lock_irqsave(&latency_lock, flags);
+	raw_spin_lock_irqsave(&latency_lock, flags);
 	if (latency < 100)
 		lstat[type].counter[COUNTS_10e2]++;
 	else if (latency < 1000)
@@ -98,7 +102,7 @@ void dmar_latency_update(struct intel_iommu *iommu, enum latency_type type, u64
 	lstat[type].counter[COUNTS_MAX] = max_t(u64, max, latency);
 	lstat[type].counter[COUNTS_SUM] += latency;
 	lstat[type].samples++;
-	spin_unlock_irqrestore(&latency_lock, flags);
+	raw_spin_unlock_irqrestore(&latency_lock, flags);
 }
 
 static char *latency_counter_names[] = {
@@ -125,7 +129,7 @@ void dmar_latency_snapshot(struct intel_iommu *iommu, char *str, size_t size)
 		bytes += scnprintf(str + bytes, size - bytes,
 				  "%s", latency_counter_names[i]);
 
-	spin_lock_irqsave(&latency_lock, flags);
+	raw_spin_lock_irqsave(&latency_lock, flags);
 	for (i = 0; i < DMAR_LATENCY_NUM; i++) {
 		if (!dmar_latency_enabled(iommu, i))
 			continue;
@@ -160,5 +164,5 @@ void dmar_latency_snapshot(struct intel_iommu *iommu, char *str, size_t size)
 					  "%12lld", val);
 		}
 	}
-	spin_unlock_irqrestore(&latency_lock, flags);
+	raw_spin_unlock_irqrestore(&latency_lock, flags);
 }
-- 
2.34.1


