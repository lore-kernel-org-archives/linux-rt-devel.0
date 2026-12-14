Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274379;
	b=3Ri7+hVdyuqJgQOH+aXAboNen3TDuKEZhVQ5qoNjbasnAh7umekQaDFQh/9X/b0bn8xL
	 x1Oj0XvhhGnXvnz6GUh7gCxk5s3+CPiGkA/GS0sBNbAjYzWWCn4TDbest36C9C+9g7RK6
	 7dYshmbQvW+c/pYIlSjVl6GQefztjDkT9aYj8Un78DSSydXCzx/HBUw52k+iMGHcReLYq
	 ohmNrEhwa+blpMULlcxsasxocWruWhPnnbbAXF258CM5EyYjvxeSq7JsK9pNxO7UTSxmH
	 IC2BVfhBKPVtFOYJKDFO2Batb6jmc0dQOu8DH8Tdaq3u30DmmnKkj2RZ87OjE8iHxCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/wgbGu5oLbk7ijOiXn0oZFE7R5q/ZEiWC2ywU9tz5CE=;
	b=4UwFy0ThceRIQkRFVDyMNhLYAyZd8i1zDEa/wJ37qNE8JexdHlVCszWMd4+i2HE/A0ih
	 D8vHGdZ/G/rC/FPV7/il27LoHSVIUtJOgdgfoYEHhAhY2rv6a+nCUghzO1skcCOQzOzde
	 mYOgL2UYoui2AAyw7j4wUiXfDlhTvlWH+S1YQoDPGXw4xJVd9W/RdTigdYXNFjmv+1plF
	 +lMoZ2DOgyqsDogQsdOY7e+axgWfff1I5h/wQnGCM9/4+OVM1nm9Q2hm7mYvrr7dTkhZ/
	 9UeOvX2MA99ee0JiHlTBBU1w9YmDifzqbdJ5jXj4FrF7q0PUrML4v4g8TSIoDmN9pig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=DutPF52M;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B415606A321
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 18:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B415606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=DutPF52M
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55ee895fc8so312132266b.0
        for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 10:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797274377; x=1797879177; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/wgbGu5oLbk7ijOiXn0oZFE7R5q/ZEiWC2ywU9tz5CE=;
        b=DutPF52MAJGRKGo69ihv7ZDUni9RU0F5mc+bQxFq26FD93kjs6ZFWilkOaBZ9SM89y
         2kxtXqMbBW+s4nWiXEPFGEa1VJUvRuFFqACVSqmfjU/TDU+lCO/GZp4lXG8eV6P9dGd3
         XEz5vMEqbuxqinJHPV7jt7yhh+t0BM/lHW62M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274377; x=1797879177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/wgbGu5oLbk7ijOiXn0oZFE7R5q/ZEiWC2ywU9tz5CE=;
        b=iU5SaGB8DX2sAy6i0aI0Jxqi7s5Jm6bxIgSloLjVbQAwsQmdsZN2AkfzFkGixlrNM2
         Tqs4Y9WoiISF1gJfrqzX00qxpgBBLn59ofvyr0hOb8bwvcvkaWeM0qYOYUxdGH3RHgzf
         e0ygs1YQ+1BU2sCcTGFJHBBebODkOaOPnZCc3aWOIDAGmD0WkztQBMHtikgavXSqG9cu
         k/19ekbUc/qouy2xnzAKlsMmZYJO4VX0S9N5iL4tDMfxRwvbAH8stauyauXPmMeSolwX
         9kkiAw5OcZ23oCc6cQtSQGTYuT8p2v7n90AYZbnh87GuXaat+9SdLynfpqImSiIvpf9g
         sZ4A==
X-Forwarded-Encrypted: i=1; AL+hErGOs3t1RYF/wImZGY9wCkl45MvrrLQIzRh/8XQdG7jV0nXHVbTICj4W9JjHVUEUT0yuevPe5WAVkezT1qFClA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/egI+CgWgJwAWMegFe8+b9ar779TEbyeuRNk+KzFaPoe03mcL0
	v1rXuRXi303SZ4mbFbRg0OWlbblUCAYsep/1He0WioqedyVya1k1ffwy+W04zkQiqFKhoslUS8b
	1ce6GtdQ=
X-Gm-Gg: AZFdTZc/Rb/OB2crA8T0rd4EI741vPwDbzuMZIOkFLaosQqBxxIn5Ug27jXPDtPP1+x
	jr9B6/KK/pFfaLjfAua6OpLxhyuomqbP0C9fenIdLspZtEU75jNhdH3SdXees+/1HtSTXOr4eAe
	MKGbWMV/PmiqirqaZ7IG86a8flQIaAl3jwaRI8KeKYCJKsvpRs8fej+Cm0vZmJY2J4pBlrGKZl3
	wyFcOnnC00qhDOcC+jgY8eXhzR95YFODUTcLPnUEoviCmK7e/sIKXvf5kLdI6b115UmT30zsCCO
	lmPs7b/fPZnbwoXFKY9jI6IXm6Dov3sXAuamYiwdJIQTY7AfKCIWHXM6v+VEM1iE/r96gTjtQu0
	OSqATqGLBjHRv43v6bhMGG4mHc4RkQXNkK3MjR6pVxXLz7vntNsW8AALa8hVKmjXb8PXSNjQwUQ
	5PY3fJQhbH8JOZ2S3aUt192rrrkLeU63kR0F2GEpPWV948OlYQEOo4FmKRieT97ashRdSRKGU4L
	y8h6BtFKO9HIoCwMf0GMZFYX0K+CA2cErJ9+fcSpScUQvnC48cBUqEdaWQkmMZMjtSh/QKPX1LU
	CYFgBM26lVw0PFE/B26H/TQoKSjsyfaBQH4cT/w7lAwTvDGAS5IPW4P3lQELvPcIWGLZKrP26k9
	0/UA=
X-Received: by 2002:a17:907:944c:b0:c55:46d2:ad04 with SMTP id a640c23a62f3a-c55f3982ec0mr426346966b.38.1797274376618;
        Mon, 14 Dec 2026 10:52:56 -0800 (PST)
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com. [209.85.218.50])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a5a71sm214561866b.47.2026.12.14.10.52.56
        for <linux-rt-devel@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:52:56 -0800 (PST)
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c559930c761so517387666b.2
        for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 10:52:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFsDHmbLnLa90CjWLO1N5YOt57nkdLeSdjbh+809z5gzie/IhkmubdOa6t/xMWRPs/SAUQS5FgXzSOkspxh2A==@lists.linux.dev
X-Received: by 2002:a17:907:c490:b0:c51:ab6:1c73 with SMTP id
 a640c23a62f3a-c55f384cea9mr466715266b.23.1797274376076; Mon, 14 Dec 2026
 10:52:56 -0800 (PST)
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
In-Reply-To: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 10:52:39 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
X-Gm-Features: Aa3M54rod09SwOamxAWp4bzvJZxeybNbDfk6rOZy_4JsSLVgURuXPOSHPsjFtSA
Message-ID: <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 10:39, Christian Brauner <brauner@kernel.org> wrote:
>
> I'm not attached to how we solve this. This was the most obvious
> approach to me but I'm not a lockdep expert. So guidance welcome.

Honestly, I'd prefer something that works on a source code level
rather than with lockdep.

Don't get me wrong - lockdep has been an integral part to getting our
lock ordering working at all, but at the same time the whole "test at
runtime" has always been a source of serious holes in the coverage
because it only gets those common paths that actually get test
coverage.

So it would be really nice to have some *static* checks that don't
depend on particular hardware or configurations.

The whole "lockdep didn't know about X" is just one random example of
that kind of lack of coverage.

I wonder if we could have our automated friend simply build a full map
of "this functions XYZZY calls functions A, B and C while holdsing
locks X, Y and Z", and then just generate a complete lock map across
all architectures (and all drivers).

And then statically see "look, function Q  does a user access, and it
was called from P -> R, and P took lock X which you should *not* be
holding over a user access".

It wouldn't have to cover all locks - you wanted to mark the
particular locks you wanted checked anyway.

Hmm? Wouldn't it be nice to also catch those random ioctl calls that
nobody actually tests because they are special cases that are only
used for some odd thing that isn't run on the test servers?

              Linus
