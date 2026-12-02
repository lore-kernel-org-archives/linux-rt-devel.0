Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223272;
	b=keNt1wRKa54y+oPzavVJE7sMkqi5fD4SvCveuVKgBD5187QmzX7Q27aXW1aaG7dsgfOr
	 qBNDHcrQx9R8/y/MWLPH20eGfZf1gg3Asuts0THrxUuvEgY46pOHXmwgMoWtzu1bLH70S
	 5yV4gKW7kId3WBlX4fHahxRaNd9lo/GGRgvIPkoobVns+LtzijAbiQD+FoaJfT4tWapva
	 Vs4UWlSFejyBFjPxOgViFiqHDAoGQi5j+P/oBrZBqbWgOGl9J5PNIbIJ8Yi0dG1jZxjxB
	 0/1TNe8JL1rzWXNC/O/ImXAlHaGF296kKuu/RMvCqxclQg5uCOrciup+I1KyGNOh+fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223272;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TibDWiMP+GjbmjqwmvO9+I+wklVmOIfp+nWTligT5ek=;
	b=g1lI+hzUQkwMJGHxSdCBqRaH7fVSry6QVJt0B69lVVwh5zRoHj2Hs9aQAJTGwc9H6Gey
	 GsgwHZ1Mm3n/GJNQZtEjku/3oR0x//uoG9W3KOArEHv7tfh/fOaYv5PreaEX29sUwVBtc
	 ZXiU52ebHYQn1WOC9v2Ptm6EJOTJ18UwNEh09npYMwQC85O2OvtaF9IJ6NlJkLAczJ07w
	 5LFDTB0vXH6VaTGuUnzH7gaOTa6aMIHd6hCSpjo9LiQJIoRSw6mGRrKGgCwUu821ox8vc
	 MKkM7uKBl8q/G6dC0Q8NaJ4J2SpxvmaH9W2JyiKWyD4/G+2Ep1e3vSW7isT18eQfX7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=K8nsWZXj;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CA6606A323;
	Wed,  2 Dec 2026 14:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42CA6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=K8nsWZXj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796223270;
	bh=TibDWiMP+GjbmjqwmvO9+I+wklVmOIfp+nWTligT5ek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=K8nsWZXj7C2aNqvz/4+skaDA9FmLEurTXf4JTIoVhlmJz4RO3ryjtOvnGKDccg88P
	 9pQqIOZOe6zP+TeTsdOm1pyepX3UF6Vm/cJoaHeimu2dnKeel/4rDrgB6/p8s/HSp3
	 zCdaqiYhM42Jl6TF6DZorxxlnNKQoM4VxpESKB9cjrUgrJP6ngki12eMxqolKyz15y
	 +9o5wL6/Dm/RPH2wtIJHkHJXF2dXV30XGSK7A0rMqjApZtugjjZNF9Uv2d+SAW9VtX
	 YPSw7+pM6lxpuoCIUCfy5+Lz3MyhezKf7IUWRQhJp2wfuGydeWdjIUvYYxorpP5ryh
	 4GA2Rw8WxJ1hA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jfglB2z5gzYhT;
	Wed, 02 Dec 2026 09:54:30 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v13 20/36] sched/deadline: Keep a task in the root domain that counts its bandwidth
Date: Wed,  2 Dec 2026 09:54:21 -0500
Message-ID: <20261202145428.341797-4-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-244007@kernel.org>
References: <cover.1796146461.git.mathieu.desnoyers@efficios.com> <ed252d9e5a0378c5b212bef2da7b6892ca5fd92b.1796146461.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-244007@kernel.org>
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

> Should the dl_departed_list loop in dl_clear_root_domains() also call
> dl_record_bw_cpu(dl_se, cpu) when it re-counts a departed task's bandwidth?

Yes. In v14, dl_clear_root_domains() will call dl_record_bw_cpu()
when it counts a departed task again. That records dl_bw_def too.

Thanks,

Mathieu
