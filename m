Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184710;
	b=2LXiQPRZhlXfnuAMh1REgta7VTyWyto4V1CZN0HnKA6mcHrMlz75XyRA8x3FCjFMPokz
	 ljgw60ZJ9+z3iZOGMU/Si/CBp9f23SIvUhd/99M6Bx+DTp8HLdMMIy4p9f4aQ1zG9Cz6X
	 0HcHnSgoqH3ABuhGUU7ptCJ4he66Mc2H5TsC5sd9npUmaiqJU6/qRUcpgynjVoEjLC11k
	 QoUz181PGZ9NAndD4efrCDAqmaKwJCCZhuzPCvcUJ4W0DGnIBE2IKLCE3fijy/t4WPvzr
	 tMbZO79U1Evq0PAxt4yHWP5pv86cRYlkZ02zGku7JfGcWWjaMov5Tl/EoYB7TmZkD0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=9o2FCO+XTbJQKH5xGQoEvniH1tDT1FikSwS2jEVfVUc=;
	b=Ne4SqDD9m5nXbGCGvur75Ns2ba+2uWUh7JdQEUZ+71mlOZ3nqgKl8eOXNGufzW/m07+d
	 tMX4PeV3qIHlrn4ayvcFhLQJPm+MTp2R9+7t3AynQ8fKaEUQvB80u3WgJBF5wdPXWQc2w
	 kXhf0SVWpQYrIzGN2DG+GNzW/pSbPlwZWAJNPWrcGC4NE3xdFN5iNiQB+r0eLLKrdAVXk
	 vytgGWA2BvGhYscxiPlzBwE5Jabyj07c2EYIH2d30qjy5FX4h/ImoP5Qh9kE6Y89G8WE5
	 /dAfuYHMj4wm+Hs7yua4OyeAov1w9joS6aeODdnIcGvItjmGV9WWeXNGpavRcYhWw3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftmVUOwG;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FE8606A329
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 04:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5FE8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftmVUOwG
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso5119077a91.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 20:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184708; x=1796789508; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9o2FCO+XTbJQKH5xGQoEvniH1tDT1FikSwS2jEVfVUc=;
        b=ftmVUOwGLNEk/X5YQixdoKK7zkhYp9qpLAovLi/JoPM0Qbtf64mEYl15TVBrr4ViMR
         8lBErosc1K/rzcFTHs2LzUhCZQNQMB/KV1ewjwxZUbnPEauSCi1rIT85zH6duFO7w20x
         UvdZIjETz0rHUfesEqMstCzfvUPHP+r2lf36VAKpuiHZiFAOy+ggvbj+aF0bfIN3qheH
         QACrc1hyn3MRw5oKUUtXM0VtMyFZMiANzF6VmW2PSOgHzyCfjC1hGhUbCmqzXltGZb/M
         aVPHFssUyBheOqQoEtHd794BvmVx1ww/dZRX+aHjawnh5Fy4uQdW0BM6h0SbQFlrKWXu
         EKBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184708; x=1796789508;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9o2FCO+XTbJQKH5xGQoEvniH1tDT1FikSwS2jEVfVUc=;
        b=QZT/IhJXkzrEzV6DMIZOQETZKj6sD6uSYcw9iUQbboWcZ4T3b8cB+v14Xry9Ba0n33
         /jO3X3anTH4Y/R2qNhjc7+LqMdo8Ak5DozM+GSxzqDDl+FViWXuGGxhVIxxKm5WACnkD
         bRmQ14SpZm3Jvl1H7vHsow0XvWf0C09h6htRSSvaJdP0tNio1eC+M4db87l7V+w3GsjS
         9GXsTV9XjBEDVZ+OgqDG01M1faPHUF9oVYSo+vmu9qvr80fxnO7FHjSQZLtRg9MMz0XD
         wtGMxI+TYoq1X4TDVsvj9IaXaZX7JYnSSJGQMA4Np0l/+8Qp5FjgQVYWf08cCuTLMXqd
         QFUA==
X-Forwarded-Encrypted: i=1; AL+hErGJWpK1Llid+mrhLAhJ39MnHrZ7psN4syzamCNWjDDWZCuSOTb+XMIkxUgO/WSDzsGxeJFtIqSbf/judIXTfA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8kYTCJfNm6oRCFUrhMWz4Hp07ozbQU6I6D1rKDDsUJPwzLRnFX
	vj1JSV5URtzy2KbTS/6qwLAnGO2kSb68YhqEseu5cu9ujh1+VySCRX+z
X-Gm-Gg: AZFdTZcJuoqrydSCSEzPA2VdQIAnTYtZVZkpG3nXcSOmf/cn/CCPW6k2ngGBMQGHrRO
	iP5SOXW1D3F0Mw73O0aDNC+h0JbIvderuOXMD/jZd0dohuaxpqF/lqNuG8WsQK/bPo2jl+cd0HU
	O5G1beE0Cb8wpXWqz+O2yF0GzXnfEC3ekAdVvfVzyyVpIg0ZBDj5iZSWbF2hIi4v3fhBVUGvZ1w
	Q5OML88DZ2M8ATLLkyjnBmJcgmec2KEfjUB24SVwizZuM5YWsSwLsRS9dWofEqA3eXPHfjrJITh
	LJ5KY8bPsRnQTHDZsjdyjNdZVQWJacMCCrc/DmjRvfXfkCBuKoWpIxkkriUxPflRvA/CqN9jxsx
	emj17EqfrnYiBY3uti/ze4fwHVXfhnglx56z4IKA+0Y3Ahc0pNNhzk3nBXKYHgbMRz6hHcX18DW
	siQ6jUL/ziNAppZV//f7bzq2oLjq9TM3swJwBScZ+q7+4p5sHj3GLrtdRPVfRvD3wqOvHVN2Tls
	lz8hogamdXJCDMNCub0ONBO1nctgFMnbYNffaev1dIAg0qQpK3RsxgToYLAUtCEUtBr4up6N5bv
	sIB7gmyXG441Gtz6Bhipd56oZLN2WtxRRFpULoHM72yTLca1oZFJb3uOhB/Z/hZ1ZsOnM/gAVds
	AfFVe2kKC0wKuqXdKEu37VAdoiBAG+osKvVY=
X-Received: by 2002:a17:90b:57cc:b0:3b4:f23:43f8 with SMTP id 98e67ed59e1d1-3b41c908fa4mr35229585a91.20.1796184708248;
        Tue, 01 Dec 2026 20:11:48 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4afeaaa84sm44743103a91.10.2026.12.01.20.11.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:11:47 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 04:11:47 +0000
Message-Id: <DN9YC72FH4X6.2K5BIJGDYC6HB@gmail.com>
Cc: "Harry Yoo" <harry@kernel.org>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Peter Zijlstra" <peterz@infradead.org>,
 "Thomas Gleixner" <tglx@linutronix.de>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Amery Hung" <ameryhung@gmail.com>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R . Howlett" <liam@infradead.org>, "Mike Rapoport" <rppt@kernel.org>,
 "Suren Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>,
 "Swaraj Gaikwad" <swarajgaikwad1925@gmail.com>, "Clark Williams"
 <clrkwllms@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>,
 <bpf@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-rt-devel@lists.linux.dev>, <linux-kernel@vger.kernel.org>
Subject: Re: [RFC PATCH v3 0/2] bpf, mm: Avoid allocator deadlocks on
 PREEMPT_RT
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Karl Mehltretter" <kmehltretter@gmail.com>, "Sebastian Andrzej Siewior"
 <bigeasy@linutronix.de>, "Vlastimil Babka" <vbabka@kernel.org>
In-Reply-To: <20261202023506.35176-1-kmehltretter@gmail.com>
References: <20261202023506.35176-1-kmehltretter@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 01, 2026 at 06:35 PM Karl Mehltretter <kmehltretter@gmail.com> wrote:
> locks. This is deliberately a conservative RT-only guard rather than an
> attempt to classify tracepoint contexts; non-RT is unchanged.

It's not. Patch 1 adds new failures on !RT.

>  - Is !preemptible() in can_spin_trylock() on RT an acceptable tradeoff?

No.
Pls do not send stuff straight out of LLM that you don't understand.

pw-bot: cr

