Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147097;
	b=JX0bVtX3uyYMxEWAPJmws2V2bXZyIwotJzbdVvjnlNDpZZOrQqN5u8eM+uBQq6SvIy80
	 PG7L9IzzAHFY3X5+jZ4Sct3v90aO8Vv9djZGEVFe4G2fRQJ7NHniH/OAbjP3ZWccZmdJ0
	 FYWdxKsvh4XgW0pZKEl0RyWWzdxaVRKe4Y/50ne47agVzT3PqTkexcHo1bl6YRc/Qj9zk
	 6aeFZcT0c5ijt5ztWfbgms6jdkRxnWLLFYpTeufNEhAGdRp65sxTlmsta6YMtFOLE9yw9
	 7hMkwdVD0z9w578NuCwoeOw35NYZfr+ky/2PAtV5LyR/C2K2u1LKeW53MP1Ts0SOYvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QN54NVx2gMl2NURUP5bcTxug3t1ND/BnedviwvHjijw=;
	b=IB5bNWEk4Tn5tPUtfenaLTszXxgkdEDwPxuA0UHqHvOna0EBIyItvFQoNRX8uFtvnhBL
	 g94X440bV3JO4rq6iYLPLtWjdt77sgURnRRbEI3M3CPie560Z2jFhBTRrj6nZQXiV4uUY
	 SEV+glvHitXXxUCRvdJmx94Iuc1OC39AXyD1PMzIyZTyO1e2vskJ6pyen7nEoIBN1axPo
	 anbZFiM1Adj2t/zEOUo4Ho4EVMcY9huJ8IGxYl2Oopm8+QhKn928W2Wv1L5tuWcTkl67c
	 FpvEerjxGq24xqav0sd2y8TYD4dylj5Remte1SgB8/XBjMRcp4WHi/abeL/PrksoGyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fjJ4zH/p";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C6F60A3821
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 17:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C6F60A3821
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjJ4zH/p
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso60752395e9.1
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 09:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796147096; x=1796751896; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QN54NVx2gMl2NURUP5bcTxug3t1ND/BnedviwvHjijw=;
        b=fjJ4zH/pCZVPSIqIMgG1EBlCa/95b4kXMe3jXCDQcMMprMQjChf97ZzK3rGJmsmZNB
         OyL76qslAFlM1MhiEa+098erJtba7ycNh2KHi2KWOlpq7Rdz+N13T5jARdonDvqe7McU
         GYN0847wcraVQeXjG7lXVpE68Xj82ggBVbYc20Egmdwfdi0mgjh6DFpGTybIDfuJra/b
         0/cVHAjvKgWWuLilrXKLWq69vdX9ufO/LRqjvk9W257UHQby89u9LYtIWtfRWQd5RvlB
         hyHwzSpiIetkxWSHNNHiLKziLiOlF/yy+U0JZBEr74oSxzAwC7O1rEXmsDEBNAM9xg56
         4Dug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147096; x=1796751896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QN54NVx2gMl2NURUP5bcTxug3t1ND/BnedviwvHjijw=;
        b=cIol29hBQXKOSgD759/J2+lWdXGfBX+MfMI41kJfN1HEM9S7HB3WC8SL0MCcSgnd4L
         2RTt0TtFE+Dd8LNaPQ9AlmX3kpTW98J1+/iQkKEzDNOUQ1JZfNw6W5st/URFf5uQUZ9O
         CIFionFj4gg5Rn2NUaT0IzhAqIERgh7Dvps9bIK0pyAT1asdSsAaUbXew0r84O6ZLVOL
         LNZzoFnDxuftl/JyAmuEzIAU6LBzBVN77ViJy8Ucrj4V6REAWF92QAewLtcHyxfRVB6Z
         i5xEiEhblZ453pvGdtY+KbI5QMa19NS+ddQHO0njqi9d/M+CNuzRAqX+oQK44FnVR4dm
         1HQA==
X-Forwarded-Encrypted: i=1; AL+hErEE1NHqZS8+d7chKQxQFMBgEgnatAk8aMuQzf5QrUcrp21Lq8RlPoG5CiGKeQ0nTQqM2KaeXNznuQcDeRnpDw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9CTvfD8TpgLsMyIAZKTa1aT4TGZLyp1+xQjGfmrKMGJ6qt9Zvl
	nIuNh/+1AENI4kIiZlSubzHLK3JettczWHV5loAPBTwMdDnGm1wc47xK
X-Gm-Gg: AZFdTZe+Hf4XsKy4MWvRQW0kgfUhlsrawnMjbEMdLN+EQgKecysI+/PYEjO+Mp0DYv/
	nGQa24vOm+2puIXNFrPMwg06JEHi+1EUMLalPX1mujVtYeIK8s4dJPt19to3WCiGSoyjlbiLt12
	PdtzYyaSRlisx+Hsseti4qqY3VWxszF/C104VUqowpkrnmvE8ro3PiM6OyALHO8rcvqbvq+HQY1
	OQo1kUM0fhf5ch3R54qlcBebW4nDb61KdoMuuJ7HE4HI0oGnlmdSnMdo123d5esj1oViZX5VO+J
	Ab7ZHQrk4UAZ/S9BVPAUHckU8ZI7Lk0E64FsHYBxO2RLLXThZnhXc8ArBbhqEl+/zwaoCgVXTkR
	uSLgVI7IrNLQUe1y6aJWhZ4uiWNBiOtFDEG2YpnIrE3w7HhvDl6jdBKY5bVkMeMMPTlIojgPBau
	j9yXOSvoddNiVgpoXWTYQChPAYy7gIocMgEgPtK9HecCKRl+gT1S7XboJkSG0jxKsXtX8am4rwl
	nlkIxp7GEtVQEdkY0ef0M0jrCJx6/G8LqEgc5sA/Yyw581i4Mw3a6e7pSAN9gCAuFGQHqb/Cs5N
	hStCCsLDgLUYasQlVCyTQ8M+VGx1XXrATX6RKWeeh0SNCnBK+L1E1ZC89j7wyhocO+R353kyFrL
	7
X-Received: by 2002:a05:600d:8449:b0:4bb:8e95:8ce1 with SMTP id 5b1f17b1804b1-4bb8e958ce4mr558672605e9.23.1796147095727;
        Tue, 01 Dec 2026 09:44:55 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906d6a13sm627482245e9.3.2026.12.01.09.44.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:44:55 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Steven Rostedt <rostedt@goodmis.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] irq_work: Fix use-after-free in irq_work_run_cpu() on PREEMPT_RT
Date: Tue,  1 Dec 2026 18:44:06 +0100
Message-ID: <20261201174407.69625-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201160519.0NCaM2Ev@linutronix.de>
References: <20261130093411.5582-1-parri.andrea@gmail.com> <20261201080525.SHqAV1O5@linutronix.de> <20261201133039.7540-1-parri.andrea@gmail.com> <20261201160519.0NCaM2Ev@linutronix.de>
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

On Tue, Dec 01, 2026 at 05:05:19PM +0100, Sebastian Andrzej Siewior wrote:
> and now I am thinking about removing the RCU requirement which would
> also remove the requirement for the RCU read section here. I think. I
> keep you posted.

Sounds good, thanks.  In case it helps, Sashiko's review of Jiayuan's
v1 [1] raised a possible lost wakeup there, since the waiter is read
before IRQ_WORK_BUSY is cleared.

[1] https://sashiko.dev/#/patchset/20260325030508.321405-1-jiayuan.chen%40linux.dev

Thanks,
  Andrea
