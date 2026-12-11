Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958048;
	b=kLj3TVXzDsOjjc8Lrl5J4iQ8UkoOvmQTDK8uL8tDsDgHi2jpEbWIdPxvPk+VfrkhVjpy
	 gw/JOGK6H0gbT9ZCAYjKGewV6Ge+iWzY0+y3EHAMEBD8opKd/l9bdBkXSQrtupDbCQ5na
	 YR+3cFRP1/0cwPL8K7aexofVRkCDqualHwC/ggLFF5gNDnftDSDulQKpFqtIlIKvx1coi
	 TPC+SlUYCccFsbhiuNe5VqKGaQTRGkzLAu2SeqajQ82xmS9kxrbLTRzuMnAGGXZdLnCMO
	 fd/Cex9Sf052zlaOjBnYC18FyDKWr0FjMUGvPpR7AxmWwksFUBVKrqQz19yIvEP5How==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=JYsLfDIvnQnq7y9nKTjHbXy5hYuVJ4BzYWY780LkjjY=;
	b=xD3wdHjc4voSw8fXmoUmnQfZEJCsF0q/YYEKEYR2jGuBAd7YvO4dNVAUZqGwAFTdzOTR
	 iuQnVWZCwwHcW3QD3CWMDcxr+wjWKPkJYFTIhYUWCFEMFjDQXrXsOLy5twaCSL6v+tAox
	 CwdCjWpQN7Stq4jbvYPefYez8+qVh3wan5l2mdNI9ivMln9HxS6wSRuDXZjYYeV+m91+N
	 R6guPLDLm4NovQ1XZ9AsoUBqKx6TaIYWe3f3rcD/cmOX0DlglmPwQMcBVX/iu5UnlyYG0
	 KmR3Dr3xDLhMoPZVOuRi2y/iUc0HllyP6vtyuvfyGFXQTC6PnHxQN3MKjEdeHo9BpzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hO7DRodx;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 214F9606A681
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 03:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 214F9606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hO7DRodx
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-387504b29bfso55663eec.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 19:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796958047; x=1797562847; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JYsLfDIvnQnq7y9nKTjHbXy5hYuVJ4BzYWY780LkjjY=;
        b=hO7DRodxxa5kT7wgKb4tB2ZJAuDyBwvA7ZxxnYMv9g3xmyjgFz4ZRbTvH/ebExjZGl
         E8BsPMWeLGS/MBQ9C/GDFNZLvHwgjTJHqk9MaBgv97r4khvQD6tXHs64NnLkj1wCyzSq
         JmasuZhZ3k0x7Ujmd4oh1MhUjF5oRTYiYbXiBbA+lfhm7EFM2cUjf+2uZiRmWwIuLXuX
         Vulu6Lw+OOBL8gBb/tuAycCRjsDswqgVii17TPxObKa65dv5p9zqrXQzQZSbmerFvI7t
         iQPrChoUWqXJxBv5RdZeexYDKoAg3JNSm7TDl+TdVKAKAuCc9PbimhBitpI1ARaOTB2m
         KetQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958047; x=1797562847;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JYsLfDIvnQnq7y9nKTjHbXy5hYuVJ4BzYWY780LkjjY=;
        b=KBS8HvlAZCrGSSTbc7uNGR47wmfWAVQ3TOnkzbcTdoXeZLLqi5DsxFWokk6TVGwSxp
         Ybmuk/MoxPcArR8D0SZAsh9XBN4Xn1vOt8UBWfzrMYCKNJC6IdDL1drtixWvcXwPzBfI
         QjceyQ9GpCc8D9OZStxkCmEnB5MEHr3dsbD4zsWyYryw6NRe6QiRiGmzl7xMl3+damC8
         Gwhcf4pcTdeaaMe7GtnvqGL2D0HCQ/DU918d0SZysXgATMhxPGLOwKtQT67pxcdGJHBT
         4MmmSbryiLlpHnJkkFZns2BkPnyQY+ZG4tQML47+kjdZm1PW5ou/tyU2+SZNLmclkxdy
         Svqw==
X-Forwarded-Encrypted: i=1; AL+hErH/oBd8wXWupP3zTrLd7Bl1E0PSLMWQ/00YyOQFdAdVZgKGHY3VvlB5EehuEEQ2+N7A9GW3/QR2hlq/4KfQkQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHGFq1u/aq/620fnVr4v9+qWuIlIGmsPLkD2eapgITFBhrwHzT6
	75hpbStnrww9ycnP+zqNrTNxS2PctuohT9tUFfeD6a0jKzyWtK/4P5v1Tg84rvnDSQRaU51MEc5
	pdBPtFg==
X-Received: from dyvs17.prod.google.com ([2002:a05:693c:42d1:b0:387:46b7:3e71])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f694:b0:389:c85e:629d
 with SMTP id 5a478bee46e88-389e36829admr1144610eec.38.1796958046825; Thu, 10
 Dec 2026 19:00:46 -0800 (PST)
Date: Thu, 10 Dec 2026 19:00:39 -0800
In-Reply-To: <20261211030041.2301648-1-surenb@google.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261211030041.2301648-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211030041.2301648-2-surenb@google.com>
Subject: [PATCH v3 1/3] alloc_tag: preserve the error when reserving a module
 tag area fails
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, 
	hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, 
	surenb@google.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When storing the module area fails after the padding in front of it was
stored, reserve_module_tags() removes the padding with mas_erase() and
only then reads the error from the maple state. mas_erase() walks the
tree and overrides the error stored in mas.node, therefore the correct
error code gets cleared and later treated as area reservation success.
This leaves the same memory area available for allocation to subsequent
modules, causing silent memory corruption of allocation tags.

Store the error before removing the padding.

Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contiguous memory")
Closes: https://sashiko.dev/#/bug/linux-64e7eab3-9791-43b6-a55e-fc05f931983c
Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
Reviewed-by: Hao Ge <hao.ge@linux.dev>
---
 mm/alloc_tag.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
index 18bec85b6220..b4e55bbf57f6 100644
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@ -1010,9 +1010,10 @@ static void *reserve_module_tags(struct module *mod, unsigned long size,
 		mas.last = offset + size - 1;
 		mas_store(&mas, mod);
 		if (mas_is_err(&mas)) {
+			/* mas_erase() resets the error in the maple state */
+			ret = ERR_PTR(xa_err(mas.node));
 			mas.index = pad_start;
 			mas_erase(&mas);
-			ret = ERR_PTR(xa_err(mas.node));
 		}
 	} else {
 		mas.last = offset + size - 1;
-- 
2.56.1.987.g2ec0ab4260-goog

