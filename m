Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291761;
	b=noXalz2IT3KQm35FDji91+E8JbxVx7QSsLqiGTLleAwLwTMRKCiMYhqD+vMwtvsNFuXx
	 +AC1fOhqAYBt93k3f2treM8MvF3nDidfhy5gL7aDl1KFv0I2TYYC5tpGSyGrnmQT2D2Q/
	 QwSak+15nGpR1E9knbPjM87uwpGsrNFz5KwOht9khGqvmEaThUMbrpmkCsqOcuJvXJ9Qv
	 imYMwDDkl0+Rl8m/NheG9atWgLjA5V16Bl3ta0bEi/2HklCof8A2+ph/h5IQLQhq60VpC
	 rj7T/xOGEVxLfYvRvb8uzp/byRlomfpHAyxxY5ei0R23CB4ZMOQ8jvBTjMlV7nnVRVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Qq26lLNci+pKOALdj0/Q6cJ/U8AsBOFOH9tbK+lN/Uc=;
	b=JZW7/FvAR0xhy9SEHMx4sBx3KVKP5ducV4GYaZkm5adusmCp2J/H1J3btkfIBtp8s0lf
	 c6164eeSVupS2yz+OiIuNM6Dd2JzLLfHgMkC1YJe5mgrk5+1Tmayp4kD2w/s/nsBnKqe8
	 f6614pGoTeNxaWkZkEYvyeJmdcGRdy3HxOi31cy/BxjGLEJYZpNUHeK/AV1Go2vCGxLNZ
	 Q2Pff0RGxXpU/jjvZXusztqdb7wpe/OmpkMt70294ROuM4NcKW/nXgDF8cSdMqLP+Hxuy
	 KJ0/LmeNgojPS3u+RHEJPZGlvHnfcvjWAxsU1qSWuOqf05w90X1e/yWoUG3/eHoAGVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=RbpWIV69;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3904C606A31D
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 23:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3904C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=RbpWIV69
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so1767531fa.0
        for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 15:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797291758; x=1797896558; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qq26lLNci+pKOALdj0/Q6cJ/U8AsBOFOH9tbK+lN/Uc=;
        b=RbpWIV69CHq4I30OMh1Rl2+UsK4QiulFGqylnxOTQOH/N18BEAg0Wm4nptji9JxFu0
         maPJtpWRo0XVe+N5q2nwywG48tuD8n04U00GpmmQEQPksfP5l28MLBqJEPSLGsy9pJM2
         6pqbtjwyn0ACzInoLmfaYvoeG4CgD1k5c/2cM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291758; x=1797896558;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qq26lLNci+pKOALdj0/Q6cJ/U8AsBOFOH9tbK+lN/Uc=;
        b=mK9n3ZvOA85fwYA6vjUGPBmJk36wKFEnT96EBWLV0Z9OXBTDokZ81/6gzoZdMzhfea
         WfLmgLgQaRG4s8uGNgFuEY5cf8iKv4eMSjPMaasF3rveJQxck104ydUqbvR58sPwWt1+
         ItKqDU5jL97QDM31LKN2DroGke6yX71HkH+HOrHOjjRTdQRnTNxVJ+U3Hru8jCQK7Ma4
         36RbrPaY4An5vXbv7fFNRKdDNnspvZtuX3qzexYYGY+kRzX53LM1xTbXpNzSq3skFm/q
         KcaQ4RKSNQS+YRrO4oZCidVZETeOdAW0sxayYBHetywWrTKm0TK9lLlO4PW84ZnHqz1E
         xgWQ==
X-Forwarded-Encrypted: i=1; AL+hErEaoPBEfZRe4YBBo5orzl0e/+EZAq7GDYdBqJyrhfbSvaKG8njMHDvug3CI7uXrhPREpiNX08kQRU08R1ksmA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGvstA7xFnUrgEzisjGhd4IqQLcRwlahSl0mXAJpiKW7cB/x/U7
	B4sgdJ6v2ucVcrvI1ewbCNuAZAF9tJSD+fsC9SKIuUUv921Zrkua1c2fsknh3ioaurqtWzEj08q
	ajNroxy8=
X-Gm-Gg: AZFdTZfEIpbOumOtKPGbfF4IPUzd/C7AfhqxIYjQE97fcd7hqjWrqxBQPOQ3ZfX2lGJ
	5ljzjBDjBUiTwfK5anmp8A41s/Y9MJiLg2NlNG+4cDmeudR31cPtO8/1V02l2CEUlKY1fPbzlfx
	RogrbMKXSblqU3ydUsxtzKXnS8NOQ3T3lRmvtThFi9A5LsCVKW0ixI9wtOq3nFz37TIsE3cUd9S
	WcYdNOZGRm+MokBc/5sd8QpZvDP3mqk+LYm1ymiuecs/hkJi+Ea8ve3LVscn3ilDHQmoppe2DSF
	1widvdAs3ZjFVI4G8sdtCRIJIURLJXkEmf+LdYLrJ9kj1m+xHhdZRY6FcoKRWxZniY3f4fXxc3/
	lj/oiUVeuChvOellLcdgT2Y0QHYxfIzgI9ez+kRUNWVu4yeDX+Q9DAINHqUAaih8cwrt/8GjTxl
	yIG1sVLxEe9Xz1bbKH4aQtH4ssOaSyGNEdVVQ9Q4XCcveNXNwwBT3SYyfxfBWiF8+kZ6QcQQrka
	BEw5tayH8PEFRSZdnGZ/mDiN4SziLlysaQmJZSoVaut5aSqzlq+cr6r2vDUD13D2/+Q/ku4BSKc
	B3/9JdYghQ+4Z00tIS/P8b/MlBtgM9ag04POv+z0HTM9y++VaA5Aw1XV/60Z+F5iZwWHIZVuYLZ
	pytU=
X-Received: by 2002:a05:6512:31c6:b0:5c3:9d37:7fb8 with SMTP id 2adb3069b0e04-5c5188160f9mr2049369e87.11.1797291758236;
        Mon, 14 Dec 2026 15:42:38 -0800 (PST)
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com. [209.85.167.50])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540400590sm27614e87.39.2026.12.14.15.42.38
        for <linux-rt-devel@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:42:38 -0800 (PST)
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso47556e87.3
        for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 15:42:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErETokssj0+7Wg5jBPW0KcaHX7vRtnfVvVw07e31Js2cJJGCXcOUeIDeJyh5oVP9j/UTydBBl8q3ULRviv1uOg==@lists.linux.dev
X-Received: by 2002:a17:907:c392:b0:c52:4d8d:cdd1 with SMTP id
 a640c23a62f3a-c55f3bf0a9fmr496807466b.41.1797291376379; Mon, 14 Dec 2026
 15:36:16 -0800 (PST)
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
In-Reply-To: <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 15:36:00 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
X-Gm-Features: Aa3M54qpbs1webEZzH5IISlVBtbSDN59LiXXrckdiqlWO_BGwyIhZG14B2qVPrk
Message-ID: <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 15:13, Christian Brauner <brauner@kernel.org> wrote:
>
> On Mon, Dec 14, 2026 at 03:08:56PM -0800, Linus Torvalds wrote:
> > Look what it also points out based on reading your notes:
> >
> >  - exec_update_lock: proc_ns_readlink() copies the name out with
> > readlink_copy() while holding the target's exec_update_lock. name[] is
> > already a stack buffer, so the fix is to move one line after
> > up_read(). Christian's planned lockdep marking of this lock would
>
> I already fixed that.

Yeah, the point was not that it was a bug - the point was that the
tool ended up able to flag it.

All without running any kernel, and without any lockdep hackery.

              Linus
