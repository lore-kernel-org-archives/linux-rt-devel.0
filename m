Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719744;
	b=wqTeKZJjzxdtI0s8KNkUbRr7BDGHHNyPaHXwYCuWm4NyiDpH584RT0PWl62W7Dz9YmUm
	 dEZRvgBqOb+KtE42ddJEp8uXbGUG3mnbRGQCEZWIHKYC+EmQhrII4dqkSIJRdU3LWNB2J
	 1PL7fvTsEpHFArWSTZSioFDXBVkBmNXBkABq2J2n27R+CuAJiy1O8W3oC3r75tLzUPnN+
	 guOZZsASc8sX1nWrZ51mD5NMIWv+9uFyR5m0a2ijQiHvbH/nYZ+16xepmWTUWRit0LStu
	 Mn8OrT6Al9jw+wg4ZKUu57fJfwyxSX7VydTHyvbkwtjqTszI/jfcq0idJhUjyLr7ywQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719744;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xHPGjsIFJOfCsfFVeWQGz1lY9elqpk9qMcJgoDarGys=;
	b=gBO5t6Bf0DDhsMd9oM/CGQTQxdUVFJVPnALQdz+4+GqW4s/+crwE7/8TGqB4d5W9bwab
	 +4ifOuGpggmDTuqkRazT83XiOX99hR4WFir9LTO5R1AiV83sDSe+/rxIlA9Xn07EqshSg
	 0MlGlryh/I6O4ImVer37+8gb8dsU9JpFOjrcUs8erpmGnJKx75f4vUN6qhi77GLvY++1D
	 lIviybcyQIa+fotmaeyx9Z2z1oKz8fF4zBuq6UmbfUEBTJMGRzzt6AI1ZxbM4iWKitjz1
	 2+PoqMQoLbD0wXo/0Ma59n1bMILMetY6Skd5qDmEbia8zcHyKRkiJnqvNvF1Fr0HeoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2q9R7tv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3754606A31D;
	Tue,  8 Dec 2026 08:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2q9R7tv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DB041F0092B;
	Tue,  8 Dec 2026 08:49:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796719744;
	bh=xHPGjsIFJOfCsfFVeWQGz1lY9elqpk9qMcJgoDarGys=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E2q9R7tvSWqhijq0GR3wFs44+QZjLi11V9s2kImZJDO7Nwumbweh4hbn8RfvfFrQR
	 sqJITNlGcbgnf6xu7NXJ0RbMXWNOUXvQw8EiqnHV4kd9FWynDvzgI2PtSRPGDxb9BN
	 kn5nK86ZvQloKpjg/yFvhFJXhR6Jflw9EfW1H6S/jNp5Fk/CTMPDQkzrpnh587NW10
	 fp81r+hn7c3V/i8Xya/bmgmuOVx62sB9aChgmgA+Td1EP2bMvclGC1x+SAj6qfpdOd
	 2/xSxhqIvIA0gLFX+rylQCwFNxQLVPxVtoThBipXkO8d6p/seNSC96AFrZQqBxknfT
	 whePEkeqng0SQ==
Message-ID: <sashiko-outbox-256015@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4 2/2] net/x25: don't call lock_sock() from softirq
 in x25_kill_by_neigh()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Martin Schiller" <ms@dev.tdt.de>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261207-x25-kill-by-neigh-v4-2-88eea241a0cb@dev.tdt.de>
References: <20261207-x25-kill-by-neigh-v4-0-88eea241a0cb@dev.tdt.de>
 <20261207-x25-kill-by-neigh-v4-2-88eea241a0cb@dev.tdt.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 08:49:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/x25: hold sk_lock.slock across x25_kick() and
  x25_backlog_rcv()
--

commit a96f84ce5d1484afb6699707a18fa0b53e93fcab
Author: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>

net/x25: don't call lock_sock() from softirq in x25_kill_by_neigh()

This commit avoids calling lock_sock() from softirq in x25_kill_by_neigh()
by taking the socket spinlock instead and deferring disconnection of
user-owned sockets to a new x25_release_cb() via X25_KILL_FLAG.  To keep
flagged sockets from transmitting after a link restart, it also wraps
process-context transmissions and backlog processing in sk->sk_lock.slock.

> diff --git a/net/x25/af_x25.c b/net/x25/af_x25.c
> index 98febf1aa3898..bc00d68812244 100644
> --- a/net/x25/af_x25.c
> +++ b/net/x25/af_x25.c

[ ... ]

> +static void x25_kick_owned(struct sock *sk)
> +{
> +	spin_lock_bh(&sk->sk_lock.slock);
> +	x25_kick(sk);
> +	spin_unlock_bh(&sk->sk_lock.slock);
> +}
> +
> +static void x25_check_rbuf_owned(struct sock *sk)
> +{
> +	spin_lock_bh(&sk->sk_lock.slock);
> +	x25_check_rbuf(sk);
> +	spin_unlock_bh(&sk->sk_lock.slock);
> +}

[ ... ]

> diff --git a/net/x25/x25_in.c b/net/x25/x25_in.c
> index e47ebd8acd21b..297acfdbfb05d 100644
> --- a/net/x25/x25_in.c
> +++ b/net/x25/x25_in.c
> @@ -450,7 +450,12 @@ int x25_process_rx_frame(struct sock *sk, struct sk_=
buff *skb)
> =20
>  int x25_backlog_rcv(struct sock *sk, struct sk_buff *skb)
>  {
> -	int queued =3D x25_process_rx_frame(sk, skb);
> +	int queued;
> +
> +	/* Serialize against x25_kill_sock() like the softirq receive path */
> +	spin_lock_bh(&sk->sk_lock.slock);
> +	queued =3D x25_process_rx_frame(sk, skb);
> +	spin_unlock_bh(&sk->sk_lock.slock);
> =20
>  	if (!queued)
>  		kfree_skb(skb);

[Severity: Medium]
Can holding sk->sk_lock.slock across x25_kick(), x25_check_rbuf(), and
x25_backlog_rcv() stall softirq RX on the device queue?

__release_sock() drops sk->sk_lock.slock before draining the backlog so
x25_receive_data() can enqueue onto sk_backlog without spinning.
Re-acquiring sk->sk_lock.slock in x25_backlog_rcv() defeats this and
holds it across RX decoding, fragment reassembly, wakeups, and x25_kick().

On the send and receive paths, x25_kick_owned() holds sk->sk_lock.slock
across the full x25_kick() window loop (up to 127 frames of skb_clone()
and dev_queue_xmit() through LAPB locks), while x25_check_rbuf_owned()
takes it on every x25_recvmsg() even when X25_COND_OWN_RX_BUSY is clear.

While process context holds sk->sk_lock.slock, concurrent softirq RX in
x25_receive_data() busy-spins on bh_lock_sock(sk), stalling RX for all
X.25 virtual circuits sharing that device queue.

Since x25_kill_sock() only sets X25_KILL_FLAG when sock_owned_by_user(sk)
is true, could this serialize only actual wire transmission around
x25_transmit_link() (or use a separate lock) instead of holding
sk->sk_lock.slock across the entire kick and backlog paths?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-x25-kill-b=
y-neigh-v4-0-88eea241a0cb@dev.tdt.de?part=3D2
