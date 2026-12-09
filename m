Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781752;
	b=nLyEs4nE+RKAa0uVF2EBj4nM5iMASb1FFFiMps8ml7LK1XnAu62cCdI8N3DuntPe4yup
	 TpwGuy+CVK7OF2DrcxS+aRe0bw3PT9gNdW0sGDPj1NSaPp8ImPhePG1ZoO2euVY8baAY4
	 VI1dZqO18iX/W/iIUqtkpthOcM72ZUfP5GusVE2hdSFMjl2yBaQ7koCSxhA1XVZdwBs/5
	 vN4qx0qWbfcNWfK7QZyRjXBc2D5zZ1kjxj1jFq10LornheaJnmVKk8syX7qDnN25yfmfy
	 blplvxO+wZiUkbJ7wPK4aJkYIooLMGQeqHvc9CT9vX3ENPyeQVWEfH8f2zQ8AkavOZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=JYsLfDIvnQnq7y9nKTjHbXy5hYuVJ4BzYWY780LkjjY=;
	b=Lt83w5euX3Ew/qpqKoP3Dmag2BKIz9QAbRi5fQKXTRJUSl3xzFVgQdX4GUy62p7i69CP
	 cntufpLNY6fOtevJ0LisF56Pqvc0ttBU+5XC50zHbRMLtaUYs13z9MHrvQCcA9vq7Mem1
	 +X397TtHIrfT++4PaTZeYYDjZM5yYnqr2zv8XiWF8V8GUKB03OHeCO0g85GTUY7CKBPpf
	 EkGkYm3okULJzdF7zxk2+htFo2ySwtObfG1sqMQRf7Y14CtxLM+kSSi8dqm4GQ7EMKA7h
	 80VLrQyldjHAmtatrigU8YQ01YR+f3dac4sVzi3KON6uLkRUtWZU6+syJO+KWn/PkEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VNUq8Suz;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08938606A320
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 02:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08938606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VNUq8Suz
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8634b4bb1f7so330948a34.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 08 Dec 2026 18:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796781750; x=1797386550; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JYsLfDIvnQnq7y9nKTjHbXy5hYuVJ4BzYWY780LkjjY=;
        b=VNUq8SuzFB9jdsR/mg8aI5lcpk46fmPHDZY6cJCiKNqZDhzhIpP/Y5kuZEbyLOygME
         EiZlFiCXt3sjIu6Hx22babLDi4HFexZgAyyUzYsEmr+pahJlzPkVG0+5gzgy6LYTKHHj
         dUZ78AzHHOBMFZ6ws/bx4EeemkYoQSSN0+py0F6k+Ucfc5YzHbo7UXj42qPXzoG0s75s
         3Ru3CMCySzyujYtQL+JcxBUAdYv8V3onybkcCelxetpHmNdYvGVw2hfqeLlI/P7oI8C7
         08L0awopsTQPTJ5JBoC9SazCHVjjas7x/Ln1t+wt0qVFSRAmvd366Y3MPVDIdpXwyXp+
         KlJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781750; x=1797386550;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JYsLfDIvnQnq7y9nKTjHbXy5hYuVJ4BzYWY780LkjjY=;
        b=YKzUt6vm+WDtnd8+cccf7SU5kglBRwvVApwF2rE7+RiLwg5FxR1+uswnVXTmWXhCNU
         xYmeESDom9d7ieCHQGXtDEh2f2jrvHLQlmxmIe879R137h9WaiVlkhG8gXYwFMhJOjWj
         OVA5y8UHzVe9zq8Enoz0ihH1cpfbQnpx1OZ3o0O5qTlqFsrku2v7VuY8wXgnpnTTbzzd
         mR4vPpLbh854IX5RDZFqZAoN0S0BF3ftiwjo2EbHc7uI61GPyvKGEdVVmYb5BCeFSEpY
         kJT9q7RHXopWnmbDRioLEdczcyWnOAMf4xZRt3F+gVWeWPDiuKKYdUInjmJ8YEuR6t0D
         hLtA==
X-Forwarded-Encrypted: i=1; AL+hErFH0/zaVvrVbkkwgJh9Y7SpSdbCJPG4d0MEnWnFq7jjB0CvGy3gQSTJtpYe/LNtVgnyMvZc7+UphxDKCecBdw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/k6HjOBWlmwMwP5oD6CzXep2kwVVds/V4m9BBsV0YWfTWkZxdY
	0fJlAuaDaBBReRKcqAgDCVEjn+KQjoPS9wAiKsNlF+cDvrVElxb4/5DiJ4c4xAYkO/C+EfmeYHN
	Cgb5faQ==
X-Received: from otil3.prod.google.com ([2002:a05:6830:1d63:b0:842:6dd3:7b6e])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:2b24:b0:85f:1601:d3
 with SMTP id 46e09a7af769-8643c40205cmr858979a34.23.1796781749711; Tue, 08
 Dec 2026 18:02:29 -0800 (PST)
Date: Tue,  8 Dec 2026 18:02:17 -0800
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
Message-ID: <20261209020219.509452-2-surenb@google.com>
Subject: [PATCH v2 1/3] alloc_tag: preserve the error when reserving a module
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

