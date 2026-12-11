Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984492;
	b=lQxJCPFFrUKKK11CZw8xpB0SycNMaOsHPyhRbEPP/FtBu5FRcUbaNBeTUg/B8MoW1XQJ
	 Js/HBF4FzmMtHuiORlcUt00hsshscPmyrknQB/lUjwQ+VCXHb2XLMLRyF3ukMv1UxtoK8
	 8RoIuZa0H1HIMavJvI4MrstFWUH7pBAjWRPBK1J0IzDWZoOtIhZeTSJqLI04hr5aXj2Dp
	 7wvfEFef3aZsDvtaSGnWn2orzGgMVT7I+b98UcYQSSE0aItet06RIH2HbyLt/dAEIoXU/
	 +cU5ziyH/KKdeZ422k1IMHN+WLRbqV742Ng68tORi0svgiL6TSVOXkCAiCnEF6sXyoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=brB3K+uL4itaRRyEm6Ur7whjOKocNgKvJ5gfgYFhCtE=;
	b=MocIor2va87GnReNG4Ne0yXmFINmG7/VS6bu1k2p7wcBDfTsI5VX83vqI7nDko33Tqnw
	 PVD9LaK8WfrP564NPTZ/pc7o5eMrIfhXmA3L7kGPFAs7xn33E7a+cQdV3nj9swbprs8VP
	 OH9K/NHibu0p3Asuh5SEYAOUwLSvLSs2kwTUrGSusUvrVqOcHiz67kt+QmagrdyhZNcjb
	 ppLcPiNoULkWYTgA5kmflKfnez978dZyb7EMMC6BHn37lOVeMM5+V4XfuXk+69nsf+OQ7
	 fEjVOvX1XPkMbnW/5p//wyTOqMpsR/08j20FevKxWCzCIg9CHm+Ar8jMR3xytSjoivA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmidmoYZ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 112BA606A31D
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 10:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 112BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmidmoYZ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc29f6040eso3514735e9.0
        for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 02:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796984490; x=1797589290; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=brB3K+uL4itaRRyEm6Ur7whjOKocNgKvJ5gfgYFhCtE=;
        b=fmidmoYZlJm1r0seVJyqF2BLsoiRNqBqi9EJpSTrDTY8INGe/sn6yLuxyqwEzvIgzJ
         xCJ/y/HYiKaUNnELvXHNRWEErg6xOkR3DRZGxnQVaUVj/7DYyawODMImEpxJQO1K/iCp
         8RcaJrSLoxArLA4QBDLbQZs9B3N1QdrRsAvmLv9Ys/hwNvaggbGYFDK9VZ0gTR3od8k7
         o3+3k3pFnStP5YlibHh3x7nN/lvmT9AHi+Ym3pLMAS2r7Q4sfIlSiM8/gZl9e5j53chS
         BmOc/xVtchBQJbjnfaBQJyZOsa88r7xaiG8pvfcNl3crt4mTiVRMRN/6Qc2J3sN00gwA
         lsvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984490; x=1797589290;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=brB3K+uL4itaRRyEm6Ur7whjOKocNgKvJ5gfgYFhCtE=;
        b=CEQ+DcVGbZzZLPiKzFwxIVEas3r7QG2t/e7Fw0F8zpzxiZIxSwbUrhzuu/L+FvXzpb
         jKmQ7pZpmRxR0NlHcnuPGdXTHFNrXK/qVjkPrg5w8k8wLVxxb0FwtClkcEJyWNRTUGzm
         Ow8x6scMbOmmI0CJpPMzdjMVZnviaY509Ji79ejEZdRgjYiLuOwIcfN7oG7wedZlIEr/
         Znp8kWQLp1c+ROgtnd+J+RK0EpD+s2vJxqmSqk7Nma4M06dOijuqPzH74B2X0QbM4WS0
         opGo9h1UUsT4nVdeBlTs29pPalwxRpASjsmnH5b5/RBJDRYgiKGmcA1OryJfFUGSIRiW
         J7aA==
X-Forwarded-Encrypted: i=1; AL+hErEnklfa/u2+Cn4FEbpA+5bO6TcLFS5DJIxw0jc50jhWYezEGWN5ZOlayxNTs6m/3ap+LS7Vd90CiJ5ovrLeoQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+utK0HC02zIumW8kBIHoXlAFNdSyLHUUntlaIadITNqDsqlEdN
	Q25xi0ahQEZ7LU6mPDPSf4arynk8qIhL/sB99bq6hPiT9S9MZ99WadOv
X-Gm-Gg: AZFdTZeYyhrKlbG5/JoYpurTRSVb9tKK/i4xw/9CCWtEWthi+eJM6QdV58p5YjcmxJS
	Q22Zs5NqI18irqjnHc0GQMgAOhvVvIMz2kkP9FDtJtdJo6HuUetAWT/fosjI12Vo74wRIQXhDPV
	k2HQZORiFSt7wr+BtpimdNBIyCwKs77GNJVwh0hj8B7uGgAY1wEznxxtmueLrfa3+0CfGrjUJjl
	fHiP0OOtfDBf+hMcKArLt/jFnOna2vwi5Rm3Pmj22jn2qcqlVzjfgiIIoy01+zkd21FUcgeCVjU
	31W6+mtIQSMCVD1HuUQeVUUQpWw+TCGKBmGSJV5u8FH1XtQe72FGSYeSulocO1UkXkxMaL5oCxA
	PVyyK8Z1zDRXqQ+mJO9SsJW1r3fVB+rYMaEKOLh4K64XJ3kSR0zu8/HvabWIGP2++Kv8Z6ZKxI3
	sXs3L42ZA3h3NbXiFmIB3oJenEEZaBXyjPl0imIa0DfPwxvBs/Dbsu9DmIDc2CNd8h6k925acpE
	cbShiZmXTWvyAaOSQbwl8eDdi+HUBx8rJwqyDMa0bjEqmt6oSBCWe/GWoA5TT4YWjTgbFCL0Jdk
	t2jebjTa1ZKcwMdL+S4q4aZ0Qk/+wLTVnT5l+aXgmljeISKo6iNHHHjJQU/1Sx/li2SIuo5VpZq
	RfQCvbqqfy2HzTOqEU3JAlufVnUUSmpCRI36vjgADm8AvFVzEKz8v663j3350KDDT/YIr0f2o5Q
	NaaaVYudSGaPAeM6vFb+qUqLmo4GThByyrSOAVNdag5M/85LI/eEs=
X-Received: by 2002:a05:600c:8b48:b0:4bb:ea05:6f19 with SMTP id 5b1f17b1804b1-4bc279f8ae9mr35148205e9.10.1796984490102;
        Fri, 11 Dec 2026 02:21:30 -0800 (PST)
Received: from unknown748F3CBA5068 (dynamic-2a02-3100-a836-1e01-34cb-171c-1459-9527.310.pool.telefonica.de. [2a02:3100:a836:1e01:34cb:171c:1459:9527])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4b80e4sm36594675e9.12.2026.12.11.02.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:21:29 -0800 (PST)
Date: Fri, 11 Dec 2026 11:21:28 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Clark Williams <clrkwllms@kernel.org>, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/rt: Fix lost RT group entity on ENQUEUE_RESTORE
Message-ID: <axvN9npmlPBKZJr1@gmail.com>
References: <20261211093540.14512-1-kmehltretter@gmail.com>
 <20261211095218.1hXv66a-@linutronix.de>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211095218.1hXv66a-@linutronix.de>

On Fri, Dec 11, 2026 at 10:52:18AM +0100, Sebastian Andrzej Siewior wrote:
> On 2026-12-11 10:35:40 [+0100], Karl Mehltretter wrote:
> > Found during locking analysis, not from a production report.
> 
> Staring at this I was curious how you triggered/ verified this. But then
> I noticed this line.
> 

I guess I should have mentioned this in the changelog, not the review
notes.

I'll now look for similar issues in the HCBS series.

Thanks,
Karl
