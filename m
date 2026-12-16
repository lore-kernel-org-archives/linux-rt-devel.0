Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433078;
	b=fErC6GCT+L/0IUCzgev86JT6S3aScezBXth5W9JZvXN4mIt0eiDuD9zn7MQinTDzZvbE
	 O/x+oCE85LjXqBfNCl0T9Me0okNh3CRwGsVgbI8TprDGnIX++SETn8CK0Fz2i5ADqThKB
	 R+50A0MjsYnpQaTYoxA7YPd60ZXS4VkrdCwaGfenEkm33/kTVoxSG4CeKkDhCnCQPDv6r
	 FmHEiXxWgHok5+jls2NXJy8Je1qYGGWxmh4J3WMp3hn+WTUeK6KJ6RALrwyAiabj86FfQ
	 x4+Qg8l6XEroEKN1/GCov9k4ojnT7h6XxjwVl6vW41YcIyrbOhxytNgemlFW3j2y6dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433078;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=N0JyH7ujFfzX1fbSb7NPaNEg0cs8YyvWme3OtPxv33w=;
	b=R2p2COmTYqdgIocXZP6Sfl2qxkN59P0aRaxe6vWXX/9LgrnIXOD1vuUTxTVH2zrrdUZ9
	 ZBNUAifjDvt26A3YiP4bixLBgFIHgOyciEtLxF1kAJWhYA6lHQpmsLqeq+QkyCLhuyDSV
	 gsZJt828z1vqfAxMYg5pSh2q6k81dAeKJWqUoOgJz9zlFEjR4SxjnuPVMmxax0jLlpeW0
	 FDm2RUBQp1eZVs2c+9GW2Y2K2zGQV/Ddg1zdK9cyWk8SoubtxpAXVSjYWIXkOpetd/Hu5
	 b5NQRZjn0Pd7Iy09eGDPRTxuy34ySbbSeV5MPib76h+ULkcj1SpTbVQV6npBiRjwOVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SD7Ge6BN;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B78606A332
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 14:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0B78606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SD7Ge6BN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797433076;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=N0JyH7ujFfzX1fbSb7NPaNEg0cs8YyvWme3OtPxv33w=;
	b=SD7Ge6BNYAb+Idwnj0duoCZdvmXsgPEcz3Y3r92LpAmBImLZiQS9h9bB6tm35KOC6JmF+F
	ROi5c6HH78k2VTyZ3uAJbtVC9RE63nlDFJ0qEHbesNy2RozrmLBTlJeGIjJprpg0ls4FVO
	C6hIi9iJD/GSfcEnF9e7LRJ/zNgGffY=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-680-SykyyA9ZPAW_a1UMDKM5BQ-1; Wed, 16 Dec 2026 14:57:55 +0000
X-MC-Unique: SykyyA9ZPAW_a1UMDKM5BQ-1
X-Mimecast-MFC-AGG-ID: SykyyA9ZPAW_a1UMDKM5BQ_1797433074
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c4d288b67ccso175490166b.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 06:57:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433074; x=1798037874;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N0JyH7ujFfzX1fbSb7NPaNEg0cs8YyvWme3OtPxv33w=;
        b=g8E1cdD+OJ0lH56YMDEcMo41CAE3fdzaZY2UXU3ZkwGHJrE/dc7cbGcsNN2e7ERjRi
         V5L+Rs0xgtNDArD2h7KqYDfIskGVCTHGj8kc2YUOgoCXXPJlqoqBxPWSOa9ESWwO1JxH
         spAXo8bV7yGcWAE9gDXj/T8vnCVZUDkxAgVF/mIpXyZejJSi9qPUFndWaBfFOMPylLva
         KqFNjmUCQLfaEx1il8Shy1n75f7+MDXWDf5ltDOxVqMC3vWl86H8pGr30eaUQLipSCkm
         eGurM66pWmQnGgGjDllhhQEsWDBQ7XH75yMSaTWnnwI+aGQBZ4Y40njQpMQpjBjomy7p
         mGSw==
X-Forwarded-Encrypted: i=1; AL+hErHwTgrdTj4q7uKgNAKjblC/sumcFwpOsoysdpuMkWFs+Z3HGTDPsx3G2pSy9AXHnmoHZR560tLEEdx3vKc+mg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHf1tK8MW3G0dGVBDmEHrXEVtHeLjf3WmxBEk7nLvx040FFaLq5
	kbNNYtqD+/OANbo3FvDZjdvaEDGgiYRP5CYaOLgac+Fz2OuU0AsfKgmbnRGlSnRAv7+UZBBRXur
	z94E1ahCPfUWDqdRnECfpA8zdAA3OLIB7Ev/+3GjWvWyjXxktGb9t/fKrb4RdG4wHpXD7
X-Gm-Gg: AZFdTZdQWxkKu77KSqI0bf+bQeQE0uzzsZxoRTN67ITLfvK9jcAyk3IZG4bURs09Iqc
	Z03TWtiAyk7WSKfsdqvomEqfIkZsf2GnT1zThHcMztw8JgiGHHLanj2epcoudDxxIO+1bs4j5eg
	z0OKqvvvz8oFPXbAFkVT7lhJlE99UK2i4z+oHnKeF8yXmvoQ5f3gTJwhrX/GlsEYW3PWf50XgWW
	YoTTTmjgyi8G5gsRceuw/Io5RSUvXGU8xR3of/dvU2q9DgdZpLa2mRgZWEkC8VKF4URUCMhLenn
	wijzQn4vuR/55xQg3yf2LzOoneyOSQNs7pWvcfSt9TinL+WkjPv/jRiBjidh3OEgOxc0WKw2hRx
	NRt6Ai/Rs/q5HYp3EhRpsnGRZstr8g8jeE2lxSmiRAEchbg1G8D3MnbKXrKeoBcxb5nlSjbpjQy
	G1cIUyES0Osus4ew==
X-Received: by 2002:a17:907:cf88:b0:c52:7560:ba91 with SMTP id a640c23a62f3a-c567520547bmr192261966b.44.1797433073563;
        Wed, 16 Dec 2026 06:57:53 -0800 (PST)
X-Received: by 2002:a17:907:cf88:b0:c52:7560:ba91 with SMTP id a640c23a62f3a-c567520547bmr192259666b.44.1797433073127;
        Wed, 16 Dec 2026 06:57:53 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf0absm86529766b.57.2026.12.16.06.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:57:52 -0800 (PST)
Date: Wed, 16 Dec 2026 15:57:49 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
	will@kernel.org, boqun@kernel.org, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
Subject: Re: [PATCH v16 43/58] sched/deadline: Check the runtime of a task
 that comes back runnable
Message-ID: <ayKm7QFJvKbvULDz@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <1d8949e5d063ea594c3826440b222ea73fe1ceff.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <1d8949e5d063ea594c3826440b222ea73fe1ceff.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: VIY0aVCKc-tMHGoJgNEPBT6vmesDYW0ecTqnvHgLTCc_1797433074
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> +	} else if ((flags & ENQUEUE_CLASS) && !is_dl_boosted(dl_se)) {
> +		/*
> +		 * The task enters the class runnable. It may come back before
> +		 * its deadline, with the runtime left from older parameters.
> +		 * Check that runtime against the new parameters, as a wakeup
> +		 * does.
> +		 */
> +		update_dl_entity(dl_se);

Thanks for fixing this one. Treating the return like a wakeup makes
sense to me.

ENQUEUE_CLASS only exists since v6.19 (commit 637b0682821b ("sched:
Fold sched_class::switch{ing,ed}_{to,from}() into the change
pattern")), while the Fixes: tag goes back much further. Could you
add a note for older stable trees, as you did in other patches? They
would need the check elsewhere, e.g. in switched_to_dl().

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
