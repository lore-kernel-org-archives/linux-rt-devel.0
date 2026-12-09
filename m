Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785313;
	b=nSg91Dh1WORPv3SrikjlI/BuMhnNv8TZ5kXtSiELYMJAiA2acV6H4isH/+HuIh4ThwsY
	 XzeccFbPukWxYwdXQr/qf9yDH92fA4oe3CCeOSwq44jRFieWP1jvN6RGrQB7EdVKlTmTS
	 +6ujPv4Ain1wJE58lHZe2yrMMGMryg92YrHGEKuNpuXhLVPvLFRlY6tEvOyUiQ13pZeCp
	 SLz7Qf6/ldTQOBBYaY2S3+paX7S7ODhJFZktIKkW/B77pb4YGKR1ULOOa31syCiUOGudX
	 ujYBu4LO1CN9SQ0d0p8O1gBp68PtWswew3CISZFbEZnghRId3fBR7RJ4709oiSPmmAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o14doOoIOPYg2lhh+LXYLiY3QeB3WpAUdBPr8iH5iXc=;
	b=Gi1F/m5B+DTzQFcivdGBPy55fHH1iwEwSB8t/1eA6A/nXqq8AKzd4xkvksenkm8lE9NL
	 aHZTXdxsSjvhX3y/qIGIUtcgAWmT86q7ZYTP1kGntjJcsLyxAbBqhsFFRHcSDM1TC9oQR
	 QOLCpZWM+PRG/7N3sjYR09B4PkcsfMiJTDLq8QGTkcRfgaVZEv7xAspVWJ5LqTuZd8832
	 D41FdbLRcqSaqBzvc+mJAEOimsArjIbaf16OsL3yMIOuf7WJmCL9s9mE6DEJHBebNuo/7
	 yaOWlX5k2WP4tlhkPDtDaZ/Z3Q3VnBNDKYCVYSWPFw/dk52SH779ovdHlup2IgQ4PoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OIpIB2vx;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BDF606A31D
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 03:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32BDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OIpIB2vx
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so198770b3a.3
        for <linux-rt-devel@lists.linux.dev>; Tue, 08 Dec 2026 19:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796785312; x=1797390112; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o14doOoIOPYg2lhh+LXYLiY3QeB3WpAUdBPr8iH5iXc=;
        b=OIpIB2vxlt7n0U+wKtEWifqLdfc1uJITtcUHeSX4SaeoGAgfTIVGRlNLhNDoNciPnX
         ETl3qi7F/65FU+nAo67GTKnrcLMVHd/I1XqXpaRNzPPvUB2pfzhuSH1zP+mhcQe2okBP
         TwZj5+7qBc1XS+iJztH3apji1nUShnRZd5ClEuWJDORVXNF7md75GcpWMbwleUzTS9fE
         cO/yo9UZ84+wV8lltSgll/N7fQzN2L5y74MQ8XcI9WXnu4X7Hd7WqavxjR3tw6PgARL5
         9tfLnBOAnY2hvdppJ3bI4tMlk5BqwBBi9BbfAlkb36zSJrkWocJMIR+hTC4BFF/OYZyd
         Z5yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785312; x=1797390112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o14doOoIOPYg2lhh+LXYLiY3QeB3WpAUdBPr8iH5iXc=;
        b=qP+2c6x26KaWj1YwMjYDDzSA4/MZC3zSzWB2DKKwBy9/ra7Ej9OG0yyeHdJxruy+O/
         bdvWb4o3Fg+4eB5MsLxyhCwkgzzJUegE3xv26np9ZKx1RzsEk1VMF5HSikfk/f/jcqQA
         LDzGd5FIIvM4kU2msdw9LixkEs3zBLnPdT0yXI6Yw+orrPcFEL8DGyNjBJ8fiVMS+dp3
         k2Zqo8RyfTt3LiPfR4ow7Vjqud9EEcwRjhfF94UdzfQspIS0WMI0BAcFkYdU0Rm9gkts
         Kj2Ctom0TFQt0FwyJjrpxDGdESXOeZRieh75ZRpDRt4i9C2VOf5bJr25gtrk0eiQbO6P
         39iw==
X-Forwarded-Encrypted: i=1; AL+hErGETf1YDTORVGIi1eUlDYrpDF5fw8WtrMqsHCHTO/BpVZinFLFm4MwgS9+TP+sVb4z38nofwlOVDcJcxKPKpg==@lists.linux.dev
X-Gm-Message-State: AB4q+uENW6PdzNz55/C1SjW8YLKsv/yRfg+erFl5fp+pweFgZU1T+Hjt
	hTMXr8dTp8Qn8NRYZfjN7h4mDaVKf5Jd+fQESWhNQmd0y55EyQc/JXqy
X-Gm-Gg: AZFdTZd28fpcA3SFSvHxJUpMGAgpDEfIXgR5bH11l5ATLwWy2qWQLEbE0+elVzAZXnv
	aifel5uD6eEZVVMfjgIlqSbqYKHBFKHjRXqURziLRnCx7FFKxctmFlUNhrBSRKCCFxp/Jy+F3p3
	bSXvkQkvv7wweJaC0a8K2NtLi8GQm6lLTzwQN7SvdpUi1GbN2yhXuxz55kd/Ki0jvQ4N4qSZXA6
	drzAbZXemMdfBXtNkFHq5IeYiJeYuZyK0cuu3hw7QQU7CoBgOzwpzHiC/OwDHIr3TR5Xo+oMdlX
	CGQ+U+VhqHU4e8L5+Nz+GdxuKSD0h3zS8CiPKeZgz8pogrlm3lQOFp5zAmIgj6Pe7mI/Q0HE/x1
	na2UhsBc37XTQzgMQJlINLwAF/rLOUAQunQASnkbyRFumQ4U3DbL94lM4zC49cNyVldnDSvPlMV
	aHfbhdr7GO3ylZjunZvEZD9/iYQc5TI2pezcLE6Rot38ZMHR5w5IQjhoHw6ijt88JJBsFgoqOa0
	UXsJDEWJMFk27OIZ+96j8utsJ81Ez81Gau3UNCxh2mAzsqZlfJdEJjybbfA6tda1LRdq/Qu99k2
	l1yQy63co0TVP2gO/16zaQkACsSgykrDJH/iQYzr
X-Received: by 2002:a05:6a00:1898:b0:8e1:40a4:f0ec with SMTP id d2e1a72fcca58-8e5001a581emr1717277b3a.42.1796785312560;
        Tue, 08 Dec 2026 19:01:52 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.160.121])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc17cc5esm699845b3a.36.2026.12.08.19.01.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:01:52 -0800 (PST)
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
Subject: Re: [PATCH v2] mfd: qcom-pm8xxx: Use raw spinlock for SSBI regmap
Date: Wed,  9 Dec 2026 11:01:43 +0800
Message-ID: <20261209030143.222966-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208105431.EV1q0XES@linutronix.de>
References: <20261207065439.18991-1-shanshanzhang711@gmail.com> <20261208090233.214120-1-shanshanzhang711@gmail.com> <20261208105431.EV1q0XES@linutronix.de>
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

On 2026-12-08 11:54:31 [+0100], Sebastian Andrzej Siewior wrote:
> Worst case is 100us so the worst case is not short. The documented worst
> case is 20us. Might not be sort either.

Thanks for the explanation on IRQF_NO_THREAD.  I fixed the wording in
v3: the sentence now says "bounded udelay() polling" and states both
numbers (20us documented worst case, 100us poll timeout).  Your
Reviewed-by has been added as well.

v3:
https://lore.kernel.org/all/20261209030106.222878-1-shanshanzhang711@gmail.com/

Thanks,
ShanShanZhang
