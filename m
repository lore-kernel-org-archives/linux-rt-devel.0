Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053847;
	b=T+k4z3qFcJUCofXtZSvHTJKMMJGsM/0lhfKkZOEmGXqRHdiBfqIRsr8u7r2aHWztrXp5
	 Ji04FNb7YOxRlon0GhotuXCssruNUxT13PhIt9FNYo//6JkH6ADVYlCNzwPujhuo98Ykh
	 hADgLcqGYSFccHpm3wVENnWqyFO56sxtDPid3ptsoruPhYVvnCZMIPQDFOEKvVH+euo4r
	 zeD9BGrP6FbBbjmT7sSBmjHm5wKYxw+vE6HWy//vhVWJ2Vmwm0tEaW1HwfKqOUHiUCxaL
	 DSD+LUE/GfB3LS04qoBN6usMEvmDVxGMObEcg/duOLcpTX5IOfGjBa6BNaHkyDpmB1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053847;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=BAuq+wVwBH9znyGGJYQGJ+8Ndcp7os2rO5ZZwHL3s6Q=;
	b=QhA0A1jpTMlZptG+TXoZgG0GM17mU2JY2PN+hsfiz8NMsk2oy0hbhIYhoJy+tcdIEzb0
	 3cUnfT3B6no/23llNUIuqLIwz3JHMeSqYXVs0kQ1ivC2Wq1uaU0HZdFkrf/apxXWDqf00
	 W278ZmqGmfNObm6aazJsopzsx5UI3yfD2+c53wHKuIYkqp4lccFLIgdMZootFGxJqulWQ
	 1ujTkgVei6rNYjOlISDrjacGbSrNzd+SmctwSIa+vH1KID0XUQWqKv4s1ikILrr/qO8Qv
	 zQwD74CZKQvdnWhJkfePNlLQrQ0pWoddE2u15jdP80YYGFBepMN+7L9fLZxott0O8DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Q04weosk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=22NbcSyt;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B5A606A331
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 15:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55B5A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Q04weosk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=22NbcSyt
Date: Mon, 30 Nov 2026 16:50:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796053845;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BAuq+wVwBH9znyGGJYQGJ+8Ndcp7os2rO5ZZwHL3s6Q=;
	b=Q04weoskDjeyrQkFB/yNoPmjskClbcjf2MLa5hg9IYy5W9H2gvDfffCiL5TBndqI1Txv8z
	Pd3i9ufWbkC31bnc6NTCUJ7z2lrooeGyi2s6KOxrc7PlM252FL0PrBEAY4mjQn2LgGYfME
	M25D5pk8S9dpdJOMv3akFSbmYXAnBTup6e9/jgmfMWcb6Gl7BXGRrDcDE8cyBymejzck7e
	9Y2/+fagJ7j8skAYxXvbf/ySHP3TXXc85ZEfJBDNkuPz+fd/eRH4eKsXQDBQA8DsdekExA
	PTkrWYVP/7A9GTYvLZ3uGGryLj0TDIv2HCD8Q9sxvocDA9r4eVLnbIq1FivA/A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796053845;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BAuq+wVwBH9znyGGJYQGJ+8Ndcp7os2rO5ZZwHL3s6Q=;
	b=22NbcSytU+P/QKZSiEo2tBwCB/6SrcV+F9E+9gvIpV5Hpk7Efj3L/2K5Vz0HvkP2BZcLJn
	I07j2b/yznVuzgBg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Badhri Jagan Sridharan <badhri@google.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Juan Yescas <jyescas@google.com>,
	Amit Sunil Dhamne <amitsd@google.com>, kernel-team@android.com,
	linux-usb@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v2 4/4] usb: typec: tcpm/tcpci_maxim: only complain about
 vbus when sourcing
Message-ID: <20261130155042.X_WiOm-k@linutronix.de>
References: <20261125-max77759-wait-v2-0-9914b985c00b@linaro.org>
 <20261125-max77759-wait-v2-4-9914b985c00b@linaro.org>
 <aw1uKNpHqBP62jeF@black.igk.intel.com>
 <feb397b6850f0b25c5fb1304f20bdbb0bb73cd5d.camel@linaro.org>
 <aw2Ys_-rHqdv_rMZ@black.igk.intel.com>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <aw2Ys_-rHqdv_rMZ@black.igk.intel.com>

On 2026-11-30 16:39:31 [+0100], Heikki Krogerus wrote:
> If you disagree, and think that the Cc stable line is unnecessary,
> then you need to update the kernel documentation. You can explain why
> the Cc stable line is not necessary in the commit message for the
> patch where you update the documention.

The official documentation states that you should Cc: stable@=E2=80=A6 for
patches which should end up in a stable kernel and the Fixes: tag helps
to figure which kernels are effected.

In reality patches get backported even without the Cc: stable@.
Therefore people might drop it but
Documentation/process/stable-kernel-rules.rst states that a 'stable tag'
should be added.

Sebastian
