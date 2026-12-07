Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.37.255.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630813;
	b=W+hadV2BclGYtGi8jS2suqYQotfF71r/AG5hLO8EXt+UROUx1VKE3AUwi6kEsEk1eFlg
	 bQs9KmSUC+Gaeg2BL1zc6jBsoUkKyF02+e9iAdPSB4ilIR0aYIUF89k9TSmJUdDwKQaCa
	 rMVyhvjcDVZm5715LSKxIL0Tq/IbbvbHJr1zOBtEkXE0vFtQ49OagZp7nUysp4D2YCiu0
	 yICzlO7YetgKXSFDTGJDscFxglzBZSyjohfcpt48wgMdlA1kRDWxCrnD29rSbVGY6+5fe
	 Hteomu+DMiqmnRgr/MPNdUiWpqCF/ii1vFKp4jDpX3biqlETWFMV+6AGj+bguMrr7dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630813;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:MIME-Version:Content-Type:Date:From:To:Cc:Subject:
	 Organization:In-Reply-To:References:Message-ID:X-Sender:User-Agent:
	 X-Spam-Status:X-Spam-Checker-Version:Content-Transfer-Encoding:
	 X-purgate-ID:X-purgate:X-purgate-type;
	bh=eJ695fbK11enYmYIxGMux7UjwKKjIIFgtBnW7e3U6ZM=;
	b=EpVeKCKQbtlI+HSml9UdPbbAT/vHh5zfhmYwHBQIjpvBsgwDibPWP3GDc0c2vLyOtyu8
	 p5kR2WAI/rPjh4wpH/QsN2xQcIfHkjrfn5PrQFuRS85T1lTQun6+2OFRmpAQpxZ8xqHsg
	 gYcn1NLxl3KBgVK0FVCjuByIjtXUMmQuvJTj8emS/18m6Cd0m6BT2QgfUH9FsvwawbRuB
	 aPlz7PzKbGDGeWB6tQG1mwDbcxeqMdRTOdlnmId0PNsfVrUZoulGELfm1Kt4fJygMrfbb
	 kqiAGJa1UOT3Oaliow+GUY7W4wlkPiwYrRSKL2E4W828CgbkBh5WUqM+nCvk/lLFtxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=jGr2QPV6;
	arc=none smtp.remote-ip=194.37.255.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [194.37.255.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CB8606A31D;
	Mon,  7 Dec 2026 08:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39CB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=jGr2QPV6
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.92)
	(envelope-from <prvs=6815da45b7=ms@dev.tdt.de>)
	id 1xaTk9-0000Ho-F7; Mon, 07 Dec 2026 09:06:41 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.92)
	(envelope-from <ms@dev.tdt.de>)
	id 1xaTk8-0007i5-0K; Mon, 07 Dec 2026 09:06:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1796630799;
	bh=eJ695fbK11enYmYIxGMux7UjwKKjIIFgtBnW7e3U6ZM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=jGr2QPV6CuF0wJ4uBKXqC3Jk9PAxUjeqdEUGFFRjZDG42jsk/2wKH4JI8Ndh2BcCS
	 r/9pJFm2SzfuqLHKnQ0f4USaui+ZxBYHk9kLFsclDtNdMW0RZ38g2TqzzE5TopsdGB
	 dld/3np5w1qVbJ4B49jB3taYkpDeEOcgkdtajVuB+HbzV1d4c4KT2KHDtHbDBdanR9
	 mIPihznGSvXCWBb3kCxrKPqjNMQvGWdM1On93Wl2NZk1eezwENxilxsbVfWOt1z/td
	 wvUfuQ06kdgHlII/ejkt0M0zcEpqFPu2Vuv8bIleG1R46xTlRyMjU8tFtGjDh9HwFq
	 zDppa+nEJlbeg==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id 472AB240041;
	Mon,  7 Dec 2026 09:06:39 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id 2A393240036;
	Mon,  7 Dec 2026 09:06:39 +0100 (CET)
Received: from mail.dev.tdt.de (localhost [IPv6:::1])
	by mail.dev.tdt.de (Postfix) with ESMTP id C47A82B640;
	Mon,  7 Dec 2026 09:06:38 +0100 (CET)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Date: Mon, 7 Dec 2026 09:06:38 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	linma@zju.edu.cn, duoming@zju.edu.cn, xiyuyang19@fudan.edu.cn,
	tanxin.ctf@gmail.com, bigeasy@linutronix.de, clrkwllms@kernel.org,
	rostedt@goodmis.org, linux-x25@vger.kernel.org,
	netdev@vger.kernel.org, ngocthang2710.1999@gmail.com,
	847807867@qq.com, krystianmkaniewski@gmail.com,
	syzbot+300375dfd44665f063a6@syzkaller.appspotmail.com,
	syzbot+9faa82ae2e94c5c7d2ef@syzkaller.appspotmail.com,
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH net v3 1/2] net/x25: don't call lock_sock() from softirq
 in x25_kill_by_neigh()
Organization: TDT AG
In-Reply-To: <179645102314.3146.15283327188436489540@kernel.org>
References: <20261201-x25-kill-by-neigh-v3-1-7f05bdff15b1@dev.tdt.de>
 <179645102314.3146.15283327188436489540@kernel.org>
Message-ID: <bef3c01d05b24f91c604971757687a8b@dev.tdt.de>
X-Sender: ms@dev.tdt.de
User-Agent: Roundcube Webmail/1.3.17
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: 151534::1796630800-FBFFD325-09CCC032/0/0
X-purgate: clean
X-purgate-type: clean

On Sat, 05 Dec 2026 07:10:23 +0100, netdev-bot wrote:
> - [High] This is fixed later in the series, so the baseline decision is
>   false.

Right. These windows exist without this series as well, as a CLEAR
REQUEST from the peer can clear the call while the socket lock is
dropped, and the next patch closes them. This patch adds another way
into them through x25_release_cb(). v4 will put the re-check fix
first, so that no commit in the series leaves them open.

> - [Low] The commit message relies on an ordering: "clear the flag only
>   after x25_disconnect() has reset the LCI".

Valid, and not only on weakly ordered architectures: a lookup can read
the old LCI and neighbour before x25_disconnect() and the flag after
clear_bit(). v4 will clear the flag under write_lock_bh(&x25_list_lock),
so that a lookup either still sees the flag or already sees the reset
LCI and neighbour.

> - [High] This problem wasn't introduced by this patch, but the patch ad=
ds
>   a comment and commit-message claim that it is solved: "Process contex=
t=E2=80=A6

Agreed. The sweep only covers the sockets that use the neighbour when
the device goes down. The case of a socket that x25_connect() attaches
just before x25_route_device_down() runs is pre-existing, as the
neighbour holds no reference on its device; I'll fix that separately.
v4 will change the comment and the commit message so that they claim no
more than that.

pw-bot: changes-requested
