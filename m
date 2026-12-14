Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287223;
	b=IKcHieo9O0aTw23vVyNz/FeCUa5oeCnn3Ef0+ZGGUqXI6j/CZxK3gbckcHrbhTofPvoM
	 vZs6WsBLN+TMb8kC4ETJt7RgrXw/kdHsCIhC7pOmKcMNax+nW8CHwgMzYBKyMTWiAXnVM
	 lL53RhmyoCAqN2YRCWoESZD+VsAtghRgT++cWLBIv2c/6CoBYSdZCgp18cE8hZt9+zg9o
	 BjDMIp5O759hEQm/gLeouil5vSHarnkM6CWHSgO/aGQOgwYZ0qJSI1Jnp3tHeCJqGi2gj
	 Np+6iFaIhhEfQYe7BrCbWs+2MtqfuNL4o4b3z5ZKA+O69fllLGTBiwbnP3kXS/zrfnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yBKZAptKUODIjJYOvXC6O5xqVwdK6ebWvCsU2khR/U4=;
	b=kBmf5lfO8u3WVn+7iXlKTT8mb1/RxTbf/xBGRIsH+b9xcetQYdxRmmN7AbGsU6777mF5
	 c2ejU0eXZLdb8JYw7lPfqekbAMboCFq2Ofph/AC4hPjBzdlc1lM3xlRgFuD5hKdLzQjfU
	 fMbQ+oxgeeacAeyKcCffz3UYcLx5wei39JMSw1tUnXdxGDRB4qo4RRzoLiNWq1mNdYMU2
	 XU2f+K4Vgj1t8EYF4Vsb/Nughy/u916FVc42PzXwnrvChwoKGJ5FSF9AEFmumwHepHmm7
	 Ka63inJlJilf7wjwSnDvYGVQxEuEQAT13sNV9Asu/z+GRf4pgWY0V2DMGI/P5EzvkMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=XbMDS5c6;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790E9606A31F
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 22:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=XbMDS5c6
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so4258384a12.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 14:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797287221; x=1797892021; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBKZAptKUODIjJYOvXC6O5xqVwdK6ebWvCsU2khR/U4=;
        b=XbMDS5c6pw0nRSPJmIlbpPCSgWj3urSAyjIzzdtu+NVzTXFqUrM1Q2a31DNpvyOU8k
         dqVAz2ivpemce613efn1yj5t06/55km7MGJ+6/evwlz6CLOJytv5e5r7MMkgf2wJGcvC
         TlQ22opS2m8XSE1ZkJrWjKkbWKCZNuf3196cU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287221; x=1797892021;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yBKZAptKUODIjJYOvXC6O5xqVwdK6ebWvCsU2khR/U4=;
        b=Z1/bDvQMiRRydfXz4DMozsuR+iTwZG41MNQDPW6+5LVFOM2DE7aVyrNdfk2A1DHLIS
         jgyz4nTERFs3s6bkcuBN724x0l1ezszXC1TulEFgjKhm/nMm6MKBTN0E/vKfKJLhv5mk
         iJ/8IbshzjAUD893vCSuK4x2ERmSM/C0CphKgYSdcwj/yJpNXBGoAAfh12bTGzQkBEcd
         jXdf5EyPs1xplIiRBP9dmQXq6PJ8RU0dB6TzVke8/dgF1vxkChl62AKagh1x00LDFf90
         yDhvBeLfhuK+mjssVM7G+tInV2R9i84LWxDX8JaJmG3dZzJ7U9iA9lmQhXby5Yfpavho
         aAmA==
X-Forwarded-Encrypted: i=1; AL+hErFX+yegpSozO7ov36FjmK6uoZzW1qK7YMasTzz1V+DoeYnJJ0qE4H7ILsrfwjQxQjBRCsGWiUTFO8V/5WyDmA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8MNJPeizb5biya8C52BCgF4XbvQJmYNvdIE6trbLql/hK9kBwW
	mpxBBkg/vEPfA3TLsobhnzXIi9ZfacBE9UHBOUfByQMA+ybn+weOp/O74VnWNKLs77335WUf28k
	gOKWG0KA=
X-Gm-Gg: AZFdTZf5HO2nF0ILztbcg7ySvTc9qV7ORqSvAwU4nKiR9M5aFa4sB6HfqczcmmWLVdO
	6kpyUeui8k3j3sOk3m0G/MjFupEubDL6Fw6xjpAxmgURDQxCowBtKRdp3C2+pr6Ip78RZxJZ+K4
	pWGuQkmFL7bRsZIqKfnnyekxbliI8OyaMmHpt2zKyC09FNrAnz9+OWkbZypnG0ZXVq5TxQhFSCW
	eTDOLIZ9lgc55gP1JiCUVNH6+mCurM1mCKcneTqqH0bYyew5z9FqXdAzcZ1v/LAJqAJISTJzpej
	86CfHADPEo1QBAdNNcKLPzQfxhlR1eWl+uneLhNXHDBCBYFbBhyQBo2xUwi1lNwkfUW2qB0U0g0
	Zm+aRWUKaHUqZ19EEkkgDgie4Xm2bi+pGMWw2nrwcJm0v0EiLQwHC7GOgStOizJf05iGrsnCPvC
	HfFJGHK/n14LWX+QQxKy5ICpL7NSg0aKhI/p6yQ5nralEaIH4IunQig8HujzXPbXRg9GLb9DXSE
	aEaSukFis4hv/k+LTxrQC71n2vKuGfrnOI0dkbx7D8wQaiiUnLA5tYpzGavpr1p/rSL4LwHAi/E
	o0hPO2Ss4les6ubu9lgQWRHm3/j5KtCKIyeSn17fy9t9T1MRk4aW0FAtXIFBxvvqXlriRfXaOZA
	tWXM=
X-Received: by 2002:a17:907:3da7:b0:c55:5de2:9e3f with SMTP id a640c23a62f3a-c564b323240mr31386166b.17.1797287220735;
        Mon, 14 Dec 2026 14:27:00 -0800 (PST)
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com. [209.85.208.53])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601817e57sm230780666b.83.2026.12.14.14.26.59
        for <linux-rt-devel@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 14:26:59 -0800 (PST)
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c413d329b5so9827a12.0
        for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 14:26:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE2M5ecRVnUilDs3gBvIiiHOznbt3GgLV7CyTxegjtkMrIZXxMUe4cNV3o/Cl3gj0Mca2QbtFC7BamRVrWFAQ==@lists.linux.dev
X-Received: by 2002:a05:6402:1951:b0:6bd:304b:8cbe with SMTP id
 4fb4d7f45d1cf-6c7fa0b31a9mr33197a12.22.1797287219724; Mon, 14 Dec 2026
 14:26:59 -0800 (PST)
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
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com> <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
In-Reply-To: <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 14:26:43 -0800
X-Gmail-Original-Message-ID: <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
X-Gm-Features: Aa3M54pZPBhSkGwSiRWJA-OiIimz5LoQfy7cPs-pdhNU1cGf-yN56xeBODGFOg0
Message-ID: <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 12:53, Christian Brauner <brauner@kernel.org> wrote:
>
> It would be great if we could get this. But I have zero idea how likely
> it is that this gets done in a workable state in a reasonable amount of
> time and I'm swamped enough as it is.

I've wanted a "specialized cscope for the kernel that knows to follow
indirect branches" anyway.

Something that is more of a text grepping tool than a compiler, so
that it generates call chain graphs that are independent of
architecture and config options.

I asked claude to prototype something, with your "user copies under
namespace_sem" as a first hacky trial.

I'm expressly limiting it to our normal "operation structures" kind of
model for indirect branches: not trying to do anything truly generic,
but something that recognizes our common "VFS function pointer" kind
of patterns.

No guarantees. But I feel this is the perfect kind of thing for our
automated overlords to help with before they kill us all.

           Linus
