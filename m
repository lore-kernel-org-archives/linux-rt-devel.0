Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031335;
	b=S5ySy0WjfWZN7/PC4sZLFWS6DhpMeQG/oP0xiqLNtXEH6EqyGdJORu4+urMgZGF/cVKI
	 OqOsOCeCmr0HI86peffPGQCU1TNA7OTj4U+bsZ7Nam7vN1SwGprC8gEih96vCnbZi7LWu
	 MjpU2NTZCxh/wnHpKq0w2uXR6zSjwTRodlJECF/VyuqZhGKrujkakN+S1ZnU4SEZz1XN2
	 xfsN0Kc4gO8OHJZCq0Vb08d+rbWnbqDtfQ7Ul8DQJsKI7T7w7AsxaG0vMgh/7IDF7M4CG
	 LS+696BLiw7t/1LBoRP9mdOt4f9q1/FEnhZnwg31ec8gL7ypJxmMzeIGW/7GXZNbhYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gJuxdwm0eYNmOhD+kJgShuV71WjJ0ZKtPDK8Ts+n6Ok=;
	b=Q43Vp4GcyaYgxBhI81kRbeiMNoRYcaaDj3I7m+Kw0+iAnS2IX5IaDKj1KTV7a9OdDe5g
	 2T9NdLpiDC8/PdOLfvz16uS3Ti7g25b3T+V5vTkDVQEc0GP1M9C5xIFprYbCnmXc20ttH
	 OcSieyUhLMtXIO2j/PsS5vW9vvXtPKXFf9PxX+5OHCKbr3TpVZDsBPZGsVNReeiyHCLTG
	 DaGIkr/uXtoVnGJbjm5cOLAsPvoAduqw99QY0oowJPlUAce/gPVIptkDN4g6W6VG/Zzlx
	 iBBQX4350OaCE1pIxNvGy5h+XfQaBKF/F4pV8ofTUPNQISdM5QN3g3H1faiWv6mWmfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=01i2Jlp8;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD8A606A33B
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 09:35:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AD8A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=01i2Jlp8
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so104331065e9.3
        for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 01:35:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796031330; x=1796636130; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gJuxdwm0eYNmOhD+kJgShuV71WjJ0ZKtPDK8Ts+n6Ok=;
        b=01i2Jlp8xUoPv+B2fyaZ9VrydsyFwa7J33g/kNK9iAjCBKxySmDI1JCBAaBgSinZq+
         jDoDcA32e62Cpc4JaM8/kl+MbIOl08mHPgNaOyRMPrrKcjIX9efQhdJtyRA5UWFeEt+7
         hgjjxHvXae35xrVqWU/qS3czGXSgyz0NMP5jp8gcdqF+PxJ4pQgefBnWYQf7RyFMpuJA
         YNM8QtNRNSztzHRR02qtsvcC69TOHVZqcCxu58tFc63WiUUR5pT9LFxZaDUbWN5DYqJK
         3azVHSxWVGy6Xa2Iza8/swGMZUiQVVYfPydF7qqFYLF/fezBDkDaB10SJpDkpGPEcSIP
         gDLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031330; x=1796636130;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gJuxdwm0eYNmOhD+kJgShuV71WjJ0ZKtPDK8Ts+n6Ok=;
        b=F22JYVZXwy+C9hANXWm1Ytm0puRAJH17OHAPjVPsEZTFYx/AYEISxTDx33a1tO7fFF
         mFA11zRQWI2u4vhGYOYNJzt2QDvlIhY+//iSsot2YV4a5UNv7qrFn4jy57y5yYMLSkCk
         8vUJgygD36nTCh0b9Ez6mP1DujJAyIrgdtjoBUUx13z8uyyhysxl1kTtye8vo/jRbYFB
         VK4wJH1EtM1L5vwh7fBeFqlAK7TEMprzwfxNldyvx/W/GmFOqmEtrh2hoXyLXK4UqA3K
         +rcXaFTnJ4DUKrKdCFnlrx/yfWnOfKMXBuWvaWa46SHqE+2H0w/FRNlxG/rlOr7rZnUb
         ua/w==
X-Forwarded-Encrypted: i=1; AL+hErHLDkubdVRmhVP9Pq1jQyoQpiBP/RjxScC0+YyeR1DGU1Q5pEyYuSY7XViA7f2aXUWCal6kFSMHDppzxpU9ow==@lists.linux.dev
X-Gm-Message-State: APuU4Z+hIwZ+9/0bKE5x9IxUz29axX3CMnzJpCoSJcQnEnTLEkiKLO7f
	R6N165fHJ6FRQdJnMJz/pcEyiTuPLAmIaPHEAbDIP429IbZ8StjItAixoGm3ZA==
X-Gm-Gg: AZFdTZefPB0UJiMv5MssmCnESU8iRukoXb4H2yADerSInDLII4wcUQuHNez0swK+H+a
	Onko1xoVrC7LS3cgUEF2feRtms55hiUkKe44lTqQjd9BX9feO2gSUNRcDKlnukVkKg40tlOQwOk
	f3p4VpQ+/kKmU8iijtA3pGHNjqcADHHLV4lh702kMIxPH62xgafTeYQh1BSZEoJpVjUj8snpjTM
	QaCit/YL2V+ShTRRi4ypBemX++m2qqhpy+9fpWc+Bicgc8e6KV1WuUVdptt3co3UWdRERzX3V2s
	eShH/GlczW7dY+adObIVIIDxLV+V1uGPgWLfrpo4Uxi/QMwnJLVrIYedV8ZgSaUWCm1dkW6Nh/+
	ctI03jOUGZCWpcQXY5uBCH5Py2VXm77Gw+BFYL0jZ9X1McEe8aw/rtpiEd3HG5+Q3+r8O1yPdNY
	zcLV/oPRcPcO25qUl7aFRTVin5Ymw6i+BLo6K4EJnvsGhFz0KWZfa5Q9q/SWPkQQii7eGCVN7jH
	YEVM6VGQvzn9XSj/ftSxavAJO3P7b9iRAnMSnCI9gEose9PoMUbOIWJFfGEPaqbp0xHhgSCZJ9e
	RKFEBlJhgraWLUa3mGN5AW8h+8IDcL4l4B43WvlecwVI53NhFTvLtr3HSBIhN1ZpzCfJxmEc1c+
	Jpy0FbV5ZWjNCw/8W0xxi3qDnjNFsBK+Yen+w4g==
X-Received: by 2002:a05:600c:4f84:b0:4bb:5f3b:25a9 with SMTP id 5b1f17b1804b1-4bb88820f39mr610832195e9.30.1796031330278;
        Mon, 30 Nov 2026 01:35:30 -0800 (PST)
Received: from andreayoga.localdomain (93-42-14-189.ip84.fastwebnet.it. [93.42.14.189])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm65429049f8f.58.2026.11.30.01.35.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:35:29 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Vlastimil Babka <vbabka@kernel.org>,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] irq_work: Fix use-after-free of hard irq_work on PREEMPT_RT
Date: Mon, 30 Nov 2026 10:35:15 +0100
Message-ID: <20261130093516.5653-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

On PREEMPT_RT, when the architecture has an irq_work interrupt,
irq_work_sync() on an IRQ_WORK_HARD_IRQ item spins until IRQ_WORK_BUSY
clears and returns without waiting for an RCU grace period, so the
caller can free the item right away.  irq_domain_remove_sim(), for
example, frees the structure holding its hard item just after
irq_work_sync().

irq_work_single() reads work->node.a_flags again after clearing
IRQ_WORK_BUSY, in irq_work_is_hard(), to decide whether to call
rcuwait_wake_up().  For a hard item that read can hit freed memory, and
if the freed memory has IRQ_WORK_HARD_IRQ clear, rcuwait_wake_up() then
dereferences work->irqwait as well:

  CPU 0 (hardirq)                     CPU 1
  irq_work_single(work)
    work->func(work)
    atomic_cmpxchg()  // clear BUSY
                                      irq_work_sync(work)
                                        // spins until !BUSY
                                      free work
    irq_work_is_hard(work)  // use-after-free

Test IRQ_WORK_HARD_IRQ in the flags that irq_work_single() read on
entry instead.  The bit is set when the item is initialized and never
changes afterwards, so the result is the same.  With an irq_work
interrupt, irq_work_single() then no longer touches a hard item after
clearing IRQ_WORK_BUSY.  The rcuwait_wake_up() path, which relies on
the synchronize_rcu() in irq_work_sync(), is unchanged.

The bug was found with the help of an LLM, which was also used to write
the fix, the changelog and the test.

Fixes: 09089db79859 ("irq_work: Also rcuwait for !IRQ_WORK_HARD_IRQ on PREEMPT_RT")
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
---
Found while preparing "irq_work: Fix use-after-free in
irq_work_run_cpu() on PREEMPT_RT", sent at the same time.  The two
patches touch different functions and apply in either order.

The schedutil change "cpufreq: schedutil: Run irq_work in hardirq
context on PREEMPT_RT" [1], queued for 7.5, adds another hard item
that sugov_stop() syncs before sugov_exit() frees it.

Tested on a 4-vCPU PREEMPT_RT=y x86_64 guest (v7.4-rc5, KASAN,
PROVE_LOCKING, PROVE_RCU) with the module below.  It queues an
IRQ_WORK_HARD_IRQ item on CPU 1, then calls irq_work_sync() and kfree()
on CPU 0.  To widen the window, a kprobe holds CPU 1 for 20 ms at the
instruction after the atomic_cmpxchg() in irq_work_single(); the
offsets of those instructions come from objdump of the build.

Before, the first of 10 rounds reports:

  BUG: KASAN: slab-use-after-free in irq_work_single+0xf4/0x2a0
  Read of size 4 at addr ffff88800c498788 by task swapper/1/0

  CPU: 1 UID: 0 PID: 0 Comm: swapper/1 Tainted: G           O        7.4.0-rc5 #2 PREEMPT_{RT,(lazy)}
  Call Trace:
   <IRQ>
   dump_stack_lvl+0x5d/0x80
   print_report+0x153/0x4c6
   kasan_report+0xe4/0x1a0
   kasan_check_range+0x125/0x200
   irq_work_single+0xf4/0x2a0
   irq_work_run+0x7e/0x110
   __sysvec_irq_work+0x4f/0x2f0
   sysvec_irq_work+0x6e/0x80
   </IRQ>
   [ ... ]

  Allocated by task 142:
   [ ... ]
   __kmalloc_cache_noprof+0x22b/0x530
   irqw_hard_run+0x59/0x1a0 [irqw_hard]
   work_for_cpu_fn+0x54/0xb0
   [ ... ]

  Freed by task 142:
   [ ... ]
   kfree+0x1bc/0x4c0
   irqw_hard_run+0x12b/0x1a0 [irqw_hard]
   work_for_cpu_fn+0x54/0xb0
   [ ... ]

  The buggy address is located 8 bytes inside of
   freed 32-byte region [ffff88800c498780, ffff88800c4987a0)

After, 50 rounds with the delay in place report nothing, also with
"irq_work: Fix use-after-free in irq_work_run_cpu() on PREEMPT_RT"
applied.  The use-after-free was only seen with the injected delay.
Also compile-tested with PREEMPT_RT=n (x86_64, W=1).

[1] https://lore.kernel.org/all/20261125103451.1385246-1-zhongqiu.han@oss.qualcomm.com/

  // SPDX-License-Identifier: GPL-2.0
  /*
   * Free an IRQ_WORK_HARD_IRQ item right after irq_work_sync() while the
   * CPU running it is held, by a kprobe, just after irq_work_single() has
   * cleared IRQ_WORK_BUSY.  With KASAN, any access to the item by
   * irq_work_single() after that point is reported as a use-after-free.
   *
   * offsets= are the offsets in irq_work_single() of the instructions after
   * each copy of the atomic_cmpxchg() that clears IRQ_WORK_BUSY; the
   * compiler may emit more than one (build-specific).
   */
  #include <linux/module.h>
  #include <linux/kprobes.h>
  #include <linux/irq_work.h>
  #include <linux/workqueue.h>
  #include <linux/delay.h>
  #include <linux/slab.h>
  #include <linux/smp.h>

  static unsigned long offsets[4];
  static int nr_offsets;
  module_param_array(offsets, ulong, &nr_offsets, 0444);
  static int src_cpu, dst_cpu = 1, loops = 10, delay_ms = 20;
  module_param(src_cpu, int, 0444);
  module_param(dst_cpu, int, 0444);
  module_param(loops, int, 0444);
  module_param(delay_ms, int, 0444);

  struct irqw_hard_item {
  	struct irq_work work;
  };

  static DEFINE_PER_CPU(bool, irqw_hard_hold);
  static atomic_t ran, held;

  /* Runs in hardirq on dst_cpu, just before irq_work_single() clears BUSY. */
  static void irqw_hard_func(struct irq_work *work)
  {
  	atomic_inc(&ran);
  	this_cpu_write(irqw_hard_hold, true);
  }

  /* Next hit on this CPU is the instruction after our item's cmpxchg(). */
  static int irqw_hard_pre(struct kprobe *p, struct pt_regs *regs)
  {
  	if (!this_cpu_read(irqw_hard_hold))
  		return 0;
  	this_cpu_write(irqw_hard_hold, false);
  	atomic_inc(&held);
  	mdelay(delay_ms);
  	return 0;
  }

  static struct kprobe irqw_hard_kp[ARRAY_SIZE(offsets)];
  static struct kprobe *irqw_hard_kps[ARRAY_SIZE(offsets)];

  /* IPI on dst_cpu: queue the item there (irq_work_queue_on() is not exported). */
  static void irqw_hard_queue(void *work)
  {
  	irq_work_queue(work);
  }

  /* Runs on src_cpu: queue on dst_cpu, wait, free. */
  static long irqw_hard_run(void *arg)
  {
  	int i;

  	for (i = 0; i < loops; i++) {
  		struct irqw_hard_item *it = kzalloc(sizeof(*it), GFP_KERNEL);

  		if (!it)
  			return -ENOMEM;
  		it->work = IRQ_WORK_INIT_HARD(irqw_hard_func);
  		smp_call_function_single(dst_cpu, irqw_hard_queue, &it->work, 1);
  		irq_work_sync(&it->work);
  		kfree(it);
  		msleep(2 * delay_ms);
  	}
  	return 0;
  }

  static int __init irqw_hard_init(void)
  {
  	long ret;
  	int i;

  	if (!nr_offsets || src_cpu == dst_cpu || !cpu_online(src_cpu) ||
  	    !cpu_online(dst_cpu))
  		return -EINVAL;
  	for (i = 0; i < nr_offsets; i++) {
  		irqw_hard_kp[i].symbol_name = "irq_work_single";
  		irqw_hard_kp[i].offset = offsets[i];
  		irqw_hard_kp[i].pre_handler = irqw_hard_pre;
  		irqw_hard_kps[i] = &irqw_hard_kp[i];
  	}
  	ret = register_kprobes(irqw_hard_kps, nr_offsets);
  	if (ret)
  		return ret;
  	ret = work_on_cpu(src_cpu, irqw_hard_run, NULL);
  	unregister_kprobes(irqw_hard_kps, nr_offsets);
  	pr_info("irqw_hard: loops=%d ran=%d held=%d ret=%ld\n",
  		loops, atomic_read(&ran), atomic_read(&held), ret);
  	return ret ? ret : -EAGAIN;	/* nothing to keep loaded */
  }

  module_init(irqw_hard_init);
  MODULE_DESCRIPTION("Free a hard irq_work while irq_work_single() is past the BUSY clear");
  MODULE_LICENSE("GPL");

 kernel/irq_work.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/irq_work.c b/kernel/irq_work.c
index 73eabcbdcd50c..0969f62d94c71 100644
--- a/kernel/irq_work.c
+++ b/kernel/irq_work.c
@@ -227,7 +227,7 @@ void irq_work_single(void *arg)
 	 */
 	(void)atomic_cmpxchg(&work->node.a_flags, flags, flags & ~IRQ_WORK_BUSY);
 
-	if ((IS_ENABLED(CONFIG_PREEMPT_RT) && !irq_work_is_hard(work)) ||
+	if ((IS_ENABLED(CONFIG_PREEMPT_RT) && !(flags & IRQ_WORK_HARD_IRQ)) ||
 	    !arch_irq_work_has_interrupt())
 		rcuwait_wake_up(&work->irqwait);
 }
-- 
2.53.0

