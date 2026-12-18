Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561532;
	b=tnuwR0PoohZmW/Xu2L3m5d89xj1YI1XCtjCaD/lQ+y4TrGOBnZ5cWvyMAJq17kMIj+Xu
	 ohxt5JGqx9qnL7NGD6JfLfCjw0O2U1O5K7taF5JSRDpWgg1MwP0zjPDukYpeUVHvyQufg
	 sGu0EMLlMqThbaoDRZXSVZ1JaLwv1mVuHOnac0J6mTQkBTx5lfohk8qfO3fGtjYmYmXBm
	 Kg7x5VWMDH5OQ1YlqrObfJv85gbTYJ31qWzIr5ClJzwJNG6ajvLEylw53KKQZnQzcoUEp
	 k/MEwi2soAGrfVuhV+tOe63csLbH1l1ZmMVbZGWoDkgyuFGxrKfjc88KTfW6zMWj/Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D2cJbUuIss6WBPIvSbiRJk+ONq1iXl861/VEJEW4N7E=;
	b=p3DYDD5MP6tlunMK2AdjA7f4jLfkVY32UdjYrzi/KpGGQs7xF5decxGF0cmlOu7hotyd
	 +jSOts2mX7oeTL8W/G8vxz8vJ5NU67TOLKRLUzjtmSXL/vDqFdqhlIM7mbxQsRg1hwb6L
	 wXfd6m8ozyhQi6IhWgi0tO9Tpoe5RfKqgLkHHXj7Tp5fLDnAogRXBybKY5RYnA6OvwRhC
	 lyq124k6HAApDEAHy1N1S5taVTNRdNfxP0eMwywZTcyOcZ1s0ZoW65HahjAVuHgJpbkBO
	 ENAUqpIhdJF/v+OP+a20BkHbW76chF23iExg3wPv1nxJGKp95yaKhG2Pn/NNrYpLzZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=teFuwZ53;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E5E7606A336
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 02:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E5E7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=teFuwZ53
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso832315a12.0
        for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 18:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797561531; x=1798166331; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D2cJbUuIss6WBPIvSbiRJk+ONq1iXl861/VEJEW4N7E=;
        b=teFuwZ53Pcdl9blule3s5o2S2VEUKOTGNqZxgLOWEtgY5rALwkEMfDWFfh16ZnQiix
         qfGobhIhb1ds0mOdaebKI80TxsvJiUODvLarHoUKbqd6dlN7f/unMTUCk5q+QUXC5CLE
         l8Ekcfyq/Pp08GHOPtU+j8UVNlpw38tc+HHJKcXHDtUJHS9FT2ZwVZu7WDQZDEpPzQAr
         Uk47AKzc8Do7V6i+ZpHSz44047JRdSEX4QdjPfhCIYJ6F/PzztIUqf9XrTNli9MYlDmz
         ttM2oEqip/a/Qk2HrYfWO0K3x7hDYyZHbVQPM51jeM8V/tlb78MVN0Zscswg7P6kTk3m
         4XiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561531; x=1798166331;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D2cJbUuIss6WBPIvSbiRJk+ONq1iXl861/VEJEW4N7E=;
        b=NVCaMHwmoUXhGdXakTYgOlo4T/K6eBX40uXJdIn/KPbosPmpqfXEhLo7JEWG99kVHS
         mrG3jbBSNKoMTV9s8P/z7Ufgyob9yLotZG0Rr5aioOagxMW+5FOSWa1uvq768aMtXfMT
         NCeT/x0LKzQQKMRmLVMEGBCoXmYArou86XhmF5WHjW7h8v8U6caRSqNaC1xOvL0p3fho
         Qy4RS3tBk3MQ+5Qorh8eEkQE2W9gHIu/YMY3x4+r4cIaDfHwSPD//fpI1nGXOii2JheA
         Oh85UOCLVV4vyCxV5bnKoj8snx878mfwm7E9sezfJ7kKHC7ePKU5XS909mwajevIgh+9
         m9aQ==
X-Forwarded-Encrypted: i=1; AL+hErH2sx01cBrIwdHQreb3m/XY7Ul7vMGkYzKCCn2KVKqQbN3dm8sZ5HlNQUDVjk9Csbd2XWdygAcmBZ6jeTEr2w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEJNUEHztqQhxFfQit5e+ZuEBrbw3+LxUR4vKeKR08VBVKaXof+
	jCnLum/3AFzLYazuQT9TRM6Wfw54NP3lVbQCjlx1joEqvUjTo6lWrVHP
X-Gm-Gg: AZFdTZdygkvD5rDzFDDZAV6hKToLMEiYczSyFKA3B8l9+ivuXBrZYRTiCwHk2HibIQU
	SEo1blvn7GKb5BjKcXsgZbhNr/AEnocaDmDpLUVKAAuYKRhYmYh8ngLHMUyPwPGCiHuFQXEGQoE
	3fSBkjpig+28R0RLxodAzD1gL7TbF+CafXdQGWiLdTIMHbIA2snkwSmpvr3SAwSGb1QoOR0msdf
	epiO+EaVs+044fp6iJscuk+EoQAhs+l7HUi/lV90lLi2Kh13KDeNWu7CcHETBb6KoBE5IS7dVsm
	BH9KK3fGnjwyd1LjfR5BicCxoP9OXVCh2W35Ju8xZf/wwSWyPWZ5neM2hdNDBx/CbRmWmxLgBoV
	3JbUZ1HG20fBB3W6J8QsVF0+OFr/ltbp4tVCwhb588yRlie5dJECEJZiCDMNJEMIWocnBXCG9Yr
	9DwE1uv3D5IFG1hDleX1YH86gyZBYxIKdtZZzkoXUGQEEBRNHZyfiQq5yu9SJLk2N8B8Gt5bJsu
	+AxaYlH+3upcfAyv5TxM3q6TYeOzlROye5idl8m604COc1K+i/VYBLqVpZRFsIz29I7Z26Ka8vP
	oQGOHH7duelqOPqVjRCG7+PXh+Yf93INSU8imeWykkMnoLkZoM9lKMw=
X-Received: by 2002:a05:6a21:e082:b0:3ed:bfd2:7e36 with SMTP id adf61e73a8af0-429e7fb4a07mr3851362637.29.1797561531311;
        Thu, 17 Dec 2026 18:38:51 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce403c9413csm1001495a12.8.2026.12.17.18.38.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:38:50 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: andersson@kernel.org,
	baolin.wang@linux.alibaba.com
Cc: linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bigeasy@linutronix.de,
	junan76@163.com,
	tglx@linutronix.de,
	linux-rt-devel@lists.linux.dev,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH] hwspinlock: Convert the per-hwlock spinlock to raw_spinlock_t
Date: Fri, 18 Dec 2026 10:38:46 +0800
Message-Id: <20261218023846.2013939-1-leeonion.muyu@gmail.com>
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

__hwspin_trylock() serializes every attempt on the hardware lock with
hwlock->lock in three of the four API modes (HWLOCK_IRQSTATE,
HWLOCK_IRQ and the default mode) and promises, on a successful return,
that "preemption (and possibly interrupts) is disabled" and the caller
"must not sleep".  The hold time matters: while the local CPU holds
the hwspinlock, a remote processor may be polling on the
interconnect.

On PREEMPT_RT, spinlock_t becomes an rtmutex-backed lock whose _irq
and _irqsave variants lose their interrupt handling:
spin_trylock_irq() and spin_trylock_irqsave() call plain
rt_spin_trylock() (the latter also clobbers *flags to zero),
spin_unlock_irq() and spin_unlock_irqrestore() never restore
interrupt state, and acquiring the lock disables migration but not
preemption.  All three purposes this lock is documented to serve are
therefore defeated: the critical section is no longer protected
against interrupts or preemption, so the hardware lock can be held
while its owner gets preempted for an unbounded time while the remote
side keeps polling, and the in_atomic/might_sleep detection the
comment above the switch promises no longer works either.

Convert hwlock->lock to raw_spinlock_t to restore the documented
behaviour on PREEMPT_RT.  The raw lock is only held across the single
hardware trylock attempt, never across the retry loop, and the
HWLOCK_RAW and HWLOCK_IN_ATOMIC modes never take it, so no
busy-wait critical section is introduced.  On non-PREEMPT_RT kernels
spinlock_t maps to raw_spinlock_t and nothing changes.

This conversion has been in use on PREEMPT_RT systems since early
2024.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/hwspinlock/hwspinlock_core.c     | 22 +++++++++++-----------
 drivers/hwspinlock/hwspinlock_internal.h |  2 +-
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/hwspinlock/hwspinlock_core.c b/drivers/hwspinlock/hwspinlock_core.c
index a509b73da190d..39fe82ae535dc 100644
--- a/drivers/hwspinlock/hwspinlock_core.c
+++ b/drivers/hwspinlock/hwspinlock_core.c
@@ -97,7 +97,7 @@ int __hwspin_trylock(struct hwspinlock *hwlock, int mode, unsigned long *flags)
 		return -EINVAL;
 
 	/*
-	 * This spin_lock{_irq, _irqsave} serves three purposes:
+	 * This raw_spin_lock{_irq, _irqsave} serves three purposes:
 	 *
 	 * 1. Disable preemption, in order to minimize the period of time
 	 *    in which the hwspinlock is taken. This is important in order
@@ -111,17 +111,17 @@ int __hwspin_trylock(struct hwspinlock *hwlock, int mode, unsigned long *flags)
 	 */
 	switch (mode) {
 	case HWLOCK_IRQSTATE:
-		ret = spin_trylock_irqsave(&hwlock->lock, *flags);
+		ret = raw_spin_trylock_irqsave(&hwlock->lock, *flags);
 		break;
 	case HWLOCK_IRQ:
-		ret = spin_trylock_irq(&hwlock->lock);
+		ret = raw_spin_trylock_irq(&hwlock->lock);
 		break;
 	case HWLOCK_RAW:
 	case HWLOCK_IN_ATOMIC:
 		ret = 1;
 		break;
 	default:
-		ret = spin_trylock(&hwlock->lock);
+		ret = raw_spin_trylock(&hwlock->lock);
 		break;
 	}
 
@@ -136,17 +136,17 @@ int __hwspin_trylock(struct hwspinlock *hwlock, int mode, unsigned long *flags)
 	if (!ret) {
 		switch (mode) {
 		case HWLOCK_IRQSTATE:
-			spin_unlock_irqrestore(&hwlock->lock, *flags);
+			raw_spin_unlock_irqrestore(&hwlock->lock, *flags);
 			break;
 		case HWLOCK_IRQ:
-			spin_unlock_irq(&hwlock->lock);
+			raw_spin_unlock_irq(&hwlock->lock);
 			break;
 		case HWLOCK_RAW:
 		case HWLOCK_IN_ATOMIC:
 			/* Nothing to do */
 			break;
 		default:
-			spin_unlock(&hwlock->lock);
+			raw_spin_unlock(&hwlock->lock);
 			break;
 		}
 
@@ -289,17 +289,17 @@ void __hwspin_unlock(struct hwspinlock *hwlock, int mode, unsigned long *flags)
 	/* Undo the spin_trylock{_irq, _irqsave} called while locking */
 	switch (mode) {
 	case HWLOCK_IRQSTATE:
-		spin_unlock_irqrestore(&hwlock->lock, *flags);
+		raw_spin_unlock_irqrestore(&hwlock->lock, *flags);
 		break;
 	case HWLOCK_IRQ:
-		spin_unlock_irq(&hwlock->lock);
+		raw_spin_unlock_irq(&hwlock->lock);
 		break;
 	case HWLOCK_RAW:
 	case HWLOCK_IN_ATOMIC:
 		/* Nothing to do */
 		break;
 	default:
-		spin_unlock(&hwlock->lock);
+		raw_spin_unlock(&hwlock->lock);
 		break;
 	}
 }
@@ -535,7 +535,7 @@ int hwspin_lock_register(struct hwspinlock_device *bank, struct device *dev,
 	for (i = 0; i < num_locks; i++) {
 		hwlock = &bank->lock[i];
 
-		spin_lock_init(&hwlock->lock);
+		raw_spin_lock_init(&hwlock->lock);
 		hwlock->bank = bank;
 
 		ret = hwspin_lock_register_single(hwlock, base_id + i);
diff --git a/drivers/hwspinlock/hwspinlock_internal.h b/drivers/hwspinlock/hwspinlock_internal.h
index f298fc0ee5adb..9fbd66e8a82f2 100644
--- a/drivers/hwspinlock/hwspinlock_internal.h
+++ b/drivers/hwspinlock/hwspinlock_internal.h
@@ -42,7 +42,7 @@ struct hwspinlock_ops {
  */
 struct hwspinlock {
 	struct hwspinlock_device *bank;
-	spinlock_t lock;
+	raw_spinlock_t lock;
 	void *priv;
 };
 

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.34.1

