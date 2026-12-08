Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729190;
	b=EYFkyMvCA8o7TJ6Em9p34Rf/Fekqgf7vUyCJET8RP5K0sRpu69GkvLMeFwj2mN14FQAx
	 8+EyrTCp4DuK4FZBKtTDttCutjYiuCSdNu4hQUSV41lFHkWW6zMWM55bDKtSreUpF+rb2
	 ytBI1le90LRDJUDK2l6lN9qjSDSmdE8MF6t9UPGgj50gSLFYaV0wAWliFCFZxuBS8EXrA
	 t0/e/rTldI2usnNwBH3xDQKGiejph1nS037pztOKBisKYTczY87IVah+jG9AiG+nQ2xdG
	 h2FieR8IYYjwlPbQUOV0gwFUt+YHpFkWGJpphJIBH25BoPn6KvA65H2WytMshcDzIIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729190;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=khbIaCwGDMDYOetLDUF7PSTSYAqSfd7ZRYDBo5PFyy8=;
	b=TWM0oh+Pq9bXmhSxkGgundpD4XqX1RnyzKjxHw2r3R8wwQ3aL79Eawi+42KpKy8Tqrts
	 N1vmKeAwcvr9ZMWATRu4AipY1EymF7DeR6VJvZmQJxGKQdNkczz60OXfvLdx8pi1/SHnN
	 STAC7gBVAxKUZAFdyu252ciKkyNWdoMjt9QQF65gdZhXogpbFKVidmvd0n3coXtpy0NFe
	 WJOyCV5VUmu5YIc9si5q8W4RVrQBryt6QL/OmAsMbaMsu7E+CF/FqrYelBG9I6UNPi6k2
	 GGxRchkAn1JffVfZfj5FOyBCE/Cb/OIvll+G0bM6XHFykJsfrQsi4Jz7gcsE4IAf4kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CONBvew2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=8DonMkG6;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA9C606A32D;
	Tue,  8 Dec 2026 11:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA9C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CONBvew2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=8DonMkG6
Date: Tue, 8 Dec 2026 12:26:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796729188;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=khbIaCwGDMDYOetLDUF7PSTSYAqSfd7ZRYDBo5PFyy8=;
	b=CONBvew2YGtnfC+LBj/4T4ENMy4oaPLWgb2g+HyPtsYmsomGVbiKZCed9ImWd+fQHbxmv+
	xHLB7sSge8AedspKvM749pe5q9vsKbQpKmgAvowCZKuirBznWKoT1PkgA6XvDjfJmSNA66
	y4VVyLd+gAcFCMkOxlIqeXf16e6uE8IV8xN5Wa/A3V9GmACFhwk5BzaREIf8SIe4AGipdE
	XVLfoiqWeFQbfg3/urbqzwdqP1K3+8d5rd5wx3LthP5KZIsuhdZdwtrL7z+8MKY3LZ6aBk
	Qox4BPtH3QZ5GIomavTUWih4Sn0SEFpUKGwz5AY7PX88H72IYbsMqUkDRyR4+w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796729188;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=khbIaCwGDMDYOetLDUF7PSTSYAqSfd7ZRYDBo5PFyy8=;
	b=8DonMkG6LgZ1IgjgfuUYO5hqWuTz8M0JsmARb2ZqZP0mDtePTdpusoh9bf66N8sZNMiwiY
	nCSg1wNQkNqy+oDw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Markus Elfring <Markus.Elfring@web.de>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>, mfd@lists.linux.dev,
	linux-rt-devel@lists.linux.dev, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Abhijeet Dharmapurikar <quic_adharmap@quicinc.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Jia-Ju Bai <baijiaju1990@gmail.com>, Lee Jones <lee@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: Re: mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap
Message-ID: <20261208112626.dXrmhoSe@linutronix.de>
References: <20261207065439.18991-1-shanshanzhang711@gmail.com>
 <a9a99a20-1a30-48fb-870b-308dc87d4183@web.de>
 <20261208090406.214377-1-shanshanzhang711@gmail.com>
 <d7f436eb-6764-4e59-b082-2d38da91cf6f@web.de>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <d7f436eb-6764-4e59-b082-2d38da91cf6f@web.de>

On 2026-12-08 12:05:32 [+0100], Markus Elfring wrote:
> > I would use it in a separate cleanup patch that converts the whole
> > file to the guard() API.  This patch is a PREEMPT_RT bug fix and I
> > want to keep it to the lock-type conversion only, so I have not
> > applied guard() here.  I'm happy to send a follow-up cleanup if you
> > think it is worth it.
> The desire is evolving also for wider applications of scope-based resource management,
> isn't it?

I can't even parse this.

_IF_ the maintainers of the driver/subsystem think it is worth it it
could be done in this patch since all locks are touched anyway.

> Regards,
> Markus

Sebastian
