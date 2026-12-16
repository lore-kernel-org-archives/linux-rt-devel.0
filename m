Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420143;
	b=ioK6jUYOmcjh6NCMogvplSjDs4QjL0DFN7yZRmR/r0px1BSMxgZU1mZg0CyKrbtU36US
	 8pTHom2u63V5fP9h/LtpslkVb3doq7pLwDVE3t4HiGdJmqkB9chPURZFnGvO5PXR14Luo
	 54zUwsckOhooABhIN7HlRCct03n4kKl34QeFiDsaewpnJEaJ4b1WBx4r2nM7Rn7vV14gV
	 C5VLNY7Ag51bt/9wsnyF5y+Gl31oPZ6ON+A7TuYsYYPtzCd7FAlk/mPCxf+ABbbZqgZ3i
	 FIXAe4KDGETz0pj8K9RmCR+34WWf2VdrIHgGXsBjDquT3BnS8gjR0luVrLmzqlK8enA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420143;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=mFfqPv2RWqRw/e2lwkL+Q+lwcELYeJ74EXUERQhersc=;
	b=HcxvNzVNw6Vi7th/PnUHa8ZyTc8pjDc2PV3ZFO+ylSpbjBFOJj2P0kxyOVs+ETZvyizn
	 363aOYcvPlHZYYesL0d/rGm0FBbZm0m2VcG04coYRcgQKdx01vYJiiPzNXiH156IICRhX
	 /a9TJBYD9kQWm2PTv7sX7K1it2Tw6pFbp0ZGpYymIgLA2vkQV7ECA9odgJhd3bQ0ZoapN
	 d7slm+NPaBfxjAwi9faSf6EVX8TX/4PlxodogRRFzd8JHVbjHILBFzWTDqW6rK5hGs5ZG
	 RNQEs0j/LL5r7DW+1YTcVKdtQdBpJIVhvoxqF0jkb5cQfhR4x4ZYPV0ZUv9WaMD+2zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z03XrjwO;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F11606A333
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 11:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F11606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z03XrjwO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797420141;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mFfqPv2RWqRw/e2lwkL+Q+lwcELYeJ74EXUERQhersc=;
	b=Z03XrjwOiualaj0v9Vm+JiWnu9E5/MNhhJ/H9m3XmOFE+ceHNPUB6Ol/Ym67w7c9cFLRg/
	m+h+bG5cWIzHAqVxneWaxGdjygGSJEyfRxPiA8z103vCHM873liq+VusVc85pN1kHPRVQe
	wrIpwZfyDQjAm/hEW7zrEqcJvcWswWA=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-520-BY9OKoaMPyODwCLT4PYD6Q-1; Wed, 16 Dec 2026 11:22:20 +0000
X-MC-Unique: BY9OKoaMPyODwCLT4PYD6Q-1
X-Mimecast-MFC-AGG-ID: BY9OKoaMPyODwCLT4PYD6Q_1797420139
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4915ba023d4so1358912f8f.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 03:22:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420139; x=1798024939;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mFfqPv2RWqRw/e2lwkL+Q+lwcELYeJ74EXUERQhersc=;
        b=lPLBMmYOlgcUqfrBAmI2WZWErx8qWHXlzgkQBrTDaHxTk/v1p0C0VsWiWEZvNbgfRT
         1uYBCk5VOEOqmQTOTauBqYHrDi2GiYjx2Pj+BJWUXYhylwqWy3d1BbEIIwphfaO7nEkG
         7vya9no1aNyYK1j2CXw4RH4O3E128ajTBXBU8l8Op3AtdhNjt7i4JpF8ze8bTmWvYBCl
         a7c3oQLUaxoci/tEeyQATk+DnKTnFpE1DtIZebtbuPfjxikl/y7+ngFaHCo8bpP0SW4K
         83JOXGO904fN+ssAET63l/7qNvRdDE7zj/J9UQiYk7SMU85XAtNYCcu8KBEZhZDEEiZj
         q/kA==
X-Forwarded-Encrypted: i=1; AL+hErGfIXf7SFyr2XTpsdWyjq5aQxvwZ4d2QDAokj7iCBH82moUrRPnvn6hchrAKeEPV2xN6VrwnC5ITyToc5yRIg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHEKIhXIjetqirfefTrL8G7sjFrvLLZWOGQeAE1XgRVT5tGI7Yv
	bAH3WZGZXRs47iKI0pHKxlL7npDWWgvIOnwEX8Nh085+iEsg2CU4WGVaNz/9IcFTbxsThxmPmC1
	rpzV6AN8ikojS2fvU/dpGI6ZBoIpCAo+9U5sBo18YryfJ2wqR2Ur7Y7h/z/pX3pkv+6kv
X-Gm-Gg: AZFdTZcrcGPTyDtE/IxCcnYTvfLSNOjIASgyggdiLhVhKqCQHCg+iXy/n6DYXCatOtC
	B4Fa7d2NHrUANJosNugDLnonD7ap7TfPb22Gc7wgKXEuq58cMJHD72bfraCg6n4jtJ8vooJR2Ih
	n+GHvQdw+M18dPCHq1hBvQE/qS2uRFH7rZG0/SjQB6EMZAYYK18jD9vodNLvdbCDgWrSUr/0hPO
	Qempu8DP8JqMMpV2Vu1dxuBYfNt1iTwXTVZo1KgJef1Yv3bcSX+do4IwkY2QZ92SG9Tn/AKe2Lb
	K0f11LsX4y2rnmoPCCWMlOe6s8c2/XCyv4wsxOQheam9kHWBA6wwM38g4Pxd/PiKH2HWC7aNoDh
	MuvvChirwo0wbe7gB8GyJk6RLg+KOTIu8gy1BwnA/I5BJI22UcQnZp3quWQN32WYY6+HG9d/RLy
	eRsqoJ6V6ocdrt9g==
X-Received: by 2002:a05:6000:45c1:b0:4e9:c152:4234 with SMTP id ffacd0b85a97d-4ea5cad33d0mr3332508f8f.50.1797420138561;
        Wed, 16 Dec 2026 03:22:18 -0800 (PST)
X-Received: by 2002:a05:6000:45c1:b0:4e9:c152:4234 with SMTP id ffacd0b85a97d-4ea5cad33d0mr3332465f8f.50.1797420138232;
        Wed, 16 Dec 2026 03:22:18 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm4932364f8f.58.2026.12.16.03.22.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:22:17 -0800 (PST)
Date: Wed, 16 Dec 2026 12:22:14 +0100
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
Subject: Re: [PATCH v16 08/58] sched/deadline: Leave an active task alone in
 the inactive timer
Message-ID: <ayJ0Zr04tSOTpa4J@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <bd04d1f3cd84ae3cf40d49944e1edfbdeac1eb87.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <bd04d1f3cd84ae3cf40d49944e1edfbdeac1eb87.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: sVGUof1LOhGRFmxS_ZWthbEGREnUXPb363bkbbD-5PA_1797420139
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> +	/*
> +	 * The task woke up, or came back into the class, while this handler
> +	 * waited for the rq lock. Leave it alone, even if it is dying: its
> +	 * last dequeue needs its parameters to remove its bandwidth.
> +	 */
> +	if (dl_task(p) && !dl_se->dl_non_contending)
> +		goto unlock;
> +

Thanks for splitting this out.

Minor nit, probably not worth acting on: after this, a task only gets
to no_task with dl_non_contending set, so the check there is only
needed for the server. Fine to leave it as is.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
