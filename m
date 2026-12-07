Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656156;
	b=GhSp6zhrErlPIdYd0/iKKT2tDa5sZ44hGb9cmxNH+P6Fq+9+U9UvcUA/Vxyul019Bcp0
	 typJ/Ei3WwEbg46LSjXo3GK3ZK5LDwLBjyzKX7SCQVN2sRSx6nryASzdvy6/FfNuRq1zD
	 XhZpO7iXrx4ecjpIeaNafMJKw4KJdbI83pfLfIJRuwBcmZlXU6maBnbY6qH25YaBdlYEj
	 TCUif7xerGmEbcKcbrOl9wMxcE7jPUYZKFyGHJM+VTOW4cUPT7cWz4qCRoPDIU3YoPRWv
	 dqOpABs0ETlLVzcGSpt9WGUl35vAdimjbaOdJya3qOZyds5srBlVCuMv4+8lNp9SATw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656156;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=a59+FhUmKELuezoehO1SWRRY3I0dd+zNIqlyHMYK3pI=;
	b=amjuBH1T0hQdvjL8vpK44jSIEyrxUvdQVAOOop+gpbddkL5ealDt0aG/8soXp70mP+tW
	 YvNc1OTgmREI0n+4HqXKVAJ/+U237rJcVjE3YucX8oRArpuSJb3lmRJN6AT1kdRGsrSZ5
	 IDGGknAjx/0rYhSgw3upM1iyghuExVgBFl4DnvLcYhAcmP3Wu3RuhjOxM4SB9AAUYE3js
	 rU7zZQEf1FBs+yP48nVkgteIzj6bcDRV5l5zpqeHGJLhBqg1nxq+Vkt2NXCfonc2NWmoE
	 jOeD0R8RIyaPeyJlOBMr8HcYz18JUBZdTf8nj2T66pegIHLoSWdCF8XDZrN+NvNA7Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=WR5uUE7a;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OWV8iXQY;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E678606A6BE
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 15:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E678606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=WR5uUE7a;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OWV8iXQY
Date: Mon, 7 Dec 2026 16:09:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796656152;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=a59+FhUmKELuezoehO1SWRRY3I0dd+zNIqlyHMYK3pI=;
	b=WR5uUE7aOLCL2Qs39yluQA83wBaK6BBnVa+gv+FF3peTpTtD63cEey2BgSEPK6E7ANHPqA
	5wsQTivIVrAGY40kil1iFG0vi/ODepKOQ8rR+1LUM/tSvdWktYS9wg1je5hAvppXZNc/HI
	T5kP5l4V8iEIRXqUcD5s86+HWTUmVg5xYDUwowA/tHnb4iRitxbrGpqB2UTE1GNrT6d7pz
	Xod4CE7IqnNKAJhyGmDa4thtnLL9m49N9uRWgn/EjuJt5Koo9bcqKzF/SpihG8txuA+6rr
	HW36/X/JOYlq6LyUbOZjSWRc37BJA6AucC7tgS0Gok/yI/g0JSmIgXsE+saR2g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796656152;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=a59+FhUmKELuezoehO1SWRRY3I0dd+zNIqlyHMYK3pI=;
	b=OWV8iXQYRgkTGzUZg6lqPUFTWIMf0BHvCBGtao+wYmaSDoQcWkVm9BPqK7zXt17iSC+N5l
	yKdlnYwvstqZMoBA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Zixin Wang <w1355457260@gmail.com>, frederic@kernel.org
Cc: linux-doc@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	darwi@linutronix.de, john.ogness@linutronix.de,
	clrkwllms@kernel.org, rostedt@goodmis.org, corbet@lwn.net,
	wagi@monom.org, atomlin@atomlin.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8] Documentation: real-time: Add runtime tuning guide
Message-ID: <20261207150911.A7BiMx-P@linutronix.de>
References: <20261201092418.804018-1-w1355457260@gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201092418.804018-1-w1355457260@gmail.com>

This looks okay to me.

Frederick, any comment from your side?

On 2026-12-01 09:24:18 [+0000], Zixin Wang wrote:
> Runtime tuning options such as C-state limits, EFI runtime services,
> CPU isolation, RCU callback offloading, and interrupt affinity are not
> kernel configuration options.  Move them out of the configuration guide
> into a separate real-time runtime tuning guide, so the configuration
> guide stays focused on Kconfig options.
> 
> Keep the existing configuration section anchors in place and link to the
> new guide from the relevant configuration options.  This preserves the
> documentation links generated by kconfig-checker.
> 
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=220633
> Link: https://github.com/elisa-tech/wg-aerospace/issues/222
> Signed-off-by: Zixin Wang <w1355457260@gmail.com>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
