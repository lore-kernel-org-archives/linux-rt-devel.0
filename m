Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958046;
	b=eBpIcHJAx3+nDrcq+jBQKk75Sj/n/5nFYJGf/G6BuklTiLCioPWsB+TNfmNaZdYDI5q0
	 +0hV7b+52SMRyyIwCumhA0YWxfJ/jIgoUks4Cad9GbtvS5XKWx4ZoLu6xp9XVplpxhi34
	 gapYTt9t8rfOO/OQi+v6kAUX3O4aOHX/O8WaXUafD4/B//vAgSGi2SnQEZH5F/dmWmj5E
	 aG3s8qpp4DVRXbDt8EFLdFgfgGdx9iO9EtIYb2+nVMvDnBW/z8uQfDUzoKWqSGJVr+jmv
	 gKNF386KaARHbVAtu1iuQGVq0UG9hWn/0lkx82j7MZFy7AGlaVk/DDG25BUVzgnHnjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=MxjxW5GiaBchKxEwwtfqUrJFHJX+HwdTIZIROrIrEXw=;
	b=S4TXxbGKj6vpYcWwEq6fqkkgPU6uDJjcwIZRy+hQBSX8HR+Gt0OT++pPcUsUtbnoYNS/
	 VWHsQuq8MTaxnJdbcE4Hu+eiO/fbACtdti+3yd6KYxWt2flu4fpRLTPCCs+Q4gawHX3fr
	 hW4rrcjesms0ZIlmrc9t2Qausg3uD224VFm8b5TnMN4koEe3fjMmKuB7iUVg37dREd+1c
	 9shJbDWCGtzKcEPCMhWCaevuhkNnPK7fOxmhnfeQdB5xe8d9z25aKi5E7tsvFFkh1tOVF
	 4W/vVoldC558Lb9B3cmjq7JlPrsnFLPsgqwkktEZIsj5DrdE66a3OviwLadPqxuhd1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WYEueOUC;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A79606A330
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 03:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2A79606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WYEueOUC
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5cd84292dso15338c88.0
        for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 19:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796958045; x=1797562845; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MxjxW5GiaBchKxEwwtfqUrJFHJX+HwdTIZIROrIrEXw=;
        b=WYEueOUCRg7g7zpw7gP6AxvqVj9XVFK/+thVRqukXT5eiHAzhrJszduDPHPHpm+1Bl
         KFHXZoHj8IpAZB+sz2fvPHDdQpxePIbWG78W2Pu7LvEQ9OMHECLOQMaWBc3Yh83yBU4f
         8u9rt+iREkbWEvzbZBNXLWHTbnaXq1u7KPg51gnvhs7eAwUW1ChJ8C1MOHSrx6kztGNT
         SXehQqZBoU95j1a++O/B5k6GCAbNbHSjM2TId6KTGhwMSLMKNiJ9IdRoSNyUC+1g52eO
         OebtVFTUyJCcXHhJuKObh8qr72Zz5hW4TQe3WUxBcq8QhzVs3F6hZ86b6CYSFv63mAw0
         mTEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958045; x=1797562845;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MxjxW5GiaBchKxEwwtfqUrJFHJX+HwdTIZIROrIrEXw=;
        b=ioNzUT88Lqo9q7TT3lNahUUn4w6R2OtlgZZtj6+wVli22t/n5cum5PbKfJh46YFEnb
         KLFdPB60roo/PKBETNvEbEgP6vD7OZVCOKW/FNWQs10V/WggjZWepItKgLyqYM+YN71W
         vUM9AlWGn9Bf3Nn7h5QSgA1XLjK/UWwhUdE3Wvd6xEWq0rGmClHcoYm4FsersApE6g3J
         mn/llf8squRYtx2cmmPgejYAJmawGcMXRd6I7MTmQSE/oINSaJRxVdotHi2T2ZempbHr
         L01wrWbX+afP+fE/oHUK0hdtRZv2JCsA9D7PB+4u8ZPC8TwtuRgtG2ehJnPD10zSfLiP
         Od4Q==
X-Forwarded-Encrypted: i=1; AL+hErECisnIDNTot7AynRhv+0+iIGRpnHpj1dXX0L+IJOKILQSxv6gDsFhJcWGw8iJ8Mh/qgkUZvLVlHSVQOYw51g==@lists.linux.dev
X-Gm-Message-State: APuU4Z8RvuP0eE2levm4BmWaJnOVykymfCNhKRZpKuVVGMlfBU6+CNcY
	ZuNXPg0aUQRJxQbWqPj/HA+E3gUr7pjZvelb9+JypH5Vm1U0sCwfn2DHKaR4GuXDS/0/kSK6Sbw
	rRhzSlA==
X-Received: from dldyr5-n2.prod.google.com ([2002:a05:701b:4505:20b0:18c:3061:3bca])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:e4a:10b0:190:716:4822
 with SMTP id a92af1059eb24-1b618e73552mr228427c88.8.1796958044698; Thu, 10
 Dec 2026 19:00:44 -0800 (PST)
Date: Thu, 10 Dec 2026 19:00:38 -0800
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211030041.2301648-1-surenb@google.com>
Subject: [PATCH v3 0/3] alloc_tag: fixes for module tag area handling and the
 show_mem() report
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, 
	hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, 
	surenb@google.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This series fixes three issues in memory allocation profiling which were
reported by Sashiko.

Patches 1 and 2 fix the error handling while operating on the maple tree
which tracks the areas reserved for module allocation tags. Patch 3 fixes
the locking used by the "Memory allocations" report in __show_mem(), which
can be called from any context, including hardirq or NMI as well as on
PREEMPT_RT. It also moves top allocation reporting code from __show_mem()
into separate alloc_tag_show_top_users() function.

The series is based on mm-unstable.

Changes since v2 [1]:
- Added Reviewed-by, Hao Ge
- Refactrored top allocation reporting in __show_mem() into
  alloc_tag_show_top_users() that holds alloc_tag_cttype->mod_lock

[1] https://lore.kernel.org/all/20261209020219.509452-1-surenb@google.com/

Suren Baghdasaryan (3):
  alloc_tag: preserve the error when reserving a module tag area fails
  alloc_tag: do not leak module tag areas when removing them fails
  mm/show_mem: avoid unsafe locking when reporting allocation profiling

 include/linux/alloc_tag.h |   8 +--
 mm/alloc_tag.c            | 115 +++++++++++++++++++++++++++++++++-----
 mm/show_mem.c             |  35 +-----------
 3 files changed, 105 insertions(+), 53 deletions(-)


base-commit: 65d3f40242fb4fe895681d992c413336cf2ff910
-- 
2.56.1.987.g2ec0ab4260-goog

