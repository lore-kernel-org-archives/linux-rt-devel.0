Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070671;
	b=y6f1+HTltvnHADd0ZdmqnUnOnj9ZLcYGhDlQo17o28MUDrD+FzCY5hguiDaV2msUu5oh
	 Eu46SGCFLTwvUthsc09IvQMhr1uzsN5RGthdhY2E+0prav6vMXtzOIs4gGEVr9srJ9fB5
	 KkXr/lefCZp5YvXLF2/JwA+96S1eQGKt6aiAJvEowrInTm7vBWwPxwBTKMdBDg6lDQ9A7
	 sPaW+LB0GETVNEtTvInC7kQ9vqAaPbNOta0glH3ukP5eLKcvbrV6ThwKlearDCuiAOIy1
	 HcpJMEkT50QZ4O8kPorcZMqlyCtxOveim05dV6woMZtDl/P9oX18AF0suV5UkiTkDPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070671;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=kqRO9yiHYXAAouluCkq7yQaWiH+oXybOAT2hTHhzmNHdCtWtGI+NVOjVkGhNdmX7kvTj
	 yLJdEGr429CybPw1g3Hhd5idKq5BEcxDi6Bw267Jk7G1prZNTIY9LSPLX9pQyFS8oy1Zh
	 qQSy0YW2M1a6jzLiYOCQF4touY0IfGo19Ams1If9xZOiGB2+Rd4E50NeUoHel5uagXzGg
	 MQ/y/vjndmVkOy7Zo495ejY4ma5HXIBTAgk4fBngqfASX0riTR9cUZEhcp1xlvcHXNfZf
	 KMpPcLUyhur8NfzT18NRY63d1vbx3faM+eJvka7VQVNZoYIKoMB4z5y8lJTwuP9OaHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDnjs7se;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70309606A31D;
	Sat, 12 Dec 2026 10:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDnjs7se
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32CE11F01562;
	Sat, 12 Dec 2026 10:17:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797070671;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QDnjs7senR/8gGuqYSPLWQni6Hf39gorI0q846Jdyy6orr1bvQRDNFK0IDC/zNfg6
	 KtCpQSIkR+4CM7eDzqMFAk88a+ISMFCPwAVcheCjBNHOd6bnkI/8m+QivCnolyP2LC
	 CfS9TUHNkqm0aM2JeoYHn7BPvVcgJbndUlE7mtQ70Qhm4cqQjevkwa7wQo1yZtpsiq
	 2qUcNDQHZq+lVDV49QV7EtjO5XMDR/e62T82FOUVcOPRdxTfyTtiQc+/rEXk1SFXmI
	 q60sULBDR2ceS+ACUwp4cKnt0NvNFWQps7cqtuVzcgCh/pF7eq6pMuYiB6mTW9Q6Gc
	 1Tybf5ND6ZTsA==
From: netdev-bot+sinfo@kernel.org
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Sergey Ryazanov <ryazanov.s.a@gmail.com>,
 Johannes Berg <johannes@sipsolutions.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, M Chetan Kumar <m.chetan.kumar@intel.com>,
 netdev@vger.kernel.org, Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH] net: wwan: iosm: Use raw spinlock for task queue
Date: Sat, 12 Dec 2026 10:17:49 +0000
Message-ID: <179707066968.3307.2837400180864486267@kernel.org>
In-Reply-To: <20261212101511.82121-1-shanshanzhang711@gmail.com>
References: <20261212101511.82121-1-shanshanzhang711@gmail.com>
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

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
