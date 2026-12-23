Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027654;
	b=nlwPLPdHgFTlf52aAOElseVAwOhA5IhJbAgwW2J4hRetfeNuWbVymqtsYQci053Eijoi
	 nOmjtt4+fvNEkAWDJvOviMaWQ3lpsYGw3uvxuyNBTeTdFr7hZvsQTh6O97vS3VwFbuWq8
	 J9uH5Q7AJP/quXFkrX6kTCxV8GifuETvqsCpLYBUC4iCHboB3TknT2eGoYHKHABbSoEG6
	 8gisiVJh8/2wDGE7ARwSxOv7/csiMbzK+97TccIobzUlnjX6lai3OfXwpgDqgiAT/sDp2
	 DvOJjtP/1FFpA4EfDGlnqcC1TA9Bq/biRS/xcPdzvu1DwHcY+9CeNBrRV5cjwMbhSFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=drfSNILjoVY60UxHAqAOjcgWPLmRv4tzpHT0+oqIVqA=;
	b=vPHGbukYajrPsAwLwqUa72RGJGeYNeA8n+zRN0ckfOD5LXy1EUhbJU8kSi6bOxaKMZVs
	 XH0cVNRTaF/ip97m1+MMxnj/064ygKUdR06JoCe1ojGrPkxHoQr19Y6GrbSnF60pe9iRI
	 rrSw0FEuIgrqNABNk0ALXoaDDmgm8fXeA2lwC2lHwgSDa9OyrQbIGX8NzndJaT24D3/vV
	 4B7cyWAtYYwbzSGMpGgkxHeG5Jsyey9TWdzPugDJAlr3nRDCO8OwwZV6SH5pqilL1Uymx
	 /fsJspkfnzLm/bRCdL9i1/HvkMVctE6+RnS0PR714F5F4n8zcJXNdvF0Ie44Xq87KZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZGQbqXj;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62E1606A31F
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 12:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A62E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZGQbqXj
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce3f051738eso1175447a12.2
        for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 04:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798027653; x=1798632453; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=drfSNILjoVY60UxHAqAOjcgWPLmRv4tzpHT0+oqIVqA=;
        b=SZGQbqXj5RHHKRs1SkpFCtDVfSeY33I5erLhD6nW0oZ1+djq2OI6UCJBiD9zaG38In
         keT9lmlbgmClMdcagHZpPe74IjEq3ZmpIdZEGsiKUSZInKCzu9p52cKGUGtTKwf0wFSK
         tlcHXePz4VV8w2pjnFdk8hcps+1KKYkrY3hm7p2mkZg5dFiX6WnJwRC+eiBR9u2kipP4
         0ikj+qGZ2ShPCc3fKCA1/Mu3k8UyObKfFbQ/WvvgdmHmLzMtkEPwkgxlyzxRJXXpV/bw
         GVxer5cpnD/zW6qtLRJx3kreyOnnLYb503LpqTieLBEDTHwgGxWmDlwo/XKDhBmUAPs4
         qVTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027653; x=1798632453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=drfSNILjoVY60UxHAqAOjcgWPLmRv4tzpHT0+oqIVqA=;
        b=adxvJUugxDUfueSFAPH2RSA/3zfC5Pk+aCya9I6DZLpAXVlVL+aPKUxYBA+hMZVh4e
         bw+IXezB4e6IH+Sq3+AFaJjPJIG5NlhvEqVDtTUoyc4BS9QnAOlG3XLQsUf55BhjYo+3
         v3H4MJR94/UZ/AqizTaISmPfbxd16ZnbJMZAOdsetRmgRO5htd/42QGYW46X6PnKCjrK
         0LoDImhXKjZQ1VXssWXMRlxyG5LdfWyhhB9CD+hj6vB8ZiM0hHg5OUBb13Z6Bz9nvbsC
         e5YRMLNYQI4PsfW0pakoLnoDM6vajvYK1cj5p3LACh/GWCJmtZFwqE8ajAN/cD+FgsYr
         tLyg==
X-Forwarded-Encrypted: i=1; AL+hErG9HU577NZlELEzmgt9NVZkV8K6Qr3d/GhETqO2e8KbDQi8bjx8GqsXvRvVawMWcXrrCApiyKDNyrHp/fww3Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uEuROKcW+8Zj7qc+dr1a3Rh70krRV0Ekhw4j8Xg6qYkQOGQiUQ7
	Qfeb/cZDTeKxz2Rzd+KPh1yM7OUO5E/J2LdR5hmnZoXXLUPNwnXL8j1e
X-Gm-Gg: AZFdTZc6QhUkMlnPRg6wADbtHxzuyfeN7JQdZZUfUzEoc4B6iKJ4UFIkHwIN1AQQq9m
	DAWL6HMaFnagdDymNOE2PjpR2K2WqDHqUNvxD9eNR/5tnYnaHpgue8UJ9Xv0YBvgYY+oVVXHO3k
	CNy8qMwFUnY/nZ3E+G00VeciHuvoBvS6ugV6RoRGNyOyQw1oIbUw34Cftc54OzyAHxqPcuMN/sw
	pK5Am0GEHD5tCBveHHk0QzaMGFe1LEbhrVonYlCy9feZRJCWQi3D+MLmaY8kaGtaRx2pGdJe4bW
	SvqMRLm7OvZe08R5ewxAd62icL8I+U6vRZTm/z/TZJx6LJIxVfgCy0T4UhUwEhjqWbgyWl9rHbd
	mBhOkLxhL9k8n4N6lAEh5/Nm7gwIjnBDkXp2kYkZUhCW2H1WwQdWzIyB22yKuZ3b0JokWk712b9
	okkTtdJUxekCJmnbby3t/jmI8GCK8c7LUJZokw7d2PdpVc4J8wOXUn4hiVmknC8TfamDlo+W41K
	B4gZVXHOdmFv+Ja/1CkIopVa2M+m1f2kW0630oprGt5xKuQSpHRcKIbEDO1Gd6URI4NkhnttNwL
	G7U7PpIbBAVCUMCn1LW6MhnP5Uc+rKdaCGLJ8WCAgdQ9LiHzd/MHnnBBAy0kB2b8O7EFOVzuL/G
	G0Vm1jmMRW1vNHq+TtpI5hP1zL0LHNlSfnwf11ZLTh6OnSAtm
X-Received: by 2002:a17:90b:3b91:b0:3bb:f479:e25f with SMTP id 98e67ed59e1d1-3bbf479e3d6mr963882a91.8.1798027652896;
        Wed, 23 Dec 2026 04:07:32 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com.com ([49.207.201.152])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm15982865a91.15.2026.12.23.04.07.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:07:32 -0800 (PST)
From: "Mukesh Kumar Chaurasiya (IBM)" <mkchauras@gmail.com>
To: maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	mkchauras@gmail.com,
	msuchanek@suse.de,
	yeoreum.yun@arm.com,
	renzo@cs.unibo.it,
	mchauras@linux.ibm.com,
	bwiedemann@suse.de,
	agordeev@linux.ibm.com,
	sayalip@linux.ibm.com,
	frederic@kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH V4 2/2] powerpc/time: Keep decrementer positive across deferred hrtimer rearm
Date: Wed, 23 Dec 2026 17:37:08 +0530
Message-ID: <20261223120708.1426612-3-mkchauras@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223120708.1426612-1-mkchauras@gmail.com>
References: <20261223120708.1426612-1-mkchauras@gmail.com>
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

On Book3S (64-bit and 32-bit) and MPC8xx, SPRN_DEC is level-triggered
whenever it is negative and MSR[EE] is set.  timer_interrupt() only calls
set_dec() when should_hard_irq_enable() returns true, which is false on
PPC64 Book3S when no perf counters are active and unconditionally false on
PPC32.  So far this was harmless because hrtimer_interrupt() reprogrammed
the clockevent device, and with it SPRN_DEC, before returning.

With CONFIG_HRTIMER_REARM_DEFERRED, which is enabled once powerpc selects
HAVE_GENERIC_TIF_BITS, hrtimer_interrupt() only sets TIF_HRTIMER_REARM and
leaves the clockevent device alone.  If the timer callback sets
TIF_NEED_RESCHED without raising a softirq (such as every hrtick), neither
irq_exit_rcu() nor hrtimer_rearm_deferred_user_irq() rearms SPRN_DEC
before interrupts are enabled again:

  timer_interrupt()
    should_hard_irq_enable() == false  (SPRN_DEC stays negative)
    hrtimer_interrupt()
      hrtick() -> resched_curr()       (sets TIF_NEED_RESCHED)
      hrtimer_interrupt_rearm()        (TIF_HRTIMER_REARM, no set_dec())
  __exit_to_user_mode_loop()
    local_irq_enable()                 (MSR[EE]=1 with SPRN_DEC < 0)
    <hardirq 0x900>                    spurious nested decrementer trap
      irq_enter_rcu() -> hrtimer_rearm_deferred()
      timer_interrupt()                (now < *next_tb, second set_dec())
      irqentry_exit_cond_resched()
        preempt_schedule_irq()         preempts before rseq slice extension

This turns every rescheduling hrtick, or other softirq-free timer
interrupt, into two hardware exceptions, two cpu_base->lock acquisitions
and extra SPRN_DEC writes.  The same spurious trap also hits
preempt_schedule_irq() on kernel-mode preemption when it enables IRQs.

Under CONFIG_PREEMPTION the nested trap interrupts the exit-to-user loop
before rseq_grant_slice_extension() can run, so the task can be preempted
out of its RSEQ critical section and later resume with stale ti_work.

Fix this by writing a positive value to the decrementer in
timer_interrupt() before invoking the clockevent event handler on the
expired path, so SPRN_DEC is never left negative.  The deferred hrtimer
rearm then programs the real expiry later.

Factor the existing PPC_WATCHDOG-aware set_dec() sequence into
set_dec_positive() and use it for both the hard-enable path and the new
write.

Fixes: 81a38bdb8890 ("powerpc: Support for generic TIF bits")
Signed-off-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
---
 arch/powerpc/kernel/time.c | 39 +++++++++++++++++++++++++-------------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/arch/powerpc/kernel/time.c b/arch/powerpc/kernel/time.c
index e00dcda8240b..4b8090e11721 100644
--- a/arch/powerpc/kernel/time.c
+++ b/arch/powerpc/kernel/time.c
@@ -559,6 +559,21 @@ void timer_rearm_host_dec(u64 now)
 EXPORT_SYMBOL_GPL(timer_rearm_host_dec);
 #endif
 
+/*
+ * Ensure a positive value is written to the decrementer, or else some CPUs
+ * will continue to take decrementer exceptions. When the PPC_WATCHDOG
+ * (decrementer based) is configured, keep this at most 31 bits, which is
+ * about 4 seconds on most systems, which gives the watchdog a chance of
+ * catching timer interrupt hard lockups.
+ */
+static inline void set_dec_positive(void)
+{
+	if (IS_ENABLED(CONFIG_PPC_WATCHDOG))
+		set_dec(0x7fffffff);
+	else
+		set_dec(decrementer_max);
+}
+
 /*
  * timer_interrupt - gets called when the decrementer overflows,
  * with interrupts disabled.
@@ -581,19 +596,7 @@ DEFINE_INTERRUPT_HANDLER_ASYNC(timer_interrupt)
 
 	/* Conditionally hard-enable interrupts. */
 	if (should_hard_irq_enable(regs)) {
-		/*
-		 * Ensure a positive value is written to the decrementer, or
-		 * else some CPUs will continue to take decrementer exceptions.
-		 * When the PPC_WATCHDOG (decrementer based) is configured,
-		 * keep this at most 31 bits, which is about 4 seconds on most
-		 * systems, which gives the watchdog a chance of catching timer
-		 * interrupt hard lockups.
-		 */
-		if (IS_ENABLED(CONFIG_PPC_WATCHDOG))
-			set_dec(0x7fffffff);
-		else
-			set_dec(decrementer_max);
-
+		set_dec_positive();
 		do_hard_irq_enable();
 	}
 
@@ -614,6 +617,16 @@ DEFINE_INTERRUPT_HANDLER_ASYNC(timer_interrupt)
 
 	now = get_tb();
 	if (now >= *next_tb) {
+		/*
+		 * SPRN_DEC is level-triggered while negative on Book3S and
+		 * MPC8xx, and should_hard_irq_enable() may have skipped
+		 * writing it above. With deferred hrtimer rearming, the event
+		 * handler no longer programs the decrementer, so it could stay
+		 * negative until interrupts are re-enabled on the exit path and
+		 * cause a spurious nested decrementer interrupt. Make sure it
+		 * is positive before running the handler.
+		 */
+		set_dec_positive();
 		evt->event_handler(evt);
 		inc_irq_stat(LOC_TIMER);
 	} else {
-- 
2.56.1

