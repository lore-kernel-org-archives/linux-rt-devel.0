Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429421;
	b=v8gXASJCaHHLMrTFRsBGloH7OqFCnZXO2xTQ2G4ZmugOc6kzLdE+VG+JRy3Hj/5IGsJy
	 RAdaqUv9WQw4nzVy+jYoqRljVb2nTCONqFSwWG0zvzqPbaaLe3LmrlauZyR/A2O9+FnjV
	 APmkFcDOuFR0tzS6oswFh9K2ppbVVy0zkae8YeLTttBGFhBfFmqABtkhCr4fn2QOBL6u5
	 hMFnykYfsFq9fNhaCNCWwocP/kNhX7F/k59yIwuS+ljXeczEo47a578B69DP8dNa8t6xp
	 gzh2s4sG8HU+TosGVtKA0NAgE9nIlZUdPzJqnNkwH83IQeRqC/Xr+UD8PqIOQ+B/JoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429421;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=ZmNjBmicw2Z0BI8qr1sD5uFMuI0kXKMSmUisHjSRKMs=;
	b=DHhUHOrOATHKJQUIPOdP7AihndoftzzpqNJBkjwVChFeVFgiUq91lJA0wLedHOuBLr1p
	 plZp6eXcwVsrEcBrjhyI8K7AX2pPlbW4YOAlqeCz63E3Kj2qjvMmlhW9YRxZzx2AWfl37
	 fOqEe0GaWptlXSRG5YJLOLCF4X9e7Ow5XR/yqY3e4AUkVzOzmSL26b0GjpuTSYZ6k6rJ6
	 bPxd619K7kP7TGRAGl9VM6yPY/GgLXBldyJJe4BW6jrL871jILBSjsPh0AY7BrsN5JB3X
	 8XGHNNa4R+5cuiE6lC2qwPk1WSyWQK9huWIXFdoZ7d9VOB6Mn1L0YNIkFqJxMmPyx6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tg8UvC1F;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 522B6606A333
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 13:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 522B6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tg8UvC1F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797429420;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZmNjBmicw2Z0BI8qr1sD5uFMuI0kXKMSmUisHjSRKMs=;
	b=Tg8UvC1F0TvpWrWTb3Pn/vYazZkOgiVVCSsU6JbTGoVRdQcm+eK09ef2kUzoytLohq3kCW
	4SkLIBm9OI5+sB/BKcD4JxFLO0nWD7BGgZ9oyiIyHj7KNJM5BBDukCacQ9MpSRP+65pVeD
	uFnZrTVW0f7jsTirh6k1G/GMWulK5/M=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-335-MmrwG0rqOUK86atXB6xqng-1; Wed, 16 Dec 2026 13:56:58 +0000
X-MC-Unique: MmrwG0rqOUK86atXB6xqng-1
X-Mimecast-MFC-AGG-ID: MmrwG0rqOUK86atXB6xqng_1797429417
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-490c1867460so1285778f8f.2
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 05:56:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429417; x=1798034217;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZmNjBmicw2Z0BI8qr1sD5uFMuI0kXKMSmUisHjSRKMs=;
        b=13XY+Vkyn7qbOXj5x4tDgwd6dKI5gBemXrlUOwokN1BMmHDOBy3poGlL/u9l2+xYv0
         1WXwSf0bDnzKoYDmiGnnKgx7G+B9B5VMrjuS8xUjohISro7+0+oU2tRoMmb4KdLxSgOM
         f1tLoZ/+7QGzu3Mw90GZpqNB7yir0WAr0jjpFSXlD6umrOaDeFhSe8zi9sL1sF9vL3iQ
         Yh7jZDptbqIHnUyxx5x8uEOpEcK5sOo2HAcpffE35mMP8qHVDBvwsboiaKYOE8K7R6qL
         RrCktoUhzDRB6dbA7GpXboghgGuBzEgfs+9gFwk19yvvWW4XuOigvtccabRiKKjYwgO0
         a9XA==
X-Forwarded-Encrypted: i=1; AL+hErGVV0dRyANMOH/lPvUMD+a1WTL9SjSDF97OtAij0qg4JP7SSUD6HYklxgorNJxnvXVnxJd2zmbBiiuG3vdTkA==@lists.linux.dev
X-Gm-Message-State: AB4q+uG1TKg31v6Rtz1MWouy8fLh1TPeCKyd9FB1dtPz5lXEBINlQhWX
	uuw2gN8AsnTvQHFLQDfuY7tRO/cFVBeV3S+IWaI3Ksi3CtkVf2RpSQW/4mocvqbPXjqrYek3/2Y
	/9CvaAu5IZN2X2EuE6NNKxA+NJsd4EjsBf5/Yz8s01Us7Je/hKHxOQY/kRWMHv+4VXm+J
X-Gm-Gg: AZFdTZfwU6TuutgTuHycOhU0QJphFFDCnA/J5m9oSGTFCLNYHGDebTzV5MYjqeMmTH8
	R61/ThJdYvst7J2BbUeBbKIQc4KxkxJ9urn7/8Ng106vQo2CRsn/wGw9XSeK/sf7Oa0lRpXAV0i
	WCsX2mBpD3jYDxZcZC8cTWcohrguHzKgpK1HP7PkY20wfOLRMgvrAbeh9rb4XCfDcshv8Ws3hYQ
	qQIrdD63Z0V8MLZlp8HqCJGGy5Xw3Xfl6ut2OxbUKM+nhkb2W7fziXjnrWAH2v4MmH0fjDKQkpQ
	4jJ6ZbA5sduBA1698ECazy68cYBJyisT5e+QEvracqLwqe0WL8ZeFdAf3CqYKgNQ74bOhPoLO1s
	gIDGYAGKGigUI6xVsLLRYaYwMUYgHwKYKgkpiuWq0Bb5JOl7HReaAYrIoDfrFV/6KrdDk3Rm5Hk
	TrdZg4OB4zHsoueQ==
X-Received: by 2002:a5d:5f90:0:b0:4c9:845e:7722 with SMTP id ffacd0b85a97d-4ea596e8d83mr5254878f8f.3.1797429416920;
        Wed, 16 Dec 2026 05:56:56 -0800 (PST)
X-Received: by 2002:a5d:5f90:0:b0:4c9:845e:7722 with SMTP id ffacd0b85a97d-4ea596e8d83mr5254840f8f.3.1797429416558;
        Wed, 16 Dec 2026 05:56:56 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm5628899f8f.48.2026.12.16.05.56.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:56:55 -0800 (PST)
Date: Wed, 16 Dec 2026 14:56:53 +0100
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
Subject: Re: [PATCH v16 02/58] sched/deadline: Hold a reference on the
 deadline donor of a boosted task
Message-ID: <ayKYpSuAYeAFbvHf@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <bc7a9cfb2d6661aac7873435e2377f0f8096603c.1797258820.git.mathieu.desnoyers@efficios.com>
 <ayFRhPKS_LTS0dRm@jlelli-thinkpadt14gen4.remote.csb>
 <98dc3d7f-9dd3-4c31-8ce3-a83a971f833e@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <98dc3d7f-9dd3-4c31-8ce3-a83a971f833e@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: MUxuEfYAaV54uotPXhM0vRTUVJG1JHDA-AQTy_OuMiQ_1797429417
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On 16/12/26 08:48, Mathieu Desnoyers wrote:
> Hi Juri,
> 
> > Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
> 
> Thanks! Besides your comment above dl_set_donor(), the message of this
> patch will change in two places in v17. Could you tell me if your tag
> still holds?

Tag holds.

Thanks!
Juri
