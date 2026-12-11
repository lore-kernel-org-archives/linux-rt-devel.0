Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977703;
	b=SVJyV9X83buotgb8kBb1b6aBT0POxDiqfha28ZqMzeCUZndXENRDcaj/WG7J3HblqK30
	 AQ74vZl5S2LzJ7OkNkTxmLJ3Ff0XgomY/p//USQOj214z36vXOsRwQOM3h2coSu0oxYHt
	 yiwedDzcXTmDtyDBo7L4eDPq8fJhB68Ofzcnnx30DtQypzjBy+Ee5wSsLJgWLN3Qx9Gis
	 XqJJkQgPNUPUtmvofBvgs7w+cokM4QtF0rdlFrHHFNq4UOmkFmpK8E3hnvb40Ddj5+YpK
	 HxTdRap9CqfLoSm36Tau6jS0y1+09nhnZ+X9bX4LUtPXuG1wekuN1/1JkUvQTPJYv+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977703;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=pJr063fuZfxYVRTdFmI2+iBSp5urnUfKjk2OtBp+ln0cYG/i8b8uSmwIbobntZrN/i7y
	 ZF/Z8rrCPmiuMkkozsHQIr71WhF6DYp0vafqZhpIHbREib5I5XqHtxWC+BVMuBixxsjL0
	 C+tgcAQWr/Dm/aRbWZOuMTPXg8tjQcNJ8lRL+SCgyS50Hl09ccotUP3t3zutLV7FKsVHR
	 Du4/KuOeE8IlMD0TH2R3NIJ8g6cT4uTxrq1h5x/KFX7zxMBMi95nK7WtBDVa6OjDk8eFZ
	 ephq7gF9YrcQ+UfMEDrP3gNLiZ5Ep+bnEshHkPshqqVrB567hmcKdxN7q93R8hxyaeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YaC/I39Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72210606A325;
	Fri, 11 Dec 2026 08:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaC/I39Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B69DC1F0092B;
	Fri, 11 Dec 2026 08:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796977703;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YaC/I39Y1025s/i+xapws3KnO+nFgwMaRWJNU9jLzQFGXB5L/8g1D1N6NmcMpUmIm
	 oM+4cGcg7g+TqymM5vLexKsAETSXlFS+UR7lDdu9ugoZ+FWy/zggaHo8t6DAH0/M3o
	 BfnrBCtAyEZHealhpH6hUGnMSx2dSSQ/St2QYtjYHaLUcuE6upQv0m8AB2qc87Yd48
	 NB5ovYi3xqN5R6FTkdr8Rklcho5rB1oingiLPkFPDxSyMLbhlebeZ1i028e0be5++W
	 FazJx340nYheQuUT0a9MbiE/a3hRmGznP8TUCpvZ65lt4S3zbwdxVTLjY7SYnn3ra3
	 NN/Et3nr8zhlQ==
From: netdev-bot+sinfo@kernel.org
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Suraj Jaiswal <quic_jsuraj@quicinc.com>,
 Serge Semin <fancer.lancer@gmail.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Russell King <linux@armlinux.org.uk>, Bartosz Golaszewski <brgl@kernel.org>,
 netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
 Andrew Lunn <andrew@lunn.ch>, Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Subject: Re: [PATCH net v3 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
Date: Fri, 11 Dec 2026 08:28:21 +0000
Message-ID: <179697770123.3307.10182967903138075081@kernel.org>
In-Reply-To: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com>
References: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
