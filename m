Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259126;
	b=MJv8tSLbWdDpUfGsgkrdGEkRhZr0HxFFIzfcHDQB+W25iFVFn6/v72Qn6L98D40Hd8ig
	 G0zt4jpDHVUeksphGVIFSnAdxUUIRqIFbyENVJFvqKnVlGf78rhGBH7nVGk9I9vk6VlI7
	 oikmUwcwfkTGjNrRnjzIT4Nc8XWVCvwB5wP6Hhuyt4RYV0ObYCbj3CysTBKJY57UFTBJ7
	 BN6RUoZ7y+PDJk/zy+bt63L6IEb6N1fSBoXj5q+3xUhG92uU/e9dLzbHACEehe+yZSp7L
	 E/I6rFOi2nZkRfXUHIkw+BsEeuZmlTnduxmo1T/j+dh+Vos8bs9M4dActjHWhdzWDrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259126;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7/EbD8rF9Di1tFSIzD3oKOeb9N51KHkLxys52xH6bps=;
	b=bCZnIsCmiKITDie4917HV1E8ezI9jA6or81KaKaynm9XEeiWcPrHnS3LBFj69u0Bz3+8
	 KA2fMO/LLlOwOWFOOmXHOzQfe7tW56Xkbg5i5iotS9M9cJ9AXiJIFZbIEzr20nHaZLp3G
	 km6wH8vyAHC1KoA3Fivnt8msl/fBD+X//s3WPvLHpO7UzkkLforMUVOCnLlbMDrUWaAZy
	 baSYe1F7cCEfTONVMP7BxW/n9JQS2kKU0ubTkw/4aKHcQrqD/abnfLj7A6pzGJ5YN7qdb
	 a+oZqaZnZpz2Q5jGXc+QAPVqiay3htsmMDvRtuaU+lFkCtOsEzBqK3DwzxDU4s9qDHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=prHfLKkk;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF5A606A32E;
	Mon, 14 Dec 2026 14:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FF5A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=prHfLKkk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259118;
	bh=7/EbD8rF9Di1tFSIzD3oKOeb9N51KHkLxys52xH6bps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=prHfLKkkhatAOstAC9tvn0SLYdoh8nsGhfeKSuAZJW11vfpYM2LS013bQCGVdLDIq
	 TKY5++QKv5FUmC7J6V0eQ359EyL5hquXuVk87EpGpljVrxOb1BvKbWrZzk1Ub35P7S
	 qqq6xH1wDMpjjX8kJMyPFke7y+ngAsnn8bbDxOXh4/8Z4nE532hnr+IJ32lHB3tuob
	 RlkoL4UWM6YG16LfJCrwr8+krKwzqOqrbtObYObdWB+wpLxNC79VO5mHM4Y+WLJS6L
	 2yNm0dyc6Y0jTXUZqjEc1v+cx4OGrA3OHQVPvCsRth3TZU+RVtJGDWFx4o06Lg8JaO
	 fA5hFBD05vXhw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qL5szgzfQR;
	Mon, 14 Dec 2026 09:38:38 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 02/58] sched/deadline: Hold a reference on the deadline donor of a boosted task
Date: Mon, 14 Dec 2026 09:38:03 -0500
Message-ID: <20261214143837.763930-2-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264111@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <76e70e9d1ade105c3d65bce68ac3f2891f58a0fe.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264111@kernel.org>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Can dl_set_donor() leave a non-deadline task in dl_sched_class with
> dl_se->pi_se pointing to itself?

By reading, the steps hold, under two conditions. First, the fallback
must make p the donor of O. That needs DL_DONOR_TRIES failed reads in a
row, each one because another CPU changed the donor of p. Second, O must
then block on a lock that p holds, while p waits on a lock that O holds.
That is a deadlock.

For a PI futex, the chain walk finds the deadlock and returns -EDEADLK.
remove_waiter() then sets the donor of p again, from its own top waiter.
So the state does not last. A kernel rt_mutex does not detect the
deadlock, but the kernel is then deadlocked anyway.

So this is a short-lived state, on a deadlock only. v16 does not change
this.

Thanks,

Mathieu
