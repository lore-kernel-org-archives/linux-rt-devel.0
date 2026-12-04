Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350023;
	b=b0fAxEd0mjYFCW0YjFYhqYB6RGT0Kjflfk014/NqpyYfu310gx/gVB4BPCScft2Sa422
	 wW7Bp0B8czfrWE3oij8sUiaO9nCxQlSwjGjTaFxC8yluUVGxS7nYqPUDcmFhNcV3p+0GU
	 aIJVVzAg+VARhRQiG1Fo8iuO2enR3PLlNiCtQJOKSmZAS9VAh+hGP5juZQlGBqeUdCtSc
	 0JbZ3sp4efQPhH461M6SAkJppOY55Foq+mRqT4ovUKXK/mEhEjbDB/ViUSbcugC+ZGrqw
	 1Sf3YfHjFOWqx/QgwR7Mg5WhHVU3NktPmw4lxeA3VxIE2cVnpnZhF6fq5lJD3mZtWbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350023;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=hXPDjgLRqwC4Ei+sEtwqldFboTxIRukWuN3p2LdH6Dk=;
	b=Ms/u948Ux0sLuB/bSX/yeUy98RI1Z9cFAcvaF5U6gR+68jvxEXhAnkdf++zIamgyE5Oi
	 LUQdb7LGK6gKAnPuXCRrOGHV0tj+MQrulp1DOIn8JvISUiByKc+neqctkhF2AwKxfRIxd
	 rhE1Qlhbx53qbPQMUDw/MDPZlG35Oe0ysUVS22iY1spWzxlOrMGpcvnzmfemvbgVfKMY4
	 MAAB6aB6OCOKHyFAHPwkDhmeEbUEtng+CwbitRwGHGpoaJVrvwNAC/XBCLNJxT3x+kVRK
	 tWBtwgRnoAThMuGg586WzW8j6YuHHn6OKQlE54HuX5g+7xo9uLfw/pTsdOS1PpIlILQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QCUZ3iYE;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71732606A322
	for <linux-rt-devel@lists.linux.dev>; Fri,  4 Dec 2026 02:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71732606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QCUZ3iYE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=hXPDjgLRqwC4Ei+sEtwqldFboTxIRukWuN3p2LdH6Dk=; b=QCUZ3iYEv+f5usvYQyweoEHMK0
	uTUWnBFs3J6+61upnYaw7/ukNY4jK8TZJ9edmKxjxEH7HtUUMvOE7jiVo1Z7ZWSGnshH2iJYQTk72
	fP94wrAjPkcbGeImqra+vDnyz6pSmfBVLwhsB2YkILHjiJNvNPYENpH3eLXLnstJCyd8PdEtGUQQK
	xaqNdPz15gVI0141AwRbuwqz0L+d1jemYMwRjRbkcWz3Z0aPpbOumB+raT63b0RW0c5/T2GWN/Ib8
	UijkJcVz7JkzhWfHw3HOa6cNuHWf5l5Ad5epEextmAbTAHVaxPrm7yKz0rOa3SMc6qbdjKahqKvmu
	84nbd0bw==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIhO-0000000GOYq-1VHc;
	Fri, 04 Dec 2026 02:06:58 +0000
Date: Thu, 3 Dec 2026 21:06:53 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Suren Baghdasaryan <surenb@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	vbabka@kernel.org, hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH 1/3] alloc_tag: preserve the error when reserving a
 module tag area fails
Message-ID: <ntgn3m2h2t2m5o53axphkp37zyyliirk5uonie2b7ucl3bu6ea@k2dr65plr2oq>
References: <20261204015630.4095988-1-surenb@google.com>
 <20261204015630.4095988-2-surenb@google.com>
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
In-Reply-To: <20261204015630.4095988-2-surenb@google.com>

On 26/12/03 05:56PM, Suren Baghdasaryan wrote:
> When storing the module area fails after the padding in front of it was
> stored, reserve_module_tags() removes the padding with mas_erase() and
> only then reads the error from the maple state. mas_erase() walks the
> tree and overrides the error stored in mas.node, therefore the correct
> error code gets cleared and later treated as area reservation success.
> This leaves the same memory area available for allocation to subsequent
> modules, causing silent memory corruption of allocation tags.
> 
> Store the error before removing the padding.
> 
> Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contiguous memory")
> Closes: https://sashiko.dev/#/bug/linux-64e7eab3-9791-43b6-a55e-fc05f931983c
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>

> ---
>  mm/alloc_tag.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
> index 18bec85b6220..b4e55bbf57f6 100644
> --- a/mm/alloc_tag.c
> +++ b/mm/alloc_tag.c
> @@ -1010,9 +1010,10 @@ static void *reserve_module_tags(struct module *mod, unsigned long size,
>  		mas.last = offset + size - 1;
>  		mas_store(&mas, mod);
>  		if (mas_is_err(&mas)) {
> +			/* mas_erase() resets the error in the maple state */
> +			ret = ERR_PTR(xa_err(mas.node));
>  			mas.index = pad_start;
>  			mas_erase(&mas);
> -			ret = ERR_PTR(xa_err(mas.node));
>  		}
>  	} else {
>  		mas.last = offset + size - 1;
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
> 
