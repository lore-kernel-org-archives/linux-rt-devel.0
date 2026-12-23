Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001787;
	b=awU+D7HJbX3LRsrn2XvSW7X/7ftTJdZCCA4n2RKzSgFtMRxL/IalVUY5uTjEec//oVwp
	 3PUQ+hR34sYUlGPArfh4+hvipN7NdGGIOh7mZIJcJJbqi9eyxlfuXEKzEE9NmxD0GgoI6
	 2D42Dd3+9wbsK3pAX42iWgIB+SzJY3QAdCWk9lyeCAGx7tp2dWrA2eYgzrqKUkyhMHE52
	 RIf93m3MtckswEu3NKxI7n5HteIAjWq4FU8lZAyoPHL3ARIk/Tkq4O/s18EH2xZlkpuks
	 ENBki19Kj2RlqI9IT07k5f31Vh2+Xj4uo6vJsDQysyUSX2LbTC7ek4u908tcz4FD0Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ns2HvBAoj7ARzAKi6n+FQ2JgY+LcHeJFBS9gvqh3g+w=;
	b=ilJQBYdQIYxMyJh+/unIrNrAQ7Zw9Oo5jlzz7mtCv+3Je3k4FpHPwewqhso3FcfRNRb1
	 qfMBGSlmXJjkLmjhPhAGnwHoiu7QvTP929VCaPRQaIB6H7+KZiQ4m3uAXeNzdJ8hr/cUH
	 Ri43She6W4JJs9ADVAlY9D6N0N4X7iDeMpBmjul6nTmJ4m0gccWLYkhmBRDiyh5hFznPs
	 pILaKF76kXKB1mUBFApwWh0w1pFEcEr7Yciqjx27DcWmSWeppGxFCinLGy2doFJnDWUXu
	 zqR51SuXo89sWhFJac9mWItdzIjsnAvkUngWHzaLGm/asx3QmpQ7eMY+ZxUzRqOqNIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q71eSaYU;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0540606A31A
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 04:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0540606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q71eSaYU
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f7607efdb3so12525495ad.3
        for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 20:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798001786; x=1798606586; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ns2HvBAoj7ARzAKi6n+FQ2JgY+LcHeJFBS9gvqh3g+w=;
        b=q71eSaYUUT0BUbKg/Z35uu0ts+rC67Ha8aueA05AA8/SBvk70RAhMpCd9ZFDslCYw1
         iaH+vJ+KXX2CSbid0PaLgczJHEGFTSY4xHR7a68b17USUJYMXL8X0XsSyVS/hJ+AwSjZ
         wBdB9vaXy5fSSLfbn1SvRVnw4KpIE/NovANnQ1RYfnUk1/UmeOdNtWc/x1snGyRYW6Lk
         0/tVWVkh/gOnVJcxWvK9YNo00ht+wL5GK7YhHs7Lkuh7qpkm9FTHYNv97p8gNNP8nI0t
         YrwQ0wMu5pIJqO+NgoM2DTZqYY80gJfNUeWis1PojzFeKpi5ZbHEWzAZbi2Q9QLCxXFb
         NmGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798001786; x=1798606586;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ns2HvBAoj7ARzAKi6n+FQ2JgY+LcHeJFBS9gvqh3g+w=;
        b=MViFOW8cqIddrA7vQnPtz5+nzQVD5+SqBDxSP8Sr+5lkkyplCpKyMzt7x9WB05fPfM
         hf555zrndoo7M/X7u6RoDZl8s8M1sFPnkC3x8+grZkNU9UMg8hBqCRgrcO1MnAn27MZJ
         KpeC5D6CV01tJWmz+Yms3vLGMY5UeegYfYORTOBceyD7MzwJ8MgT5noAYwAB85oihvUc
         V0OZ9DDGPDDPzxwuOSfZnPkVeUhMJeElyJhY6w5xFFH6NMi236deVaqcs6GXAZdEEKgi
         VFC/DkuHMRlrCaHOp2SlsYxcughVepO4/QtE1yBH05UO/6T5sug5YohI0LChMUMTlka9
         X1HQ==
X-Forwarded-Encrypted: i=1; AL+hErF/z0JnfzcKt6eO4xH4DjdDRfBpJVt5eWWhUMBLlDlhvpOax0HN3jNmjREGEap87d14g+DpZa3isaZNct3wuQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHNCu/3L4AwHAI7cUtrfQl1mM+YSOecJqvPs/5P5llmKyZsiiJ9
	NDEfX66JxAG/JRGColPuNwzdz2mQgv8DjAEiEhjw85JuVEpjXQoAoOZO
X-Gm-Gg: AZFdTZfUXMZp/oNR7sIQGUAk0bxMaZq7kQieAcbvqGIca2+900Bo483YjJQ/u8En09l
	SGmEs/EPE/A+vWxG9sIrRyOGVLeojMESuuPR2NjIEyCIq5PPoGPggCDsZpHhsPGcbYe24FAg+D+
	GbUW+92G0Rskg291GLCKuowob5Kg4b/IGlq8oKXDJrh+9wyuaOiV5C5h/jKUg5SIMq269otIm/+
	EY18nEUDqgeWcAV/UooHDhKjiASm0CQPTtsvcwsPE+OGu0NlR+EEjBtYKvtaREF7DJQPwcm8TfE
	1g7Z/H8h3+un6Wv/NSA/vRGcILy1E6jaiqoqVbrE0nfORIqpeskVLmUv+zT/OnxKkNLrU0sKXAk
	hlpJguDn9bqf9m3n1PKJLvon765BYv58IZUpoG0QPUBX/OWDhM31izTJmzjK9meVEdOr4jz/OLg
	d0QLnJfAeCG0mc326ZtGxdFR3WD9Q7qheysCA86a8gDWqthA4lFDfmXSE7W890fw+cUY9lcDSAe
	I1NWC9SVRDLLV2QZDX3esxBqpf7UbzKzZVQUi2tPlEpNCyMYAuaEYVIzZJE0YgNWVEUahjAB+Fj
	THyVn2UH2+fZx//kcB/sP1IRF2R0UnUwNUHWpAVK+Kf3hFYAyp16bRBAogIYt2KFhyfx/DuHD/f
	hfiQdIL87ucywcrvgLV75rA==
X-Received: by 2002:a17:903:b0e:b0:2f7:349f:a746 with SMTP id d9443c01a7336-2f7722fd226mr43494095ad.16.1798001786010;
        Tue, 22 Dec 2026 20:56:26 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com ([49.207.201.152])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm83951875ad.73.2026.12.22.20.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:56:25 -0800 (PST)
Date: Wed, 23 Dec 2026 10:26:18 +0530
From: Mukesh Kumar Chaurasiya <mkchauras@gmail.com>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, ritesh.list@gmail.com, bigeasy@linutronix.de, 
	clrkwllms@kernel.org, rostedt@goodmis.org, msuchanek@suse.de, atrajeev@linux.ibm.com, 
	renzo@cs.unibo.it, agordeev@linux.ibm.com, bwiedemann@suse.de, 
	mchauras@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, linux-rt-devel@lists.linux.dev, 
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>, Samir M <samir@linux.ibm.com>
Subject: Re: [PATCH V3] powerpc: Support for generic TIF bits
Message-ID: <aytT_CNQAGXQhiUH@li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com>
References: <20261221125502.609880-1-mkchauras@gmail.com>
 <f3e2aabd-a818-4c72-a72b-9f67705a733d@linux.ibm.com>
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
In-Reply-To: <f3e2aabd-a818-4c72-a72b-9f67705a733d@linux.ibm.com>

On Mon, Dec 21, 2026 at 07:09:03PM +0530, Shrikanth Hegde wrote:
> Hi Mukesh.
> 
> Thanks for following this up.
> Also please ensure to run ltp and our CI suite to not see any surprises.
> 
> +cc venkat, samir,
[...]
> >   						for stack store? */
> > -#define TIF_MEMDIE		17	/* is terminating due to OOM killer */
> 
> TIF_MEMDIE is an independent cleanup. I would prefer to see it in different patch.
> (Though it is one line code and seems to be a dead code)
> 
Hey Shrikanth,

Thanks for the review.
I'll add this as a separate patch.

> >   #if defined(CONFIG_PPC64)
> > -#define TIF_ELF2ABI		18	/* function descriptors must die! */
> > +#define TIF_ELF2ABI		21	/* function descriptors must die! */
> >   #endif
> > -#define TIF_POLLING_NRFLAG	19	/* true if poll_idle() is polling TIF_NEED_RESCHED */
> > -#define TIF_32BIT		20	/* 32 bit binary */
> > +#define TIF_POLLING_NRFLAG	22	/* true if poll_idle() is polling TIF_NEED_RESCHED */
> 
> TIF_POLLING_NRFLAG defined by include/asm-generic/thread_info_tif.h.
> 
> #ifdef HAVE_TIF_POLLING_NRFLAG
> # define TIF_POLLING_NRFLAG     6       // idle is polling for TIF_NEED_RESCHED
> # define _TIF_POLLING_NRFLAG    BIT(TIF_POLLING_NRFLAG)
> #endif
> 
> So, please remove it.
> 
yeah, i'll remove this.

Regards,
Mukesh
[...]
