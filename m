Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798148047;
	b=egZWmQMBcf+xzO4O4oLonUa0WDz3cN4LvZZpLhu0tazTSLi749cPdBXSxLt9rgtpdcIT
	 A1KU2M54Tz7IYC8VZ4keVLhbfze066OCvmnB+dAeRb7AtHMYnNt5Oi43Rs3ih3m4IUAEA
	 3s0VzzqI7QNMuugL9W3Axlhwg8DRM5eX8BrTz0cgF50b7F2zHb/SjCW36NFJFZT2yZna7
	 nx20wg2R46U4k5GqXsPKz/CFUPXmbhymnh5hczplPBHfdHCrqWW/vct+ZmWIMeNYdHEPP
	 A0V0qbsI0fNaUlR5jlP+NeP2QdpmXHSeJnFc6LyRt77yaZlhlEVOFwQuWfDapyMMLUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=oJXCLkHAFpnZCkyAFxQpR2U2/rpVHrmc107HuQnmC8E=;
	b=r7aHEHGOpsGDzG53/duGu3pnWweDaL3COodzaTepyWS+W6teAUgBoT5bL4neFsGIwa+w
	 UA46y/xf5h017i9WVk/dtro8uv6G7+cZ5rC58QWW0CGT/MDXL/5e1QTXFuUOvgmCwgMLo
	 YS/+HHK5EYclnpg0f3jPIreY82Z8MT27VGEmFNys/3BL3JyvABCCKhcjLIF/alglhYkQD
	 ECWqjx4LsIuo1TLId0p5LIHoVVIerfEAHuMPf76OgXbcjWZEwiNlIQ3CV3976GLnu9IJr
	 kdB1d/EM8cAP/PN/smsdaebp21gTQmyY8mFd7R2Uhv75HntdgTbheCdNEH4EQt/yjWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=NhuQvCCd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A0E606A684
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 21:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A0E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=NhuQvCCd
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-6820ec09248so2750524d50.0
        for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 13:34:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798148045; cv=none;
        d=google.com; s=arc-20260327;
        b=rJC0fHdj5Rq++uyuj7x6siwSMUBjHvlKkP6k8/qJrp+G2HDOerIDzpdopqAsJjWFXs
         hxSwqSEjPe5pYgH1Ob0EGrbG4zrVEMyM5W4L/g+1TEMbdiuyLH0uYlLkIIMRE4j0aXup
         38Trdf4otumIo71sko+2+ArTlUEsDzSNMkWK1PZJhws4V+T28fZ7Yndl9XFFb6sCKYdb
         6onNEYt70AqLlUUZQ73J/62pdR1yv/nDKeaZl/fNjdn/SqTQMi2NfioVJwui2j+PE2TZ
         VXcjHetCI9ZqqrjE2JaTB8noNrAHZ8mTrFBIANuwvWaMz3klWR5k6J2MnWPuF87Qucu6
         SE2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=oJXCLkHAFpnZCkyAFxQpR2U2/rpVHrmc107HuQnmC8E=;
        fh=YQbPegGyU76l/7Jo5Mgw9ONtvTyK04Uv58HoSib3zRA=;
        b=lInoBkg/9SIGUhkhn5vgxk0BXuxcCxU5XoYeoYru9Rz9xoStQ1y7glpL+lzDVPJgmT
         j2IVD1x39y4ULlfpZU+diXVEzlPJY6/92Rm222svjuRizMLTfmpJBx4fsRdRyJySobYs
         O6paNtPnfzsds+Ts5fljRxxc7UyPSKwUVtiUridl5ejaIPDb0Ub++A9jxqyhOQ1Te2nm
         jwnxHyWKdJ/I8ZW9pQeHgW+Ubwx9LC3iHmYo1ZT0WTsWIJviuzs0K0a+1BeJ9Qqi2JoR
         U5Asx9mQclotscbykEdef7eoUlwJAk0neZ1lJqvMTasBVXEDctNUGyux29wSmiM7Ci5B
         ucTA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1798148045; x=1798752845; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oJXCLkHAFpnZCkyAFxQpR2U2/rpVHrmc107HuQnmC8E=;
        b=NhuQvCCdd2z2kIEng38KcoU+vWQtPyeqG46uwk4NPokTCS/Ogf4leR9DuJj3iruBke
         M6ra9HqZjk6TzgVOJQrD5UyLhh4mO3McBampZKymQXMU4QD5WTtstfNZyDpLEuVg5zIT
         i45QqbX/NerKg1oMf7nCQ9Zs696PfD8CDFyIc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148045; x=1798752845;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oJXCLkHAFpnZCkyAFxQpR2U2/rpVHrmc107HuQnmC8E=;
        b=J8uPyy+xsgVxbWlmF9DsEaBMUbK4gIv+gOcZS3jpYAVJaH1kacSZ+qQvWup5Zwi+vl
         mBAWLMj5X/7GQ5oxeq1oH1J5sdbY34k0x8Mq27pTFP20mJCBAgVeyI579mq9t7lzOl3P
         8gP0ZFVJQZFUmYPg1uAENJf41d/s9Ld709EP3aFx/6tZ6h/6mxjBs0HoTeaBiA5yZjHx
         4HkXnGzB3dOHmPL34JyRMGZ1ZNuAGTPDeWltwF3CIxlYzP/oOWQnZfbpt9iPzgx2CkXl
         TvfQbXopQ6iY+GptAHfZ/Lp7zIwO0dLxsfBcTc3bY5GKfY1VF7AHtK/dsCMuIT6uFu5X
         uoCw==
X-Forwarded-Encrypted: i=1; AL+hErHLl7m7vpX3p4sEk6igDISCXP2XgvzQF3980oTtXhmqn41y2kxuylj5pt+EJFiECSXKypzCKnXcfJRkolsPUg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEwH4gszylOhs0fQKf3iVcBex2uxcIqilLZiRhUVbzXnDKELk+p
	lZ2P3HotMlX34useOasSFPlvLDh0BvE7liS48IQ4556A6pRbnbTsS8RT1dUbLNuQAbl4zt0T20x
	LxQq6B31IqsUaCGLV/ZWIMctkEARS6JgsoqqWrb2pyw==
X-Gm-Gg: AZFdTZcl4ptb3DcBUq3ivs+wLEHz57HuEVJ2HkelwyI3AxVAQRQ0MhkY4RrQZhwyFLv
	DqzY7biTmWHGLXB9h+BKcCqJeAd7Vfie8ZUXuMTRVq6lSuprXezOE1q/jlx5AYCVCDM88/8U7iG
	RLBGSgyFR9o3Otzahfrfyl0B147Om/Y2nM8Dg4sibMzOn83RsdvViqTPTS/8YWNN3LAYKw0Berd
	0gFBkKCrnfRWVE3EDlECE/GvwdMsq+AR8Gczb+FFvmksC+lQcmKn0pNcxOP6ZKzRFJrRjzbtnwp
	meUR+9sT1D3bqh2DAXJDOxONSqC3o1M0G7AW9oiIQFF3bFJYn7Vu4ekblyD1IDDCopq6fx3CBO7
	wDOharb9c3e18Q1MJR4mtqdKsaVoMo6tMfGQWFYd5mwdz1dbFd577prpeLS65EaJAvDRDnnoObH
	93XEFLNZ/T2zpEovKyJJxwdpSJyDG5L9zwPKWdyMfoP6xWw7WOsP11+xVZq7s4ah0En/gaBO4LZ
	33kjXykfYtRVV8ZH2DuWB8yBXVpOMVzc5Sb58Zm+RmCzths7xUHo+ACew==
X-Received: by 2002:a05:690e:13c7:b0:682:2274:f749 with SMTP id
 956f58d0204a3-6822274f913mr2126268d50.46.1798148045631; Thu, 24 Dec 2026
 13:34:05 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 24 Dec 2026 16:34:05 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 24 Dec 2026 21:33:52 +0000
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Thu, 24 Dec 2026 16:33:27 -0500
In-Reply-To: <20261224155911.GA2637966@shredder>
References: <20261217-ipv6-rthdr-bound-v6-1-e5e891496975@certik.com> <20261224155911.GA2637966@shredder>
From: Dickson Wu <dickson.wu@certik.com>
Date: Thu, 24 Dec 2026 16:34:04 -0500
X-Gm-Features: Aa3M54qSCdIy4of9EpspJ12oim66rC0ZbFJ4fDJfPcybtrzM-OXNVnkthYY2W1Y
Message-ID: <CAFaZ9erGbjk+ixbF+NJZV=S++UsfRSo4JePhy96aHokxhwmLQQ@mail.gmail.com>
Subject: Re: [PATCH net v6] ipv6: bound routing header recursion
To: idosch@nvidia.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, andrew+netdev@lunn.ch, david.lebrun@uclouvain.be, 
	alex.aring@gmail.com, andrea.mayer@uniroma2.it, rostedt@goodmis.org, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, linux-rt-devel@lists.linux.dev, 
	sdf.kernel@gmail.com, kuniyu@google.com, wang.zhan@smartx.com, 
	mkarsten@uwaterloo.ca
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 24, 2026 at 03:59:11PM +0000, Ido Schimmel wrote:
> Please resend v4 as v7, with a shorter commit message: describe the
> problem, then the solution, and keep the testing details below the
> "---".

Sent as v7:
https://lore.kernel.org/r/20261224-ipv6-rthdr-bound-v7-v7-1-c79b075e5a85@certik.com

One number on the shared budget, since the tunnel limit reads the same
depth. In my guests (no KASAN), an SRH with local segments forwarded
into an ip6tnl device still gets there with 3, 4 and 5 segments, and is
dropped at the tunnel with 6 and 7. Just so you have it

Thanks,
Dickson
