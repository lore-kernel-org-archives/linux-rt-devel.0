Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241878;
	b=aM3sK1pgEnR7esPwaCN7QRhqdCFdocj4A2e62+jo9O6BuK5fEDIs2iqItZasUgHo3IXy
	 e2TNOLFUZLJzCnOjXUddGI3FMxUnZC4Q/Uh4koNgV4wUZKkRDsIEpIsaNW2x7ovjdwltx
	 MVrTt2faUToMa2GDBX9pY5OXTPBQPur3527Gcu+6+l/Hpttu3AeB3VX5ypnC+hMwqP5+A
	 gMv4XjLAJ6qpgAuDQASk5nVJ3CmwZoPhZt53jiFe3t9AtXbFghWn3nNXdUKaddGlwpN32
	 nIgOzPrxYCCisTwUgbejXKtaEZZsDU+pO9UQ4Jzk/Yk403jSzNscmwlMynLi5sGzCeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=AoGOJSQzkyikCQcPX2WlAIu3WzAqZ6ORKBLwlH63qyQ=;
	b=tnjp+g+66SikUP8dMUpZupZAoG7DyaXhTHp+HqO28uXIoNUFkQfYpXVQKnF1YBx4w2VO
	 xnbiTgol1M2kjjAzqYZRZLZ6AYwLQk6DXEBlClNfMkNW1s/Vp4Nuo27kXakvVQOS/s5+T
	 YcZNOhVu1NRG7n/PpxRtPj1FE8TAdkQghubc95b5A3WfJ/e+Uz48YXzVUcjB9J7ksC8Ho
	 ZnGxz5JHm3tNwzNfRfl4iad0w5+6Zna5TenFPTJOsmDsyihFgo4GP4Cq7m8cwr3XTjqfn
	 DiWZ0QYElYYVlpFFCgEj9IMQIFUry/Lv7JJBiHUu9VykjY9J+TosdZ4s8rgL5gULm+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Fg2yJ+S/";
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF33606A32C
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 20:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF33606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fg2yJ+S/
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b55f4f3bb8so9085096c88.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 02 Dec 2026 12:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796241877; x=1796846677; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AoGOJSQzkyikCQcPX2WlAIu3WzAqZ6ORKBLwlH63qyQ=;
        b=Fg2yJ+S/r0lpbWle8IcxLGK6LneLVXx0VFWe8GOW8mpGx4EpTFeTPgKDlnQzVgypSb
         a6IxTfBPBpzBD4uCqlnvSeTvJx6hMJ+w50v1uyktcf53OB67/oGG6vbuVfqZfdwUevME
         6mwM07GUBvr7nSeFjphgbaWZDt7uY1ySGWN4VKx59Qt2uqfoeJCdQ2LojwcDQB0wRS13
         HYpVxxWj9E0OiKpz4lO6qLFRKTBXvLtnnEO5bjcmsycA82x+8wmIHSh2knCvC7tIcPV7
         qH8WVYzJOMUpQXyTG20mtybOA2zC3b6XQcLKLIOwUE6JUTJYift3HlzmIwVkAm0fVn6U
         /xxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796241877; x=1796846677;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AoGOJSQzkyikCQcPX2WlAIu3WzAqZ6ORKBLwlH63qyQ=;
        b=Th6Xl42sk7Rf1G29vHOzrbWPPgXwcGBNdVCf6kimNfsACVvCNW7vPRRqI2VY4QvKgW
         ZnoDQibgaH1TZE7hPhQvs21OBLOarxmtdC2OvAbPeoaLTmOv8LTqTZAp+dnyo00lHpmJ
         Xp0C9XwaROP4EUAxL/+WuVtCCDpmcVkhMReSs5NWoF9pi9PsmOmAknk4BOLmIXXGeiW1
         5PtMzrWcWmjRk1QmxkNaL42eaGTR3Kb9I3PXc8WN4hLpPnQrqokX/8KCT6xlGNH55kEk
         3njGYWQ/6aqRHfQ3Ac3EY5olxHsGK7mas/ZSBsDChmJMfzROp+EwPuSxzlcx4b0lTLLI
         QhkA==
X-Forwarded-Encrypted: i=1; AL+hErFxeq1jmbPDf6zkAx3pPBMPHoQ58+SSOBImHygR5rPX3Wi+ih0uavkFIpCdyIxi8IpNt4y42GbdZ5iXs6hJ5g==@lists.linux.dev
X-Gm-Message-State: APuU4Z8MizDGdNnF57VbUo2Ju6kdPbFyc+/URnpKCqYPi1/iFamnATrW
	fkOQDHNIy5glQgBcecsuDCajpF1aBHnN+/UJXtbksoEfXr3474KiaWmLl8xXJisiDXG/XlFq4fY
	vzSMmh0bTpSVitZqv7Q==
X-Received: from dyib9.prod.google.com ([2002:a05:7300:79c9:b0:386:b9bf:ecab])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:6181:10b0:386:b2ac:1f17 with SMTP id 5a478bee46e88-386b2ac2832mr32150277eec.7.1796241876291;
 Wed, 02 Dec 2026 12:04:36 -0800 (PST)
Date: Wed,  2 Dec 2026 12:04:35 -0800
In-Reply-To: <axBeZylFHcLfAt1u@scheduler.schedules>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261201062738.1047159-1-penghuang@google.com>
 <aw8ixo21YMqkLQe9@scheduler.schedules> <20261201211018.41673-1-penghuang@google.com>
 <axA_8qPG-WBr9t0l@scheduler.schedules> <20261202174912.648822-1-penghuang@google.com>
 <axBeZylFHcLfAt1u@scheduler.schedules>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261202200435.1156855-1-penghuang@google.com>
Subject: Re: [RFC PATCH v2 0/6] rwsem: priority boost for holders blocking
 high-priority waiters
From: Peng Huang <penghuang@google.com>
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Waiman Long <longman@redhat.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, linux-rt-devel@lists.linux.dev, 
	Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 02, 2026 at 10:18:20PM +0300, Kayra Cizmeci wrote:
> TB runs on TA's donation (weight) but TA doesn't pay anything
> to make the donation. Normally on Proxy Exec, TA would pay the bill.
> While here, TB does. TB is running early because TA wanted to run early,
> and TA was waiting for it. If TA didn't waited TB there is no reason for
> TB to run early. IMO, it doesn't makes sense that TA is the only one
> demanding this, and TB is the one paying the bill.

Fair point, that's the main accounting difference from PE.

One way to look at it: in the kernel, rwsems protect shared metadata
(mmap_lock, i_rwsem, etc.) rather than RPCs, so the work inside the
critical section is almost always TB's own work (like a background
MADV_COLD or /proc read), not work done for TA.  For short holds
(within a slice), TB runs its own critical section early and pays back
the lag when rescale_entity() restores its weight, much like rt_mutex
PI bills the holder.  For longer holds, TB actually gets the higher
share during the hold and only pays back up to its residual lag on
unlock (bounded within its cgroup share under FAIR_GROUP_SCHED).

So TB isn't really penalized unfairly; the real trade-off is the flip
side, that TA doesn't pay anything for bumping TB ahead of other
runnable tasks.  If you have any ideas on how to account this back to TA
(or bound it better) without hurting down_read()/up_read(), I'd love to
hear them!

Thanks,
Peng
