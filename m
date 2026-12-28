Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466683;
	b=L7/+Bqln6fZlyRVHK8VfqgzM91/ALHaunBMTX/Tx+f+svPuxfYx4I+Tr0d5Ho0yVenZw
	 ZN3kFME4IXSrCYOAHQnrLGEhhlMonX49V8YUhnPp2Rt9dLCtUHS3WJ/8XHKr4rTENxILB
	 WSJMJCtUIAobMPthNgZTe6Xd1rZgS3Ekj182sgP6Coy17r4QJUNgzNmkJr2PDAccvMgBC
	 TerXxeWO2y5zAgM77M57pCaDplWcA8XfxjiWLP9Ce6PQfPZp6anURv29oy8xZm0cjBfsw
	 T0T2H3zlrm8AQOF3BhL+U2OTX9iNghMTbDA/I1GdhM8YHH7JLu9ucwG8mzuUInFYqQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466683;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R22FTkCG1fePj8/k1UQpLPd82LYXVxTdF2YGkYMjR0w=;
	b=V/1ht8lpY8ScituJmt6EnjIFFhgh4BNmz/5TDULEt2OYgxCtL46zxF3Fqx5OwWyT+LH3
	 2v8tL53wsQDvWl+4p9WACLQe9z4q3PH440jLChp/4aUew43GrW6iuK3XyagvSywAU7QaR
	 ZdyAUqH0vmdGneEB/2pOVKUe/VsT0DYtjkB/0QCs8hKL5Bd5ZIIZ3CI7vwCXn0/G+cXeY
	 eCqMle2Cevp71Mx8xD8MP6I7/7y5Tf1f8KHl/YIWuGbJ7hS84rI1kN2sDkbOt9pALXyq5
	 rPSLG3YQv5j15mQCwRPjW6uDR5XNEi3BCkLpLpJkKu4Yt6YfoTstik+ZlbD1fEIR9MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B1gVwHbs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B55606A31F;
	Mon, 28 Dec 2026 14:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B1gVwHbs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21CD11F000D9;
	Mon, 28 Dec 2026 14:04:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798466683;
	bh=R22FTkCG1fePj8/k1UQpLPd82LYXVxTdF2YGkYMjR0w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B1gVwHbsTOq7Q3uQ2vBU74k/EA6HLL5ZzhjX4wBo7OHlLKSAFu+Y1PJPw1teJ8xs/
	 L6f5k4h+gjvfDrIFR2q0Av5/YEZ1V9jIvr0ez9Q7VXb+B7jW7E8ce3AjfK7wyzCSmP
	 vg+mCKyxXJwy7km6kBuZG/gY9DsKmZ6pe7kA2wNZGc3E6Lk/hUOl9oUrqjgSKWwIhG
	 ZroZniG7WzKMw0sbnzVLW/6V00T03s+yb0zLUXuslvGspudY9M6dgV6yawLWpkl7db
	 h7G5XaCL+3gJ9po0J/TOxCc9z7byHChbCCyrB5Lt4Z+hX09WDmnpJaYIKMY4nGkVcj
	 mH5yPo6tA50Yg==
From: Sasha Levin <sashal@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: ioana.ciornei@nxp.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	vadim.fedorenko@linux.dev,
	netdev@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH net v2 3/3] dpaa2-eth: disable BH around the one-step Sync frame Tx
Date: Mon, 28 Dec 2026 09:04:40 -0500
Message-ID: <20261228140440.329485-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179837333722.179043.7481019839818947125@kernel.org>
References: <20261223115247.1345122-4-sashal@kernel.org> <179837333722.179043.7481019839818947125@kernel.org>
Content-Type: text/plain; charset="utf-8"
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

> Is that deadlock closed for the other users of the same portal lock?

No, and I don't think the patch claims to fix all of this mess.

> Does local_bh_disable() protect the per-CPU frame descriptor array and SGT
> cache on PREEMPT_RT?

Not by default, and ndo_start_xmit() has the same gap. v3 will say so in
the commit message, and will also update the two comments on patches 1
and 2.

pw-bot: cr

-- 
Thanks,
Sasha
