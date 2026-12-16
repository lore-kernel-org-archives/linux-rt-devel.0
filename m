Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419009;
	b=5MMLzlpfv2ILyshAAHCUy7LeJSOlbaG1BRSM2KMJRgQNpeh9eSuja99gM8qdCjzDKJH/
	 e5VS1BUh7g3say+5WB8zwQPc8OYVuq6RojCqD97huFe3dvGnDEqsVYAqkGyXTjwG85eig
	 tOmZnf4dezpm1y8th8AXlPueUJjTyXjGuWUuYZ5Eis3du2j3hrNqGUXLawJT6LEHRjBpQ
	 GZMIB//h+a7qkXkgaLIshKpGsf0xlKKBQgtxF0sXLWLMPpBOH+zYzbUFRNl2BYgidYB3K
	 aJd/e1AU1xkm4HJe6gSaGL/wsCx+5OD9MsysprRyf6DdasY3aNokMaoX3gorzeoIMCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419009;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=i4Zg8WvOwTFh3Wvn26JIAob08J7FYhIyjE6UKCYRP1o=;
	b=AbQV2mccRZMA29KyiLq4iZCc3IZ5elAm+ktTEBLEbsjzB5BUxykdKj2BQJAP0JCB8viL
	 EL/RrboSOhZbxa3OlI0jWeMGoSeurWuBxGWHgGru4qgI4SPm9eBhFgE7pV3cFrg9/xu4A
	 /mdM8O95hZF2ofRNOnxUPPoIE9XHz3Kfkmmc3tkvaMI4/EEx89CHBdwXyrIybfdottFeZ
	 hcfRr4bSA/VlzulvEAh+sFJyBavD6A5HN+q7n2FFxgDF5PVDXiLcHGaeuhuNBTb+GYFzf
	 Aqu7cAZmTptIgR+1gvc6At61VoR4GwcEFdruwtmBpwP+IPWEmfFahn/bzKkVR4XAoPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QZJB+NtT;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A44606A32C
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 11:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A44606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QZJB+NtT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797419008;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=i4Zg8WvOwTFh3Wvn26JIAob08J7FYhIyjE6UKCYRP1o=;
	b=QZJB+NtTdo0vaDq68QfhSOoAc0R0caOQ+wNwiPaead2k7AMXIsevs5BtYlV9geetngKF5W
	FflSxzLF1sqeReYgjEwFoZRI0B2C3al5MBIEBA5w0dGToNwcwCXrosTk+ThvG/EG8bXR6w
	DgxOVjWlgjjp/fuMlyQRaOkJiO1Mu5c=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-280-4GDuOZXwN_mBvKC2fH9b2Q-1; Wed, 16 Dec 2026 11:03:26 +0000
X-MC-Unique: 4GDuOZXwN_mBvKC2fH9b2Q-1
X-Mimecast-MFC-AGG-ID: 4GDuOZXwN_mBvKC2fH9b2Q_1797419005
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc0743d26bso15760775e9.3
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 03:03:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419005; x=1798023805;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i4Zg8WvOwTFh3Wvn26JIAob08J7FYhIyjE6UKCYRP1o=;
        b=LPT0AfMxhrQEWsMaLHR41tZs1FS9x0Yp2bAZOkO6EuPwr3ioFDVLiOqCt1PBsjif8H
         FeLqKiRWgJFCSaLBjxM4mGBy9hcwnzjp8o0vbIHDrpor6v7ZDMLhvJ5dQmVMxENdp70/
         eS+3di0DzhPHamkW8Kpf3akSDObUbyCGEi37rg42HUmhfTlqloHBcEJGFzP09P+TwcCI
         PO75Y4E8OvtCLxyvhHfO9CCd9y9MLppeyY9Dcw7xpM4uLpYbwyvMFugnpG0M0fchji03
         QzkWQzjCMeSfs5rSQ2I7RdTDxKDWjsshTzmhCHrIaE7LlcUM9TvCCn3vNveL2do3FQC2
         lMng==
X-Forwarded-Encrypted: i=1; AL+hErECJHRRCpH4UbiLqeAiPg7v/uzh241YNPsRCZ5hFyzoB9IY0KNlTkQnfPPUD4u33t8Pe3fIKXQZKmTlSJ1xvQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGgFdHz+VbMRaLYKWTfB31mBM7HG/XARrlx+YGEkOobC9eaJq91
	HhbIaLHKiOIVBBp02T8k86TcqwXIjtCcrz25X8xrTSvf6v+judSgqYIUDyt11R8SVBTHf9rS9jQ
	5gv/PvhUJqZsUfyrn8D9rCxhd+6SvpEe0Nc5mg3zA4hXr/ut+37u2RtPx3KmqptfkN648
X-Gm-Gg: AZFdTZecqTKQtEdzQBGLGmtsqnDjFmUMdMNLkFUD5MuyDBftusWRsuGN6+nUj+LGJx+
	UmjYJqA9dZRpYGktJHg5y5+/rbyP3/HiRGQY5j70CIa5R+55Weanccr/mw6Mb7TcEh4PET1nbo5
	IoyXXKF8XNgNBOTsOjO7YBpPMw9OURgDg0exEiEL8Cy3y1KiECSMbmwjcCMlWC+Dnva11CxOgvI
	nGOI5an9jLRZOsbKM44jZcBVziPryrupJbfkrMu8Y5h/H6XM5dykDbaj+niNsbkZRQLzrlei6wI
	MK7tNpQEacDfsAwKs0g/jevNGAKmL9FQW644C7+ZzT8A7aEgoPJtLA0dVCnvY5UXHvvR2CQBwXH
	HyP3iV21GIbZVHgV4fHbvEIWSAO+GYAw+OqOY5CUZnOTYtiuf5WEr3Z0l20NVeDkzisOiKhAirc
	JbcFVeOZTo/Jhoeg==
X-Received: by 2002:a05:600c:1d07:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bd936bdbeamr36509595e9.19.1797419004838;
        Wed, 16 Dec 2026 03:03:24 -0800 (PST)
X-Received: by 2002:a05:600c:1d07:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bd936bdbeamr36509185e9.19.1797419004455;
        Wed, 16 Dec 2026 03:03:24 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790912sm151969655e9.7.2026.12.16.03.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:03:23 -0800 (PST)
Date: Wed, 16 Dec 2026 12:03:20 +0100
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
Subject: Re: [PATCH v16 07/58] sched/deadline: Admit a returning task without
 the bandwidth it holds
Message-ID: <ayJv-DH807B4uIqU@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <3cb41dd95aaf0ff738c39689e3182dd94132c400.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <3cb41dd95aaf0ff738c39689e3182dd94132c400.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: UTiPkV6LU0x840nj71aj2E_Ii6fHIXR_cuEcqRya5DE_1797419005
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> +	/*
> +	 * A task that comes back before its 0-lag time still holds the
> +	 * bandwidth it left with. The new bandwidth replaces it, so leave
> +	 * the old one out of the check, as for a task that stays in the
> +	 * class.
> +	 */
> +	old_bw = hrtimer_active(&p->dl.inactive_timer) ? p->dl.dl_bw : 0;
> +
>  	if (dl_policy(policy) && !task_has_dl_policy(p) &&
> -	    !__dl_overflow(dl_b, cap, 0, new_bw)) {
> -		if (hrtimer_active(&p->dl.inactive_timer))
> -			__dl_sub(dl_b, p->dl.dl_bw, cpus);
> +	    !__dl_overflow(dl_b, cap, old_bw, new_bw)) {
> +		if (old_bw)
> +			__dl_sub(dl_b, old_bw, cpus);

Thanks, this is what I had in mind. The check and the removal now use
the same condition, so they can't disagree.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
