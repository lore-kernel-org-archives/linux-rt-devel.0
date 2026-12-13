Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129013;
	b=HiGYxPchIoksJA1HR5mE+xKL59+bcrfWkb442JlMJ/Kicah0tqN8kUktPg4vabGuMRWX
	 UbwmmjbubF+626wurxHaD5RLVmvRdKLlzeA/TUhnM11zNd/jtKrtfmxzIFKpk76K6fXIZ
	 o1PS2LsYeV1P8swmkXb9UEpYd88MzqHqUGXmFM2DudqHlvMxqnrdHjJeS3vOB9IyJJaDb
	 cg8wtc2VSSU5l/N1ZvAbohKCtofYJDwz4+Axp6R+MlY6bXinq1JvHOgXH2Yi6pMBu13eF
	 mk+xHoUZkFk9yk6hiWycCk7k9vssQhp4ztyEVVYyyBljsYGCvWUrlrxk7rVzljiVG1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129013;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=IzTHunyuJ5zTl1kdI3IEmHytc0KETEIth0YvxArgzlA=;
	b=H9bdnxCtXseB5ddpIguVDJf+4InYPue5GyWy4997iOrmg6Z5Ge52Nc1KXHPIIbtS3zYv
	 4FM4DznYGrjINsiGGyJZIXznR3KD3xLmJXp9RWkidp7QS5SRalub8+PYsmo7g5H92NpDv
	 bpe27Yj/6eAnddyayHf+I4MR+uVGJyt/428LMdjIRDPhrWdxZy2xTNB3DkJxZ2t3t/KdU
	 2R3VU/8qdEBvc7SDzUD8zj/wATe+wvi06VdxfPqgvoBOMHUaIhw7/6c9dQInq/IaAGIvU
	 PHqYgUnZXGTO+0mAAN+07FqPIzrJbETMn92HFWEjjJtxDNU7Wm9QYxpFSglinnXj2cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUo+Iqsy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D118F606A334;
	Sun, 13 Dec 2026 02:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUo+Iqsy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65E1C1F00936;
	Sun, 13 Dec 2026 02:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797129013;
	bh=IzTHunyuJ5zTl1kdI3IEmHytc0KETEIth0YvxArgzlA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=LUo+IqsyFzK0JR0QqUM2AINb/h8SYS0xSTiK/BYzLN/8ckxr9WzrnOOZh+XEuOLdH
	 gTCSqAWZ3L1tI8u26FvOQ6m4TcRzn/WoiwzeDGYKoRbZCoH6gTgTpzYlTckMZDie2c
	 9LN3wxd2Dt6ZaWw3/9jocvIV3WyrDvI93o4F/Zx/hEqVq69EDRcS/dJ6wM5v3gb/QH
	 rF9Xfp3Ab1p5yb/9pEpwRxaUChu7U31IP23oZK5lGqXYAU71x+OGkp8++V6AFAU6Xy
	 3H0hjJnk7eUbvddHFTrxGFEx2ea4b/0nvKinEOx+D8+0Gk8L/OM/fDgEGdbjvDZRdU
	 Ok/gLOHkrONmg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59BDF3808236;
	Sun, 13 Dec 2026 02:30:13 +0000 (UTC)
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
Subject: Re: [PATCH net v4 0/2] net/x25: don't call lock_sock() from softirq
 in
 x25_kill_by_neigh()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179712901189.1592911.1786421362902284729.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 02:30:11 +0000
References: <20261207-x25-kill-by-neigh-v4-0-88eea241a0cb@dev.tdt.de>
In-Reply-To: <20261207-x25-kill-by-neigh-v4-0-88eea241a0cb@dev.tdt.de>
To: Martin Schiller <ms@dev.tdt.de>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, linma@zju.edu.cn,
 duoming@zju.edu.cn, xiyuyang19@fudan.edu.cn, tanxin.ctf@gmail.com,
 bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-x25@vger.kernel.org, netdev@vger.kernel.org,
 ngocthang2710.1999@gmail.com, 847807867@qq.com, krystianmkaniewski@gmail.com,
 syzbot+300375dfd44665f063a6@syzkaller.appspotmail.com,
 syzbot+9faa82ae2e94c5c7d2ef@syzkaller.appspotmail.com,
 linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 7 Dec 2026 09:48:37 +0100 (CET) you wrote:
> x25_kill_by_neigh() takes lock_sock() on all sockets of a neighbour,
> but it also runs in softirq context when the link layer reports a
> disconnect or the peer restarts the link. syzbot hits this on mainline,
> net, net-next and the LTS trees. A plain "ip link set lapb0 down" with a
> connected peer is enough: LAPB sends a DISC, and the peer clears its
> calls from softirq.
> 
> [...]

Here is the summary with links:
  - [net,v4,1/2] net/x25: re-check x25->neighbour after re-acquiring the socket lock
    https://git.kernel.org/netdev/net-next/c/0d1ae3bc2881
  - [net,v4,2/2] net/x25: don't call lock_sock() from softirq in x25_kill_by_neigh()
    https://git.kernel.org/netdev/net-next/c/f984d2536148

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


