Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=ib/Njw2YMdilL/iJH/1c5hYayB6MRoj+mRdNKKxZKPRi0R49t7GH/6SksaJ3tJ/1ZksH
	 8WgskmGgqYuovUtwtbcazGo4iIarC2ZEiQ87l6AB3owevkkaNITaHhP+BnpzTaeFFXUea
	 uluyq4MJQAWMIxBTeXBlQLA08C7qUiDqbO1Nyga1NNe/KMfS5JW797c5t8tmYFVTIIZjF
	 +vXfPds2zP97Sg0yTlZsry28IsiBKHpwDvw6rOYoLBWRDq5RSOEfmJrWl+mmg4aQ8k+aW
	 Qk5tB6sLkTvxXXSGEiL8ZV8rpCDkWOsQ3YzODiLbiFSucAlQb5fHxxrtFhq7UXdzxGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PWiNnPckB5sfsu7GGwCemZhVGSgxP/iy0Kxv7f0BRqw=;
	b=bwXh0s4GRvlpSuw+scFYuoBlaFLavQi6HCoAxLyB5/GXqHPiF4JhBIHvVqzxFYLVtxSo
	 SQejPuUP9OksI9ogJbvLXYVQ8/Mm9F3Dz9XdysSHGfSEhIlj7w76iHAkmFNPvhWXBhRY2
	 n51TI/k/iTaFubOvEgAa46eK91qmtAaMkRqqHt+Xsz+wkYrKCtMwg04LufjxY498Oc9Ok
	 H83PYubRSIjRs4vF9jxevoPBSHIzSpvIolg1s/QFkcTsUdUUOZqT+OiFJrsSdSeLa7JZp
	 bfIbvPnCzM/e9dU98erK5OoXLcsQA4fMMEwGcntMCVg6KRFkh3+JLt85b1jGLFby4hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="h/k55KBd";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB38360A261A;
	Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB38360A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=h/k55KBd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259121;
	bh=PWiNnPckB5sfsu7GGwCemZhVGSgxP/iy0Kxv7f0BRqw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=h/k55KBdhzWVlQ4uZ1U2Elh0yYq1EY93+dXURKnAPnVcCAhE8GKeh4s01dSiKGiuA
	 S1nRwrFRyVaQpzsrnO7ypn+reaSS48XNEIOEe6WbxlX5p1TOmNArZzefGO3eyd6+nK
	 UPUwe4HA3nY92mvTvmr3NXBkI1e01Y9HFfa4J0fp2NE10Vz3lMAQPYnSlCjCNH5ja1
	 1J0Bx57AWjRKbG2R/kV+ASTczScQGFsXMoh6ykW2S+UsTXUhjUVQpsyyqEPIskNBBj
	 g98S6OUCecj8qRJcLSaOLiRQs823MKrdMTUbHKDcmyQza9DzKrloHd1+x2DQnomTj+
	 73RcrL49abaiQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qP2rPjzgND;
	Mon, 14 Dec 2026 09:38:41 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 39/58] selftests/sched: Test the root domain of a task in deadline_bw_test
Date: Mon, 14 Dec 2026 09:38:25 -0500
Message-ID: <20261214143837.763930-24-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264199@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <83d38f03e3187414b938c8270f799ac72033abae.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264199@kernel.org>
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

> Does this turn a probe() error into KSFT_SKIP?

Yes. In v16, hotplug_server_refused() will fail when probe() returns an
error, before it checks for room.

> Can fallback_case() reuse cs_setup(), cs_make(), and cs_cleanup()
> instead of open-coding the same cpuset setup and teardown for
> deadline_bw_b, deadline_bw_b/c, and deadline_bw_q?

It could, with those helpers moved above it. This is a cleanup: what the
case checks stays the same. v16 keeps it.

> Is 90% runtime too tight for SP_ISO_WAKING when only two isolated CPUs
> are present?

Yes. With the default limits, one CPU holds the 90% task with almost no
room to spare. Three setups leave less room: a lower
sched_rt_runtime_us, a larger fair server, and CPUs of different
capacity. There, the offline of the second isolated CPU is refused with
EBUSY. The case then fails on a correct kernel. v16 does not change
this. The v16 cover letter will list it under Known limits: the test
assumes the default limits.

> Does this pattern suppress the diagnostic message whenever a partition
> becomes invalid?

Yes. partition_has() finds "isolated" in "isolated invalid (...)", so an
invalid partition prints no reason. The results stay right: the second
call finds "invalid". Only the message is lost. In v16, partition_has()
will match "root", "isolated" or "member" only when the file holds that
word alone. The helper comes with patch 29.

> Will this return KSFT_SKIP without printing a reason if the isolated
> CPU list overflows iso[]?

Yes. These paths skip without a message. They need a very long isolated
CPU list, a cut path name, or a failed read of total_bw. In v16, each
of them will print a reason.

> Does gives_back_case() omit the live total_bw check after waking the
> task?

Yes. The comment promises the check, and the code did not do it. In v16,
gives_back_case() will read the totals after the move into B, and check
them after the wakeup.

The two smaller points are real. They change only the messages:
- In v16, child_up() will get the name of the case.
- cs_make() returns -1 and prints its own error. In v16,
  gives_back_case() and partition_root_swap_gives_back_refused() will
  not print a second one after it.

> Is is_isol() duplicating in_cpu_list(isolated, cpu), which is already
> used in other cases?

Yes, it gives the same answer. This is a cleanup only. v16 keeps it.

Thanks,

Mathieu
