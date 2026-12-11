Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958050;
	b=dYNEDmNZL/kV2BlGfbdIqApKqGF7WZWQSPvz3ZXfWORl6SkiykeBJ2Z+dfINJQrw8Enn
	 ups5TmAzsio/dpeyyKh7DpgiZ795Zt12fYdy9f2/qIvGWYAkjXX4/uazR1Gt3OxdA3CrH
	 CwcDe+l2V8tXJZN+hQWWK7zsl0Z4YctqS8dYhOLg3F8T0mw8Ts2WSOOxmhbwsf6W8QT4b
	 pu/xBKBbqxNXgNfStpdPwaEKIX3L8SLiRUVdjIa4j7iGPSXyBUoOMmWFxwGOhzSIHTY9b
	 TFi2K7OW5lTtz8fQrMKEKVlSq/DfGA+N6WVESaAJK2lLviAPUgUR8NUaLfYgKmvl7OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1Q86yBRaxenJMSjm3ISPBSSxbPftUDPOhOp4slQlluk=;
	b=g5yV/6yh1lv/bCDXg5FQrCT2+HA9eyWazwK/xSO+sKG8o6tXnyN+PfnFR5THI8CvQYYn
	 LHQjhmsr9DZJJfY3xAdGjHpuZq59WgzSijpAy6SDlU85awt4LxHXp9a3nQpqpmenfWM2a
	 MyKlvuEfRpRK3G4i9hmIE8HCccpm87HACPTfkL5tksUgVrBZ3w+3miFwZ1OMTFD/tCBIS
	 ZqryCOTMniASaDd0Fj6ouUzVXx9Wb+FHi72QtlfRrAr9kJ5CdvNDku1YTWfwd2ZxgWJ/Y
	 uhlRqFPfnM8QaInWLSbbq0WFayYLoY8kWO+mbgYhJqRhKgC4Rm62+/yj2UQ6k1LkE9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jRdR5cqy;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC90606A330
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 03:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CC90606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jRdR5cqy
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5cd84292dso15365c88.0
        for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 19:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796958050; x=1797562850; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Q86yBRaxenJMSjm3ISPBSSxbPftUDPOhOp4slQlluk=;
        b=jRdR5cqy5GzM/cCJM/CJyilkdB9xpCeA5BFMdkNhQQxve9hl2cAFq0nM7lJ1ePa/Cz
         20ge0Em1eBG4sa15l6ABIA4wc6VRGmTgT7B7IvYAQsfan5AkJVitb7WlB6nOXe2IFdpy
         UMcTeXjuFZ8Cn3qTw1UQlJwDNvVRwyvKH4WT0fu7tRI8970Qg0Dx9WlLShYt/KhrYvNg
         m6xMY0VGp8Fl0yyN2emK+R8Z0h36GbSKXhLGKKn+9Xzr5p+CdJuDAzwgOCqrDrzXNnPh
         evT1XagdShbBiDeWk+BZqvBFE1SrTKowz8H+ZMuOIT2tGLRouBSWOsM+TTD9PWgae3aY
         RxiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958050; x=1797562850;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Q86yBRaxenJMSjm3ISPBSSxbPftUDPOhOp4slQlluk=;
        b=OjNUgos6mYFahsiWRrqM4KUn93I4MjUk4JrQOqz8E7lWPImwfQSHD1+pTAjEpNixy6
         u3JSFBv/JcRQQxJzVdRFmUr01RbDoOZOA41ED74G1nEtMwSZPLxf8JSbMFBXK8FLBYJe
         OjcQxOJpeAr8OwnquZ9AAntIkFLSc2TxWuebrkaWVDlR1hzpt5S6TPS4HkwIWdA0WSIH
         6TsaITSb19/9+DsFHOMWeOC7r1xxsHKBd0iK3KODCQyXsW2hbL+tBIkB7XtnU0yBEEfu
         ddHSQVw5ISM+etLo7cdz5/MQg7BUqfcKK9+oc4iX/ulFO88W03c4TuFIy8YA4YabsX0P
         J+fg==
X-Forwarded-Encrypted: i=1; AL+hErGmlCcwRt6tAuMyRb9j6CQaKM1rJIFJztrwzLoVCQC194o1erf9M6qmDp67zRjhVkPor3C7MPuerwtpN7vIQw==@lists.linux.dev
X-Gm-Message-State: APuU4Z86bMEYHpMOm/wCgsAECeBK63yNa6hActAo2qxtwQgrILibaV3i
	xFxRcUwPdEoQAETGm8d/yPtptvHFbjBPdaQ9bLxVG6xypbIPzrBFBT+jjKPSmoKigODfEjRkHY7
	u4thm3w==
X-Received: from dlcio25.prod.google.com ([2002:a05:7023:c019:b0:1b5:58b9:e078])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:c9e1:10b0:14a:a6dc:9cbf
 with SMTP id a92af1059eb24-1b618e549f1mr228521c88.4.1796958049265; Thu, 10
 Dec 2026 19:00:49 -0800 (PST)
Date: Thu, 10 Dec 2026 19:00:40 -0800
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
Message-ID: <20261211030041.2301648-3-surenb@google.com>
Subject: [PATCH v3 2/3] alloc_tag: do not leak module tag areas when removing
 them fails
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, 
	hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, 
	surenb@google.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

release_module_tags() removes the area of a module, and the padding in
front of it, from mod_area_mt with mas_store(&mas, NULL). Storing NULL can
merge the range with its neighbours and rebalance the tree, which needs
new maple tree node allocations (with GFP_NOWAIT) and therefore can fail.
If the allocation fails, the area stays in the tree and still points to
the module that is going away. The maple state is left in the error state,
so mas_prev_range() returns NULL and the padding is not removed either.
If the allocation fails when the padding is removed, the padding is
leaked.

Use mas_erase() to remove the entries. It retries the allocation with the
tree lock dropped and cannot fail. Dropping the lock is fine because all
the changes to mod_area_mt are serialized by codetag_lock. Marking the
area with unloaded_mod replaces the entry in place using mas_store()
which does not allocate and therefore can't fail.

Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contiguous memory")
Closes: https://sashiko.dev/#/bug/linux-55c2bd22-02fc-49f6-9ee7-e43117224340
Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
Reviewed-by: Hao Ge <hao.ge@linux.dev>
---
 mm/alloc_tag.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
index b4e55bbf57f6..7c12053445fe 100644
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@ -1087,10 +1087,20 @@ static void release_module_tags(struct module *mod, bool used)
 		used = false;
 	}
 release_area:
-	mas_store(&mas, used ? &unloaded_mod : NULL);
+	/*
+	 * Replacing the entry in place does not need new maple tree nodes and
+	 * cannot fail. Removing it might, and mas_store() allocates them with
+	 * GFP_NOWAIT. A failure would leave the area reserved forever, with a
+	 * stale module pointer in it. Use mas_erase(), which does not fail.
+	 */
+	if (used)
+		mas_store(&mas, &unloaded_mod);
+	else
+		mas_erase(&mas);
+
 	val = mas_prev_range(&mas, 0);
 	if (val == &prepend_mod)
-		mas_store(&mas, NULL);
+		mas_erase(&mas);
 out:
 	mas_unlock(&mas);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

