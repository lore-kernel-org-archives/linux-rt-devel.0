Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259128;
	b=snCq8s5B6wK3mfQ/JdOuCXZu5sPAjW8/SlGfFuSGDGSyrhrgB6Nt7vUDEQFvR0GCgT6e
	 R6jiHgerx5RHynFC13d9NHt+WqEVaAqpfHe2Wfo7IRee+TR05cGJe3Iw5JpPhu/oRJ5T1
	 TRcjvHtr+lDBBsyy+mKcw6N6HBxuXIvMFpwU8GD5rbZedgGG9Cj7V1oE1y+T+Xb9ap+3m
	 Hd4E9j2SB3Twi2pq0ljHbYGbu2DjVcotBWUZnKijVuBpJLgB3KyVlsq12Os6c6PZtIdl3
	 WjyQlQ0NMw7al3NhrOj5d6TF9gl7GXR3bIlkkbY5qt2iolw009QHlEm/eygoD5qcoHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259128;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J220Kpe6jy6RGWXwVXKheq18joTAAORVyfTyNd+XDa8=;
	b=P0VHYWfMn4e0j8JirROjsye4u0ojsEnyEvi9SIl/slEv4rST8mko9NA9M7Ly0FL1GFJ1
	 QInYFECShna7Ga+YUSWswm96SIjI8qg6qe97nEyqcNPRsyWNolPrq2ysSycqKJAdZ6+J4
	 2lETVrLCvd/2ZE0O0KtVLaPAJKtbkBd+uC9IaGLr8HCrNRf1vdBuWv6Qz/1qjkhTsOQ/e
	 wub/foABdH93nz2RrBzuUsEDY5aVb9ibhQGLeEC0ho4kVwIGBNpjj2yzIau+P79NhdBDV
	 OOs3bRD2fZTNEJVM1t+GW0rl+gAGDFMOfrkIhDbppxzXtnnw4/mjF0t4a3BBKVWKz4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=SNc+xHvG;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7512B606A6A0;
	Mon, 14 Dec 2026 14:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7512B606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=SNc+xHvG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259120;
	bh=J220Kpe6jy6RGWXwVXKheq18joTAAORVyfTyNd+XDa8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=SNc+xHvG1BSljVU+4aOWq2qz0acOxTaDHefOsS087tKDIBz+V1uUITHGubNBgTSQX
	 NJOqiAN2PlD6ULZHI0lTk4PVpwcYjzPng5FPEVK11hNZfokE9/q16vIAHqpA+J9WhB
	 9Ae94/qignqON/vzqKSJ7o8Tmj7ZZo32NtVGMtQjZWX8+tF+CAV/1W5isUeeCoCorF
	 g93ekTCWglssX6WzcgQUWjc6rYyef9sqtBaTRPKJNahacdnC1SfhfjR3YCoFmhH9S2
	 btvMaGsK+i5LdHUG5goFS26xQHmzw7P1c28HIUco28ZiqpCv+iKqYUBH5H5BO2k1nH
	 Y5eSXvLIUvsHg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qN2GRfzgLR;
	Mon, 14 Dec 2026 09:38:40 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 30/58] sched/deadline: Use HK_TYPE_DOMAIN_BOOT for the isolated CPUs of a rebuild
Date: Mon, 14 Dec 2026 09:38:16 -0500
Message-ID: <20261214143837.763930-15-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264166@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <c7b3b13197a6600a6f4de738dab7aa4d72e848c5.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264166@kernel.org>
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

> Can this miscount a SCHED_DEADLINE per-CPU kthread pinned to a
> cpuset-isolated CPU when no boot isolcpus=domain option is set?

Not at the end of this series. Patch 31 fixes the active case: the
rebuild counts the task on the active CPU of its mask, in
def_root_domain. For the offline case, patch 35 refuses the offline. The
top cpuset would give the task CPUs outside def_root_domain, so
dl_task_leaves_span() returns true. That check is skipped during a
suspend and with admission control off. The cover letter lists this
under Known limits (35).

Thanks,

Mathieu
