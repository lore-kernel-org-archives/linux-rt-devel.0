Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431733;
	b=JDvUAZ5bexFkO522Qpsjl/LjLlxWjLrpG2KHboq8FGh3Bl/0faJtumN6Ba1rfy6OHyNh
	 mbVjezazjjwRcjPnN5Lsm1ltwGx6J4bNTAP2kwcMeCDqFCNN+c4MKXpea0QZcB5jk/oUc
	 eHqsbIakknAYY5me3JWQ0cOGNFaIG0ExY+mycZdTFfyJKNOGRBtGqnKO7Oa0azP2MoCKp
	 CSGT1rl9wp/Q+hu5SMo04uaCukwlPGHiHYo7E9nt5URwIEUJW3uSssZYXoRp4ShnJbHw8
	 PfYEw/r5t0kDQxpvRUW7AQWzkFoRSVNtwP57M8EjsV/l4IfAQmovEQUHWJ6ZW3ZnUwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431733;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=C/L2eoKpXMF4/HpsrsSpPl6Fvla4IpV9pUEb30Meo9w=;
	b=w3mm5/JB5Qn2cq4OWjjQ7glAcW/mUfle47dDxQeA7e8B72a6+CNMGUL6VilnNRdri1CB
	 VddFgpZ4cvSwewLCceJMMwTUiTVd6BX7jgNPoPsP9QhTmwawGhF9llyOJZ9JkVL8iM7Xq
	 agiz+Cfhjr894/QUV7bhxiWj2TR2IwooV/W6KAhNUmF3tKKxAQ1rISupDGPa2gk66C5/f
	 /VwdpDQ6tBZYbGpL+CANmrgOkTsoewnM/4ofDgCq820jk78yKfVDugOQNNvSPw1Ap6+0C
	 uV1w6hvCw2ljo+0xKRU+AP0ewBoXOVHuhhAOZQR3lyAN777bUe2ZcINZmT67CpJPq3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SLpN9eFf;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B3C606A32C
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 14:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B3C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SLpN9eFf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797431731;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=C/L2eoKpXMF4/HpsrsSpPl6Fvla4IpV9pUEb30Meo9w=;
	b=SLpN9eFfB3ViiSE0LFigH/BvA3CtNXps5PZka1NgCdVSeflKYpNBSY4g9IGkqD6RCqqQnj
	KQ725sV1jLE5S2dpf6qkOgVfYIu44UTg2RmlZjMWRpQX8fjgOHqJo9ssd4tFPaoU9P6rpO
	LrGvLmJCXCOjZOiWG5y3kKzQvmfQzH0=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-197-Zqm3R7fjOrKkeCIB97xsEA-1; Wed, 16 Dec 2026 14:35:29 +0000
X-MC-Unique: Zqm3R7fjOrKkeCIB97xsEA-1
X-Mimecast-MFC-AGG-ID: Zqm3R7fjOrKkeCIB97xsEA_1797431728
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48e011829easo1310622f8f.3
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 06:35:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431728; x=1798036528;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C/L2eoKpXMF4/HpsrsSpPl6Fvla4IpV9pUEb30Meo9w=;
        b=e2U9vyTTJs4PPdWvphKj6qGPUyvTwbVH6zmNJjHaMigrpyb84Ivf6BH8S3bt9h8S5+
         AO6DCNlX5Gvi8maw0BOWC/+xA0CEVZICz7OnMqhjIPqctWsv7BkzItwOMPmZIq/rrgY5
         ErQW3Yp+rTWVZhlLYBZM9zf+h5fvoYRsdqE9ui8sXwOmBTL8kSmTNoK1vpXPYDa3D2Gk
         fKyi2QPB19deN3PXBx41VyPc7rckOof8U03sLOz1UNN89LVGnXue9/xswTbqi/bHF/66
         Os/KS4L60jEV3v9yp0tTxsMCVra23RICGNNWNNRd0PxTBHTAKwSFeauG55NAMmZ95Vx0
         TCww==
X-Forwarded-Encrypted: i=1; AL+hErHYOh79Px5AKQ6pHWNZKSess9LI9QKC/gwQVgPgRU/lyAWMdkWxAcLzN4nSP8VPC7Ih8q/M17b7+Hkq3XCbeQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEZqDDhGnspnBdDULeMunK6Scmz1TIcJuy/65LfDWjtfc7JDpgp
	GiiNVwmpCs0mPBl/xme6p0o9cI8SCDql9ledM5bcQLsw9QZoUk2Aly7lUBouXktepIzJ7X0MmQB
	/YZBYQVeKOAgUWvNO0qepOK6U2ZUa45RQXIUqTYs6ASSuqKNWM4P1GXXYPh8vtuLts7n0
X-Gm-Gg: AZFdTZfzlnUJRhR6LYoJp8yednUe7QOIxLVmFbTBdwD3qIN5aDmXO5rIHAU2I24/tgj
	SKHt795j20Mq0MLT46kSLoZCtkWwemcUKcE6ICnU4IY4Q+QRiYZabL2OKJ0T2AVm0TSAv0Bkw13
	i2jBMdqnPh41WIMzYt/QLymPncEka3Te7HhbeUeo5lyI0V8BT+6wHfM1Qy2S68esqJ/13H7+hg+
	Xed9xy0ISrOyT9V9XW9DQlGFMdgGLwFDGBk1Tg5VMy7zrc9qWlD1h+3PAtC9Vec/lsWq8OMOW8c
	l/8mrHH7wQCz9x8XxTyo+FEj6xJMx2OXOa4GomMqumLZjl+QlebbVdxD2g+le12vWjuWrwHO8dV
	nEuHV033QIIR/r23IbUcq5Hsl4GXWVcSodg6cZAPliJ6Zl1mMZ0lmAyl3+K6QmHIGwig3SnOorX
	8z8/F6OR6PKRCRRA==
X-Received: by 2002:a05:600d:8402:b0:4bd:93ee:fd9e with SMTP id 5b1f17b1804b1-4bd93ef2745mr34986845e9.21.1797431728289;
        Wed, 16 Dec 2026 06:35:28 -0800 (PST)
X-Received: by 2002:a05:600d:8402:b0:4bd:93ee:fd9e with SMTP id 5b1f17b1804b1-4bd93ef2745mr34986185e9.21.1797431727889;
        Wed, 16 Dec 2026 06:35:27 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f261fsm5916370f8f.46.2026.12.16.06.35.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:35:27 -0800 (PST)
Date: Wed, 16 Dec 2026 15:35:24 +0100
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
Subject: Re: [PATCH v16 11/58] sched: Keep the exec_start of a running task
 in normalize_rt_tasks()
Message-ID: <ayKhrLn03NahRkNu@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <227e733773bb23bf782cd692cd79eebb1c47b4c3.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <227e733773bb23bf782cd692cd79eebb1c47b4c3.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: gib2phdJlwoQgYlQntTaWguENacNiNWgQnC4LzwwxGE_1797431728
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

..

> @@ -9381,7 +9381,6 @@ void normalize_rt_tasks(void)
>  		if (p->flags & PF_KTHREAD)
>  			continue;
>  
> -		p->se.exec_start = 0;
>  		schedstat_set(p->stats.wait_start,  0);
>  		schedstat_set(p->stats.sleep_start, 0);
>  		schedstat_set(p->stats.block_start, 0);

Makes sense. A task that isn't running gets exec_start set when it is
next picked, so the reset only ever hit the running ones. It was also
written without the rq lock, so dropping it removes a racy write too.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

That said, it feels a bit out of place in this series: it fixes sysrq-n
for every running task, and the deadline effect is one of several. It is
already 1/7 of your sysrq-n series, where it fits better. Could you drop
it from v17? Feel free to carry my tag over there.

Thanks,
Juri
