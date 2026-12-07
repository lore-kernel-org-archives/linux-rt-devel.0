Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673548;
	b=xA8sofzr1z8Av36POPQE+Bs1U+mBQicg1UnhFP2GU5P4B56xdZnlOSnzDpfY5uTdJCcO
	 HDwvt9asfdY5LPDxbPv+ChY6Qklv2Y4drewpOp74Ort4X3Ub6Xe0FILlw6xIV6hsOI6qr
	 t0J7FkNlZQdUpadPU5YaJFk55zVCgFOlqSF56QA1BkFWd5A4MZk3c21gH55xFqn3Kmsff
	 FsJL1BThcLZxf5CS1mI+3jjXBpkA2maC01l5Eyre6Pv22HRMcCxUHKP7zz2NcWjajhOfY
	 gYG/ItDUhj+qHRhufLQ90JUb6qtmvTCdRlIcSiAYy55hoA6DYzEKZdjvP0JmwKG7i8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673548;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mQbUnypSeDoCV+1QZVWRecc9tOJc7lBmRLxNFzPIEFE=;
	b=ouafa0guHPYlMSDq6nl8kcCcDDnO9zPdeGT6mBFc33rWNxzeAzZ6og0mkWNeSOshFnPi
	 XyrMCjMgjza0BJ27rE/RVlyr9h3H20y18OVwBThUGMWvDbd58BDl6UwRhEQo0886g8eu1
	 0OeHOPLJD788UuNeWraNt/H7J94tNX3nMX6OiwQzmJZhQgm/46KbEEcJJtsXJz7faJwM2
	 f+Qw2TmyN5MHa0zNO636JCO1kpPukDC5XlDDtDgE8aCrD6QhHZIfwGdtCtR5WBXbEDQHz
	 vsFqF2mPTrH2UhQYjUg33uIhgDBRv5v4eIsjAzDnzcV3Rkhc8HEI1/oT0pAGKvkG72A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bitltblA;
	arc=none smtp.remote-ip=95.215.58.34
Received: from mta1.migadu.com (out-34.mta1.migadu.com [95.215.58.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1BFA606A32F
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 19:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1BFA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bitltblA
X-Envelope-To: linux-rt-devel@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=WFQNFzJHuWenIjWxqbcwJ3i8g5V9kbZkubwLlmtl9o8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796673546; v=1; x=1797278346;
 b=bitltblAPzu+tbfUaSXDIFl8UPgwnalIvtvw/KqHPR1PYkdAZH1lHwhnsXVjeQyEYSGYXYXU
 4sCaeI1WEIaCEYvC5qvRgeyctzHHvmB/t+mBCUfnIPs1Fho0o3/7B7fyZ6rxF6yhVV6kj/Ohl1k
 Ff0BmXIdkDjYeJ/uiRxC8IrQ=
X-Envelope-To: linux-rt-devel@lists.linux.dev
Received: by mta10.migadu.com with ESMTPS id d82b1291d4691f18;
	Mon, 07 Dec 2026 19:59:05 +0000
X-Mizu-Trace-ID: d82b1291d4691f18
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	willy@infradead.org,
	jack@suse.cz,
	david@kernel.org,
	axboe@kernel.dk,
	Christoph Hellwig <hch@lst.de>,
	hannes@cmpxchg.org,
	jlayton@kernel.org,
	brauner@kernel.org,
	tz2294@columbia.edu,
	ritesh.list@gmail.com,
	chentaotao@didiglobal.com,
	ziy@nvidia.com,
	bigeasy@linutronix.de,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	apopple@nvidia.com,
	byungchul@sk.com,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	matthew.brost@intel.com,
	ying.huang@linux.alibaba.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	kas@kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com
Cc: Usama Arif <usama.arif@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] mm/filemap: don't drop dropbehind folios with interrupts disabled
Date: Mon,  7 Dec 2026 11:58:06 -0800
Message-ID: <20261207195856.2262491-3-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207195856.2262491-1-usama.arif@linux.dev>
References: <20261207195856.2262491-1-usama.arif@linux.dev>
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

Forced-threaded interrupt handlers pass the in_task() check in
folio_end_dropbehind() but run with interrupts disabled on !PREEMPT_RT,
and invalidating the folio turns them back on. RWF_DONTCACHE overwrites
hit this with threadirqs on XFS until commit 34ecde3c5606 ("iomap: don't
lose folio dropbehind state for overwrites") and on ext4 until commit
7d7c9c83c822 ("ext4: complete dropbehind writeback in task context"). A
folio marked dropbehind after its bio was submitted would hit it too, as
that bio is not set up to complete in task context.

Skip the drop when interrupts are disabled. The folio stays cached, as
it does when the completion runs in hardirq context.

Fixes: fb7d3bc41493 ("mm/filemap: drop streaming/uncached pages when writeback completes")
Cc: stable@vger.kernel.org
Signed-off-by: Usama Arif <usama.arif@linux.dev>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Jeff Layton <jlayton@kernel.org>
---
 mm/filemap.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 2e8ad06bb271fd..fc97c41ed98afe 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1702,9 +1702,10 @@ void folio_end_dropbehind(struct folio *folio)
 	 * but can happen if normal writeback just happens to find dirty folios
 	 * that were created as part of uncached writeback, and that writeback
 	 * would otherwise not need non-IRQ handling. Just skip the
-	 * invalidation in that case.
+	 * invalidation in that case, and also when interrupts are disabled,
+	 * as they are in forced-threaded interrupt handlers.
 	 */
-	if (in_task() && folio_trylock(folio)) {
+	if (in_task() && !irqs_disabled() && folio_trylock(folio)) {
 		filemap_end_dropbehind(folio);
 		folio_unlock(folio);
 	}
-- 
2.53.1-Meta

