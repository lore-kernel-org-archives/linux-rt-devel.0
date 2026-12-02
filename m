Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178921;
	b=1+gcUZpKoj4IY9eV4gnDdea2wfzukCgdRWy4WcK7RsjD1SckubShkHhBWcVrmLe/LrJY
	 0Hb286ITbpUXz6erPEZFuRsXFERD8Vaog6OEA+qYgf1laSZo6bfHtYgw+YB62RKPSPGI6
	 27QSedDAntiEYm/LgL3ZXSFCCXQclANdDNAfVbntKpDkQ88rkJUoKU7yah+3sqPgZpRJG
	 9Jl+huyYL+dpB8ekEU0/Wl18y1jJWfkxfaGHlSfRMzVQJx406ZqAeFa9gZ1hswQ0LEKiU
	 QEzl852ddHYcbFg7UZpu3/tFwAxC1vqtdVjDCxvg7Rg07MaSnYnmO+Kez9rSEtVEX6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fGFj/1CKw77FDNsA6i4gP/GtNHeQOiJNKuy2lM4LenU=;
	b=321EAOlfqQKH4xEs5I1WdD2nxKviXa26150KxTwp51GgAPec0Fy47VEnZwXNyaRNlEO0
	 2Fr7bwE53cUyNaKDz6TD75fp35UycsicmPY9UEfDvYUQCRociEigPvZfT/42ffemUanAq
	 wlhpxkLCj2y05t637woeaq7fQx7CW+vPxMfutuC8obR1dwrCOOiEuviwZOaOC/9IVBb8V
	 jKwA5HMTI5e8qk8D6/+JzT5W94zs5yJg5sp5nxV0wWyHtf5kjupWIZf1tD7+SK/Qk7NW+
	 VLtqPqFUaNu33Asumc/gU5LI+BpOnOwwU+GWTv8RpGCUoI3RkFRcz3DLkxvtlOXGxMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djnALOjm;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06463606A329
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 02:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06463606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djnALOjm
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso96825285e9.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 18:35:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796178919; x=1796783719; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fGFj/1CKw77FDNsA6i4gP/GtNHeQOiJNKuy2lM4LenU=;
        b=djnALOjmgVOila/v3HndFMtkFwVy3O9UVi4i4VDRf5T4v/OIVBlNL6Z3LpMAwc6DMq
         0XjNQ5CMB8a8MvtTRf8I4Fkomuw+WoZMfj4iHEvDYfa+n9n2r3QxQWG7Ps95iWr51Dp8
         HE2Z9NESA9e+TrsT0P2mBhRFVlvnTrDP479MJuydt0e7/uLp+80NBRQu9Or2+IPfxclE
         pvc7b//+n+pVvy9aGFrOXdzwq3aFjyjkCHShCH3rvFd9unSVwlgoUo4Y1aYwDh5KE5+f
         sik707xWrOPX4M3aq+E0AankECRFoYJA/Wf9y86PEeMErmKYk0oEIxC+PFnPn7QKeXzt
         vQAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796178919; x=1796783719;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGFj/1CKw77FDNsA6i4gP/GtNHeQOiJNKuy2lM4LenU=;
        b=P7hYD9ONHY7oAz+vTxOY1G4KvSMSGjYDmb9ZdMSfZCRVmuletQsUlD15Q2bMMMvgRL
         n3dVhaPFNGYyOGDsLJ1xhnisvlN55ahybeTcxLdP9VaY6lHYRuPEQTr7pbe1mfxPexMM
         RbLL+fpCjN9uc3jeMB2BWwG21LJ1oiicBoiLCbk5LZRWfNsvuoSaE18PYxIKhAoXJtjP
         N6GUxe3XKb+GwWjPK6zeaFQG1YXWgQ+PW0VUZ2Cn2td2wdk/cgKFVlOW/MW3ADMhiDHw
         tbSSAOdAiFrKlCWGkJ70P4FpvngH6UlF65UHGgEJuikG+C9CXAJK8Em2xdTqb+dajFmG
         I4RA==
X-Forwarded-Encrypted: i=1; AL+hErGQI+UG08XwkW13xdPBx7wwaW9Rrl/5qC3Xya/B3tm6fD+MthTXAy5HQWpo/r64hMeBDUMgGtIjmMTjWX1TiA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8bOdjKtTJBVOQWqTI475XR1dUHRhF68QfC1jeLHFUMX7O+Dn4m
	4Tiz1iSFsjZza4B9KaCPB4cvSg6eIcV2+HvMNdN84MTmRj4vNlRBon16
X-Gm-Gg: AZFdTZcGpMgbGg79vWYLoxhMvEtdb9eKXAWVMPb7rsPxVCsNN32/La9KQ2PxMPoZcDA
	zrWMwM4fkC3V1Hr+LMOuUibJbi4Hu0k5QqYls5qEaUvr3JRlcGenHXyTGWPF9qbV4qOobCuPe2R
	jaUNf6XuvS71t3nPRQFwlLXPkoPKFUNv4v88vHJO912u7ybDzxvjQdf9SWDY5jCCkHpn6n3IkMm
	b6pwYo4yMCnflz2ot6bJw/YmE5olaZDrATumrOqaQ8yGReU31hv7MN9rxfSOSxHzcTq8c+Qa6Iq
	hoj7dbOYfAIaO9EJ9jbGnU04zzYZQd3jjlDuRpISLomVIiPPpB5bxqoSk5OYozRcY6nEL8IyRvP
	3M3mLAGUM8Cvbxc/kdi/CA6Y8hTeyNNkuysMw4klh5iS6WRcgZDLflaf05/PH47yvDhQSN8MzSj
	1JK8b+yO5B53/9Y2rZ09xPe6vNFu06kjha/1S14R+yW4NoFRr/tvi4qaGGkKupEfp71rcBjtZRh
	1ARqPGtvzi6aPq7IKlTdolWV06S8zgHu6OZRXVyRB/LtJyuDK9n8dhWqw2NnEti8Bvssk2tPcKn
	F1YmhjrhOPf5fGWC4SqkhuQau5Tsz01VZfqE2nIHxPWBL7lbXtiygXhOZRqnK2VbNfz6IVu6FCx
	JOuVBzoancYXnMk0Z+tLY6u5hz0cr50raM7LzhFG1/l+w8L5XIaOmpZLIeymO/FnrSowPtg+VWd
	gH1gfxmjMTifGI3FSUEmn3QIv00njGnf/R
X-Received: by 2002:a05:600c:45d4:b0:4a2:84c:52f3 with SMTP id 5b1f17b1804b1-4bb8880988cmr796949525e9.6.1796178919367;
        Tue, 01 Dec 2026 18:35:19 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-a5c9-8d01-34fb-c870-a93e-3922.310.pool.telefonica.de. [2a02:3100:a5c9:8d01:34fb:c870:a93e:3922])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm1056804345e9.2.2026.12.01.18.35.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 18:35:18 -0800 (PST)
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
Subject: [RFC PATCH v3 0/2] bpf, mm: Avoid allocator deadlocks on PREEMPT_RT
Date: Wed,  2 Dec 2026 03:35:04 +0100
Message-Id: <20261202023506.35176-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

On PREEMPT_RT, a BPF program on sched_waking that creates task storage
can hang the machine. 

kmalloc_nolock() runs in try_to_wake_up(p) with p->pi_lock held and IRQs
off, and trylocks rtmutex-based slab locks. Unlocking one can wake p
and re-enter try_to_wake_up(p), deadlocking on p->pi_lock (confirmed in
GDB). Patch 2 has the details.

v1 restored v6.19's !preemptible() check in kmalloc_nolock(). Alexei
pointed out that this broke BPF arena on RT, which allocated range-tree
nodes (and a fallback page on fault) under arena->spinlock. v2 tried to
make rtmutex trylocks usable from there instead. Following Sebastian's
feedback, that approach is dropped.

This version moves the arena allocations and range-node frees outside
arena->spinlock first (patch 1), then restricts can_spin_trylock() to
preemptible context on PREEMPT_RT (patch 2). A held raw spinlock implies
!preemptible(), so the check does not need to identify specific caller
locks. This is deliberately a conservative RT-only guard rather than an
attempt to classify tracepoint contexts; non-RT is unchanged.

On PREEMPT_RT, the nolock allocation helpers now return NULL when called
with preemption or IRQs disabled. This restores the earlier RT
restriction for kmalloc_nolock() and extends it to alloc_pages_nolock()
(whose zone and PCP locks are also rtmutex-backed on RT);
free_pages_nolock() falls back to its deferred list. Sleepable arena
use, arena faults and preemptible BPF programs keep working. New
task-storage allocations from sched_waking and kprobes fail on RT, as do
arena allocations (and reservations, returning -ENOMEM) under an outer
bpf_spin_lock.

Patch 2 depends on patch 1 so arena does not break on RT. Both should
be applied in order, ideally through the same tree with subsystem acks.

Open questions:

 - Is !preemptible() in can_spin_trylock() on RT an acceptable tradeoff?

 - Non-sleepable bpf_arena_free_pages() under a bpf_spin_lock on RT now
   always fails to allocate the deferred-free span, retaining the pages
   until map destruction. Hardirq and NMI callers already behave this
   way, but because bpf_arena_free_pages() returns void, callers cannot
   detect or retry it. What would be the preferred way to preserve
   deferred freeing from these contexts?

 - kfree_nolock() on RT still trylocks the sheaves and memcg stock locks
   in non-preemptible context. This is outside the scope of the
   allocation-side fix here; would Harry's recent kmalloc_nolock()
   series be a suitable basis for addressing it separately?

Tested on x86-64 QEMU/KVM (4 vCPUs, v7.4-rc5):

 - RT + lockdep, sched_waking: circular lockdep splats in 2/2 unpatched
   v7.4-rc5 boots; none in 4 patched boots (2 targeted, 2 with the v1
   reproducer). No task-storage allocations succeeded on RT, as
   expected.
 - RT without lockdep, sched_waking + kmalloc-cg-192 churn (40 s): 0/16
   hangs on patched v7.4-rc5 (unpatched v7.4-rc3 hung 3/21 KVM and 1/12
   TCG).
 - Arena test (alloc, free, reserve, faults; single-thread and 4-thread
   adjacent ranges): passes on RT (4 prod, 2 lockdep) and !RT + lockdep
   (2 runs).
 - !RT + lockdep, sched_waking: 2/2 clean, every allocation succeeds.
 - Both commits build cleanly on their own with W=1 (RT lockdep, RT prod
   and !RT lockdep).

Assisted by an LLM.

v1: https://lore.kernel.org/r/20260919171443.90512-1-kmehltretter@gmail.com/
v2: https://lore.kernel.org/r/20261005070625.8871-1-kmehltretter@gmail.com/
pi_lock thread: https://lore.kernel.org/r/awbvek-HS3OJYJGF@thinkstation/
Harry's kmalloc_nolock series: https://lore.kernel.org/r/20261115-kmalloc-nolock-fixes-v3-0-9034dd4ecaab@kernel.org/

Karl Mehltretter (2):
  bpf: Move arena allocations and frees outside arena->spinlock
  mm: restrict can_spin_trylock() to preemptible context on PREEMPT_RT

 kernel/bpf/arena.c      | 129 +++++++++++++++++++++++++---------------
 kernel/bpf/range_tree.c |  80 ++++++++++++++++++-------
 kernel/bpf/range_tree.h |  15 ++++-
 mm/internal.h           |  10 +++-
 4 files changed, 159 insertions(+), 75 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.5 (Apple Git-154)

