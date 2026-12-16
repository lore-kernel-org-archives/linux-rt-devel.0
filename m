Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437618;
	b=CLpkLCb5u6ilPk2Lnh9z1pSxhQI75zNuX2dryxeYrPs7wp9IjKkk2CcMkhVW62lm+lds
	 FpDOMWjaNbehbNmTpAA5OZ95VjqWtdQiFUitPFgTfag6SZ0zz8/ZLFRDNxp+RGaEswx5C
	 xrD74tUzxxXiWSYOPFM5VG9OiqFEm+Il1mB7l4kfxoFGGk6u9RYHjVfOX2UI0zxbwgVdF
	 LteCW6nI7+uNMg5jYBA9EwHNr+uS6qXsVpgik5wSWUCM690fwX/Y9eqoqpOlRgjA5jErB
	 viqdupK63SJBFtorak14ZeXItxKDj+FvLP1r4oyCA4MB/P1pUYHx73oBGuT5+9M0yQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=75hSy7FMo/G0jPtGXjoiGtYtCrRD9nfrWMyWSHSUrQo=;
	b=thcemJUUqLt0vxQ9SMaW1S3eyaSOi60k96Lbm1quD79IUSym3NMBCrwVC8QMlh29VoDw
	 1n7WJhjabt9xtFGL1jSA9BNdSlCDd3DVMGIsBZ2E/W64eqmp+bYKKpqBlI8/LCax3CcR5
	 kFzBh1dzz1vbB+7YUrCpIfwhNRpT0eUfKEVsdhcHJgv3m9+qBLKzGmUbRcxMyVTA9dhpi
	 QqB9BI/95RmXAvPtwsZAyqTdEjy4i9RPZUlgSUM/hsBPeDd8lW/fnoWg/PL7vdlQhRa21
	 WFSTlzV6V4y5+EzMPfjYVJ3RklFSbEiykETUBRKijnlz1iTaw+cRqQKdHbTB2L8dYdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=WiOjUcWV;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F89606A320
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 16:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01F89606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=WiOjUcWV
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c93c3accdaso299576a12.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 08:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797437616; x=1798042416; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=75hSy7FMo/G0jPtGXjoiGtYtCrRD9nfrWMyWSHSUrQo=;
        b=WiOjUcWVCetajiMkl4xe14SjbnPxeCQw7N4jTIvvC9YzsvECCC3Nju591w69RkN6vn
         veVhavcDzdbJVy/CbUxI5rTUp5FDu87U23y6828aCFfu5z2UTKck2F/RlkAXzd2Lrip3
         0RvKPFtyd9rcdkVRn1OdmZfJ9BGo8RX7mIuo4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437616; x=1798042416;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=75hSy7FMo/G0jPtGXjoiGtYtCrRD9nfrWMyWSHSUrQo=;
        b=Xfrw4O4Kk+NXfGz7a1sGOgt+LfPgM/qyjl4RCu7Taa/eVjebb+u58Wz3S3F1yjSSPE
         r6RCKv/JUCT7cmtvnPB3iLR2RrczsFgThkYJ3zWD7YOkaesIepW+Wh9UfhhiO9wpqykc
         OUDTztEVHJ0FrcHV1uZYIehYpnKMtQBPiPJOLHat1UwPpatpvXISSoLbQEeW5JK1YIFu
         j1l+Xj7spy9sXIHpn9YBVvjUMsDjsj/9tiEaKKQq3XUgBEUCOyY+bgx6aAupMgYenMpa
         Tc4SQQ3SHZK2vpdHnv4yIHPEsdfxzcRSXcZzJvtune7fAhmbCqhgVkl9CEVo+/SWysDy
         IbqA==
X-Forwarded-Encrypted: i=1; AL+hErGqgamxPAsOcYXlMdh0Ywg1q/q/YtNdm+f8elunXhofswb40T62fC83chVXNOzcbrI2EZKHSAf2WWUSrOhYZQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFj4gFwLLPiHDX2Qy1di+xIfSQUoQ2uk48hCYUgBAWlUttH/TqO
	cjosUbetVyvGqqKcvNse2qEZg+70WMjaf+OJvXf05s4A99d0nmNZg32OalUOz/W61NUZ/B/qDGm
	uY4DFDM8=
X-Gm-Gg: AZFdTZdaI667JOgypMaKrigbkzo3pclLVf1traqGrkvsAZITQPsLouIkKquRn0m9BpS
	yTRIP/2pExNTVhgx5280XpHZfMcAI0IIHNf/Xgd8RjKMWPAJ+PwFOzoRapfoe1fDPWckT0T1dDa
	h11bEZd2C6u0O9U2CTceEu8iqtONGzO0FFQ9KY+VUOeezQXqe04ryY9pBjytdXD5FWhw+vqrWVx
	XaURORqdC9E5f743btp2vdWsrHL3Os85+snW5Nsp86N6LbR8bIRj7CL8l/kTIs3lx1QPAhnP7UF
	zjjl/nSN1X7WSao6+f7nbVjeMX8P3/sByBAovk9axrMUGsqeX5wgE4cRMhUk/uMIiOzyhYwIA9i
	H5asfXaYUkStM6c0Iq69m/+U3pJjcGEC78md0LGMMa2M5MmWbZhlAFdZqOo2IAoMUJJcjg2fLyo
	fPVqkThPceZu4+DPaWbFYjcGVf6moYAD253w67VWBC0UuESRqgaLWWEayWfYZMvwQ1vKB7K8fT+
	XywLLKC+ELsDyALM96abtPuM6ZWJ6agV//8g3StkftTnL2bs+XmXnZDeSVjmfuUcFsiX9SAcqJ1
	zaEbFhcD+hRKBsoOxiyVYIRYzCk0aUht1kzCX2ejPxYemAmRvynqkfNFH2EdIWPDrU+LcuPQRFd
	sT1fnt6zHkcLWdGAfYqD5nM+PUQCMwzldwawumwStJoRQMg==
X-Received: by 2002:aa7:c142:0:b0:6bb:bf06:495a with SMTP id 4fb4d7f45d1cf-6ca955f2197mr257985a12.17.1797437616309;
        Wed, 16 Dec 2026 08:13:36 -0800 (PST)
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com. [209.85.218.47])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm1972982a12.21.2026.12.16.08.13.35
        for <linux-rt-devel@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:13:36 -0800 (PST)
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5578d07096so34597366b.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 08:13:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEeDBGff5dp+QCNV24qcBLjzTKjq5nAIHunNILas00ijFnXnNecTO/aEn+vnLvmoZAE2WS81Xgr557way1V1A==@lists.linux.dev
X-Received: by 2002:a17:907:3e25:b0:c52:7629:a9b3 with SMTP id
 a640c23a62f3a-c5691ae254fmr32642266b.25.1797437614863; Wed, 16 Dec 2026
 08:13:34 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner> <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner> <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
 <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
 <20261215-degradieren-barrikaden-beflissen-1e23cab20140@brauner> <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
In-Reply-To: <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 16 Dec 2026 08:13:18 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgtQ26wYC8UR2Nd9+C0O16r4Z0Pzbat7kg-MiKnCARvmg@mail.gmail.com>
X-Gm-Features: Aa3M54ojvjAn1nTdVssKOJCjWgulIIGJNQA0YC4CZs8e_JdOIO6txFkY2SB5EqQ
Message-ID: <CAHk-=wgtQ26wYC8UR2Nd9+C0O16r4Z0Pzbat7kg-MiKnCARvmg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 at 08:07, Christian Brauner <brauner@kernel.org> wrote:
>
> Fwiw, I've PoCed another approach that allows us to catch this at
> compile time using clang 23's context analysis. It's quite obviously
> limited to one compiler right now and a rather new one at that but it
> does catch it during compilation which I find quite appealing.

Ack. This looks sane to me.

              Linus
