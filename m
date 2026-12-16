Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394668;
	b=42ajjL6tbq5iyaZ1fkcm7KFXEvilP42nca3XmH4h+1D5J8ozq7JjhoAiWTHIsQQjy8kB
	 urZw90RnP3yDQNnlYKuK3ds24ZCMaTaN3YqbKEgZ4QKLEgD9GPCBOVyXjr+wHWQxg9ps8
	 HpKY6QvYsGzN4zGbl//bbGsk2EQpIyc4ImslGXLzXFiWYK4FyWUrCfI/5oqJO812sgbk3
	 DrPH1mdQv0kcpHuwJUQPNV3VeEopFF96x7+0m1ZGM1Jf02yyK7XrgrSx0CDv0JOPEx26l
	 cV5/FhQn149RlG9Cghk2iNBKueexk9ILehtVyTWlv1JSBKDgz/Fwd++soreYqgk3Qpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/ZncG9HxzQD1f8Sxzl8mKyLRfwAtOQKxhepV/fdEgmI=;
	b=UD7Vl5di0hlQU9fIgcpQymGMnlzceDHbz9TFROJnMKkJ7YSBc/Wpw86rxvhM3f018Ev3
	 Hlrcunqup4smL+YidBtlL4AIW4AHYOuu5Xby5phDMJP6hZuVfewnUDeHICCke6y8d60gr
	 0i9VSmuo7J2NHHMSGCoGbPWaMV6J89r0P8cgMUKsRvP3m9WiZoYkSqHFRbQcm6yVzQYRf
	 Xo2wq+U7/Aj7KswtkmAGPBU3ikcIFt1YUZD8g0XRM8rTuwWzC3xcEvrnmdk6K3MSbW2lu
	 OtziYB3t1BADRIKmPfvGi0t3v6Bf9cAiQ2e+VzJcfr6kkGbWyt3A7Vmn2AMbqQ/vuuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uguuX4gW;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C94606A31D
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 04:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84C94606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uguuX4gW
Received: by mail-pj2-f1.google.com with SMTP id 98e67ed59e1d1-3b83df6aef6so760735a91.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 20:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797394668; x=1797999468; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ZncG9HxzQD1f8Sxzl8mKyLRfwAtOQKxhepV/fdEgmI=;
        b=uguuX4gWDwO8/WBzmFOjI1cf9yQ8Uvgw0A73ySglT/Bu5lS7+lmmVQIR7CCpSImcYB
         LsNB3dQ3HYeB34xnc8bEm51TBbwgAffuap4LK+ulfd4gCFcdLsnpztrw56Ad5+Gnebs5
         QF3ykE3O/Y7d3FTxqIRNaLlVsUlICE9qTt+T0pGsIXpoNQGzaH0Xq1IxrOJJWsxuUrXr
         toQCRCIzRDJKpT61aX3DtQrWMT/Lf0NxuPlHfOxKcY6dmvLoD1wlwB0m3aytz9/hY9Zi
         NNyAPROmsIzPtmL94XLwWKr+vHsFr1v1uHDbg4Y4xLsHUYGvl1/mJiKSQgx37pirAe1Q
         bvVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797394668; x=1797999468;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ZncG9HxzQD1f8Sxzl8mKyLRfwAtOQKxhepV/fdEgmI=;
        b=2PAQrB0LT60giSaJMt7Z2N0ATWP072GKTGrAAYwiUpFu+3vLpS9icYsU/+o+z+fzb5
         KT80tlbm4Ym62B4aT8JgTPdluZPp12x86j8L3bYpZnOX0sRt8z+vgoSKntnoEvwiNsuB
         QUBDqFGNimtbrgzhxOUpkG5eCR+L2nTGGlecgEqcQeBggyiuo79mT2Hr4dsV/A+ymhht
         gcW5fStEq3jbq1h1IeTMb5JXmfUtS3ozw5Lin2CJvnBXwowPxAB/D3dF++jKbGRzIxDX
         lK7ZxSEks8Yhg+o17+ym4G+19JGxwFlFFd8EV1LJU9A2LyezUfTjPuD+aMhyJGH0XdTm
         L09g==
X-Forwarded-Encrypted: i=1; AL+hErGnE7RhMBDvo7/NtyVGIsCvSpijtALXLcU7C5aXK9kXB19gxCJtAsnqCQ0e4M7acZ3sfgWjYHTamQy+bau3jg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGQyoqNEa5eEsb3mN2mt8czh+uhl61cTHeRUwjJo+1oifXcx3Qq
	hReNWWfX3qh2m8agYItaFAJKzJang+z5Nn1LEN22hQL/99mTj+JvG9G8
X-Gm-Gg: AZFdTZcDQCQ/RpeWLBdLbmBptbZAg2IzzG8R63c4ifZSnPnjSJ+XFWZdItImFVRRki/
	eoHdDpaFfaU5MZWYpwGiMUYMdEI83V2THP2tPcW6Yc3i8iaXcfW4huXQ2Vsu4SCqKuohvvYQaDk
	3KD/rZpTKl5KeutyC2z4R8ySfTXt371tVQAgSOsrbKiScoKd5Zjb4ziyiroj6rrBLF/NfwvVDMS
	oscxCghosfrrowm1xKZunRVzP16bqQ3b7W5ix+j6DM9QL0fqYM2tBTkL46gwN98dhQ1ENzlTeI6
	/w69SFoFGXWalNHbtfKk0qrX2FE3q7SCdGDmolFgNrjSTQx+9j2NexUDjRzH//bAm9uPbNpHK8V
	ocRsYyUFTJkX8ECxGwMHkjHDvvmjxg1sv9ZvslfJRfxEL9Z1fk07vgHl2tqZkd8/55tbBenrlWJ
	Nf94B8KmekXaqzVvIBtxrvWaeW69dfm5X9jPAdRAWp7Y4u1GDRvneua/cJyJv/zpuhLrz1/+9fs
	YRnzqiWbE1A40XGkhzck+6m7nKoBcdfnhgo79rnSfXijc46JF/43X3WtsLrylmeSQcYzZohMLoA
	lxpdAnJ5+xRK8+fvfxiuwmGprnIdMxTQgWA4Wpu81TkciqyffyfRDz3IsAsvxz8=
X-Received: by 2002:a17:90b:3985:b0:3b4:fa58:73d4 with SMTP id 98e67ed59e1d1-3b94ca46a63mr670346a91.50.1797394667683;
        Tue, 15 Dec 2026 20:17:47 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e36sm7146489a91.4.2026.12.15.20.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:17:46 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: david@kernel.org,
	vbabka@kernel.org,
	rostedt@goodmis.org,
	hannes@cmpxchg.org,
	akpm@linux-foundation.org,
	ljs@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	hughd@google.com,
	Alexander.Krabler@kuka.com
Cc: liam@infradead.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	surenb@google.com,
	brendan.jackman@linux.dev,
	ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	apopple@nvidia.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	riel@surriel.com,
	harry@kernel.org,
	lance.yang@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked memory
Date: Wed, 16 Dec 2026 12:17:22 +0800
Message-ID: <20261216041725.3378564-1-chenwandun1@gmail.com>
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

From: Wandun Chen <chenwandun@lixiang.com>

Real-time applications mlock memory to avoid page faults. If compaction
installs a migration entry in a locked VMA, a task accessing the page
can still fault and wait for migration without priority inheritance.
Alexander Krabler reported stalls of up to 1.1 ms during compaction on
PREEMPT_RT [1].

Even with compact_unevictable_allowed=0 (the default on PREEMPT_RT),
compaction can still install migration entries in locked VMAs and
cause latency spikes on RT kernels. This can happen in the following
cases.

1. The mlock LRU batch sets PG_unevictable after PG_mlocked. Isolation,                                                                                                                  
   which checks only PG_unevictable, can select a folio in that window. 
2. Even if compaction also checks PG_mlocked at isolation time, mlock can
   still set it after the folio has been isolated.
3. A partial munlock() can clear PG_mlocked on a large folio while some
   pages remain mapped in a locked VMA.

The series is organized as follows:
Patch 1: adds a per-task context so the migration code can detect
         when the current task is running compaction.

Patch 2: makes compaction skip mlocked folios and check for locked
         VMAs under the page table lock before installing migration
	 entries.

Patch 3: makes the mlock walk wait for migration entries it encounters
         when compact_unevictable_allowed is 0.

v2 -> v3:
1. Rework the first two patches, drop the tracepoint and defer CMA [2].
2. Retry the mlock walk at the same address to avoid double counting.
3. Drop the Fixes tags. The issues addressed by this series are
   longstanding and cannot be attributed to a single commit.
4. Rebase on mm/core.git for-next

Follow-up work
1. Address CMA migration of mlocked pages in a separate series.
2. Avoid unnecessary migration retries when compaction encounters a locked
   vma.

[1] https://lore.kernel.org/all/DU0PR01MB10385345F7153F334100981888259A@DU0PR01MB10385.eurprd01.prod.exchangelabs.com/
[2] https://lore.kernel.org/lkml/20260707125925.3725177-5-chenwandun1@gmail.com/

v2: https://lore.kernel.org/lkml/20260707125925.3725177-1-chenwandun1@gmail.com/

Wandun Chen (3):
  mm/compaction: prepare a per-task context to detect compaction
  mm/migrate: skip mlocked folios during compaction migration
  mm/mlock: wait for migration entries during the mlock walk

 include/linux/leafops.h | 11 ++++++++
 include/linux/sched.h   |  4 +--
 kernel/sched/core.c     |  2 +-
 mm/compaction.c         | 16 ++++++++++--
 mm/internal.h           | 58 ++++++++++++++++++++++++++++++++++++-----
 mm/migrate.c            | 14 ++++++++--
 mm/mlock.c              | 32 ++++++++++++++++++-----
 mm/page_alloc.c         | 13 ++++++---
 mm/rmap.c               |  7 +++++
 9 files changed, 132 insertions(+), 25 deletions(-)

-- 
2.43.0

