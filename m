Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720642;
	b=yyuDBu7W2EgyBzuynSkZaG9eFoajKVc13uurKkleOqulsvBKfRVXxPGtdnFcLXR7IPSq
	 70MryjxvQjd16cjdEsuBqfDJuAhnz1GncYU+M9cOt560CzaOHd8KXqP0cjong5cNpZhcr
	 43a307CVuzHBlNKOuJVD2433XzajyWSTu+tuZ7bIQS3HWjLZLuSGnqd0IApQyBY+FsXAc
	 eJCc4J2mi4hx9rg3PC2NdTd/M894Tl/j3XUgsfbzd680fUG0did/PiFyL2e4b0Q8cekJ8
	 E0FoRw2ewUwDY2TjqouwcL1sH3us4eTwg2N6Wr2h+JCuvx2xG4PeoHXnCIL7WMm2fQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/TnM+/7+RnmroHOAPkdY0XpdUZsh2WS9hZq895zeujY=;
	b=UFP+qcAqX/5BBYUG2925aI0cH4DBQqmUHhbwmxddr/UR3reo/C/0A2CEPL1sQsXP7Dlv
	 mIprTrL42ndgwv0y5yj2mp96WfflQUj30Te1gthSS6rHHSAudjrEXcakHUHCpLrlwlIqF
	 kGBVfa7eMcCjarbhBTZiFzraaVm7KCIRAQpr/maQ3gkFCJaPxRbrJklzHtkqT74Dlqmni
	 Ps1jH6TXNEAf1BArnjCh6vPFZk36gyiJcfKVlWqT32GF23pGU+GOXD19m96Fg9cnUd5kN
	 F85sCiD/MFI/UnQ4cSEBG2N7ITnJYv2Pmxid/nE67xKJKf7UM2fDw/EDr1QS/9583Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OvL5UpQj;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62966606A336
	for <linux-rt-devel@lists.linux.dev>; Tue,  8 Dec 2026 09:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62966606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OvL5UpQj
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b589050416so4581219c88.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 08 Dec 2026 01:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720641; x=1797325441; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/TnM+/7+RnmroHOAPkdY0XpdUZsh2WS9hZq895zeujY=;
        b=OvL5UpQjzaDJhl8KibhCCEz25uz1JTggdzZpO+4vY0s+icKZ2sLdtbdnw6Et7MdJaP
         t0V2GanqYdXLo56dCwlPyGSsrkNq7/J2qQwIxfaLZgtk0sGEKh+pJQCA/7VrBs6UsvE7
         g3J8Avw1jtbkp5Q46LylJFYlcbfTeDmXVqvXUKYjcbdQd/y3rqR96KFIxXURaPRSC/k7
         48QtuVio+GeZ/FYwYfkTG2DHw1dP17unDrxjxaFOXLd1tJILMb1OHfoL2rFgBTuLqpkH
         l2SbfLYY2H6tyoQn5tlsyWTioaMb2bSYKmTSxj8N5luumSTHXRPbGqcNVIrhpIA9njk0
         oVyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720641; x=1797325441;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/TnM+/7+RnmroHOAPkdY0XpdUZsh2WS9hZq895zeujY=;
        b=QN77W5AVNnzkApokvFNHRcXw7nrKDI0f7Nn5RxywosaEWvr3sGho8aSgVs8egHwR1e
         NlDo+2JKZ1CeDjnl9Xg8e8pei3q1eK8Y05WIKVDqedd0nklimCrVyDNvkiQm2StAnLtA
         6WFGbiHUgo6J19JStei7ieJ9PtfW5SDU4ydJFedtHOglGEEezoiJjIhUVpkVc1iwn1O7
         MnUTgpTr0JJ7GYQcwe6QnXA8kGnCELagQyQjkd4jehC+FlhBUNDDXv+3F67ehUvMzI/x
         QmZEopkcYZ2Szqpr/LHzZHM4vT4K1xh9EAhrnSFpkRFoDDqmi7qoFzruuftqHNffdcWQ
         0B3g==
X-Forwarded-Encrypted: i=1; AL+hErGRprVk1vZTJCLQoEgaoUNlB6iHdY22m+Z17ssbc3Q4pLQHtgT/Fe3Lk85A0k2HepVfIRQj+L3f8tFWABdF6w==@lists.linux.dev
X-Gm-Message-State: APuU4Z+tSNfCCOJFmC5IhF7mXz2Yk0NBWXz3SFoguAu8EswOpO4V/wBy
	etH3XRV8LyFQ7qRNAC7jPeLAxPzI7uHCcd4F99dydmkAxKN0AlwCe8tf
X-Gm-Gg: AZFdTZdHqXNGQ8KQdyPIPARB76vXatuHUuHhSYEQxd63D0hVFqYUkNHyYXToxkZHLsr
	yhwT/QkJPpQ4tQjVdxIcUTIYo0ATwhDV7rTE9w50RZLF+8Rx9keukle6LKgHJlt6enW2k1BfY8J
	JQWKhLDVn930UKyKPNOML0hD9CdTkSh2B+qQHyGWgK86YvXvWRIYR2IPXjPF5rX1xORl2bSIjI7
	UNLE/1DrL4dz+yiqv2F8lKAo3/BxpOMtJerjL5RdfhnZW4ZiZPPE0Ht0HYGjdBEhLBzDCCHHgjQ
	zrs6uihkfXQdlFNcOeG+wa4LQtcH+Nu8R6mFiOz30pF0lWlZ0xe/StqIPF+kcuCgrDE42nC3jFE
	vpuTQdrUFjri3FxM+9ncgTslU+098U4BG4v8Q8xMdNsOk1sD5DVUyvvFjCL0CiQ6YcvmG73vbQ+
	QtIRwFnJmPjSZpVBo7z+lcJI7M2XNmW8wHwTnmGT9nTocRA9TcsPm/CrPfGSr01ss89b2IzL4KQ
	80BimxNdFj0LUj4ehbKG0J+MIdbkfknfDE2dLlBK8ucyizfswgyoFfDyIV3IHHLbrSQdotKwFyq
	2HZxlQ4RHkuNWvAC1LN50eTRaBba2sBUszVCjI+9
X-Received: by 2002:a05:7022:6ba0:b0:143:297c:276c with SMTP id a92af1059eb24-1b5d7112baamr19059796c88.33.1796720641171;
        Tue, 08 Dec 2026 01:04:01 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.234])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm49979049c88.0.2026.12.08.01.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:04:00 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Lee Jones <lee@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Abhijeet Dharmapurikar <quic_adharmap@quicinc.com>,
	Samuel Ortiz <sameo@linux.intel.com>,
	baijiaju1990@gmail.com
Subject: Re: [PATCH] mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap
Date: Tue,  8 Dec 2026 17:03:50 +0800
Message-ID: <20261208090350.214321-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207094544.Ax0LCyGs@linutronix.de>
References: <20261207065439.18991-1-shanshanzhang711@gmail.com> <20261207094544.Ax0LCyGs@linutronix.de>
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

On 2026-12-07 10:45:44 [+0100], Sebastian Andrzej Siewior wrote:
> This looks like the right thing to do.
> The two irq handler
> |         .irq_handler = pm8xxx_irq_handler,
> |         .irq_handler = pm8821_irq_handler,
> 
> are used are IRQ chips if I see this right. Shouldn't those two be
> registered with IRQF_NO_THREAD? The commit message had something
> about setup_irq() but I don't see this.

Thanks for the review.  Both handlers are now registered with
IRQF_NO_THREAD in v2, so they run in hardirq context on PREEMPT_RT
instead of being force-threaded.

Regarding __setup_irq(): the patch does not modify it.  It is the
caller of the ->irq_set_type callback during request_irq():

  request_irq()
    -> __setup_irq()                    (raw desc->lock held)
       -> __irq_set_trigger()
          -> pm8xxx_irq_set_type()
             -> pm8xxx_config_irq()
                -> pm_irq_lock / regmap / ssbi->lock

That is the second atomic entry point into the same three locks, so
the commit message mentions it as a call chain; the fix is the lock
conversion in the driver, not a change to __setup_irq() itself.

v2 is here:
https://lore.kernel.org/all/20261208090233.214120-1-shanshanzhang711@gmail.com/

Thanks,
ShanShanZhang
