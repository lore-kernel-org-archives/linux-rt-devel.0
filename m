Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781755;
	b=qdK651MWK8DkYvCO87Ng1+EG9Qh57Q8MyvQc5DO5AvhXfJbx+ad4Tox9jyy6cWAWTajn
	 yg+igD6UYIDEdVpLBXIXkui0xpo7e9T7cw8xc9ysPJzSciz4Y4+NpVh2ybWdm5EUAw4HV
	 gtzXil7dhSSEwE2Dxl7LSKh/pIHAXlboR9oh8P4R2cg58//S37qU99wqQ0+4pQhFhoh6V
	 YFGyca+vXYObeLf25w1FNf1QFOLjUvpyRSfNdXPtjVuvghpqC5Vp8EzOAhwVy1XsYBxKx
	 kem5CeT+D/+b5hFOuRKpGz4WyGXri5/lM9y/2vrnncMoP6y2STxJn4JId0d96urTg+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=G5rvgZnQe+ATlP8c834KgEJxr/cY7+tknu7tvc9saMk=;
	b=rOB9Fxvk2ZPcvasmYitwJ6684UKz4nhAR8AaY76fKtp0c51y8TuVYRE5sUuYflE5XRF5
	 lII4NOGv5u0xDXWQQ5B3fzmmdfYAmTry0uFEXKecQ0A+j1gz887Qh0q/l371T/x73r6Rq
	 PxE4e9ZOviCxLdA63sez8srLQhwXM2c1flYlFuc+eqVh8GsuvOmGPkgExNe7HEuKlwIOf
	 KgQq96fNkQts6LqTm/P6mXpwKuk3VLzXiFe8GmSQiFHHDkC1vG/bJDqT7psCS9LrPqbFZ
	 7W6xj5H3bIZhkZ2HfLtKO8mS7HCuy2Uh9KGjEJF0+4tYgVQwhSd2bCgRd2ExgR5z6rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="EKptcp/s";
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9E9606A31D
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 02:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA9E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EKptcp/s
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so841188eec.1
        for <linux-rt-devel@lists.linux.dev>; Tue, 08 Dec 2026 18:02:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796781754; x=1797386554; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5rvgZnQe+ATlP8c834KgEJxr/cY7+tknu7tvc9saMk=;
        b=EKptcp/sMmxw4sLL1HRQFSs2PSQkpx8zPNw4ieFI9Qmggh6uG2KM3HkWsJOJUMj8PC
         TeseOXc/Lk43IECSIPT/nkgbY7X20tnyt1jA8diVjRC1cgaDNEC9y8WcnsI6WvqFq2LO
         U9iFyzE2Qgw0aUj8inH4nQ0Vq32zzJW+Qv/5pHhFtRfRBbla3moT9QyC8MegcIGryUYv
         gwu1nm4LP5Yarl9DVpuBTyfbSSwyeujkoyTcYMFC2OBpje/Jis0BhaQPW3EZMWq24j/k
         nQ5rzKRMc+HC1fSqOCBt30V+kD4fS5ZnkArYLi+mN9f7Yp7Tpcd7RkWaTThrHjItHbsU
         TQCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781754; x=1797386554;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G5rvgZnQe+ATlP8c834KgEJxr/cY7+tknu7tvc9saMk=;
        b=iRycf44bQ4TW3TKQlJxRssrFiMPOY4NrXIXNv8CFqgTHKG/E/BxOefQo+5c+nBrS4q
         vgqslK/N0iRWX/Fc6LDN6rmz4cZZU2MjzWLVsRTtwEhcSSgu6uRy+xCQl5kit+lWz3iE
         fahvyXKkhU9/jZG9EbIMtQa/m8gzOo/svNIPB8S0eoFn2yIW4Ybzv6XoDPo8YprAB8G1
         gKYeYUBb4q9q673Cvi16/13ILBTEGaoDVesXO0KQVFM49bQQDPLYmK5S0NubYwMg7E22
         RSDnh4p6Dgi1j3uScdUBSkpQmht+pDX4hW4Thbuk/oKe/ddPCotZ0MU/yjcpoYOwpm4s
         1w/g==
X-Forwarded-Encrypted: i=1; AL+hErHanvahMxgVLKzp6s4ZnF7Z+3vhCnT04ESlU8mbplaGvLb53hXbUfFkNekZEUMucSRreO6PqsZq/MEbLBf5Xw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHKh2iIL7H0T2cZUwx9UNuB8LZi0eggWjSyTS7jNod20w329plR
	riF/BBj+gBCA52+rKQ8/NtbwmCBj2AdkAxm/E+rS7sGdy7FyjAxq8gOO7ydLu/1Q+pfcyRWgTp4
	njzcMZg==
X-Received: from dybse15.prod.google.com ([2002:a05:7301:490f:b0:386:9d73:d06d])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:a04:b0:36c:a44c:1763
 with SMTP id 5a478bee46e88-389bc39c0a3mr1176956eec.32.1796781753477; Tue, 08
 Dec 2026 18:02:33 -0800 (PST)
Date: Tue,  8 Dec 2026 18:02:18 -0800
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
Message-ID: <20261209020219.509452-3-surenb@google.com>
Subject: [PATCH v2 2/3] alloc_tag: do not leak module tag areas when removing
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

