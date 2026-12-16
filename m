Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430859;
	b=QtUo3orj2Th5J4x1h/ihY3ksKBhtlS1Zrp8k1Km+rqVOSPciShU7zfEE0QYOJnQj4RKl
	 it7mfH+Gz7cEU7e30t+3Lj4uEqaTwBRb+260pIyj+9/4fAb/PTlZjNXhdKS5ZPEJYvhgB
	 3N+g0jmjvAE1ytAbL2KzeqR6JXwbVWz8Pe2bBDUOnvigeAhNUWnz/VFLv0mh63PcLSzoR
	 /8x8NdZdrYAml7aKh7KbUGpWwnOX+PV7zXOrgWxlYZyusRo/+/31flQ3Rc+QYHeNhGmqA
	 q4sjXiI1csCGkARbysJYaDy5K2XGF/ff0d+6eVV2a+QLkDmhMJ2U44a4VEe5DMzZDDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430859;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=LS1c25TaJr47jE7D2eYEWfT+lmznH2EicZ6gHnSuB8A=;
	b=h8t9Jfgv1w9Ig5I5Hjmg1/9/iel3PKVAEfnnwvO15jljG4lWZd5H3etKjwnrInFG/bj2
	 8QJAsYHipTE7QKuPrjyXC9hDXfm75IZ3tQgcYuX1S2lD+uAMhXt1pGHyPo0Tg6v75YnhM
	 sXfPxQ+sjU/Nqjz/+7ivQTWxcZ66iLqyoKdKkL9/SGzNjs4UBQxRzDdFyxX7inrWbfSxA
	 aL3vi2uhZ3U6axhQZrEkVXp+92/d6itLGPssybEpO/ZKj1E2581owUWY4Ar2IiGF68OGc
	 agrKYn6HCjujiDIojr+MmFAqGmgQbBQcF2dKSF79JDrWc1xOAkEYTwfeDGHbZz8RYiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HlgsuWYL;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07A2606A338
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 14:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A07A2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HlgsuWYL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797430857;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LS1c25TaJr47jE7D2eYEWfT+lmznH2EicZ6gHnSuB8A=;
	b=HlgsuWYLG11LNMyKLeIOQtNOtD7vnzr5DlBI2fIsX1i73c03mLoNY4VYcrnjA5khev/gOW
	LeCxWNq2DYl1B4L4SD4PAnFGj95aw3FVU6/HHxd32PFVsXnUiuScqawF2EDhv1NDiJoPSJ
	NGdOIAqnPjh07Izb5ikTK9hxSpEIdow=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-82-xD4gasiZP36hrmPHG-pbag-1; Wed, 16 Dec 2026 14:20:53 +0000
X-MC-Unique: xD4gasiZP36hrmPHG-pbag-1
X-Mimecast-MFC-AGG-ID: xD4gasiZP36hrmPHG-pbag_1797430852
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4a589b28bddso1305431f8f.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 06:20:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430852; x=1798035652;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LS1c25TaJr47jE7D2eYEWfT+lmznH2EicZ6gHnSuB8A=;
        b=MvWWpGfoxTu4PbeB6mOZ0pB/ZPXlAV5ygVLL2MsDObdWDt8aFi2ommggvoeRxEY+iw
         KOyxhxqg1DhRCo1uMNXPJOE5KyNnJzBqckFuZzXunXw4tiz7iO40Twway/FUiZUNppTI
         Mm7dl5Or6yAQJYNjeIGzqmnFkkGJcVn44+U3gZRahgWRdtWpeTA9cKGV6lU6+4uIL/nB
         n3CfelyVJ4ha/4rFam9q689qtxCsaiiWU5fjDFWnLZL6g4MQtJtZ+8tb06addj7ePOIT
         WF6C/Q+2ewxr+lP25/YNhiOWD51UmZwsEXVOmaOnipm58Uaba43PGNC0YaQNT8miMgqq
         TB1Q==
X-Forwarded-Encrypted: i=1; AL+hErF18mUl0ILtQGSBkrhdW/wJz0BOLTqUb4ExoNGHcbcX9N8S8klz8QGDAtQgnV7hOebnrA8fv54Ky7/Is2+fCA==@lists.linux.dev
X-Gm-Message-State: AB4q+uH/zLuUpjLGbIGBiz2R73nX3THX2xEnXyR5L3a2AZcNkc5ucZYD
	Oc6U0r0cS/KwVLTRaEjYf9mTLkU1+EjQt+w+uc3/f6NrnFdbiMWICIbTDAYqBz68uLsftvNzwCO
	VIUoSAwqmctVyj1jIkT1AM8+PJSe8Nrli0VdXQJIfBLrj4X+QrSSj1fM+52EXzbmeZOdb
X-Gm-Gg: AZFdTZeKh6k3o+lvPpApaaHSuZ/YsaC8p9jL4ptsUr0uh9PAiUCu3CgHeMZzVHmWQvk
	70nOu7qkr1ja9/K0WRaCls6JNsNq9av37xSe4Y54jkAq8FOC6lQQrxdjl373V1cKBayDTwKKWRl
	mxbZ/XrdfxIWMP6AkoXbgtwuX61YyzcZTbGT8PUwqV3K4cuaWU4VKmFDahZ6kJnLt/CnQVnrYsu
	0eY7hdlqd19oZK7eXz43HrHS78mL1osmN536DvJ0caj032XAePCRhkE6ZV7If1OI1oTOFtyaGhQ
	u05UrDhSSkuJK9m36T25m2rfxlwtY2Imm48NVrS09lej6aimedw+lhiurJhyWFSFV1jF+PWK3GY
	gsduuaWsRRkB1MUfyeplEf01ZRXA8CJcsgKJLbqrdYyPZYPo4a9YsVAxC6f/Im4sETbQy2fAhPJ
	Ehk1opDUYoBU/A3g==
X-Received: by 2002:a05:6000:420d:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4ea7f47fdb1mr5891886f8f.31.1797430851806;
        Wed, 16 Dec 2026 06:20:51 -0800 (PST)
X-Received: by 2002:a05:6000:420d:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4ea7f47fdb1mr5891808f8f.31.1797430851339;
        Wed, 16 Dec 2026 06:20:51 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm6061737f8f.51.2026.12.16.06.20.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:20:50 -0800 (PST)
Date: Wed, 16 Dec 2026 15:20:48 +0100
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
Subject: Re: [PATCH v16 10/58] sched/deadline: Clear the default root domain
 in a rebuild of the accounting
Message-ID: <ayKeQA_Bw9MrP41C@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <f3e7cbea0a2d3974cbe8b9c9c9809dd8d26348a0.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <f3e7cbea0a2d3974cbe8b9c9c9809dd8d26348a0.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ptMOo9SlUCOujdbhIKanwdx8QF3OJ2gDmTOBMgOs_q0_1797430852
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:
> rq_attach_root() adds the bandwidth of the CPU's fair and ext servers to
> the root domain that the CPU joins. It does not take it out of the one
> it leaves. This works because each rebuild of the sched domains ends
> with a rebuild of the accounting. It clears and counts again every root
> domain which holds a CPU. The other old root domains are freed.
> 
> def_root_domain is never freed. A rebuild passes each CPU of a root
> domain it destroys through def_root_domain. Before
> commit 2ff899e35164 ("sched/deadline: Rebuild root domain accounting
> after every update"), the rebuild of the accounting always cleared
> def_root_domain. Now it is cleared only when an offline or isolated CPU
> stays in it. Otherwise its total_bw grows at each rebuild.
> 
> A server admission on a CPU in def_root_domain, during a later rebuild,
> can then fail. In testing on tip sched/core, a loop made and unmade a
> partition root. Meanwhile, about 46% of the writes to a fair server's
> runtime in debugfs failed with EBUSY. Loading scx_simple failed too.
> Unloading it warned "failed to re-attach fair_server on CPU N". The fair
> tasks of that CPU then have no server, so a busy real-time task would
> starve them.
> 
> Fix this by clearing def_root_domain in the rebuild when no CPU is left
> in it. With this patch, no admission failed in the same loops.
> 
> rq_attach_root() could instead take the bandwidth out of the old root
> domain. But whether that root domain counts the server depends on which
> CPUs were active at its last clear and at the attach. A wrong
> subtraction would wrap total_bw below 0. The root domain would then
> refuse small admissions and accept large ones.
> 
> Without CONFIG_CPUSETS, nothing clears def_root_domain, also before
> 2ff899e35164. This patch changes nothing there. "sched/deadline:
> Rebuild the root domains' accounting from the task list", later in this
> series, fixes that case.
> 
> Fixes: 2ff899e35164 ("sched/deadline: Rebuild root domain accounting after every update")
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: stable@vger.kernel.org
> ---

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
