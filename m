Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179170;
	b=Sl35CqOcgFT5irU6+ahozJkdrPMZiHbbroCoJUVQFxzzMfDonhIOjHG/SDLlXsdiRS6W
	 AzRejKDJb8zzKKUv/DptHCOtfPSsUI93Vo6nPIM0cedM1kvHVzfaw3QtiZEp08PeqOO0K
	 d2iJBQPS4/oa6aSOMzJkAsEzIx5pgvpuL1+wNqBC+rsdSm+RLeEMKVQs5F4W6PaxC/tCm
	 Zuj+yFde9fPTJSNtOu8UfSfLUd6qmLSXCLgCUXUdFo40upq7uqIxtUabaBOFIs/kiPiVU
	 hGFK9i5r42TrOS3QIqk1af3UmWrHh01ZZQYnxvB8APz8QpAcpbKITAD4BNGAl1s2CdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dijhMtXFbapII1/GN4KXtAs5U3utgmr+jiMqilBHRlQ=;
	b=gsnsPBhqAIDkO/9/ibmpZHKEfDX8vu54RgGx2qHI8N95wiBtcsX8c4s/9E8iu5Agoa5m
	 TwBNI7ex0FgECbUiTMpIry+PXMFA5CCizGvg2L/VLB1YQreWoeMd1zUvgOxloAhpcZlIO
	 gG3ZUN79D/+qkjiijcHCgi77Zcel4TYcQowgBFtdgF0pK9oMafsl4ysjoPIQNR1bBCwxT
	 Y3QoJ0c5SD9HScSXmM46vQrlv+Tkix0jiYEPC3bgAmNydB4nz2Q0OjisH31ZeJkJIocpv
	 uYuAlXIfait+rX7twbMHHA7dLllQfE53rlGlsuPHR4M39ITuOyePCiEIScMz1WLI3GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUAHjltG;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1948606A6B2
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 02:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1948606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUAHjltG
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so73749135e9.1
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 18:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796179167; x=1796783967; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dijhMtXFbapII1/GN4KXtAs5U3utgmr+jiMqilBHRlQ=;
        b=xUAHjltGyXYfKFJzbaV3bd1e2MPaA+HHUUOa3nynDoRwd4eel/HxXeTju07LnfM7sM
         E6O2MtdBOC1aaotpovnsXOl18wYYwTt/l4hStabsAppAbACbTZzDwPBT5SZWGa7p27vr
         HhvL7thvOHyBhx3+nfH4mCr3E1wIOi/9WhK41QpsMariPDAHFINJXWrwzbk7oZ0jOSsE
         r/b6gEsWgLK72siK4pfOcDzX+8w1q0pR7tUvvuUfGgFJTLuZeB60r33x4btjBqA8GsY+
         hoFItV0XtW7ooPnqmC+RAcIKwsV14ZdDCYSyP+zeGDjTpAIkcXqh2ouInW11fqAjS9pf
         rYCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179167; x=1796783967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dijhMtXFbapII1/GN4KXtAs5U3utgmr+jiMqilBHRlQ=;
        b=tRa2TiOEDOvGmh1CpOr2xA56mR3nj5ocy9rGY241Gb8ZqRNO2zL3rgOi4yddPFeLM+
         5yivZV3gK9ZO8d7D7DFLW/+I7CLaIhklPeSXLo+94PEOZMBVJIGrV8j3bliiN88jDXUa
         JEn+E7+CIrLIFFNaXQZ5qNbpkMt1FS3mUijsj+L3GNatvRuyziarZUlFV41CDx6NB9D+
         qWapOGSxeR8ogPwCr87T0CztoyYArqzEnKr49Ap6sLkrt21m3u8hIw+PFC8OLl6N0GBZ
         mkKeoNRmYNfEfAO2rMrySWPIyhmC9rxui3FIIf5RirOE6fTv5Ku9jYBKEceI+FIyOit+
         LSPQ==
X-Forwarded-Encrypted: i=1; AL+hErFwEV06slgm0vH0lk+HN/0/EYfnvC6it0nK8rrNsJY5kCitm8TIf/j20yXAegwxsFb0BTcFXgusfgRzEeYbTA==@lists.linux.dev
X-Gm-Message-State: APuU4Z80mb5Pb16Z40yvMfsG6aqjSb0PBayyTNUN+tklWyHbhfRXkJDt
	muXv0TVoWTGckF2zxo5gxN5mFVr2qh9TiecY3vYsJqaJy671CoZpavYy
X-Gm-Gg: AZFdTZdfmPxp5XCZFo2mGa//dJJOM8v8zkunaNLFfUs3353bfhPredK0lUAOvgIR/3c
	SuvWpm7ZjC5hlPof6eZHs5RiZaH9DaAMOot3xN06L323je9AvHanHMHyp/LARDl04SlSDBsLzF/
	xxwibRqe3KguhWPVJY5Ph2EhZZCZ7w540dVUVox+OZVkzysF24o8wBLZqqNCcqfb2xmE/VfwyYy
	b4GMzBivlNz94ga9PTDAmUA01VjrtQEbpkKlbUlLaMcABW9xFJ23kW94KKWbPW+PtZM1O8wMA+W
	qwXWKTTOrYL5hARJ+GCpquSC184NAJFyW9ujomW31Bv0NOVC8v6xrRBGVV7oTXtZj/Lx0EJPZb6
	229SqJLABx8bc/eO5+swSrREtSEKgz5NRXoPbiNdFMgrewd4XRqkuSjNP/0TjCVvuTr5QGwePaZ
	u0Zx73RsqzTK/bS0K6BYYhd3AcLIPaUWEo4lN5ppLSx8fvr9mTJqqcIyi9liMjQ+VCke5W5F7Qb
	vdPJfBhkMjN4WuoENPHxngrjzKmqprD1ICeQo1kJ434OfVNAsL383CPNQQZ5QPL4rJfkRm/AXKR
	dcLpr1+TaNviCz0TfpbzYMa2vyu8KTfwRkQpfKa+y1dkBXWCNo/4QADqm2wGbWX1E5f9pM+E+d4
	Vj4GDWvc7bx+WJaX29x6N4PEBQUOo28lu7MixEZ8dskzbQfqxNH/kdtzGvCHYxKNpv6HLIuevWc
	uOyjrjzZhM/cefx3CWced35P6Q3zapFIqdWcNYGdxn4hRfQGUVyeViwQ==
X-Received: by 2002:a05:600c:4e48:b0:4bb:c507:3d74 with SMTP id 5b1f17b1804b1-4bbc5073e19mr141565975e9.30.1796179167138;
        Tue, 01 Dec 2026 18:39:27 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-a5c9-8d01-34fb-c870-a93e-3922.310.pool.telefonica.de. [2a02:3100:a5c9:8d01:34fb:c870:a93e:3922])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm1056804345e9.2.2026.12.01.18.39.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 18:39:26 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Alexei Starovoitov <ast@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Amery Hung <ameryhung@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Swaraj Gaikwad <swarajgaikwad1925@gmail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v3 2/2] mm: restrict can_spin_trylock() to preemptible context on PREEMPT_RT
Date: Wed,  2 Dec 2026 03:35:06 +0100
Message-Id: <20261202023506.35176-3-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261202023506.35176-1-kmehltretter@gmail.com>
References: <20261202023506.35176-1-kmehltretter@gmail.com>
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

A BPF program on the sched_waking tracepoint runs in try_to_wake_up()
with p->pi_lock held and IRQs disabled. bpf_task_storage_get() with
BPF_LOCAL_STORAGE_GET_F_CREATE calls kmalloc_nolock() from there. On
PREEMPT_RT can_spin_trylock() rejects only hardirq and NMI context, so
the allocation goes on to trylock the per-CPU sheaves lock and
n->list_lock. Both are rtmutex-based on PREEMPT_RT:

 - rt_spin_trylock() takes the rtmutex wait_lock under p->pi_lock. A
   task that blocks on the same lock holds wait_lock and takes a
   pi_lock in try_to_take_rt_mutex(). Lockdep reports this circular
   dependency on the first event.

 - If a waiter queued up after the trylock succeeded, rt_spin_unlock()
   wakes it. That waiter can be p:

     try_to_wake_up(p)              raw_spin_lock_irqsave(&p->pi_lock)
       bpf_task_storage_get()
         kmalloc_nolock()
           get_from_partial_node()
             spin_unlock_irqrestore(&n->list_lock)
               rt_mutex_slowunlock()
                 try_to_wake_up(p)  raw_spin_lock_irqsave(&p->pi_lock)

   The CPU spins with IRQs disabled on a lock that it holds. The other
   CPUs then hang in TLB shootdowns that wait for it.

Commit 99a3e3a1cfc9 ("slab: fix kmalloc_nolock() context check for
PREEMPT_RT") made kmalloc_nolock() refuse non-preemptible context on
PREEMPT_RT. Commit 073d5f156292 ("slab: simplify kmalloc_nolock()")
relaxed this to hardirq and NMI again. The check is now in
can_spin_trylock().

The allocator cannot know which locks its caller holds. A held raw
spinlock implies !preemptible(), so allow preemptible context only. This
restores the earlier RT restriction for kmalloc_nolock() and extends it
to alloc_pages_nolock(), whose zone and per-CPU page locks are
rtmutex-based on PREEMPT_RT as well. free_pages_nolock() falls back to
its deferred list in those contexts.

BPF programs on PREEMPT_RT normally run preemptible with migration
disabled, and they keep allocating. Programs that run with preemption or
IRQs disabled, such as kprobe programs, programs on sched_waking or
programs holding a bpf_spin_lock, now get NULL, as hardirq and NMI
callers already do.

This patch depends on "bpf: Move arena allocations and frees outside
arena->spinlock" to avoid breaking BPF arena allocations and faults on
PREEMPT_RT; both patches must be applied in order, including in any
stable backport.

Fixes: 073d5f156292 ("slab: simplify kmalloc_nolock()")
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
---
 mm/internal.h | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/mm/internal.h b/mm/internal.h
index 96cb55d7816..aacd8ab962b 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1676,10 +1676,14 @@ static inline bool can_spin_trylock(void)
 	 * confuse PI logic, so return immediately if called from hard IRQ or
 	 * NMI.
 	 *
-	 * Note, irqs_disabled() case is ok. spin_trylock() can be called
-	 * from raw_spin_lock_irqsave region.
+	 * Task context with a raw spinlock held is not safe either. The
+	 * caller may hold a pi_lock, like a BPF program on a tracepoint in
+	 * try_to_wake_up(). rt_spin_trylock() takes the rtmutex wait_lock
+	 * and can take a pi_lock under it. rt_spin_unlock() wakes a waiter
+	 * if there is one, which takes a pi_lock again. The locks held by
+	 * the caller are not known here, so allow preemptible context only.
 	 */
-	if (IS_ENABLED(CONFIG_PREEMPT_RT) && (in_nmi() || in_hardirq()))
+	if (IS_ENABLED(CONFIG_PREEMPT_RT) && !preemptible())
 		return false;
 
 	/* On UP, spin_trylock() always succeeds even when it is locked */
-- 
2.39.5 (Apple Git-154)

