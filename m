Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=fSY/k9QQiigpVrXDHDHAO6WXSBKvUr1YNi5nrvkLV+/5LKWrEF0jODHO0ryAPpfs2pEW
	 swF8izm1qTHW81KWHQ9Ey0UTFIK97nZOVT+4j3Db+U2V//E3v0aCzLULGYDptX+BMM1h8
	 orlYPfdd1cs34cLVZu8il2GuzqMMyNV9JbH1xNMlzzizvRisrRazGezIoxdPAZhjCooR9
	 6VkS1KZpkm3N642RSsOizQXSuAzGvoErDdO41KrLuggm0l6x4EflhLqsg94GeJjLlZ9OK
	 01JSD2NNFg/IgBRg+tXkmPCw3RZunbFFgOa3QglDPBtAJvd9HHFu+5nOT7rmFopo29g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dZ+FMRUAaCu721a0ApYyXK34eXzG4GAgi8iF3sdEMdQ=;
	b=muXNQQCxrlbmXIxl/ZqveWU6l7b8MCLCD2IUvuI7EzC3DcOLfE+HT8ERok0MFKZWJ7K8
	 VRvAXo8u8N29st3LV8AcLIQlCQrNoavA6N9/Q0OLcWlU6dI2hHoXjNBBO7eEBRVbZrN8I
	 4qx1RS5KMlP2s9dNEV2A7bG+6nXenpV2FEnf87Yu//WtAip9laNSrGJxBkCERJAHMDJ/P
	 BvjFfAc+ggHruIKEFWY381CKGMqxnWlTRSEN2SbYqORqmIHuYIizfp3aRyEF9YheXLbBQ
	 fXAa77kFPdOdG0qJgi7eMVMFEb7AvPq29wup9NOYaCnAZEgU2wDE2/Ymlo2MnKnftrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=QMa75fkj;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB19760A2617;
	Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB19760A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=QMa75fkj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259121;
	bh=dZ+FMRUAaCu721a0ApYyXK34eXzG4GAgi8iF3sdEMdQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=QMa75fkjcjYINcqMkHdS5fIPs6NDpQISyOuB3AUxLlyx0Jk05hWen/l8dH1MI6RW2
	 pVZq41l3kBppb8fNnijQ459m0fKBl9+zHHDrx1JO7jXAAhqjFjHnbBGw5WoF+gP/y0
	 Atbb+jTX7J+u2bXLsUWFlqTwtDEj4qkNMwoC32nRvEKRr8KBGxaORDmgEAIYnq3tLy
	 feMVGO5lDagJov/BrZ/4k0wQXnaYxTqNtBKy9UfqhhUGDwzNdvcMUgL6P/eozf/N38
	 YGMSo7WTTIomb69OHpxbonm0c4iauUk94glQToMzXlEvg7vQmVJb3MGNAz+c4jimiz
	 UVRtWSjilkiDQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qP4X9TzgLX;
	Mon, 14 Dec 2026 09:38:41 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 45/58] sched/deadline: Throttle a task enqueued with no runtime
Date: Mon, 14 Dec 2026 09:38:27 -0500
Message-ID: <20261214143837.763930-26-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264213@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <206c296305a9d677675ec9bb8fb0b8f0b5cc967c.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264213@kernel.org>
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

> Should this path emit trace_sched_dl_throttle_tp() when throttling
> dl_se, as dl_check_constrained_dl() and update_curr_dl_se() do?

Yes, by reading. Without it, a tracer or an RV monitor misses the
throttle. The nomiss monitor would then report a deadline miss for a
task that is throttled. In v16, this throttle will emit
trace_sched_dl_throttle_tp() before it sets dl_throttled. So will the
throttle that patch 48 adds in dl_setattr_period().

Thanks,

Mathieu
