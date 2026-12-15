Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797369689;
	b=u2HBHYdQMn/ixtYu2APwb+ToVmGqoudBO7eHHyGjskY+jB9wM9cHe8NtSqOHhEmA9Cz8
	 ZbCsl6ofciGC3EPvoUUJFhxhhuIAwwVOpACtK7i89QTzG6irjo4CdmD+sw44aplByzard
	 6PNd8fUQif3RLuzN7gfNuIvsxJDavHAsDZN3pZ8izjHZZqYSNWx7Y8opaCihsaGibkK2d
	 +CCixD8sYKwc5MVPyEWaJ1p6umQHJl0ABTXUaH1H51sYCMBSdlRKBlrp0WosuOi6ughsL
	 NqKTV+Uylrjb4lTZI4wdROXvmfxBPLCqC4a5sfIKK8j/l8oxcwPd7Qqjjq/D8LWbboQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=nz/5edDGhAXPejN+Nr7AvpN+o+WDviJ4r7JSqBGlrxs=;
	b=EGti4knuZpWIBAezVvMFNBwGOTWeuNTKw9E6xk5sFD7avTxM4xjLNO5IUtjjUS1DZwnm
	 3/J3Ajdr4k9b6syj6Z2RZSTz83W8JM4gs/zhrHNVmcVWUN6fn+NAEwsGokqCTShDx363s
	 JtKIivX7RGeDfvBGsqbOo48OzG2S9WhOyEmYLFk2QlbWi9N3fsHngZvX5E9M2xFHzBz4q
	 7wK/ch7TXIF2fvBMMmx7OptwO4u0T7MgOnRSAv3dmeaqLuLmGhity/y20Fi3SGNrM9uEL
	 K6jcJFc6Viahd5ajG5jCcpaXneDIZjxawy18JMRAW8mxj2XO3ucSPoa7hi7L2VBASNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=FLhjIa93;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7865B606A321
	for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 21:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7865B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=FLhjIa93
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67da62357acso1512552d50.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 13:21:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797369688; cv=none;
        d=google.com; s=arc-20260327;
        b=Yua/ZjhAn8IusmfDldwmU9EReCDGZMoWK2Q+yjxFG9s9pqqM6RbWDLI9eStn8nYw8t
         1Xwk4x1x5x0t6U02JjXSE+BtKeDOS6ai/uY3Bc7mE19JyMXpl9hVNJ2Jm3MMcDn6+vIz
         K7gJ7NVlsjZwvEwyemrqfaVBv4JeGolDylhZsxAwfGVyrHa6GOdRZKpr9r8wIsb66rQS
         Hq/iluXZvuP55rUNDhzDuIMWiAVoTP5f5J/7e+TMfGntgzSn9KonTnVMULWr2zHpqjD0
         qMAirbhfjh2V3/rQ23X27w4gdt1nubxAeR1tulUf7YCNyxFm5DznqDWwCVF4rV8v7jPo
         m76g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=nz/5edDGhAXPejN+Nr7AvpN+o+WDviJ4r7JSqBGlrxs=;
        fh=DUuGi1VUnd5jM2Y4nk9ckNOx26IHKcOShriQ22ljEb0=;
        b=g+obxmjzNBVRKz25U0EED0PGLdaVjxnruFlxttLQTaFv6k7pJlBhZhXuFzQ1GBAnds
         qcqOgIV/8/iYdzhzzCG4a/B7GpsGFm81hWHrGGGQ9eZsTJUBUr5W/sg+v1kWuFGXkOQ5
         DbkghaJ19BR0UA7iYfh+pkpw27fAK1968jf1pkx41kHJOUZzwAlKUjEq1H7bqbxP9qeI
         okmahO4GQdrBfzAf9593cesAEif3oynFctuHOmJLDhkr/phgspggpbZIqXQKhbgkDtm3
         7WbssRySgAIHhr/0qgcBxYJQTL773dIUtbFgF0XPzRxV43lGnCSWvkjVYzIkYJUbXuQO
         pj8A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797369688; x=1797974488; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nz/5edDGhAXPejN+Nr7AvpN+o+WDviJ4r7JSqBGlrxs=;
        b=FLhjIa93gAB5gMJ22wL/fffSP4OGtcVFViC9q0U8+MhdH2rw3JUCs5RszzW4OqMAyF
         Y4qQJryb59DDTxbt9wxghkZCS68gIjZ/KpzzJnZykQtqmPkOKwjMiVcMZbWC5e+oKRU5
         KTlP1OEx7JtjXRTpkCNnxueJp6f4s5lkAHsWo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797369688; x=1797974488;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nz/5edDGhAXPejN+Nr7AvpN+o+WDviJ4r7JSqBGlrxs=;
        b=DBRKSdI+KYfpmeUIiLOUlcu5NDzWP9btgL1RVjN2uQIFuWrE4/rBYB9MDfl6ZfDcz5
         v8QIJuV1/Qetn1XtxctrRqZjuTQpzvaNkiHTixeHjeZjy07bx7OTbBri4DwBRC/kaOMm
         O3wLQn/iyJICDWY774wORSpf4avaMN547r2mJt2Vld+Qhh2CZV0iTPf4g8CAo3+r8S8a
         Hwg3YOvuz4DWAEao33Db4ntLCHqHMlXWoCUR9Z3wg4u0yyW9wLKHw4DOXiYsTal1Itsz
         2hcmFSr+QKjY8nCBQpRXQqiI+FrcEKyKCdj39gc1bDi5IbuIhzgD6r3QUG1xXMwxQqbS
         EBpQ==
X-Forwarded-Encrypted: i=1; AL+hErEoje7VQhVTRND4ccYHA+W7Oza/lOmezK5cDWSve8OXNff3Rm20tUAMmxo77L+8+byZjBtyBgjVhPlXXHciQA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHDJoD1sMgKt6tg70ToOoYS1WaNfnCHd4SDB2V/YH1judQVG1us
	jA4GytLRBbH18b9slA3mWb9L+0ccmGlogm6MUhBHOgA5Z08IDOmJtfdJLLG+5BzrsEiNtvjo4CM
	3XfiUI+6H2k8RfBA95MJFC1C/HlWZbuZ0JTV895HN0A==
X-Gm-Gg: AZFdTZe06Z4JmVymPOqoTJvkvRtq59mpJCvT8QY1c/pmxMNqeqOMY6SDhv5/fzOVE/N
	iA1CBoEh/Zy3PiQ1tEkeQ8HosEl27i9uBhNXEc1i1LIWHfHAYoY1EqwargmhyL009Spz6AtEw6W
	B/DfeZom/OxVsgQl53ZfVUv6X2u2Z9Wiy3y39GruVh+Tyw3ZCZyE2Yy6db3Yi9L6WGKJJUoC22U
	3n9dg1RKt/Axj84ZOFUFMmrwai2f90Npx/wsoBcKVO5Q7uNyg5jVaU6xWp3vjyRibPge2ARCyff
	+gDITiN6cYTr4A70wX0qxQzg3tq5E1pIvV5jJvFOhWmS+GYRrvdlCDDICdtxj6KDNDOccHNou3T
	gC3+5d+utF7tgvrxdq21100jzoEd2jpoCYXYnLTIQS//L1doF/ODYNTrtvdHTNGACI+SFAkK284
	c2r3+hmgCBvGMZ6UfaGwP7KiBmikAecNpu/vvt/iomWrv2HolDN89501iW8kMNES2TbHqzZyip8
	2N2by1/AtowcrY9s2METwfzQVV+ydm6zibzigpAxTbZ2dUWSqtNTiv2hg==
X-Received: by 2002:a05:690e:4085:b0:67d:c638:4a0e with SMTP id
 956f58d0204a3-680a3e3212emr183354d50.2.1797369688497; Tue, 15 Dec 2026
 13:21:28 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 13:21:28 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 13:21:21 -0800
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 15 Dec 2026 13:20:58 -0800
In-Reply-To: <179735520752.3136.7988930761694782830@kernel.org>
References: <20261211-ipv6-rthdr-bound-v4-1-fe0e0d233aff@certik.com> <179735520752.3136.7988930761694782830@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Tue, 15 Dec 2026 13:21:28 -0800
X-Gm-Features: Aa3M54o9pCF81QovAcrrfQQPRFpxxcwPFTKObgAk_3waYxDVWaLnIzckvnjsTKI
Message-ID: <CAFaZ9eresdPmsQR9GvQ8s1_-HwjAq1E-0x2jhZx3rhcoWu_PiQ@mail.gmail.com>
Subject: Re: [PATCH net v4] ipv6: bound routing header recursion
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, david.lebrun@uclouvain.be, 
	alex.aring@gmail.com, andrea.mayer@uniroma2.it, rostedt@goodmis.org, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 17:20:07 +0000, Sashiko AI review wrote:
> - [Medium] ipv6_rthdr_dst_input() in net/ipv6/exthdrs.c uses the shared
>   transmit recursion counter as an input-side budget.

Agreed on all three. v5 keeps a task-local routing header depth instead
of raising the transmit counter, checks the combined depth in
lwtunnel_input() too, and rewords the drop reason:

https://lore.kernel.org/r/20261215-ipv6-rthdr-bound-v5-1-aeec68f8d318@certik.com

pw-bot: cr

Best,
Dickson
