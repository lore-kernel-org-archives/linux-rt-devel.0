Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289756;
	b=hFH+atc6RAvIslV7OIIXqzExkErVXECFoLOK6RMf+7rijofWsRNnNW7ORIHSlw2a/Lng
	 hJDm/x4agqOaj6Rt3eUVPRT7PlJPs/0aRa5l8a4MhvRBHJcGuW0SGDS2I8LMO88jkE40c
	 3HaE0LCAal1C62hbpWeO8tng8wpFxG5s7INMNgPwH3XBNnEneY7q787LT/ixVdcosC5zc
	 24yA2KDEJzP5FkgHqtv8MWq5fu/ql1p1EpYTl6WsQKEUMC/50HeTfbrU8/BZsaBPwEjoO
	 61YqM0TY1+Uvga8wPWAzluCM/5348lSfHA/ZybIwrjrYHWl9JSUuxBeDre+2Sn4JHww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y9vbM/xGR3d07mmQandtqwykeaPqAPwykANF27ZFwo0=;
	b=dMByqc4mxTYiObuw9lprSF5IJ2qEAT+RTWGDJvpWuXkySZE7LNM+9dKsIs2SXNVRGFbH
	 8L6FGCFcRr0e7m92fzop6ovWYI8se/r6kyfb09rkgvDQa+dZR+FkWmMeso8xkCyNNlhG2
	 wkKQSsOlEXhRTrCoTdKMR+eOX2ntwVrdvTe32OE7Ud/Y+9FICcBah6VpoKRMKDfc5xIc3
	 QDfxiBppwxxSSUY+tKcH4Ye5iIfonDOa4MJjAg5duvzXLgWFDGsTh5HJrkvoSlwk1vYvH
	 qTJghjYBt+kweAm4mGX94pGCYCR27EaRdIxIHIB9+UfEExbyseGXXb38D/2dSAuHW/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=ZfquBThO;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C11C7606A321
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 23:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C11C7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=ZfquBThO
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c527383d51eso30030266b.0
        for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 15:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797289754; x=1797894554; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y9vbM/xGR3d07mmQandtqwykeaPqAPwykANF27ZFwo0=;
        b=ZfquBThOUXSiM4dZQx6bV4I+oC28d5Ubb6zFBPm9yasj2y+2l3Jp74aTJmwyReVd5H
         awG2aJuIxz6mDLd5W46pC4jZ3e5SblP7k9X+IOkxVNsbmIm3YSi5Kry09AL41lO1k27l
         ikjFB9mw3Dh1n+T017uf1KNPCXGZsHMRTIGGk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289754; x=1797894554;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y9vbM/xGR3d07mmQandtqwykeaPqAPwykANF27ZFwo0=;
        b=e2spbAgpVo91s7yXzpS3iXh0/UIB1EHCbFUiCK40lohGijc1GWBbIRUxzO8K+QrdWn
         h9apZScdGf/lzIlvdF0AU4UUJzCZdvjaaK0W70TxD5NIeFt6xSF3NaXxieL0BHTsod5y
         lTf5WKvgwj4RCFxaCpgyBoWw/QPvNJsowncOufxzVgaKKOIxx+xD4OTp8LdOeNdicvFn
         xPRH1cfkHhRZj6g/f5MD9c9QFTyDRhplriQBS9hAAVGWGZs8v5vcUEke1SpTq99/CBth
         grGqyql8Af6W2VPKNB7sJ81zA1ia1SzTWGm+lGM73sysruP9188bRm7gGemV5i4heEUm
         Z+9Q==
X-Forwarded-Encrypted: i=1; AL+hErEQcgpfIEr8QUvv5MNZX5sW25rhpFYUg+auA3SDd8vcGfqwZIpj9iQ69R6BDvWoOQA4FVUGgQMVaoTsnSvZuw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHfzk4x8SrTo80j/arb48eAz74LdYY8sCXh0mxsRqfMHpUBNIu4
	ICOBBVvt2nXH2Xd9LV64Gm9zxT5c6oJEUvVyqE4wFHZHSf7OIqpGkHu/cdys3sN426G/Dfk6kET
	Du/NlIoU=
X-Gm-Gg: AZFdTZfv+gxQVMD6c5SN0KgX1TCjRU6WYU4hD/CAxvpoREep/hu/YwE4XMCNLttiUL8
	PJQay1JXHSbpyc4LjAWEwX8ruOAOjrRE4DnJfctPHeXTvVZ6PEgZKQAvbErgpSrlKS6y0oy7ogv
	mxEMfeDjfbnymD9dDen/MYdaJRh96Gy78sb4r0+iG2gQHfZwW7SfBnVNwkCuo0zF7FFyf9FDmn/
	8C4U+dgufPsHnCjamVOKMrh/AdaEdrISNS+Iwj4wCk9YjTqUNq6DeUnI6PnQcb8MVs03dBwV9Ry
	cS75Wbo5OpUb0DE/0L4JqTOVFqHHTiDgKVvVdprq3zSVstALVRuvctVHzZp13I8gcmm2BHsj49J
	RFH27nXJWM+9cEJQrasFyytregCQmnfQu0mjmuiDFFSSg5D3J8J5IM13cBk9qND8P2/MXb3qRwm
	fGFQYxdRYVP7vJVv+DHOg0C233AUocHNlHpzOMA2ZiuX/JF6mft5yGc0aXckTV6l5mmO47ehbaJ
	GbTMkaLK9zhouQm8ARBRf7/yn7uZy1JszkTLLAOSlYzlYYjPin2ZFjY4hekqslVmKFEV4/8gVvH
	80Q2/2kl71lr0X1M8xN212pIVvjat2i+vioDtEiF7P/TeEVSMRbhjLlpZGtUXD4ic7CTXwBy550
	RFc4=
X-Received: by 2002:a17:907:86ac:b0:c4c:9abd:7373 with SMTP id a640c23a62f3a-c564b3f0009mr36006266b.33.1797289754342;
        Mon, 14 Dec 2026 15:09:14 -0800 (PST)
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com. [209.85.208.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56510900e2sm4205366b.40.2026.12.14.15.09.13
        for <linux-rt-devel@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:09:13 -0800 (PST)
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso994721a12.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 15:09:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHZF57GuKm5PyLP2GXwYZ6IKiDLlP3Diw0l+e8SOmPudW7An6dAz5PRFrgApF9r0lAfKDyeBrV6G2lrv4pE4Q==@lists.linux.dev
X-Received: by 2002:a05:6402:c742:b0:6bb:82a:eb9 with SMTP id
 4fb4d7f45d1cf-6c7c5fdb4c5mr292523a12.5.1797289753457; Mon, 14 Dec 2026
 15:09:13 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner> <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
In-Reply-To: <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 15:08:56 -0800
X-Gmail-Original-Message-ID: <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
X-Gm-Features: Aa3M54rrlXzloHepkaK1TiTCyOO6FWyUhzuCTx_wc7LfB3WdzqoVKydby9lXH1k
Message-ID: <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 14 Dec 2026 at 14:45, Christian Brauner <brauner@kernel.org> wrote:
>
> Great, if you're doing this I'm all here for it.

So the first prototype was a fairly simple python script that scans
the whole kernel from the git tree - so you can scan different
versions without checking things out - and caches things by git blob
ID so that it doesn't have to re-do all the work every time.

It takes under a minute to scan the whole tree (ok, my git tree is
always in memory, so no IO) to generate the cscope-like list of calls,
and then a few minutes to analyze it. Part of that is scanning can be
done in parallel, the analysis is single-threaded.

It took your known bugs that you had mentioned, and verified that the
tool found the bug before the commit, and didn't mark it afterwards.

It follows the known operation structures, and also knows about the
special seq_operations rules.

Let my try to make it a bit more generic - right now it was *only*
looking for that namespace_sem -> user access pattern. And as you
already thought, it didn't find any remaining ones, at least with the
normal call sequence rules.

(Note: that tool does not find stranger patterns like the ones we have
where we do token pasting to generate the function names - things that
tracing and bpf etc do, for example)

But I already made it find a few other global locks, notably RTNL:

 - getsockopt(IP_MSFILTER / MCAST_MSFILTER): do_ip_getsockopt() takes
rtnl_lock() and then does copy_from_sockptr()/copy_to_sockptr() on the
user buffer. This dates from 87e9f0315952 (2015, a fix for a
lock-order deadlock). IPv6's MCAST_MSFILTER takes only the socket
lock.

 - ioctl(SIOCGIFCONF): dev_ifconf() =E2=86=92 rtnl_net_lock() (which is
rtnl_lock() plus a per-netns lock) =E2=86=92 inet_gifconf() does a
copy_to_user per address.

 - ioctl(SIOCGIFBR, BRCTL_GET_BRIDGES): br_ioctl_stub() takes
rtnl_lock(), then copies the arguments in and the index list out.
There's no capability check, and the bridge module is autoloaded.

 - With ns_capable(CAP_NET_ADMIN): the SIOCADDRT device-name copy and
the ethtool setters. The capability is per-namespace, but RTNL is
still global.

So honestly, I think that tool is *already* better than hacking up
some random lockdep test and then running things to try to find them.
It found exactly the kinds of things I mentioned: random ioctl calls
(or getsockopt) that may or may not be things that then get run in
testing.

This is why I like a static approach: it may miss call sequences that
it doesn't undserstand when the code is written to be too grotty, but
for the kinds of things it finds it doesn't require you to know to run
them.

Look what it also points out based on reading your notes:

 - exec_update_lock: proc_ns_readlink() copies the name out with
readlink_copy() while holding the target's exec_update_lock. name[] is
already a stack buffer, so the fix is to move one line after
up_read(). Christian's planned lockdep marking of this lock would
splat here first, so he should know.

 - cred_guard_mutex, a regression from this year: 4a9b16541ad3 ("lsm:
hold cred_guard_mutex for lsm_set_self_attr()", May 2026, Cc stable)
wraps security_setselfattr() in the mutex "just as
proc_pid_attr_write() already does". But security_setselfattr() does
memdup_user() internally, while proc_pid_attr_write() copies before
taking the mutex. So the locking was copied but not the order. This is
exactly the "people keep reintroducing these" problem.

Let me see if I can make it something that would be usable in general.

               Linus
