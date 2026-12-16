Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395119;
	b=nnx+CsTL06RQDJz+hnDmg+zXfSK4o4F6ArSIUNAXJ5qBXbsS0K2KFX2Aq35yj7+9LrI1
	 PdVgx6zpD8dzRUb3E9veQf99iaN/AYXDU5F8eJc7i1CdSQL7in57uowruOVVSDim4FqnE
	 tTvHxSphX46Zd0ZLPlV9C7Naf1ELR+CBHvQAfJkSEztdndRj/mcsGq1pwWl/Ioc6cd+kZ
	 Hf3deGKfGpId4iGS5vTJ68oHHxcaCNcMQKBttlcn+AxRPgUnw5OY3SvoCwTj69ZQVDgWJ
	 K8FrK9PqwPZXjKsFwX43FdT0WhfjHuX1Iso0ZQSrB5vkKbJR+QadqEcKjHts+bEiUXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7+SzUDjiCPK5nHwoR8YrSD7Bl9eF7GNZZMX5LWh8xV0=;
	b=4rVAZQARZ8i/Zu/Odqb5vKGU1jFNOmkn/1RfJ3lthQsOFz5lOGLnUvDJAnELvx1xct8p
	 c3UgeUq/sYWk8kkyjrAG12Hgp/uoOnSbnqU2Ypa+k7Ykr6P20GUwlRObT/49JDwvxH+Vr
	 T2+bTvS24IKu3NHxQQgDfiIdgBi0Aq4pncGkqZ3774WkdXfnU1C3jIHDZPL9uyxj+n6ad
	 7z4PMpEDZRRA1m8JArAUSV/o3MxolTwjSPMySN/Y7OkUt9RDqmOAYfCOv16+o77dYQjTM
	 QoB2WBS4fpwQxPhtLivwUPpkZ4c3h7EaVwFd+ObaK3qnsqCU2aPMj6spf34bDmAfPXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uq4t9U8g;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DD9606A31D
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 04:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8DD9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uq4t9U8g
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1b5850629so823521a12.1
        for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 20:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395118; x=1797999918; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7+SzUDjiCPK5nHwoR8YrSD7Bl9eF7GNZZMX5LWh8xV0=;
        b=uq4t9U8gNp8CuVIA0+VVEYLMJ89aO/YG2ZFHtoX93h6Z08I0ZGrGbLGtCvyeFEFf8e
         GnesWfko4+9FUYnFwAr/lMzayT+e6pi6Pt+LHk1+9EjDgwrZ4alBnbMeLUHZqs2bC3W5
         ViehP3UMifs/oILI8g8lB+fJVrsROtjOTA4PHgjzUynPvzSltW3+sTR2Pt9Yp2kjf96y
         amCLPFacHEnUndE0XmsG8gPaMM34fRaRNdWkIOZ0icK5jJ9mDWl959ck2e1ZZGG8V08d
         a834/GlM4RhTVNhE4ABPnJOrTIvcRQmsZKpyMKeYV7OZv7t69hV58/RZVLIYHPzRxbna
         bTHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395118; x=1797999918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7+SzUDjiCPK5nHwoR8YrSD7Bl9eF7GNZZMX5LWh8xV0=;
        b=YIRS8tzI3LYXtXbsiZIIl8//SkhGmiocwIwarTNQShjORo86ACoEdOYvnrcF1v/vHP
         GAjNxOO0V82A3ST3BgoHuGX3p5J5YZCCuX9dd1zIU/gB7JvDaADn4ByEaaZMGptZrZfa
         bXQ9qKzM4nMWgnhDLICQH19Gswx+JIW6Y1TEx2ng90skPtC3ePxHkUOOASVJjgBsWjWO
         8b/nQZM0QMOYZjyTnxfoVfa2IUziED7MrQaAuD3QUjUUOPRvaz9Pcws5BtZDXWQt0eNc
         nC3JmGhXJgrQ2JW5hiRTWQ5azAU0DpeMqEZDcErx49qAMp5EdMmSHWRrDyL53mnUnhGa
         w2Xg==
X-Forwarded-Encrypted: i=1; AL+hErEa8nEi4xuZ8499BblanAC2SL0oX+W2wcZPIxrvC97g6Iy3UK3nddAk1W6uT+kMrmOVLe2QGLIN6r5OvIVreg==@lists.linux.dev
X-Gm-Message-State: AB4q+uH5hmVy5JgGibggxKIpWN/w2xY8/RWBSIXawnULOcdJ07JF9Ysi
	m5YVaLnaUxgqG1CPrCXwffjNn195sjw6SZENCgODA2eL/rVe3pFY+lau
X-Gm-Gg: AZFdTZfoBdvNdpCDffeUIug7TGeum8qjMyEM8poPAefSRc7NxlwtrOj7EfcK1fRaGT9
	CL6J3BMY+ZzSrJgIyeRwimwvBFeTOgRcwzidTLtd+sOeyk84b7sMVXtATTakG4CjyRtOjJwmAdv
	UQdAN6DcXF6QeVh0dYosjgdA14BzCHEBYhESlJzzb8kr2hP1/dvQzrvQFL+zu7+dDGjzDEeWEYe
	lQW374usHvtrB/STy2SO5/+1v2fjelbL1G/WwtHL/AOMrUKFx+ijIWDtzSqBsHCKh8+OInt9HxO
	hFVXTZ37O++BCXHGjbI6Jy3qqF2k/FuaLh+Vd/ux18dmKF8GCgHJGy4wnftCpkPnf0b/Al+kK+h
	pH79uZqO2TqTcCULmD7ndmSybHPgwvFXD9rD3RT8AJhTCX7JC32CdfjZfLoUhEfijZEZKGTuBJi
	sbc05aF7/ehKGT4xPfzHpE3N4ASbQS5Yxz9K2o64HUvU+hUtWzX/8c0VetaaAe5Dj9/p1IqSIBV
	tHsypcoKNhoIYbegr6iKUI9v9ggREchtFSlwM4rVI9Yl6mt4ZVSjx68vN+CIRX5i5EEqiUnc6cG
	dIhTTfkgRMNT/GsO+jFhbil6FIiwo5/1q6zJ2lQdKTqCKjuAq/Viiub/spBqIy0=
X-Received: by 2002:a05:6a00:1808:b0:8e3:ea71:84d0 with SMTP id d2e1a72fcca58-8f09d9bec48mr963513b3a.0.1797395117785;
        Tue, 15 Dec 2026 20:25:17 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c03asm3741724b3a.6.2026.12.15.20.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:25:17 -0800 (PST)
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
Subject: [PATCH v3 3/3] mm/mlock: wait for migration entries during the mlock walk
Date: Wed, 16 Dec 2026 12:24:30 +0800
Message-ID: <20261216042430.3383748-2-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216041725.3378564-1-chenwandun1@gmail.com>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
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

Compaction can install migration entries before mlock marks a VMA locked.
For mlock(), the subsequent __mm_populate() can fault in the pages and
wait for migration to complete. However, for mlock2() with MLOCK_ONFAULT
or mlockall() with MCL_ONFAULT, populate_vma_page_range() skips
VM_LOCKONFAULT VMAs. As a result, the syscall can return while migration
is still in progress.

A subsequent access to these pages may have to wait for migration to
complete without priority inheritance, causing latency spikes on RT
kernels.

Fix this by waiting for migration entries during the mlock walk when
compact_unevictable_allowed is set to 0.

Suggested-by: Vlastimil Babka <vbabka@suse.cz>
Link: https://lore.kernel.org/lkml/c8793c0f-7156-4cb7-9e6e-7909397e2fff@kernel.org
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
---
 include/linux/leafops.h | 11 +++++++++++
 mm/mlock.c              | 32 +++++++++++++++++++++++++-------
 2 files changed, 36 insertions(+), 7 deletions(-)

diff --git a/include/linux/leafops.h b/include/linux/leafops.h
index 4c1476ae3234..2f91c0ec695d 100644
--- a/include/linux/leafops.h
+++ b/include/linux/leafops.h
@@ -626,6 +626,17 @@ static inline bool pmd_is_migration_entry(pmd_t pmd)
 	return softleaf_is_migration(softleaf_from_pmd(pmd));
 }
 
+/**
+ * pte_is_migration_entry() - Does this PTE entry encode a migration entry?
+ * @pte: PTE entry.
+ *
+ * Returns: true if the PTE encodes a migration entry, otherwise false.
+ */
+static inline bool pte_is_migration_entry(pte_t pte)
+{
+	return softleaf_is_migration(softleaf_from_pte(pte));
+}
+
 /**
  * softleaf_is_valid_pmd_entry() - Is the specified softleaf entry obtained from
  * a PMD one that we support at PMD level?
diff --git a/mm/mlock.c b/mm/mlock.c
index 1c70a7829394..83f93ec5ec18 100644
--- a/mm/mlock.c
+++ b/mm/mlock.c
@@ -25,6 +25,7 @@
 #include <linux/memcontrol.h>
 #include <linux/mm_inline.h>
 #include <linux/secretmem.h>
+#include <linux/leafops.h>
 
 #include "internal.h"
 
@@ -341,6 +342,7 @@ static int mlock_pte_range(pmd_t *pmd, unsigned long addr,
 {
 	struct vm_area_struct *vma = walk->vma;
 	const bool lock = walk->private;
+	const bool wait_migration = lock && !compaction_allow_unevictable();
 	spinlock_t *ptl;
 	pte_t *start_pte, *pte;
 	pte_t ptent;
@@ -348,13 +350,22 @@ static int mlock_pte_range(pmd_t *pmd, unsigned long addr,
 	unsigned int step = 1;
 	unsigned long start = addr;
 
+retry:
 	ptl = pmd_trans_huge_lock(pmd, vma);
 	if (ptl) {
-		if (!pmd_present(*pmd))
+		const pmd_t pmdval = pmdp_get(pmd);
+
+		if (!pmd_present(pmdval)) {
+			if (wait_migration && pmd_is_migration_entry(pmdval)) {
+				spin_unlock(ptl);
+				pmd_migration_entry_wait(vma->vm_mm, pmd);
+				goto retry;
+			}
 			goto out;
-		if (is_huge_zero_pmd(*pmd))
+		}
+		if (is_huge_zero_pmd(pmdval))
 			goto out;
-		folio = pmd_folio(*pmd);
+		folio = pmd_folio(pmdval);
 		if (folio_is_zone_device(folio))
 			goto out;
 		if (lock)
@@ -366,14 +377,21 @@ static int mlock_pte_range(pmd_t *pmd, unsigned long addr,
 
 	start_pte = pte_offset_map_lock(vma->vm_mm, pmd, addr, &ptl);
 	if (!start_pte) {
-		walk->action = ACTION_AGAIN;
-		return 0;
+		if (pmd_none(pmdp_get_lockless(pmd)))
+			return 0;
+		goto retry;
 	}
 
 	for (pte = start_pte; addr != end; pte++, addr += PAGE_SIZE) {
 		ptent = ptep_get(pte);
-		if (!pte_present(ptent))
-			continue;
+		if (!pte_present(ptent)) {
+			if (!wait_migration ||
+			    !pte_is_migration_entry(ptent))
+				continue;
+			pte_unmap_unlock(start_pte, ptl);
+			migration_entry_wait(vma->vm_mm, pmd, addr);
+			goto retry;
+		}
 		folio = vm_normal_folio(vma, addr, ptent);
 		if (!folio || folio_is_zone_device(folio))
 			continue;
-- 
2.43.0

