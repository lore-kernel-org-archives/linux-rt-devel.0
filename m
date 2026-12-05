Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505309;
	b=PU2u0wRwJJ129nWP5E8OgcYEzjDlMKzMy0UQEUBRa90qvwund6mh/2ZC7BLxZBfjuPfR
	 zlHCTeXbRTtwX+nJBKHdqD5jELL8IpXN9T6U6l7QP601zZvBA7+t1BAzPwBGRnXnHCZRy
	 BM9Xgln9S7Sn7bZI8vTp9v7IwLYTkaO+ACf6LoFdVTf7kyE/y7a8/IqSmg6YFL6pM5pM0
	 pghyAuK+Mfv3XniwXGxrbho5qLxk1qkE75LwN8Gpix5K+q209CbjzboWbMosnVPIdg8Rz
	 X5qpqz8TC00OI4n1zhxtB87GSxxtxd4vbFk77cv6SKk/WOlfXbKVcSI5d4E4ZrcLXSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505309;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sH9zqtq+x0HfWMulYZ+DPTQL5Ek83aWhNWNwOsiCQ0w=;
	b=pgwvaP3b8P23ReTDzG9aK9Nc+kp/f+n9PvNz5+zbdWbewjpsii/SqHwYuo4nh1eS51dx
	 j2MYLRy+35n44hz3mBmxGHFqBte4TI2iHadeZSsqZHCz892O4O0cNCbGnZzs5C8qKnwVQ
	 Gno+ysagvVIGrX65/HqD9pDmEsWb8oXag7sm7VoNQO3n98tjdgXb84QswKKpqr0KJx+O1
	 RFn+88KuyeW8uENJZTDo5zFwAZObX0m0ri38SpimRJ4o1xAzFfDyPNKbZ8yc8t2xMJ8Wf
	 6wEETYXWTDQTeMV5NLNPc7TTJOzpiNos72aOMrKnN+2LDab1i65FmWiF7QlFs0BwTlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzrbA6M3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCD1606A322
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 21:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzrbA6M3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E76E81F00A10
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 21:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796505308;
	bh=sH9zqtq+x0HfWMulYZ+DPTQL5Ek83aWhNWNwOsiCQ0w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kzrbA6M3KAmiWPE0/nuEQVKZuGBrTRzt/bZOF2WvpJmz8ABYgHEUBOR1/E+C7so2d
	 fFKmfPNkhT81aRdMknZ0kEiLa+c3ITODP2KWXAbV2BKS66o4wFLvGUX9JRY8D0Im2Y
	 n7YgpVIrKhWJzJS6JPyvHS8Apy/fDV8h9cmukO+KXe37IfcfEYorRN4se9b/Gav+gV
	 roVlQFpdxf3domFfQl8OrHK5tfYYJYfQlWXgIDabQRoiwwDpzhQPCxhxFtZ1Y2qiqH
	 /4/eKAEiI9G/Cp1ddj5XkCoaxoRgyieh8V2Ak49nJ2/i9nTbcIDgUiX10UTQS3b+xV
	 eIr9G1lLuB+Dw==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3afeb9b1549so18340841fa.3
        for <linux-rt-devel@lists.linux.dev>; Sat, 05 Dec 2026 13:15:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEGafp4XzJ1kFj3OV9m6jCr8PV7nCV7J0ExF9BBnpvQl2fd4vee4IDA1uu7/pNB2PjClzyuBiFuPepwefDiQQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uExJEl6PUHRIaRDpz2BX78+at6gzgWjfQCS5035QYbL4Aw+J4Gc
	EcbTYmxO0rCc/aSR1xYpEcy9HBeHZZ+QkhSsWoCIDptnrmB4EdrCpmkyq1hs7kZ2fM9UC3B+y6c
	qxhXrKiz46Wxr3Qq19W3UDmxqNIrFjEE=
X-Received: by 2002:a05:6512:3e03:b0:5bf:b708:efc1 with SMTP id
 2adb3069b0e04-5c3861f7680mr1572094e87.35.1796505307767; Sat, 05 Dec 2026
 13:15:07 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205031111.12306-1-rosenp@gmail.com> <20261205031111.12306-3-rosenp@gmail.com>
In-Reply-To: <20261205031111.12306-3-rosenp@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 22:14:55 +0100
X-Gmail-Original-Message-ID: <CAD++jLkvM5ER3D1_93MGmojZPiL=GLWkVavJCXX+Q3qdjGEL3g@mail.gmail.com>
X-Gm-Features: Aa3M54r6ifyjjT5AnvJJ-wGqNCEcRTmcnOz85BAmdkpTp9UnRvaCvNvDtD2zC3E
Message-ID: <CAD++jLkvM5ER3D1_93MGmojZPiL=GLWkVavJCXX+Q3qdjGEL3g@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] gpio: mvebu: restore suspend-time irq masks under gc->lock
To: Rosen Penev <rosenp@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, Rob Herring <robh@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Ralph Sennhauser <ralph.sennhauser@gmail.com>, 
	Andrew Lunn <andrew@lunn.ch>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 4:11=E2=80=AFAM Rosen Penev <rosenp@gmail.com> wrote=
:

> mvebu_gpio_resume() snapshots the irqchip's mask_cache_priv under
> gc->lock, drops the lock, and only then writes the saved edge/level
> masks ANDed with that snapshot back to hardware.  A mask or unmask
> handler running in that window updates the cache and the register, and
> the restore then overwrites the register with the stale value.  A line
> masked in the window ends up unmasked behind genirq's back, so an
> asserted level line has nobody to ack it and the chained handler
> storms; a line unmasked in the window stays masked in hardware and
> loses its interrupts.
>
> Hold gc->lock for the whole restore, as the mask/unmask handlers
> already do for their cache update and register write, so the two
> cannot interleave.  Move the per-variant register writes into
> mvebu_gpio_restore_irq_masks() to keep the locked section readable,
> and replace the BUG() on an unknown SoC variant with WARN_ON_ONCE().
>
> Controllers without an irq domain no longer have their mask registers
> written on resume.  Nothing unmasks lines on such a controller, so the
> registers it saved at suspend time are not ones the driver set.
>
> Fixes: 02af7eac17bc ("gpio: mvebu: keep resume masks within the irqchip c=
ache")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
