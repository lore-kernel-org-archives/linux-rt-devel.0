Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282893;
	b=YpvI4mObEEuhLNGLaA/3UPfsHd7dUsm3ld3uD0RReYRIVEY/Aczj3V2QqCcaQtEMahZW
	 n72MqQtKznAVwGpvIuFbhe7Cp4Uc+C5MsLtBlxGYXfozhOOWYphRPusu3/v+MH6upyJID
	 iCwRp/Uo0SsM1vdx06Z+OWG/YYcHJwK+coQppr6l33HY+jgHhw4bqusr2tL8EJKwhiuhK
	 eHa8IRhPm2W2nePDL1cshgce25A5mamhd5dPGGwNNRosE6VhAubgH7WtdekULLCjdlPGk
	 MoPtTNcU+vdPqEsY6eeQgKhcT1FTaGlBn25ovgpUdw+o9wN5ekSceLg82xphTcwCyvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282893;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=gr+uOVqsx7jeK133f5kLg4W7c5crCsZJVzB13ZBVFxg=;
	b=xq7kBP7BHFOBd4puCNY8sqB3gRMmDKWSWerxYCiKqkZUQlw6zFW7wjtIBh8ukSmYxFPE
	 ZkiIKHPxkrJVE8KxMvn1vuw0pBUYrvIoB1G3VnVqLLC7fHUl+hwXoM73YkMU9ia/M6HuI
	 gk6QZa1qscsNnLPJE358PNkgkjjkqMMYa4s9o4ApZvImaJ3teaGJaur+zWlfHy2jjMPGY
	 nDb6+vrv2uf1Axj6PF/uixQZ/hiitROB1fwwDf5xyFj97hnhabz6wPp5If0MKs2ApnxE9
	 q+qZ9tupephuUsYclyvOetuNtNaoxJhXzvCRYMLMnmDk2VaKVbCMAVce72sGbPnrE6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=J+pJw0xQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6bWTHsj+;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D76E8606A31D;
	Mon, 14 Dec 2026 21:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D76E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=J+pJw0xQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6bWTHsj+
Date: Mon, 14 Dec 2026 22:14:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797282890;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gr+uOVqsx7jeK133f5kLg4W7c5crCsZJVzB13ZBVFxg=;
	b=J+pJw0xQjKWZ3igqARA6sP+XDTLbdK/6o+r/ZOdfTooxQ3NTxUjIfM0yJ2p0IA5Lc03i9O
	gkPAWFEt3HlqJg+hU59+eP+sffYiSUotTOljACGtmkzVAqdeZQKPYv13ofcN1jZgEzwYct
	t1X2WftGusn1+ibYQsgOuKTk23mZG3d03hmRUDSsKdNNhW2WLF+eNt4pYS8kLW+sFQOKtu
	vLnEd90nh3Nyoh16JCOVH8JjeWd03w0M34/qWoM2jsF56wyeB3moTOpbRZ4YyPP0wTLNdT
	qC4I9p++9GWGGjYJJCynZzxTC3mBCtqwu2fIsjqDN9OHoqmo0+pngFujkhaypQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797282890;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gr+uOVqsx7jeK133f5kLg4W7c5crCsZJVzB13ZBVFxg=;
	b=6bWTHsj+6Hy67hYFLcO8vARCzeph1x1RWF3AtJuHrkFp5oKkKcAkliut2tnl/R6SmK9Xx1
	UNPYrbu+VHerCfDA==
From: "Ahmed S. Darwish" <darwi@linutronix.de>
To: sashiko-reviews@lists.linux.dev
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
	Julian Braha <julianbraha@gmail.com>,
	Emanuele Rocca <ema@debian.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ingo Molnar <mingo@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	John Ogness <john.ogness@linutronix.de>,
	Derek Barbosa <debarbos@redhat.com>,
	Zbigniew =?utf-8?Q?J=C4=99drzejewski-Szmek?= <zbyszek@amutable.com>,
	Daan De Meyer <daan.j.demeyer@gmail.com>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	linux-rt-devel@lists.linux.dev, debian-kernel@lists.debian.org,
	linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 11/11] Documentation: Describe auditconfig build target
Message-ID: <ayBcSMRmgPZax_p1@lx-t490>
References: <20261203224916.118064-1-darwi@linutronix.de>
 <20261203224916.118064-12-darwi@linutronix.de>
 <sashiko-outbox-250782@kernel.org>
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
In-Reply-To: <sashiko-outbox-250782@kernel.org>

On Fri, 04 Dec 2026, sashiko-bot@kernel.org wrote:
>
> - [Low] Documentation: README.rst wrongly says auditconfig prints
>   suggested changes
> --

Fixed in draft v3.
