Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=mOz+BCigHyvIyZwv0GPOhxtEljrM7dEfZLl4Q/Jtjfbo2bsXqRiuVkRVnPKQQxAUJ3YT
	 yS++NCSTXUQccp+Vp1o+LbFdYLQiqHa9TwgyuKmgTvaX7Q2d/+YMuJg/sQLXdyj1QiYRZ
	 +v2G5SOEtUbMdE89rXICxL7Fz7UiQkhOmLmUyKHfkQ3hhZVodOVtop0xRUBxUSph8wmAU
	 0eKo36p9+MknWaeHIQP29yFNXeRCv3Koo5Kzek45jJw1wXoajein5ucBZ8dkfI6sJiy+q
	 bVf1UL6XZPS2R5zSgU9+2xIIcyavtEGaCFR0ijV/3rffITjL4vjnJYH90U8bdlHJJ+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LlSThxRYOpWD/l+U8x5qzhEJK+z4h9kKSnecn/3pmbY=;
	b=TnGoNCZ1JdwTGML9CQsjYPEJRRZrDtZdaf3B4ghUR3D6hYl/RjfYGBTP05yrwkpKzFF7
	 Uj4GU6DYnB4bmVHuGlZfK7t7+lixD4lEUcf3t/lyyfDKZCXZxYYvF1xsVmDgZPIobe8aN
	 JRUbN42xoFX+chyoDomHnmkdnwyKZvwe3WuNnweeVzyMnzWX7VIZ4od65lxc4XxyiMPP/
	 uK8qS7f2cSQ0jHX2sMWY7e5sRXTJ26Jeg/i9Ql42ro5JcCXSQUQ0CnEDbaBTPFPECGL9d
	 IbPQG9HMs1FBZ0ImBAjQ+zcFWxkOx6558dtnN61kPTj923U6AILoBppminx+3YIWMMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=GUAFrf6r;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3D860A261C;
	Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB3D860A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=GUAFrf6r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259122;
	bh=LlSThxRYOpWD/l+U8x5qzhEJK+z4h9kKSnecn/3pmbY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GUAFrf6rhGlMYkleJs+I2iykv+KOs87RhONjeG2Je1BPASnYmA6F7CWYAiZEzQD/z
	 Fi68TvZIpWmvDd2wX2J59PpPCH/EyQdl6wJt1L+Z7+8dikjeCbdCLY+nQT2SqCHMnh
	 FAelrva+ytwASkT/gxPm8IzYbfgjn4fRXKXTvqE7F5D/eZgHI/HODGZK63eJ/DlXKo
	 oakbcmQgndmWeEPCgaQg2xyk/eq5HUBapJy97SX6AeeqLJ0AevjPC9r+HfHRuflHzP
	 sjWrWuIAyKP+EoHXlC3lWLm/Iw5o2kTe21gFmI7wMfOgK5/p5202653VLtD+M2B6dw
	 1bQfIM9ozIIZw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qQ2HnPzgNK;
	Mon, 14 Dec 2026 09:38:42 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 52/58] sched/deadline: Count again a departed task that a boost brings back
Date: Mon, 14 Dec 2026 09:38:33 -0500
Message-ID: <20261214143837.763930-32-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264253@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <bca41527f3b44f2909e574ab6fbaf67ac9d38f65.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264253@kernel.org>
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

> Can marking dl_bw_skip_gen here expose a torn read of dl_bw_cpu and
> dl_bw_gen without acquire/release ordering?

Yes, by reading. dl_task_bw_elsewhere() and dl_task_bw_rd() read
dl_bw_cpu before dl_bw_gen. So they can pair an old CPU with a new
generation, even with no reordering. The task then runs in one root
domain while another counts it, until its next wakeup, move or rebuild.
This is the outcome of the window that the cover letter asks Juri about
for patch 31. In dl_task_bw_rd(), the outcome is a needless EBUSY. v16
does not change this. The v16 cover letter will keep it under that
question to Juri.

Thanks,

Mathieu
