Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781759;
	b=p6FgduMR/KAn6R8JMyEiMVHKlsjJGBKknoKX2SHqDgluSadYGwZhRnpdIFHExycQtloa
	 CczMxTLG/xc5EHYW/Rv3Qgx5ZioI4etVCDdM7aCzooYJm2Q81Il4LsShhR7sG2z5y3kwP
	 od0TKx1YaKMFWN8KuZJVYrHTu87UINO4ylnnvusMMurFNl38ih0p8layTuzIweeTuxqTC
	 A+ZqQ03xQ2h0BIfd6zFW540R/hZ+0jZZs37GvWnzPbetiraoN+pf5QGVYRRlfIlgdeTzj
	 kYZ5bQcRQCJgKn2wNtNkW85RtSoCQDS4h6xIg/EhXjv8FqZ7JYm2MZcrr+exG74WJbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NhmfakCORLmQQIJVDy358xPVVCn/D1S2p747QL/OMj0=;
	b=ecOyB1yYOxSTFKRG0sC+RTFjHxojlK9vvKuI5NAfPzT7FH7OJSbkU/g83XqUqiDu7yY3
	 9bZ4LpqMa/rdNGbeNudkVRWnVSw5e+T5nTz5HRrmgqfm3w3TfxunGkXzOO4HFvcQx/b7H
	 7QBVJ3jcpZCnDv1NtZsI8scsy61L6Ms0d4lRRFUqDVuIz8x0+xHqdhBdadUv5g3IvtUlQ
	 2A+4RWWiqBU2AXGOkgh9KyP9rdMIA+zU8DAuLakkIg/D8g7xik+9O/ysXnGDajIbh/zoz
	 fZJBjyUwTnQQ7UOxQL1LEdQh+CHjyQgmxt+Qs6C56laPsPnyv4/+lMSuauih1iayNVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kjGgo5CT;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C91606A31D
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 02:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C91606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kjGgo5CT
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b588e4bd7fso764065c88.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 08 Dec 2026 18:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796781758; x=1797386558; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NhmfakCORLmQQIJVDy358xPVVCn/D1S2p747QL/OMj0=;
        b=kjGgo5CTh0VkhAmUo0NnRyDD+EgUx4ZkBt31tS4GEtU1FxZrKLOI1JVhJ11bNB7c8J
         hAhiJNgg0ngTB0Z4cwwTsBmY0pCYHiHY3kUXsO2z57QXtupSO0jw4CybVJr/Yu10jfSG
         f1ATMnSWtnyKsfI34lBaokTZOWTWJfAm4VTH0JzojGpoS4X/RfRW5SGjo/Ie7Po5NFw3
         kf/3Vl0Z7SS0f3H4zCwFkooaUc6Ea7lNYvdK7JLpum+hkvZwL+0Nhd9srx5gY/oxaPzO
         n8SvTsSfbhAILcz+B6cLrLp2qHXqz78e2majiLYcySnXnYxOzcXSWGJMLDjICUxAln0l
         ruNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781758; x=1797386558;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NhmfakCORLmQQIJVDy358xPVVCn/D1S2p747QL/OMj0=;
        b=GPiNNPcbxGxRqX0xJ5sddF7NyK5Pm2pUMYhCIS6UUa97O5rQCTvePlquQpi3FDaOlR
         MMR2fvU6V2RyKzi854RtKnkFefOi+Oxe1DDUIYo2OuK5pMC8G7hvPl7CAlLl21CC/FA3
         //oKn94+7BzbFqHqq9idFzw+XdXqUpW8U95QvoUO0dKrKZOz44g7A8ABv9frvnz+bPDA
         sS5S4ohODb8bzApRaQuoykUbakJpDw44APsA2QM0PLJRI1j2qH9lxqBtT/ZljcT4pQsS
         nXueoAFOyNOAIhgiMSzTPP4gagmFzr9JLLNVgJjG9T8cxukpK/eMrYhImc3ebEvL8e26
         hkag==
X-Forwarded-Encrypted: i=1; AL+hErEHIGG2mEi2/X0kxJizS0PRrO4NbBMy+ZFA3KsHmwoNKA6XSEmjTd7ShJBO6SGVl+7vTYkfjfB5CpYM5ikDDw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8s5FkNzkmU6EPUcAxgdmmEhaFU3fg7tD/f27ZsQ3jhcfeljbJN
	OtDzYINuKLsX28NPOYcnZ3cx4Q3XJexaWDNUjkF0TC2VWUaEcdN+2Mptc2ql7T1PTerk245kSx/
	II8d19Q==
X-Received: from dlec15-n1.prod.google.com ([2002:a05:701b:428f:10b0:1b3:b4d2:9bba])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:7f13:b0:1b5:3417:9bc9
 with SMTP id a92af1059eb24-1b5fe85f1a3mr968755c88.26.1796781757497; Tue, 08
 Dec 2026 18:02:37 -0800 (PST)
Date: Tue,  8 Dec 2026 18:02:19 -0800
In-Reply-To: <20261209020219.509452-1-surenb@google.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261209020219.509452-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209020219.509452-4-surenb@google.com>
Subject: [PATCH v2 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, 
	hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, 
	surenb@google.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

With CONFIG_MEM_ALLOC_PROFILING=y, __show_mem() reports the top memory
allocation tags. __show_mem() can be reached from any context, including
hardirq, NMI and panic, and the locking used for the report is not safe
in all of them:

1. __show_mem() takes mem_alloc_profiling_spinlock with spin_trylock().
   On PREEMPT_RT spinlock_t is based on rtmutex and must not be acquired,
   even with a trylock, from hardirq or NMI context.

2. alloc_tag_top_users() takes alloc_tag_cttype->mod_lock with
   down_read_trylock() and drops it with up_read(). The trylock never
   blocks, but if a writer (module load/unload) queues up in the
   meantime, up_read() has to take the rwsem's wait_lock and wake the
   writer, which takes scheduler locks. From NMI this can deadlock if
   the NMI interrupted a holder of one of those locks, and during panic
   such a holder might have been stopped on another CPU. On PREEMPT_RT,
   __rwbase_read_unlock() additionally uses raw_spin_lock_irq() and
   raw_spin_unlock_irq(), enabling interrupts for a caller which had
   them disabled.

Replace mem_alloc_profiling_spinlock with an atomic flag, which is safe
in every context.

Skip the report instead of trylocking the alloc_tag_cttype->mod_lock
when dropping the lock would not be safe: in NMI, during panic, and on
PREEMPT_RT in hardirq context or with interrupts disabled.

As a result the "Memory allocations" section is no longer printed by
__show_mem() calls made from those contexts. Reports printed on OOM are
not affected, including with panic_on_oom, since dump_header() runs
before panic().

Fixes: 8147bc15b409 ("mm/show_mem: add trylock while printing alloc info")
Fixes: 1438d349d16b ("lib: add memory allocations report in show_mem()")
Closes: https://sashiko.dev/#/bug/linux-852c758c-0935-4ef7-b76a-6a9c8cd55b2a
Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 mm/alloc_tag.c | 30 +++++++++++++++++++++++++++++-
 mm/show_mem.c  | 11 ++++++++---
 2 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
index 7c12053445fe..b04c987f15c4 100644
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@ -6,6 +6,8 @@
 #include <linux/kallsyms.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/panic.h>
+#include <linux/preempt.h>
 #include <linux/compat.h>
 #include <linux/page_ext.h>
 #include <linux/pgalloc_tag.h>
@@ -610,6 +612,31 @@ void alloc_tag_trace_mem_free(const void *ptr, struct alloc_tag *tag,
 }
 EXPORT_SYMBOL(alloc_tag_trace_mem_free);
 
+/*
+ * Trylocking the module list never blocks, but unlocking it can: if a writer
+ * queued up after a successful trylock, up_read() has to take the rwsem's
+ * wait_lock to wake the writer.
+ */
+static bool alloc_tag_can_trylock_module_list(void)
+{
+	/*
+	 * Not safe from NMI (might have interrupted the lock holder).
+	 * Not safe during panic (the lock holder might have been stopped
+	 * on another CPU).
+	 */
+	if (in_nmi() || panic_in_progress())
+		return false;
+
+	/*
+	 * On PREEMPT_RT the unlock slow path uses raw_spin_lock_irq() and
+	 * raw_spin_unlock_irq() which would enable interrupts unconditionally.
+	 */
+	if (IS_ENABLED(CONFIG_PREEMPT_RT) && (in_hardirq() || irqs_disabled()))
+		return false;
+
+	return true;
+}
+
 size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sleep)
 {
 	struct codetag_iterator iter;
@@ -622,7 +649,8 @@ size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sl
 
 	if (can_sleep)
 		codetag_lock_module_list(alloc_tag_cttype);
-	else if (!codetag_trylock_module_list(alloc_tag_cttype))
+	else if (!alloc_tag_can_trylock_module_list() ||
+		 !codetag_trylock_module_list(alloc_tag_cttype))
 		return 0;
 
 	iter = codetag_get_ct_iter(alloc_tag_cttype);
diff --git a/mm/show_mem.c b/mm/show_mem.c
index b938cbcd774a..503c94faa0c0 100644
--- a/mm/show_mem.c
+++ b/mm/show_mem.c
@@ -433,9 +433,14 @@ void __show_mem(unsigned int filter, const nodemask_t *nodemask,
 	printk("%ld pages hwpoisoned\n", atomic_long_read(&num_poisoned_pages));
 #endif
 #ifdef CONFIG_MEM_ALLOC_PROFILING
-	static DEFINE_SPINLOCK(mem_alloc_profiling_spinlock);
+	/*
+	 * Prevents concurrent reports from interleaving. Use an atomic instead
+	 * of a lock to keep it valid in any context, including hardirq, NMI,
+	 * and on PREEMPT_RT.
+	 */
+	static atomic_t mem_alloc_profiling_busy;
 
-	if (spin_trylock(&mem_alloc_profiling_spinlock)) {
+	if (!atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1)) {
 		struct codetag_bytes tags[10];
 		size_t i, nr;
 
@@ -462,7 +467,7 @@ void __show_mem(unsigned int filter, const nodemask_t *nodemask,
 						  ct->lineno, ct->function);
 			}
 		}
-		spin_unlock(&mem_alloc_profiling_spinlock);
+		atomic_set_release(&mem_alloc_profiling_busy, 0);
 	}
 #endif
 }
-- 
2.56.1.987.g2ec0ab4260-goog

