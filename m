Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781746;
	b=MJNe4ONZCnp0r/CeRPsd2z8PAIOv07YWOgvBcSTpgXNNmaaGZhcTfODX3DFI3GxiYzHU
	 RlIMlpXsRFDoE0Dna6mndBprDOnVFMojnxt08eEeoMrEnyMoiNQL1WeHRS5sOu8gpgdcl
	 aNlY+dLLJ4++FwYFFIgN8P05hCCe3ftzOiWxi5FixhxmR8m9Xop2F2SsmwT0Du7ooeaU8
	 o1OTBl1ZgpYVXeyCWyaAWY/Pj1MzjiYsB+wKAIIL7+2Ac+MBAxpAoNz2QJ57o1fQE+DOu
	 o8TwRW9cpXoDIkjir49HyeYBE+8RAhbmpskBBakyG+f/NrDMgUj95v6k2v8JtKcowLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mX6gmMQ9lq3xnflWOzsyepkysNwX4VXKJuyShjJ5E1s=;
	b=gyTQZtsBG6+vw1jt1c5+VsbRcd1IhSEFZrWqXpRncRdesZefIwINXxD3b/WSF5vyU5/h
	 1mjMJr/YIVYNBkzVIYZWkMJZRnkvMQk31tuEOXhkVmCEBRx8BHmgiPfLKyxPAf1TK4KOo
	 IVsGRD0v44bNGraLWPrt3tBLH2DioD7UEqvEFTIzeoADAc3lD7YkLYUEfw5zNkAjyays/
	 mQ3mJqV43j/e1oIC1FuZvxnyG+Gwc0lxXn0Qi5WjJPup16J/VrNY/RQwp6vxfnost7gWG
	 cm2raID+R0DrVPkKfXswqHGhCmWZcNHQCcFwds4H/nxVstQ3vkkSNjd8hEl9+lFURLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MMu50xoW;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B33C606A31D
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 02:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B33C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MMu50xoW
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so882019eec.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 08 Dec 2026 18:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796781745; x=1797386545; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mX6gmMQ9lq3xnflWOzsyepkysNwX4VXKJuyShjJ5E1s=;
        b=MMu50xoWxDCpleiGb18H+7AB9TdDy2dv3Bf2zW7YhWHizqyymiJeT+H8NLd9I7HXzc
         NwB56iazBjV2V6qLleUW9Sd+/2q8HzxwFEVMvnvih0qDx8u1kV7z9b2d2wCgbO/2+z6w
         2KrhXeK+K4IsMgW2XhLBM4jR4XWcWhe7CXe6V4vhQMRJOHevOaD4WnxHD+zMfmB9XXDn
         wFXyM19cw8J9w7r1QGW8xguGGh8s8glHcppWf9IcKDMBWH0/8nAjj7WxQQXAzE+rrw4Z
         ydP/+/vWI0vXTTeSZIqzzfLkehKPWP1P4DSFg6L4rwR3B7CDkpy2+KZFhG8miVioa55n
         FqzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781745; x=1797386545;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mX6gmMQ9lq3xnflWOzsyepkysNwX4VXKJuyShjJ5E1s=;
        b=C0Y3jpR34mjClwwhuz2LlPgn1UeWquYIXhD6S38gotX0mbeyxIlIPGizqTc34ViREY
         vJX2INDH1/P3ZAAWJqW3/dJ51HjaAkoPNOGJdFNvMq5eauHkpYXYoaXZvXjFQOW+XKnN
         VTHmSoRyp0yw3AJWAQdOgdcxClN24rebXbqocRH9BFjqCgloLxQyKlxtLt3fdk08WmfR
         F0uN904T9EoGLF6cESPJiM1DUKl4qZ3Y30GNIHn7ORHAzphGHk5M/NlqBGqFJumBztKv
         nyrQpsUREfls4puTWI0Mm5EzdvkW9XN2EhrW8F0lAN9iaNfzc4z7/X2Skb30JSJj6EC8
         IltQ==
X-Forwarded-Encrypted: i=1; AL+hErHHA2KHLsnk435plXMPRJYavo5xx9Qpk2t6oKXdDUiyBWuBU7CeX1Se+2K3PQzzwdLAwOgT4FX9KUjsRUQZgQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEaIxPpjZkUWv7PuxRlKCfzkKOfF8U8lzgVavDlhxKhxPCiSOiP
	mevtrBV5ZVJP9iQcptlY06ioCj1ucwDp0QhUFIdOLmB+eKxEPQjdCXLfWPQKY2nCciVMPIB90NH
	bBAI1/A==
X-Received: from dybqf8.prod.google.com ([2002:a05:7301:6488:b0:384:71f1:1227])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:b905:b0:384:3123:a0cb
 with SMTP id 5a478bee46e88-389bc3af106mr1747898eec.27.1796781744807; Tue, 08
 Dec 2026 18:02:24 -0800 (PST)
Date: Tue,  8 Dec 2026 18:02:16 -0800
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
Message-ID: <20261209020219.509452-1-surenb@google.com>
Subject: [PATCH v2 0/3] alloc_tag: fixes for module tag area handling and the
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
PREEMPT_RT.

The series is based on mm-unstable.

Changes since v1 [1]:
- Added Reviewed-by, per Liam R. Howlett and Hao Ge
- Replaced atomic_set() with atomic_set_release(), per Liam R. Howlett
- CC'ed stable@vger.kernel.org

[1] https://lore.kernel.org/all/20261204015630.4095988-1-surenb@google.com/

Suren Baghdasaryan (3):
  alloc_tag: preserve the error when reserving a module tag area fails
  alloc_tag: do not leak module tag areas when removing them fails
  mm/show_mem: avoid unsafe locking when reporting allocation profiling

 mm/alloc_tag.c | 47 +++++++++++++++++++++++++++++++++++++++++++----
 mm/show_mem.c  | 11 ++++++++---
 2 files changed, 51 insertions(+), 7 deletions(-)


base-commit: 6e088131615932d9434d443b97ec29084b5e96c5
-- 
2.56.1.987.g2ec0ab4260-goog

