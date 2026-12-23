Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053248;
	b=UHOct4LLadH1/ndNZfnz8/xqrB/dscR53cLTN3wl2fnDPccz/8MaC9Auqc9YiChOa4B8
	 lvnY6JwVmrfc5iMa8tDU88PK92sur16GPVLUQ0tFcUL5SaVGL2P1pR/9mQRbS8hT7WK7d
	 8TX++q7Xcv290gbdb4cu9D4AA6qAGhboBC6NVuqb+vi3/gP1gCGBpvx8sTzq48h/HBoVQ
	 +VLMe2QLX85pMMbY6D5u/YSQNzbGaZc80mXmm+U0HX6X5uqmyxMDcqQUKcRfooSWap9Mz
	 IJcUOk+wFS6tUTMbxnJ3k/E0siUbTomnPBuXSZ8SyvCgkOxhitoD9qAjsW+I8OR1gIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6nDg3Sx4uW5adRiB3NRPVBtiJPXApA7OrlTaYJlVJuc=;
	b=oMhvKF+TEOySHsNEEI6TdSTFR0+EOIjLGNIqd5Nll+H1l7gn8UW0aPLc/Zk7exoCiJ2l
	 T2GzN/8k404zyFvBul7Dpc4WZy1GZNtTUy/aQvxKYX2tvgwT7oUmg9DCK3EvvAQEFu7Bm
	 YXpNk7FqkpyFzwmMpncVIVJGwjTHSVXLmG98BWLy3ZKzs5A/IU8MD6hMcz9e0G4QyvoAU
	 4kIfQUA5r68zglhwB/M6aoqqBAkWzj9PEWhV4sgHYMy2PS9hgKLH8zhvcRYXTwKNNPnTD
	 0sD/VRmWaGw96FFFP1t+f+lHRxWXklXxER/wuShlJXutgfhigFs091zmFvq12Ptiraw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=STYv4qHZ;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C9C606A685
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 19:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16C9C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=STYv4qHZ
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1cd844d86daso635619c88.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 11:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798053247; x=1798658047; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6nDg3Sx4uW5adRiB3NRPVBtiJPXApA7OrlTaYJlVJuc=;
        b=STYv4qHZjzhQvuP66BXKzqt4hRfi8MZUMg4299bxOxJv0KfnT5Yl9fNRhWp+6ggr0V
         yDSjjN4lPrRr4ghlT26ZKCwjZP0t0hXuwET5V7mEzlTEhDn2HXLCR9poNr4T+cgThcro
         O1cSc3+/5FMancFw4ez+Cyclk7i796/M9hAGlToxA0gCSqwBg1+AUI/Yk/K+lXKcVWv6
         Vq5OmQRaiSIF0db7grTVHAgefLEEp7148JgbVaJfk+nrMHsdq5Uj8LuBeYcpgrGSjz0Z
         JlDgOuofMSWJgefTOt6Pj6kxCoOrcBYQKf+PocA+lBsclArdNYfuefFMTf3rdRaK9BYe
         oezQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798053247; x=1798658047;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6nDg3Sx4uW5adRiB3NRPVBtiJPXApA7OrlTaYJlVJuc=;
        b=a8w9HKMBJ/g1nMuqcd95u1PBcoR5Ra4QpDF9BwP+sER697tgOo4FoUqLrm65EcUhgb
         QLgJ/Q17kym331W+caaiMG9ZXCJsy8Byx3UMds4BHwOy34cJS9s0BgC4wySjzPQOKJDx
         dP6KwHKcOu33RtBCyIcc1p67LEmt6x4lQdtGNv5qKhJKNp5DE+fOUq9lSzaGGFNqXKEF
         KlY1Hs8R5wECEWWPNj0K65A7HN/pTNGITxjiowXFgYXUmNtotrC5QnrcsNz9z7IRfVAx
         I/v0y/kYWQX4CCYC9j5LveKOcTD5pDN2a82A0vLKhMKS3TwbB2y2BmQUtOHRKYSRRLq8
         iGmA==
X-Forwarded-Encrypted: i=1; AL+hErF4OKBwiC0i8+zjU9ly6D3ri1bRovzwmAWVPMnzb8YstYwB42znIKeWbWJVhaeQkvk6Ujt5Y+WwF2m+4QXvqg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFS9EM9jDkIZbK0IdBsCtKv1FS1KzUTBfs1/YZukq7LUPmP5y2x
	D9npR2JX7LFObZynJj3H5ZIrqz0CcDIInrZNUwt1RhhNskP7dYME38Tr+bi2yB1ptl2f3DZKTBz
	+tDQIpgzoot6ft3/TBQ==
X-Received: from dlbrx13.prod.google.com ([2002:a05:7022:170d:b0:1ca:c211:84d])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cc9d:20b0:1b9:6f55:96e with SMTP id a92af1059eb24-1c9ba35357amr6052093c88.27.1798053246822;
 Wed, 23 Dec 2026 11:14:06 -0800 (PST)
Date: Wed, 23 Dec 2026 11:14:06 -0800
In-Reply-To: <20261222214859.7d05a476@pumpkin>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261217170850.3003141-1-penghuang@google.com>
 <20261217170850.3003141-2-penghuang@google.com> <20261222214859.7d05a476@pumpkin>
Message-ID: <20261223191406.518457-3-penghuang@google.com>
Subject: Re: [RFC PATCH v3 1/6] locking/rwsem: Track held rwsems per task
From: Peng Huang <penghuang@google.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Peng Huang <penghuang@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-btrfs@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, linux-doc@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 22, 2026 at 09:48:59PM +0000, David Laight wrote:
> That can't be cache-line aligned - it costs 64k on some systems.
> Even on others the u8 length will (effectively) double the size.
>
> I also think it may be valid to release rwsem in a different order
> to they are acquired.
> (It is certainly done for other kinds of locks.)

Hi David,

Good point on ____cacheline_aligned. I added it to avoid false sharing
with adjacent task_struct fields, but on architectures with larger
cache lines (128B/256B) the padding cost isn't worth it. Without it
struct rwsem_sched_boost is 56 bytes on 64-bit, so I'll drop the
alignment attribute in v4.

Out-of-order unlocks are already supported: __rwsem_boost_untrack()
scans the 4 held[] slots to find and clear the matching pointer rather
than assuming LIFO order (covered by test_interleaved_unlock in the
KUnit patch).

Thanks,
Peng
