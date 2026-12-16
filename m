Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405324;
	b=MZ+ckFoyc2TrinGYfa1VgLB2J5Dr6HDv4Hc8HTe3uOnwkzLIpl9xBqH0PxQNgLmViqn/
	 fdIZNDKU+TTVF9lPLUZlNt2CDsYjfCv0yIXoK+vwGi3FzWuZ+aRoOwyp+Qdu1hww7rdEh
	 sSiPcs4BXdpxpKvozCMD7lHAseuzD8rWkUYUizL9wc0GMMik8bnsIviA3ae6WcYiF3X2n
	 fgxvcWrAJDt2EtzL9boRd2daUyADeHeEgEnl2PVXg0H1C9JIAtE15XDpUsV7TeiSL/Q9k
	 NhVtqqlDlB8Z5j8FYIRU0uLa8ZflcVeOpz7H+6uhk9743ayl7CjBp3uI4TtsjAL1SMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405324;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=zvQV9vfPeucX1cMYqq6mBewDmClYAkXYIHeeDoyQiWc=;
	b=PwtmaZ85bCoKPGGlWhDRUgu3CwCrREbVCjjgLVUaHAwaOxvG8hbfEmURobGDtUSQRmaP
	 jknLhes4cIaGO5ee6A4/APHnsCuCvx/kqd+i5sFlsQFMODrVUb1zIocrf+kTlPDty5LwI
	 ard8V41V/0KE+fmvNupx77kU3teN2OQL46CDPBU7K0n8VH2eNpi0/KRmCWQ/D+lhmF4tN
	 LqFpIf74kCk7kSqOtNvLIYpLcRkx6Vay5bw/ljXQ5uBwc0KR5wAj+jh7C5Krh+/6JVwUz
	 a2FjqsZq9tqe2dFI4wgh/9BWFcYdOW+fw7JBvPtRIn/1hAHATSUuvxFOlCD27Gou10Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WyOEms8M;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7184F606A31D
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 07:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7184F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WyOEms8M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797405322;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zvQV9vfPeucX1cMYqq6mBewDmClYAkXYIHeeDoyQiWc=;
	b=WyOEms8MnTxwDJRwSGBoxIOdrYoKczKqZSSjfKxmSNgyEyNftJHQeztSErzESjpXg1N7QM
	IOX8AwK9kAtkLJczgmSZ/8p7SwngbQYUlS9eNL7v3RNE4hXdH4AnXRCRUuw3A+LOu1pXDH
	ZeRKUd2xPq3W3ScAcHodKiHslhglgoY=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-6-AooUBTjnPMGqPbDbHnMM-Q-1; Wed, 16 Dec 2026 07:15:20 +0000
X-MC-Unique: AooUBTjnPMGqPbDbHnMM-Q-1
X-Mimecast-MFC-AGG-ID: AooUBTjnPMGqPbDbHnMM-Q_1797405320
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4e37b35f721so1195359f8f.3
        for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 23:15:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405319; x=1798010119;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zvQV9vfPeucX1cMYqq6mBewDmClYAkXYIHeeDoyQiWc=;
        b=yk9U/qfYehLonQhDKoQN0ZaYZLC1ArgsarWpS1msV2a/Iq+aV1nBJoiQD4PP1ffDy3
         +nELmCj4w54zigjSaWQMmKxorGclZlZaljK4zUBShHyKkOZJvAEh/y98jQnIE1c74Cn5
         gICdoySrsz+Pm3+yCbjN2Wm1Val1fP+F73RrtOiC1gZ/6vkL9A2wN1lmj0oAyUgaowjM
         3CiSOStB5ySF+pqwYVjOJoojZe47LV4OqSxdnQVhSFpFbnmrCtgY33jKf2ObPXo4w9fZ
         iZnsSnTX43p6bgnooLyi6FVxegU38k5lSMfMBuso2iAnv9fJ5VEx5mjD6+gMFhAI4DaX
         6c+Q==
X-Forwarded-Encrypted: i=1; AL+hErEstrwHK2AFDdt8EdUwyNGzijTZYQlrnJPyWRGZbw5q1685eefsZYL2sRofoWdhrl2Tu4S/S8O0+DZYpHuGpQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEimR4pgHU7yllCO0PgBDB4MeYcQpHhahEDQDe2TuF+SuepUKCw
	xATIf0j0ffEBz/Rb+Q2t16r5aUA2ZG9rC5J9V+qcpTcO0+Y/eQAyyjYAej+tPatvQLMqmSl7P5N
	eQbjR748ycF3XjTH34IRi5/JcxQjmRprKL8WGhG2Z08G9Lm4PsAf8VZVG/LpTwFyW64UR
X-Gm-Gg: AZFdTZeUJ4K3o3FqdLNWc5JwkGeXJx6nmRGrPkFPNf/LIpmHSXI3sfUs3YKKKNt3Z2M
	syOArIfuj5+ktraR8J1hHZdbf+9QXgFdiKnNe6zg69OOogSgTdMmUkHH6HpwX60lOdHlT+TQIrV
	YvVvWhuMYOsZHVOt5RV6zyzNZLfWbGgnYNiLmsXlzJHXJSM4yNonyTdYRs3UepsdP7QJtENt1i1
	W9ei/K/4ZbRD2FddyR+rvXhVw/qQ8wvYfZ5n7H82teF+etUlvw1d5nZVXtvTxvK02p8tFUr50Mq
	jseB//OSUzwydgkBJ9rWzW6a1QeEXylpB6nDD4edM2nXV2/WXq9YVoY0y9dHfovJH2R0LcUNhcf
	E2UjcNO4PeC9pbUd0zw1dBZ44SO2K6LWwd+79LGRve2zdPyG6PLGD43jUOMU8QHiWORAJZkNw2S
	01zcSwILcqMN0BRA==
X-Received: by 2002:a05:600c:468d:b0:4bc:307f:e98e with SMTP id 5b1f17b1804b1-4bd936afb35mr24919035e9.10.1797405318749;
        Tue, 15 Dec 2026 23:15:18 -0800 (PST)
X-Received: by 2002:a05:600c:468d:b0:4bc:307f:e98e with SMTP id 5b1f17b1804b1-4bd936afb35mr24916835e9.10.1797405316769;
        Tue, 15 Dec 2026 23:15:16 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92876c72sm37489105e9.2.2026.12.15.23.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:15:15 -0800 (PST)
Date: Wed, 16 Dec 2026 08:15:13 +0100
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
Subject: Re: [PATCH v16 06/58] sched/deadline: Clear dl_overrun under the rq
 lock
Message-ID: <ayI6gVnrEgIsrdxP@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <5524d68937b5f9c27e71d1e7b3079e1c2d43d178.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <5524d68937b5f9c27e71d1e7b3079e1c2d43d178.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: QKj1AQ7n3nKJ5xAY0qc6hfCFKY-mbFsn5jXga5QGI9c_1797405320
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:
> check_dl_overrun() clears dl_overrun without the rq lock. dl_overrun is
> a bit field. It shares a word with other flags of the deadline entity,
> such as dl_throttled, dl_non_contending and dl_bw_oncpu. These change
> under the rq lock. The clear loads the whole word and stores it back.
> If another CPU changes one of these flags in between, the store undoes
> that change, and leaves the state of the task wrong.
> 
> check_dl_overrun() runs under the siglock. Without PREEMPT_RT, the
> siglock disables interrupts, so the window is a few instructions. With
> PREEMPT_RT, the siglock is a sleeping lock and interrupts stay on. The
> task can be preempted between the load and the store, so the window
> can be long. This was found by reading.
> 
> Fix this by clearing dl_overrun under task_rq_lock(), in a new helper,
> dl_task_clear_overrun(). The caller holds the siglock.
> signal_wake_up_state() takes the same lock order: the siglock, then
> pi_lock and the rq lock.
> 
> Fixes: 34be39305a77 ("sched/deadline: Implement "runtime overrun signal" support")
> Reported-by: Juri Lelli <juri.lelli@redhat.com>
> Closes: https://lore.kernel.org/all/axAxdNEE1Q2OuxNQ@jlelli-thinkpadt14gen4.remote.csb/
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: stable@vger.kernel.org
> ---

Looks good to me.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
