Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681333;
	b=i6M96mSQGrA6BuH21vi8KPOQMr0mhm5/xDNRY6xB4YQN9lw4CDnppk0B7N6OJPdsgkZM
	 +oZgEQN4/no8Y7qmCCmk/OhTmRgZikNFglM6OE2SsJBXKJXMmq9bqxTI4eg0UP855ncfo
	 Hw+hasdWsoiAyUDIjkG21N9JAay/A2fGMhiiR05rHYmeKTS4rQdGzCqPAGfFPFG97bUB/
	 sfClayVvrP21rp5zy9qqdmvbdaAFipwA96TUmyNRIuxDC4BVSO9VdOXQHsGnyZwL2QCcy
	 0/n8ZTNSF9yFT4cIA0/x60wG5ONN0DJY1QWVoYGGXTtqwLY7Tznbzil2PKUB8VBb2EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681333;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WKDhTdWTCgjHbxgptl1HQujsLIO9mx4tsr8S1Tfu+Tc=;
	b=GEJhs6qGfbXx8Shgvdct7Me6owMRMnrFWIZopU68mq1gaAbHnpLMb4A/sCVq7bWDmcpx
	 tj9BZKsvJ0mNhiaj/OGX50IH+vg525ud999JOrzV3BGozxErpeDKJGqmHg+sdtzsNzrly
	 iivK2sE1Zlp+8ytYY9dg7SVOJjNySMHXQZxpMpplJuKl6G/FKF45ldgWtUgHNYunD4jhr
	 YWatb8BgttVL0CIjA55fVHmyqHAg1XRWfFpqFyu4fUSAHjqZ2PMptwfNwXHAJLdLe25eZ
	 F5ejn9Bn0yTqVS6KpIRRe81QU9qEMihZrNN7/Cy/X3K3GCNQUJAMq/jfw3w5HWN3dNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=sNjG4rdH;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D623660A2608;
	Mon,  7 Dec 2026 22:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D623660A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=sNjG4rdH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681326;
	bh=WKDhTdWTCgjHbxgptl1HQujsLIO9mx4tsr8S1Tfu+Tc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=sNjG4rdHGce/KWV5QBFnNz6WLqD3amknl+0gOYPu49XK0//Eqn47DbFKyJKKI2Hvv
	 sTaNrc6E8Rl7DWIIBqaIDPljItmonJPzFt90N9HI6qjw35PItTIG+KbdqX3s8cI17w
	 j970PsstYstq0IRa/qhLLhWErV1wDS+MmQxWSVOLpHYCeHvlNXQn5Z62gtfaR1QUoj
	 12fuNo23e1vo+8W7Mv0PFlmG9snO1y85xpiMoDECIRQy89NWvspu36ju9hO4vFAELK
	 uvvEw4+94iqkXyn9yTE+tMVvcA5bFK+8TYtoPXboO/STd6W8OHfrFR4hghlhWl2h+X
	 kVGRfVqyh2VdA==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7y2NHyzcGs;
	Mon, 07 Dec 2026 17:08:46 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 37/39] sched/deadline: Warn when a runqueue keeps the bandwidth of a task
Date: Mon,  7 Dec 2026 17:08:39 -0500
Message-ID: <20261207220841.513911-16-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248334@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <971ed46848b9e82355ccaf53bd20f0736ec885c3.1796296314.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248334@kernel.org>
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

> Both task_non_contending() and inactive_task_timer() actually call
> dl_release_params(), which invokes __dl_clear_params() internally and
> preserves period_start and deadline for constrained-deadline tasks.
> Should the changelog refer to dl_release_params() instead?

Yes. The v15 message will name dl_release_params().

> Does this unconditionally load a cold cacheline in p->dl on every
> non-deadline task migration?

It can, once per migration. In v15, the check will run only with
CONFIG_PROVE_LOCKING.

Thanks,

Mathieu
