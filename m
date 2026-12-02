Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191756;
	b=JQMHE+ypYxcT8AqI9plF+7ATokd7i0yZGSxoCcgnPnt3soWR3H6llpPcPZYKvRS72QVY
	 tKVhuefkFzuK8jciATLuBU9Tn1wFBx5C27q+HW4Chh7pKSDRP0jein2AUhRwl5y0FOht0
	 JIiSChCRiyrnUIlUuxCtn4pmwWnGn06EdIVWTo/XWxiZycry9/88cR6PxWiTqSMaPhpAu
	 adb27pFG0W0v5QgkVPW938v3x7n4THkLjuYDnv7mmUfiEwUdxOYTziGSsjVS4RVeXrJhq
	 jgR4NhGGVNWenJPezqdg3tbrmxGVq42+Dq7dYOywWwMvsUHMajMKWNKLiHb9lmBbn4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=n7/xgP8oHCXbHz/ksq0hmo3GBrxmer5ps0XmzqfBmhA=;
	b=eZq3ez50vXX5hvulDaClsPLzw5Z19t4zIzhechC2NMNO6WF0W/eMtz7sAZPjIbAG4vMM
	 EZuH4RhHiAQ8dotpEsv0tymcKRzjKiLCAFjwijsXq9EgDfRcFoaga8QLrC86DPVcnYZ3x
	 QLbRM5RJIjQDpfUiA0mFPnrsdws4UxBFwqKntdMRj2A826SoTuiT7EWsTII03UElYgShS
	 slOr7xLbOXdOXJpH5RouROgh6MJMoGovp3o+8EOGn5soM+cJoynZm+sc5JC8HDNdOfci0
	 o0KOgHXqrhAEJoEQHmutxQfIh0ky+201U8xvVHASPfsoFKUREcR2qG1uA0qA7ysNXgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2jnNBsB;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C726606A327
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 06:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C726606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2jnNBsB
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4b467581b98so116909675e9.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 22:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191755; x=1796796555; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n7/xgP8oHCXbHz/ksq0hmo3GBrxmer5ps0XmzqfBmhA=;
        b=l2jnNBsBgzfjfoD2qEU3mGJK63brGCtCJ8Bv3/g24oYbAaVm+YPwMyRbOyJG2X18wk
         61ldH7HpdATLQ+r3PXyBaeGy88/kU2UtGjeiCPlhMqnk9RgGxlGBIj3khxZv8kiPAF3T
         HVBaeL9VYEXD6Pc3Uj80iHOQkARjGSaCNd86f+gIidUfsBz+oP84eaWDmXihcAHWsTX2
         c2wu4YkSo5RbcbZRkROjwOT0MGI4HowfWTr3ACNKbsQDYt9U1hJMGYWOuZLaniN99SNp
         sIx95490Zo3Kc1zhYDQL2s89mIHFYh1fLDKuuU/LG9tSjxkVrizJpr2L5v+KyIbqsHmF
         D/Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191755; x=1796796555;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n7/xgP8oHCXbHz/ksq0hmo3GBrxmer5ps0XmzqfBmhA=;
        b=xZfYV9Dg2aaSao8BlqOWx3RGpR6GbWCsglcm/kBx6jjOMC/6KiR6ITPaOWV2ZIiZuy
         Ojxca/ZYBfMv0VXmbEGfeEpZdH/YsIyFyIiWhwWTAD60S7ZYRqAoW2F7VGzdzACl+KnQ
         TR8UdRP/cjnHfQrTt2iGHaARA71gFB/kQTg7iYzZU9H86w94w4hDei6e5trswYg9iht8
         av9cdIii7Wmvob6ZAp3oL9P1bPr2omHl4HinYF9ieS7wHHT4MR9sP2Ug1RFlnVQXFNFv
         3pVYz70OzXB+M1vWjkbQhWQAXJVjzBNEqwVNug9InO3aFwIh3ed5sF8Ia/vL7LFtPI4r
         Hb1A==
X-Forwarded-Encrypted: i=1; AL+hErH+9AeKDHJ9dBy9o+bU3u6GiDABIEC6QvaYhwla2hvkvmSAMsBuzKBAITrTX61IAVXUK2hAPMmJOmJX5waNjQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+P0eOHozfr5kyQeYEwR9/8jewlhDQkSxiA6dp7SC7FWc7k+I01
	pxIdlqxq1w+USIfpc1Gx+DuQnJRPOANx5vSUL7UWo9rrXSnTwJScZb4a
X-Gm-Gg: AZFdTZdHavN1U3epTSsjcS1LiPi4h9EXn9dJyO9q3EIrihmwW1UVth7El6ZihY20Pe+
	VVZC6NmDBYqlh1VdJN7nCDXnpjzPSMSgLk1xF3ShsUKV0VzHJtMBJYxVtqWAK02rBUQl4Y8MUlq
	ORTwUEjRYe4ItK9mfxMvCFyU9GhzEp6XZFgFQ/XwXuBhl+sXosv9oDwhGW1VW5Ounswlu19Ex9G
	cjdx954YH+fvJhiRiZuIcPz4hycDznZFJdtb5cEc1gqD/aEMRTm8Pm3nf2SfifMWOcMehheg8YY
	Z3dUxqr14CGRfKujQn6DZSZF81Nh2YsoRm8Qf2fUP1LY+MeFusuVJwyJ2i64DbPa+Q7BSjXr6rT
	CMW4t/mfCHmUroeymsuWsYD2XQHR8FvQjeVcyUdW1Ve8BfNNCCOACO08K3gFDo5vqcH6yM6fAfl
	mH/hCmyUXVazyIoTxyjVCqkFVl5lUi0fytOW4fGLrwN1zUjJCMXtj4Q72krMK6zbEBwBNFdAdxy
	mgilaDI6qmAKt8sC803X79Fiy7HRSiYz6JSyPqNYL+EM5sNGKR2FY4XBRMNDdbNDpBOgdQsSZnB
	RZo5qbyfN10DXASVjKQjqgTtpf4WxyW0FknKxUJLzb0xjtryvbw2KSodUpE13J5aMQGPaiGurnn
	IvOQl7oB14CCoYs0ti4XkZcZkQywx3yqoCGHhfnb1s1fb3KjmwQ49PtA/nr/KxdQvkWKhDEg6Xa
	j3G96FBLQhWm5cx+lYmCMiptZvBIkuitnymA==
X-Received: by 2002:a05:600c:a55:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bb889234a7mr744973085e9.16.1796191754463;
        Tue, 01 Dec 2026 22:09:14 -0800 (PST)
Received: from unknown748F3CBA5068 (dynamic-2a02-3100-b32d-7d01-e9ad-246b-fa87-5267.310.pool.telefonica.de. [2a02:3100:b32d:7d01:e9ad:246b:fa87:5267])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm738319875e9.0.2026.12.01.22.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:13 -0800 (PST)
Date: Wed, 2 Dec 2026 07:09:11 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Peter Zijlstra <peterz@infradead.org>, 
	Thomas Gleixner <tglx@linutronix.de>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Amery Hung <ameryhung@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Swaraj Gaikwad <swarajgaikwad1925@gmail.com>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, bpf@vger.kernel.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v3 0/2] bpf, mm: Avoid allocator deadlocks on
 PREEMPT_RT
Message-ID: <aw-1ou1al3d9BiSG@gmail.com>
References: <20261202023506.35176-1-kmehltretter@gmail.com>
 <DN9YC72FH4X6.2K5BIJGDYC6HB@gmail.com>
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
In-Reply-To: <DN9YC72FH4X6.2K5BIJGDYC6HB@gmail.com>

On Wed, Dec 02, 2026 at 04:11:47AM +0100, Alexei Starovoitov wrote:
> On Tue, Dec 01, 2026 at 06:35 PM Karl Mehltretter <kmehltretter@gmail.com> wrote:
> > locks. This is deliberately a conservative RT-only guard rather than an
> > attempt to classify tracepoint contexts; non-RT is unchanged.
> 
> It's not. Patch 1 adds new failures on !RT.
> 
> >  - Is !preemptible() in can_spin_trylock() on RT an acceptable tradeoff?
> 
> No.
> Pls do not send stuff straight out of LLM that you don't understand.
> 

Sorry I tried to revisit this after the stalled v2 discussion and got it
wrong.

Thanks for the review.

Karl
