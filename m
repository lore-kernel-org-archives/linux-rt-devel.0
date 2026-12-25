Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212145;
	b=H4z69GuQX6wcdiPpSC7VoE7v2SINU/DsnM9bb0XFDsFqQ6wNPQiT1o6rkhJJvmQGfo9p
	 Ft87BTzsxFEugW9LftTUFTHGoLct8IYyehVl63MMviWLeVndcoyOT7kDt4zqFStYFd8i2
	 xEt8j3RxfmZe5LMCrj94k9TYJO+mdrDpCNhA9D3pL241j0wC7D5c8r/zA2JHzzOlQEvKc
	 o60uyVgNzNXCWXi3/Vj9q8RwCbncXqJCR6zRfiWf6/HgNvOjoXTTFKk8+mtqXlcsVm5A3
	 m4qnZcjgCJRN7cwdqa8JQkdCtjFWXqU0kEadQ8VTngHJBfSzjqs2gF9P2RSap8fuzFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mrxbKNceRpjUKPxUHE5ah99LRwV9oltfs9PlUYUCvsQ=;
	b=lNnbCtAAu+mPQQFDbsrL62PfnSF0zZhYxrgCTmBE8HvPObbBp0Nz1MiIipiFLBglsdOy
	 47xR1Q38gew76HXKqGbfSKFgV/dMmf5Vw6q8SU/Y5N9FH/QgfA9bspocD+AIzfCa1E9RS
	 sYoD07aT5xX1ezJTLDTRQI7UHLxK2VZ7WucgEhoWkVwMy4lASg/7w7ZXIz+Nz+oviLtI+
	 keyJuBNwtooADsqxnxmmUL5LMxKn6VriISyNshToFIPneDuELDTBvxbdx4+4DTrTX/pJq
	 HbEJG0oJgTR/rUHUxUU7VAcEcs3YSfpuanFGykzzBS7B+euzOEm/xfyAqgw06DDA20Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvSLa5At;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8006606A31A
	for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 15:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8006606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvSLa5At
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3510300c88.1
        for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 07:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798212144; x=1798816944; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mrxbKNceRpjUKPxUHE5ah99LRwV9oltfs9PlUYUCvsQ=;
        b=GvSLa5At8Nq2e6uuZMmOmP47eDpUObIgfdDvGTOUegR3qD0B456RLwFViLtUa3ALD5
         hR0ebxYvuEfTbCBMw53aBlSti+6MZ5gLQ46PtmVN0dRasIxfrKOVX3NOeKPgn+mmCNhL
         v8JoKAtM0QqCUx/Uw8u/A0GMyipz5zGo81tKxl7GCHNzoVyYpGivLI90W1jTabVtQSbH
         N7oB4fNv95i2ZSaTa+4xUwjRi64XOD8lf5mPnThxsbobRIIhcICn9/tHPc58tJO4RqF6
         Nk1h6cztRKcqUEAhOs0wjFmFhQ8sbcYPr/RPBPILvnd8YYk1Um/r7rWYIswOlwgQftty
         C20w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798212144; x=1798816944;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mrxbKNceRpjUKPxUHE5ah99LRwV9oltfs9PlUYUCvsQ=;
        b=IqcmLwAtQWIVik3WeQ1j58+XDjf4XTZPOTDIf4liiv+6IXOjNEFVzz55FUofTmpr70
         FNYM8GS0DBx9lv+jUynNu8KbyoXzCw2S52jRARVNTx4KQSWJOu8yUKisWAqQyGkT0NKw
         asacsbPpIHbJOCl9M1BCYXdyY0eL8+7vcwruTMOI505FG4vnYo/DX6R5kp3vB9hhMl6G
         Owu1dzkhyQPPwCADEbwx3+a+RSdvF8hxhtOspZqPK27doEg66p9aG1qvE4iiyqewl0Xz
         vdFex+hnk0c5q9HcTPx8sr8fZXgHE8IHFZAHyvY9xPk9hEwlFatidRzSCRnpdXqkS977
         pKFg==
X-Forwarded-Encrypted: i=1; AL+hErFeF3WJ7o4HcUWoEBQ4g6eM+Jc2lAePzGDjbP2NnyY+P2bj8cvW9PAbHfnx3JHJlDSSMfHCMA4gJMs8ch6tmg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEpS5VLz+wGJr1xtefvJElng44YR7BmkL2u99O2DZNB+UsLXdJV
	nwmGZwu56eWZyFh5tlfLjzR+U59dAMRhjvhvq9zikOWF6l+HTwPh6bmY
X-Gm-Gg: AZFdTZeSVJzkgl7BdXQDbQX6bGhsWa9f8EOU5AuKjwVzayEOViwNDbdhIUb1E6CF1t/
	O8tcTA9dEfDcgma0MF8R7fdGVSnagu6ylXKpoFZY0VeZTnRJbQNQkrVTylU3z6cm7CTJRq4m6eN
	TftPZdoX9ZrrHhxIbnesRDTBfkkR+CjwAuxMd33seo5CqImjifdvwzAwIuxJHD8y8o8Fta4wHHJ
	eykDyj/kfca5WGsXRxCSTm9F9zOqKXcpAL5zHMj1Hge0A6kFyJdXC2Hl++1cbP4IHYmT8mczJMk
	0l5WSTmwiZ0BKs9MbBtVXHzJw18P+O9wlZ/T+Duz32iNNfGL+FuEQ4QZDMoWD/uLgEM3T2AvOqZ
	UtIHUPCNsbzeBVfZehyyJq49LAEUlSiEhF4E7JJlyT7BLi6pBLj8r+m82md9yAEflLOFX6Dm4gK
	z0el9UPxD/0J7QgYyALHo0erfWBjpwsQSix2gtoZg8clvjaT0yB255RGFcAcNqoaSlLjh6857iO
	LUBN5zutKxD/6lNuMFyy5zlsb9D9yKeRzdR8jQEkhGJGBlou2CYxu1xVLi4u4FcNAKf2faahmlA
	DEgXF1lqStrjEmMuwyts8qrDbLqSfs9O1qqRNKPm9CH8EGwYIJVnMhCV1bYhDFqoMLVwQZZKV9I
	OPSXGwe8TTvctoUIjppz2h9HqmsIdkRthoA==
X-Received: by 2002:a05:701a:69a1:10b0:1b2:48db:23dd with SMTP id a92af1059eb24-1c9b731b8dcmr11614467c88.16.1798212143590;
        Fri, 25 Dec 2026 07:22:23 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm59528761c88.6.2026.12.25.07.22.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:22:23 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Cc: Waiman Long <longman@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>
Subject: [PATCH v2 0/3] locking/rwbase: Wake the writer without taking wait_lock
Date: Fri, 25 Dec 2026 23:22:15 +0800
Message-Id: <20261225152218.98595-1-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

When the last reader of an RT rwsem or rwlock leaves,
__rwbase_read_unlock() takes the rtmutex wait_lock only to look up the
writer which waits for the readers to leave.

Patch 1 marks the remaining plain stores to the rtmutex owner field, so
that a lockless reader can dereference the owner.
Patch 2 makes the lookup lockless and wakes the writer directly.
Patch 3 removes rt_mutex_wake_q_add_task(), which patch 2 leaves
without a user outside of rtmutex.c.

Changes since v1, addressing the review comments in the v1 thread:
 - New patch 1: use WRITE_ONCE() for the plain stores to lock->owner.
 - Patch 2: keep preemption disabled across the lookup and the wakeup
   instead of using rcu_read_lock(), so that a woken up writer does not
   preempt a rwsem reader inside of an RCU read side critical section.
   Drop the changelog paragraph about the plain stores.

v1: https://lore.kernel.org/all/20261224115859.64364-1-jiangshanlai@gmail.com/


Lai Jiangshan (3):
  locking/rtmutex: Use WRITE_ONCE() for the plain stores to lock->owner
  locking/rwbase: Wake the writer without taking wait_lock
  locking/rtmutex: Remove rt_mutex_wake_q_add_task()

 kernel/locking/rtmutex.c     | 31 ++++++++++--------------
 kernel/locking/rtmutex_api.c |  2 +-
 kernel/locking/rwbase_rt.c   | 46 +++++++++++++++++++++++++-----------
 3 files changed, 45 insertions(+), 34 deletions(-)


base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.56.1

