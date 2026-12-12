Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060485;
	b=a7WlZHYO8RbGvBLaEhgd+PQow3fChD++Po8Vcap22VSidg7QNQF4vfdlpJyJ8quS1x5T
	 h4hpqv9G4fCDH+299UufzcMtSYRbEOaHMr6Eu1mmXCWfjy1jrBOUOQh4hYj99Kgshj6iQ
	 k9aVWaHYE6GexgXJTn6EDsf9BGHhMVqpbafAJv2CnIaCcR4subyPPUZKZBI+sq0RSrhYN
	 yW2YrAsCqO0X8Ohky2is9kW1Rvfcgm1Nv0lLQPv6fx0T4JgfgAyoA5UB7RVZchElq2JCH
	 cfy/Ue5X1A8sleaZxed1ZHdNsJU/mqoaIK8CL3A2l8IzPVAByER0wMYS9BtBql9vXsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QsjYWJlb+gPe6H+SX08W0/QC7Kc5gcN9DBvXR+RiuEE=;
	b=ogrd12ubgCx79io9SdllcJAywj9cYgO1PGMtpVQJbrxl1iy40kxzW5bx0+bD84BglFri
	 bv58lR5CIbaclb7lLofrn19nMwSeD10RlvvXjlkItJiB63ad/qmInIxafQ5j9TlBCXdJ1
	 J75bVvsjRervZnV18jDAkD/YRoTbXEIff7lnLoIXgapX8ewQ8geJc1gJcSbvBbndDWISm
	 loWt+Z1RdLLlAoe4dr4pCqtFz13nRdfss548y8/181FbVOAp6mISaEr5QbqWesjQoDAzl
	 QSsKnXfQk8P9xLnOpNAth1xRlkSh7Fkm8urWfDk5oDjoclE7NxVvjCnmPl5JhDdlcsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fOwi0ZpL;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 308FC606A31A
	for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 07:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 308FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fOwi0ZpL
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso800086a91.2
        for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 23:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797060484; x=1797665284; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QsjYWJlb+gPe6H+SX08W0/QC7Kc5gcN9DBvXR+RiuEE=;
        b=fOwi0ZpLEFI7mESB3s8KWNo0oh9z9WW66TumYbTSmWuVC7OjDSG/ynLDI5QGMrZqjf
         kJnbWnczYyV/WTcp2kZ3ddLn8rC9urVibttnww/WcAi8hawFn1TNm9WrU2oTcYseZa8O
         LckP8wx545d++uHGcopBnF9cyPl/l1I4HL0GHDTu/12VNXDvF9XRIZZaOV15MjV5EcFx
         Q38R5YTza2ChS7HwEAF9E+QiYs50BPrCDG6x1xlLBGxLrIN7XEoMs8pILFk+aLo8X51R
         g6A190+Tsk/mg6f3YSKnAbNMNzMyPiYXhqlD0wBTx9eEN2zKs52xIF6quc3dnYWbs+Wi
         QuVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797060484; x=1797665284;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QsjYWJlb+gPe6H+SX08W0/QC7Kc5gcN9DBvXR+RiuEE=;
        b=2Ti+zWTDsOMA3eZLvk5ZYI4r6rP3Ooq3btd6MfsoVq6udF8FFbFB4UWNY9kyWm5Ti+
         GKnFAj7mFpqLyLrnEb2d4pbXO7GdrYyIWmzFv1RAoOahs7asp7x3BZ6QJbXyxRm7syEx
         5gQLDY4KSTU52CArr1rS57YEBA4BO5M/Hx/FI8Eh/OCI2CxqRyX1UYUpITVXsySdg4lZ
         iC/Kv5aSAoyNgsWCIEOunh8FwbjaiwRoB19CL6XwIkE4H8f9ej8LaoC0Ul2H9gRUw8/E
         MRFCnncvIyxrk38T6eOIsrOtH8BZhJ4FP4+7niRTRsk/olsRRJkE3j6xnux5yuS+SDnm
         0b5A==
X-Forwarded-Encrypted: i=1; AL+hErGLdOkn6IasBdpDrfpKmnUue0xqkB+kH8Z73v6A14l3dkAVJcLtghG/M/ElSp6kW2bOwq1Fxz47GSsJwME0Ng==@lists.linux.dev
X-Gm-Message-State: AB4q+uFFPUebEvDvbKjTu2rirQ2ExpbvLVegPBWMKJg3BuSUxdVGevSp
	zxHwel9wbPzcvZyR5eVs0t7d3vc7HXx0L57OGiFiCH+0g4pMhSmGLSmA
X-Gm-Gg: AZFdTZfN4+upda09Q5JFvxzFn2HDyJJe8Xhc0WtmvN++QWZg0fUyNuGv1EJkKeYpvXD
	meY/DArlRZazOXm+GNSyxfR55qQWkMVjlQzJcTgasCiJSf1mqJV2Jrz3oom7783wKf6HYtgAywG
	qXKV0R/whV2qjbv7yrj//AKqrzT3thKuaSEAPn4LctZqjzaSen3Zaxs8Kuo3zyxrybZvRvJdF1s
	onj3I/QTOJDvujUZUfEbCD279mJk30nGycYfpT4Zg+1y3+0GmiKPn8ruI7RAvjDza0sHd26xHGu
	sxJZ1hpGaUC9TYN28HQ1Hxdt0DCemPWRkEsNSoXsTMurb82jT4INuavK5KYa6c2HTMKrMRFSnXf
	gliDojHKsZ2LNJhFHcRQ3qqTAU/0vavL8jNVxRUFM5cAtURzhypodsl+ldemOZhBcm5mAfFfmWA
	DuOSUVhlV/YBtyGoHCgQPRQqn6bzRy3Rcj36wMwaIwpgzt9jy5ojKiYT72hEM4AQKBVRC9GlO24
	fgaqy0vbb7pVWC8ZzNjqcNLZ7UcQffabF9bDejAteFbC3aJ1gyIRbxdXxmYwRoRbylSWdhuR7FX
	6KY4Uv5FH8ByRP45M076vlnjXhwrwbl9yzQZshADLze19K3D+q71ZyMRbvUU0d122348FC7rH/h
	0bQMSbEiaGjyvwmem43fq+g==
X-Received: by 2002:a17:90b:442c:b0:3b5:32db:12d with SMTP id 98e67ed59e1d1-3b8e9fd8995mr90375a91.16.1797060484463;
        Fri, 11 Dec 2026 23:28:04 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-163-163-222.ap-east-1.compute.amazonaws.com. [16.163.163.222])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4adc301d5sm313645ad.23.2026.12.11.23.27.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 23:28:04 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-watchdog@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	Vladimir Zapolskiy <vladimir_zapolskiy@mentor.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	baijiaju1990@gmail.com
Subject: [PATCH] watchdog: pretimeout: Use raw spinlock
Date: Sat, 12 Dec 2026 15:27:55 +0800
Message-ID: <20261212072755.52338-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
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

watchdog_notify_pretimeout() is exported to watchdog drivers and is not
limited to process context.  It is called from hrtimer callbacks, the
generic hrtimer-based pretimeout support, softdog, and many hardware
watchdog interrupt handlers, including those used by aspeed, dw, imx,
keembay, marvell, mediatek, npcm, orion, pm8916, qcom, realtek,
renesas, sprd and stm32 devices.

On PREEMPT_RT, pretimeout_lock is a sleeping spinlock_t.  Taking it in
a hardirq or hrtimer context can trigger sleeping-while-atomic reports,
stall the interrupt, or block delivery of a pretimeout event.  That is
particularly severe for watchdog handling because the event may be the
last diagnostic before a reset and the selected governor may need to
log, dump state, or panic.

Protect the governor pointer and pretimeout list with a raw spinlock.
The governors only log, dump backtraces or panic, and the protected
operations are short list and pointer updates.  The raw lock therefore
matches the required atomic context without changing non-RT behavior.

Fixes: ff84136cb6a4 ("watchdog: add watchdog pretimeout governor framework")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/watchdog/watchdog_pretimeout.c | 34 +++++++++++++-------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/watchdog/watchdog_pretimeout.c b/drivers/watchdog/watchdog_pretimeout.c
index 02e09b9e396d..9a61dd64bbd3 100644
--- a/drivers/watchdog/watchdog_pretimeout.c
+++ b/drivers/watchdog/watchdog_pretimeout.c
@@ -17,8 +17,8 @@
 /* Default watchdog pretimeout governor */
 static struct watchdog_governor *default_gov;
 
-/* The spinlock protects default_gov, wdd->gov and pretimeout_list */
-static DEFINE_SPINLOCK(pretimeout_lock);
+/* The raw spinlock protects default_gov, wdd->gov and pretimeout_list */
+static DEFINE_RAW_SPINLOCK(pretimeout_lock);
 
 /* List of watchdog devices, which can generate a pretimeout event */
 static LIST_HEAD(pretimeout_list);
@@ -69,10 +69,10 @@ int watchdog_pretimeout_governor_get(struct watchdog_device *wdd, char *buf)
 {
 	int count = 0;
 
-	spin_lock_irq(&pretimeout_lock);
+	raw_spin_lock_irq(&pretimeout_lock);
 	if (wdd->gov)
 		count = sysfs_emit(buf, "%s\n", wdd->gov->name);
-	spin_unlock_irq(&pretimeout_lock);
+	raw_spin_unlock_irq(&pretimeout_lock);
 
 	return count;
 }
@@ -90,9 +90,9 @@ int watchdog_pretimeout_governor_set(struct watchdog_device *wdd,
 		return -EINVAL;
 	}
 
-	spin_lock_irq(&pretimeout_lock);
+	raw_spin_lock_irq(&pretimeout_lock);
 	wdd->gov = priv->gov;
-	spin_unlock_irq(&pretimeout_lock);
+	raw_spin_unlock_irq(&pretimeout_lock);
 
 	mutex_unlock(&governor_lock);
 
@@ -103,14 +103,14 @@ void watchdog_notify_pretimeout(struct watchdog_device *wdd)
 {
 	unsigned long flags;
 
-	spin_lock_irqsave(&pretimeout_lock, flags);
+	raw_spin_lock_irqsave(&pretimeout_lock, flags);
 	if (!wdd->gov) {
-		spin_unlock_irqrestore(&pretimeout_lock, flags);
+		raw_spin_unlock_irqrestore(&pretimeout_lock, flags);
 		return;
 	}
 
 	wdd->gov->pretimeout(wdd);
-	spin_unlock_irqrestore(&pretimeout_lock, flags);
+	raw_spin_unlock_irqrestore(&pretimeout_lock, flags);
 }
 EXPORT_SYMBOL_GPL(watchdog_notify_pretimeout);
 
@@ -136,13 +136,13 @@ int watchdog_register_governor(struct watchdog_governor *gov)
 
 	if (!strncmp(gov->name, WATCHDOG_PRETIMEOUT_DEFAULT_GOV,
 		     WATCHDOG_GOV_NAME_MAXLEN)) {
-		spin_lock_irq(&pretimeout_lock);
+		raw_spin_lock_irq(&pretimeout_lock);
 		default_gov = gov;
 
 		list_for_each_entry(p, &pretimeout_list, entry)
 			if (!p->wdd->gov)
 				p->wdd->gov = default_gov;
-		spin_unlock_irq(&pretimeout_lock);
+		raw_spin_unlock_irq(&pretimeout_lock);
 	}
 
 	mutex_unlock(&governor_lock);
@@ -166,13 +166,13 @@ void watchdog_unregister_governor(struct watchdog_governor *gov)
 		}
 	}
 
-	spin_lock_irq(&pretimeout_lock);
+	raw_spin_lock_irq(&pretimeout_lock);
 	if (default_gov == gov)
 		default_gov = NULL;
 	list_for_each_entry(p, &pretimeout_list, entry)
 		if (p->wdd->gov == gov)
 			p->wdd->gov = default_gov;
-	spin_unlock_irq(&pretimeout_lock);
+	raw_spin_unlock_irq(&pretimeout_lock);
 
 	mutex_unlock(&governor_lock);
 }
@@ -189,11 +189,11 @@ int watchdog_register_pretimeout(struct watchdog_device *wdd)
 	if (!p)
 		return -ENOMEM;
 
-	spin_lock_irq(&pretimeout_lock);
+	raw_spin_lock_irq(&pretimeout_lock);
 	list_add(&p->entry, &pretimeout_list);
 	p->wdd = wdd;
 	wdd->gov = default_gov;
-	spin_unlock_irq(&pretimeout_lock);
+	raw_spin_unlock_irq(&pretimeout_lock);
 
 	return 0;
 }
@@ -205,7 +205,7 @@ void watchdog_unregister_pretimeout(struct watchdog_device *wdd)
 	if (!watchdog_have_pretimeout(wdd))
 		return;
 
-	spin_lock_irq(&pretimeout_lock);
+	raw_spin_lock_irq(&pretimeout_lock);
 	wdd->gov = NULL;
 
 	list_for_each_entry_safe(p, t, &pretimeout_list, entry) {
@@ -215,5 +215,5 @@ void watchdog_unregister_pretimeout(struct watchdog_device *wdd)
 			break;
 		}
 	}
-	spin_unlock_irq(&pretimeout_lock);
+	raw_spin_unlock_irq(&pretimeout_lock);
 }
-- 
2.43.0

