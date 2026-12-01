Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131846;
	b=FCpFpmZd+p+y8SShZouDFy+AwBSDAento3som1JA0utRRHmckHCzXMOnieLpeXjSuFgj
	 b6ZdAjrTYgC+hhw8zmpc9b5YBd2KH7/jPZCOV0e3yRuSSgcXSFastKiL/CqPMB5PboZdN
	 rvMkp7BcQpY1NUdfFGGveNRlEg/AfUzmz2DBIftq+pXd9EuQWvbq4zmlLJFe+x2rGRb8R
	 GMwP07JMTI1IhB0GNpGHQ+Qr5qEJLfFsPxwdU4SLrvdvXHOHE8pt1JKOobccRm80DqseP
	 EhW1W42wHyPNvlzjft2KJzOzHJJlr9962rBrqDIZgJ+Zz795j1uD3hyRNfqCe4gTx0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TKZRv22prJ9IIUCDUd/wsiKHw9R3LWZ5rlo4bPsXGJ0=;
	b=Gq+89j5xoPAJi250fvilbk/B+Y90YZlXoJvaR2XrqHfyGCfy16Oz08GUKCGY2qsQCYWU
	 EPnTAbMtj/KaqP0m4dkDQl/9JYTP2wcA1XEe8w7JErg2au3k1xnVrb0zGaISyZm3p3bc0
	 TRrc3pGlaWlRgx+vpzvXq6O6LqhIJ7bLMzBMKnFzavlHh2crTNDZt/XIhRVcGAs99VJa9
	 KgOBOEiHtffHl0QgVotT87eaGbxh/7fRJI2xRT7k7Zdo+MnsND2c/bsvpOUfk5qcsdM1Q
	 ATyInyOK02IM0ZIaFHfkLWiZ2LbXuS+YdGiFxfqwEigdOsk51LLswTkxhfW/Ckklgcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uq7Cdg1p;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE094606A32A
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 13:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE094606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uq7Cdg1p
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so56665295e9.2
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 05:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796131844; x=1796736644; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TKZRv22prJ9IIUCDUd/wsiKHw9R3LWZ5rlo4bPsXGJ0=;
        b=uq7Cdg1pXVVALfkaVvD3GukB+VUABvTJEFgZ6jIf/4i3t07aVXYu90VdBrhu4CJtX6
         idSkpMQCP6iHJS0L6sg3b2SOVk840j67gVvEzuXsLkhoYtQv90wVRghfn27zvqyfPOuj
         77nWSJHksp9zYiUSODFWity5x/UtshKuYDbb0odwus4PuxBGn4FgJoGOKycA0VerjWWw
         CurahfjtqgxDg7ZBxVGFb6DEToj5WJQySP96OCfX8F+0wzkI3vrXrR74lUkka5mrMN4q
         pvOWA7elxcPIx0G8Cqfrht3FcLZKtyGlZpvAAD99UW56yyFY8aN2B2Kv3lmNW4XiIJsG
         ACGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131844; x=1796736644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TKZRv22prJ9IIUCDUd/wsiKHw9R3LWZ5rlo4bPsXGJ0=;
        b=ZGUaisA1JOzb+a7Xa29RssntaDiC9Cvn4Q0iGHRhb4SgS/9SCXawWecM5GPGDJH9B2
         FED8Cb0VYhl3aQEhfCoAtbZxkY+EnY0bhMgPW4ye5Yc41wqcZJSlxPiOIUHaZvwFi/VM
         MJVood6LDyN4amt8/P9QeD/jy+juruYHXliWcBJtWoS9Qv3A40igNBF5v+3Fvk2p5huI
         eGa5YpzKgrw6N+H5SvfI+CjlIkt4Q6377FCaQuUOxzJap2+u6JMdes6LCWiQYUSWGaSf
         fjmRsPOovzkeYsXxNG/uB7VTupeL39A/GBXF6uXV2RXWt209TFVmnhfaLxZhHJFMmBMO
         f63g==
X-Forwarded-Encrypted: i=1; AL+hErF1m9gqTTya+G+qUyhb3JVcEy/LNtZcjDczqt3xqBWu2ueYSnjkdA/FETZ0PAQ8xzr0f0YklfSZbQtHdUBZ4g==@lists.linux.dev
X-Gm-Message-State: APuU4Z/lcuD1wtIBFMFKpRdqDDY1rnGBZwEZkprqMFt77eol19GNPjEU
	yAGcI2/BPbItZGZizckRvbkD9e4C4OrrtpI/95yVGHWeQI0ggWIWQaCSqbM2IQ==
X-Gm-Gg: AZFdTZcoYpr7hPbczPR54KAOEdisRN9UAeV8VYN1qrvAdaR8RzKQYuh0ihbl1eLnM/M
	mMFf5LIC8hNvRWNf5wukIBaQA6YQ7CfnMdoKeoaUFfRyZhSkxa+PuukCvVaQcA4yqY+Bc5VEyhV
	gghYcHgjSA/1nyO+ttq1IlsvnjuIKTdbzI8ndKgTZMNcRKdr3OagzfSzlR1fOPCkRlbxpbmOF0I
	1Uf79BOFXAP4MV9lNGMW+y2d9IpA3a1FORrnqvaqnoXf+PFGFDdXRDX0NCTZxND/+2Mi+Obi9zU
	0YhJr0FsRJ2sABwCqzmwi+cNgVyAZSMyWcgUX5MmOQvLepp8uJkJTihjvg6dt3vDbXvY+J2oYDq
	4Tt8aMlG5cHywbcSlnyCC48a+RpHR1DWRFdy3LkBZTgx/Y1POKxthRKRqQOzxmtrvhRjKHl23Yq
	rTdTOBWQ2qTYB4UGyCEm0Ttp5xoJjh1fo5MY5p/wNGO4XzFDGR1SO1rsN4sYiuZM+FYUQnMescX
	LqlgWT1qPOKyj5RtnHF2t5OTgzwJosJACcGOYKf9nXpR44EJ6int5H9mjyyGg6arZGgTXsfM3rb
	C3mq8Q8+Lyq9AAmunBq7j2gEOSmzyNqlt6TImf9bEkfPgfq6x0DezpSlmxchwaMOOAuA2ReIzOV
	7
X-Received: by 2002:a05:600c:b90:b0:4a7:76fa:87e9 with SMTP id 5b1f17b1804b1-4bb8892cb02mr725105175e9.21.1796131843801;
        Tue, 01 Dec 2026 05:30:43 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442995sm1071429415e9.2.2026.12.01.05.30.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:30:43 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Steven Rostedt <rostedt@goodmis.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] irq_work: Fix use-after-free in irq_work_run_cpu() on PREEMPT_RT
Date: Tue,  1 Dec 2026 14:30:38 +0100
Message-ID: <20261201133039.7540-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201080525.SHqAV1O5@linutronix.de>
References: <20261130093411.5582-1-parri.andrea@gmail.com> <20261201080525.SHqAV1O5@linutronix.de>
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

On Tue, Dec 01, 2026 at 09:05:25AM +0100, Sebastian Andrzej Siewior wrote:
> Do you think you can shrink the commit message to something
> readable?

Sure, v2:

  https://lore.kernel.org/all/20261201132530.6995-1-parri.andrea@gmail.com/

Thanks,
  Andrea
