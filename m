Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911413;
	b=RyBcoONXmBbqRDwvhKr6JewwHXwVUUFM0NPI5AoD0rG1w8m7u3H57+ru4euCVTJu6q3/
	 9wmvnFAyxWC6gwKf803DUcXilEpK+aCozqLTId+pFt0ak9v0WlyqtFL7P4fHVaVXPK1CG
	 rXGcuKVJh2QItICuBlLdRSgEpUF41WAGrDXRYO9iCJl8BNGJQAIA6yaWW56MeKDcLUjcB
	 KDorWBvr9DC6tfDzaJhzSW4jX/BKESEL+VqWx0M76TuM/Fte8/fJdL4wreSQUEMAQZdzd
	 +qxLiMFRyRUzv2XmozpTCq1mGbY2pr169PCa91t7hwtf6+/R0cFJVzOJorw7n3nkFww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911413;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fFOTZNwUT0pq0KvTKU7AocEMXk80wz6aP4NhrLSdVRA=;
	b=K2uy8gVTLFMoOjwKjPPh5ANn1+j5WpxuKEgHeIYMJst1sJ+viNn7WhXh82ewQg5qiyyy
	 UQShgWZ4SWhkBRk7dKAJAl03i7WiSFeNZXMD6sQgoWkAgMHXfI4z3rpD5he13c7nV/sGY
	 xHnnR8Mbu4RhzSMwsjzxJx1M5IN3ThMjRM/TMmoAFpF0z4cHVRfFSVaPJuKjjVUwuieO7
	 fyIfhd/vcKzUYhkKJX4bePo656j3ika0s3iUorYE/QeVZce4Da3J6sdQ9KKHM2qjcn1Li
	 xBShI62tl1rzzgf0K6XxVhR9cfavD/5oc49WZPsH9TPSMg/RVw7osMtldFbdYYG8hlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jzuqop/b";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EB4F8606A31A;
	Thu, 10 Dec 2026 14:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzuqop/b
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 01D8F1F00A10;
	Thu, 10 Dec 2026 14:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911412;
	bh=fFOTZNwUT0pq0KvTKU7AocEMXk80wz6aP4NhrLSdVRA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jzuqop/bSwb6ElK7/ttjl3bgEZGakjwsYKd3aH/+7X7GIO6Q3DtPLhxI4mU5Vl3AQ
	 MUsHRYDvTQJUng2xdcrK6ftabvxi1xlXtMNMQweIBFYgQ19ElpC6w6k2BvPZ6cbjmN
	 +kWA8dd7Ix95qO20e9slL84VFDebYKxgIIsvoTe3iUs8ASax5XUxiCguhaGtHv60Y1
	 acjDzMZ7GiMpzHmGBf9VQTh+xfiSjjw0mnbLso1USYDc1kmug5rQD3mMqnkdzwdudr
	 1aNWmJCggs7os6MjrZ/s6Rys5geybnZoJWaTPyl9BH+ZPoiyrZxBhFTg71rIw+rbFy
	 X1cJctxSq+IAg==
Date: Thu, 10 Dec 2026 15:03:29 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Paul Cercueil <paul@crapouillou.net>, 
	Linus Walleij <linusw@kernel.org>, linux-mips@vger.kernel.org, linux-gpio@vger.kernel.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH] pinctrl: ingenic: Use raw spinlock for regmap
Message-ID: <t7ll3cluee5parm5puq3ibfyopsgo7sm4dpbibycafwits5lqk@pbaoypszmic4>
References: <20261210100914.417267-1-shanshanzhang711@gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210100914.417267-1-shanshanzhang711@gmail.com>

On Thu, Dec 10, 2026 at 06:09:13PM +0800, ShanShanZhang wrote:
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
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> 
