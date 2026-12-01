Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131536;
	b=JyOqHpM7pgE2974B18irWsPCcgLizKxJmpjO03yieHlDDNvmFDmj/4hoLMTXBg7BhWIA
	 JilSLY2DNbZX2BVe10eLswvDPLGWSjfVTxpNNQE/CjxK21p6GtgLld8q+W9ZLwt+znk31
	 YTyn80TfAu/agG4ddmnHbkQb1yb9n9JOVFvcrwjFV6CeTOevL6jbUBosNCEjVgJMHAdH0
	 mUIqwNJjGyk24KGOBScN7AiWPKqs+ZsnMX2GxqMXmaFsnmOv3LmCCHwkodyc/mmSv4iOF
	 8Bnz8vqSxR/ieb2sP4DOQDKooCx+oFDMSQWfKxbke5fcZsgCpzoG7UHW+RUlJafl+dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1pPgUz+jzQxQg+zxD7X9JR/eY2TVydeg6nACzBSuRQ8=;
	b=Vw8PSGWlUa10t73BhXCq5J9+oMaI9W/atxnUwyE/NfTWdgnAcqFPfj+twA1pa/uMiBeI
	 dyeT5umT88mbDTUqJ/HSdu5d8XAEbaB1QWkoQXDEDn0HW3orxjbwJ5awWatL3ug7qeoPU
	 gdbqvZ4UYwz8fGKjTrg0zRbfKVBpwWcaw3+Zkjfzd52lYpJz4CKKN1mRRr1/WIieq+nJU
	 mKwcNuEzjntGUmpsm/b68iUufPG3Nf2pJTl7pRBt9TfbnuEqoO1OrLPjqwLefLZIMmVS8
	 HVxJSPkXO3fzGTi5Ldj8zjyMGgsFQyZNvOTVsCVqLtUuqr8XawjHnGQU1v6D0UVHJBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wK32OwqC;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F32606A320
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 13:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2F32606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wK32OwqC
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa5103so7027466f8f.2
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 05:25:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796131534; x=1796736334; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1pPgUz+jzQxQg+zxD7X9JR/eY2TVydeg6nACzBSuRQ8=;
        b=wK32OwqCAKCXrakPCGKhnMMS4bMi9J52zWhXz7i/dOtfB9iftuwk+pxqxp6dKXB1oh
         658wOk1WjbmHRyNySc5yiXAFqtSQkzSJi9a9MpjtAPp0o6KtyNp98vspAgO+8w2n3C3Y
         Kn+6g3MoR9veU/atZe2YTZARw3AU43YkFCKIUEZcD1/UpSRUOklwR1njT0K1VYTIFwHd
         ocAE+DzwuZslvFT8gGtlUTd+Dd8aOxu21wOdLqKEgiBVI32TTOCeY/n2oIhVf+qNN5fo
         SB2vRR5inO38BM2tNLej5nwwykckWJhkpg0pqEF7QvljSpNuhVONTYOGwINHQCX5UARs
         Y89Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131534; x=1796736334;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1pPgUz+jzQxQg+zxD7X9JR/eY2TVydeg6nACzBSuRQ8=;
        b=WfC7tP1iTSiLzH4LtQV99ctViLxvZ6gKfQzAP3yaTUCYRWBnH5Dddo4WruxxezLXMP
         0GQotAPifFk2H4vkiAVXFn4jMW5lKwQ+NO9LwmapumDRAMU9agzyabnIThr5p2afxqPY
         VqFwfi1cAiMMG7VBXwhuqbgowYV7Pzq1CUtz51BhC7EAwFyPozwg7ae0gYrJehmdU0Px
         MPMsDkdaV3ZY1ZcjFX1qT3/gD/J3IHWbLwFeX3cX/Sgmf9wtA/3ED0YWLdOD4hVofa0P
         bKWvwESnYIfNuAvkR6op0M4wXzY9bE+1dpiKCW7McK+Y5VGMXjVNVOzReaR4uoNijcS5
         6zCg==
X-Forwarded-Encrypted: i=1; AL+hErFba5/Gux/OkLWBU8qQp5BKaduaU97pXc0n95xoii95wr1yUvKivpm8rBm0Pc8vaFS8YQbpLU4K/0lqkBV6/Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z+uNSN/anf6uV1y71R2TM0tJTjpS3HFbJPz/JJkprol7sQymuu1
	sDIVensCC6B+gLZMM7dxCgv+3q2Uy/93inC5Z+tG+41Cqrie/zPliBI9
X-Gm-Gg: AZFdTZeK/r2B0tDts4UqAFZaDRheDRB+SWGzxmDdrH/Zb2lPpqtW1KyClULmDSvSho8
	SROOrgPSzdEvv5CTBAUeAbWdbUTpYMsdnuty+Dzj19LT/NGpY6tk5KONVGUnP0EZeVcKFSj4kea
	sl99geK/FcUWFahbfydve040ZGAFDyGsIJxx9vV9P4vsDaYN16KX5tufJUHpDW7vbW/jWeEUdbc
	S2G/QMsq5tmMYqKS1FkUMzXhi0S0G50QK+oXwv+FrzYDr8pdrMnnwa7/gs0t2r3DEdLG9pHhqLa
	JpgqhY4KxPykWUEjAKWtb3TV2NdDAEcjR2jqXxz9Z53hyoVGnkTnU98JFKRQ5eunXOPf8GVYFfX
	cZprgEVLBmpegHC/3GpgwkGtBVG7ObODNXzOsKg5pfI5dJpCu9zRORsosnOHaGoaQ2zTeLu65LH
	7SLRVUEs106XvvYzYn6REMNm7P8aSI79ugmr1oVBIxhlgnsIOigOaNYryyjAifa5UnSAsKWqOdb
	B9C1lQNohwxGgNnIw2uIct9RkqXUH3920UMoeZpdcTQgQhLVrlaoio2oZmYSET+vRA9pyxWKYt3
	CLhAzTyINngcn0W36ARrcw/EmfRl0fghdD8AgczJZZdLlXCRdvm25PSLWZkZRGtqgbGkvtY1sAa
	9
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bb88934652mr725024245e9.27.1796131534060;
        Tue, 01 Dec 2026 05:25:34 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9846sm1174270125e9.11.2026.12.01.05.25.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:25:33 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Steven Rostedt <rostedt@goodmis.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v2] irq_work: Fix use-after-free in irq_work_run_cpu() on PREEMPT_RT
Date: Tue,  1 Dec 2026 14:25:29 +0100
Message-ID: <20261201132530.6995-1-parri.andrea@gmail.com>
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

On PREEMPT_RT, irq_work_sync() relies on synchronize_rcu() for
!IRQ_WORK_HARD_IRQ items, because irq_work_single() still touches @work
after clearing IRQ_WORK_BUSY.  run_irq_workd() holds the RCU read lock
for that, but irq_work_run_cpu(), which runs a dead CPU's lazy items in
preemptible task context, does not.  If it is preempted right after
clearing IRQ_WORK_BUSY, irq_work_sync() can return and the caller can
free @work while irq_work_single() still uses it.

Hold the RCU read lock in irq_work_run_cpu(), as run_irq_workd() does.

The fix, the changelog and the test were written with the help of an
LLM.

Fixes: 40dcc9bdbef3 ("irq_work: Flush lazy work CPU down on PREEMPT_RT")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260911143815.997254-1-bigeasy@linutronix.de?part=2
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
---
Changes in v2:
- Shorten the changelog (Sebastian).

v1: https://lore.kernel.org/all/20261130093411.5582-1-parri.andrea@gmail.com/

 kernel/irq_work.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/irq_work.c b/kernel/irq_work.c
index 73eabcbdcd50c..121f604569d17 100644
--- a/kernel/irq_work.c
+++ b/kernel/irq_work.c
@@ -271,6 +271,7 @@ void irq_work_run_cpu(unsigned int cpu)
 	if (!IS_ENABLED(CONFIG_PREEMPT_RT))
 		return;
 
+	guard(rcu)();
 	irq_work_run_list(per_cpu_ptr(&lazy_list, cpu));
 }
 
-- 
2.53.0

