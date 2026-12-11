Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998821;
	b=ibjpiIdA8IotSugPr3IAATTbXQh8kva0VJWE82xEdDgqK54AglGf1IHQB+gGL1UikAso
	 710QkuUC7jbTkDMTk7XWGCI8s+1KSd02xrAsUgEni8qyeDnYECf0BF841fEQRrKhvsFO8
	 6VnZBU5XgG5g3Mf6ki4mbt/gcJeLtg0CHN13ZwEk+oWWZWxZaCpxAek11kDGH8Gwoj9I9
	 Ie6UIQ6ndL04qs/wkWKsWmAqW+LVxadl/hUB81uISgtYBn3nrbfRJD2LWBKxbwR9cK8YX
	 yPLKzU98mNd4MC5qb5GUPef110KKVp9i4kQB6AnbwF+ESkCDxrIs+memgWkBz/GkB/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998821;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b9o4vIaqgAckjbPVJd7uG194qd4/WynyJ1IzFj7VdlU=;
	b=Q8gLYbbRYytS9RJdXnaP55a9AuNqEBuHqSA9fxHo71XBQBRLpGqdNSjQltXHtCt4OVCq
	 za+HfHoNCsNkN8bax08t7xoPNfm8PklpicbOvYwWRq9YM3TdgwcNA+Z12VjZlZ16XeDxC
	 s/2ZBmrzzn0Ao0hqZ7i/+4rHZpA+dEiiChtUEh307w0QeD8rc05zJd0oD/F7q9O9AjREm
	 Ios4C8Gq2hBJyPCUsfVVX8IY9yQMjKSJyFgFL9vOMRf+mGnq7DJ4lJeqy6Xj9Rjl6aQl2
	 eJYydZKXHbE03vf67pyXYsHfFvd9MU6P5m15AamnZvKgXHm8F7gJZYqZjIJBGwoHJIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALxJZ1KS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCFF606A336
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 14:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALxJZ1KS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 349351F00A12
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 14:20:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998821;
	bh=b9o4vIaqgAckjbPVJd7uG194qd4/WynyJ1IzFj7VdlU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ALxJZ1KS4KEMf9T5eB6LjzfYuNsG7rp3IaFVufMTM3vAXjR+WpXSbyOS3ZdRtr1vl
	 ilZaZNGZ87bRUGV8fYrvWlrcW/BgT6YX7MfsS8CK7B8nBIwJUB9TiMBpqqCmRD+a7N
	 5Qg1jw83G7FmtC83HYBWTXdZBjUQkdfJJtTdFKiuBc9hI5hUCaMZ8NSt8uT+Ia6oem
	 ybG9PqmKvX7fOWzYO2CyaROY5a750s4sZLew1xbqgsOeG5iYcVlCaiLlpj7EJ9Xq2h
	 jzjS6djJ5JEbqvS9uwXuURLcoysuLiL+pqD34OedDlzJRkVh9/q7KsOqmGva9tjECg
	 8Wwu6HmvqI45g==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so892289e87.0
        for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 06:20:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEvAy87SmUJTgqo4tQtcuqVpOrjCbbH2ifZkkO5MvLyqjjeYoyM8GBiobqDAx6s/XojRWNI6RzUqdmoMjn6EA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEHEFTl/ziu6/1t7UfyGOEK2XEJmxV7OqvcB7x/yqJkX9POzLam
	jLB0OOUEXS/Of3J1GNptTvE5iw7/SgkUfCVuYRIATXM82fGDCBlnZ0D0H/Xb0gDnWMZl0QmE1u7
	gBYfcl8RNRoprHGQ/sYQXE1RTf0H2kO8=
X-Received: by 2002:a05:6512:304a:b0:5c1:4e90:27d0 with SMTP id
 2adb3069b0e04-5c5055dd14fmr593266e87.66.1796998819989; Fri, 11 Dec 2026
 06:20:19 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211024602.514080-1-shanshanzhang711@gmail.com> <20261211081804.560878-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261211081804.560878-1-shanshanzhang711@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:20:07 +0100
X-Gmail-Original-Message-ID: <CAD++jLnD-U_M65GKTuB3w6zXzsWav6KU6go990GFh79h9H41Bg@mail.gmail.com>
X-Gm-Features: Aa3M54o5wLm-BGJDvO1mnU8cAsVxuX6YdsfOBFxCl5K0h8sisraykta4Sv5U-w4
Message-ID: <CAD++jLnD-U_M65GKTuB3w6zXzsWav6KU6go990GFh79h9H41Bg@mail.gmail.com>
Subject: Re: [PATCH v3] pinctrl: ingenic: Use raw spinlock for regmap
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Paul Cercueil <paul@crapouillou.net>, Bartosz Golaszewski <brgl@kernel.org>, linux-mips@vger.kernel.org, 
	linux-gpio@vger.kernel.org, bartosz.golaszewski@oss.qualcomm.com, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodms.org>, stable@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 9:18=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:

> The Ingenic GPIO irqchip callbacks run in atomic context: irq_mask(),
> irq_unmask(), irq_enable(), irq_disable(), irq_ack() and irq_set_type()
> are invoked by genirq with the raw interrupt descriptor lock held, and
> the chained parent handler enters the same raw context before calling
> the GPIO domain.
>
> These callbacks reach the MMIO regmap through ingenic_gpio_set_bit()
> and ingenic_gpio_read_reg().  On PREEMPT_RT, the default regmap
> spinlock_t is sleeping, so regmap_write(), regmap_update_bits() and
> regmap_read() can sleep in this raw atomic context.
>
> Because the MMIO bus uses fast I/O, setting .use_raw_spinlock makes
> regmap use a raw spinlock.  The protected sections only perform short
> MMIO accesses; behavior on non-RT builds is unchanged.
>
> Fixes: e72394e2ea19 ("pinctrl: ingenic: Merge GPIO functionality")
> Cc: <stable@vger.kernel.org> # v5.15+
> Reviewed-by: Paul Cercueil <paul@crapouillou.net>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Patch applied for fixes.

Yours,
Linus Walleij
