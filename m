Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117518;
	b=Dvkl2t1rJHltT92SGQmXhvi2I6aMB8D/1UVuUbJNQQaRDSnRHOdZmquOdY7AUL0BnNnG
	 6kWyjwrpASafHvKJg0drcTbSfndexT4KxG51tXFdxKTD0eaOofBJ6H7mGkhJ8V83QCIq5
	 5Tl6t7dpZ81FyPg6bdZNiGT3inBieIt7p8XuCeQHxLZ1DT70F1RjGM10Rn7aeC6KJp+Os
	 2u/WdbKPvMn8RU0kN0ZHsRsLiW582BWGBtMt5QC9U9Lp0BKHeDl4ba1GJsOUcoNjf0vAA
	 /eLyfCW1KIiaXJMGnUFslF637EGBWNzcDZ3my0VxShQKHwhefV8I5SOuohQ2gFj+OfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IryUuAMh7jB7U02IPkqvGNxqJhWB5a2Y1oNYchoPPAg=;
	b=tz6MamqRsLPkaGOuetiOFBwvOs269pV28NQnnyVXxPO4gF5mfKofBHWCd1jl+58fT8N0
	 Wy+7vLLBb542DIEd8rbkMHzYHhqRqLBbE9zjb1CcLrx+JA6Hk85a7n+h7GFHOUgKDc+UB
	 TovmViRpSDU7xQN5wdoV4N/Q632Er5Adz5kSehP4mhxZNwJO9WWl0ZCdwhaa57EUwTnGz
	 w0JDQ2xWPvmV1STMIyxEnldpYqbL4VdB60KcfChf8g3m6uzbIBZIghC9oYvJRPu8SxoDB
	 d38EYWyvZS7DtKjJJ+cp1XPmVFDCPt/LnpSuWGRDW6cOiAqokNJYWDgJltvhk9B+lLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mDRuLZQE;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734FC606A31A
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 09:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 734FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mDRuLZQE
Received: by mail-pj2-f0.google.com with SMTP id d9443c01a7336-2f15523ca79so1919975ad.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 01:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117518; x=1796722318; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IryUuAMh7jB7U02IPkqvGNxqJhWB5a2Y1oNYchoPPAg=;
        b=mDRuLZQEVtRUoKuvry6LB+p6oZykItVyCbwOUKOOAPKO7C6ENS1gwZ0rJ9W72QhsWo
         ZXT2DJPMy8v/h/Xk3mcmJcZXlxU/JJfSbvC9GtDQJRASBy9HrIt49XSrRil2tLhST7Le
         Y/OocQjmANd7OqA7hgHj6MEzsxttgTvdxJOAMfO0M1KZaOg0XrzzOB/LVxEeY/4qqFkj
         gTG/I+rwf3jWb5ee+FYgnxFmt4DLyfexfEOP9ja2TR5yZWJ4omU1+alvedJIcupWgnR+
         jk0renGc53uarN07+hGltrPExmvQ/SBpyGZE8+PRQ2UC1B9SmlDvmUkCepZE5UXSljNs
         Trnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117518; x=1796722318;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IryUuAMh7jB7U02IPkqvGNxqJhWB5a2Y1oNYchoPPAg=;
        b=25VsI00G91dOY+SIeB6zMPU9t0n1T1GwpqagXMN8bB+02B+/0sm8gPkNqyGMlqU/1d
         LeAWURGTespZaAP/i2VqOAsyAD0jBhqbETneVPkASUrUCfK0rjzMR2SgCvwo7AuussHd
         3gQoBDEPIGh5jMfNC1QcvamiUfFQskKGaTc1UAhXF5c+vKdGo2Os22DDWfeXcVwF6AQl
         fucZt0FaLsyaGyLvBfWpvlhuqh8FiVgxw9PQKCMs0e3JQf/4NG1GjwV6UBHmNfr24LXl
         CrXaHoP27NfFwm/Cm7x1BI8VyRuvuZeNcgfpwjnVwr4PpRu7vFtWw/SerPTfwZnQyi5w
         JltA==
X-Forwarded-Encrypted: i=1; AL+hErF54EdHx4V5kIMihU+8gNRvF+QVvTIzbyQI60NkU/rEhzrkhD48hr0bjuB0Eyyft66UC5/uvWuaiiEZtlUX7w==@lists.linux.dev
X-Gm-Message-State: APuU4Z9Ok7luA3CT/Dk9ugNiAbkyqP7Xne781qQbyPB43xb/i/K7NO3U
	RA78mZxxUqrJg6nM6lIGPSY68moTpQOI1tARsaB2NGSntTkYzmtqDwoB
X-Gm-Gg: AZFdTZexH2ny2lN+n1KQhr79VrbdCTaAMuXzVTLqeTRy3SXuu9P6Kkgqj5+SoVFF1VL
	1fs+oVU198CVLKZtYQ8m/brg8RSzUHjM199HhM89WbJrBF6Umo+XTlUUPmEkp4MErp0U55N9TZe
	qlxvIVEkHKYCHp+/iyFt66rV7Qoddf1W0wAzrrlY/XP/uEu7HtjRmDiu1blzTR63UHVr8PLej6Z
	NvWQ0uSG1sIt1RHSa1+lvR/XDA8GJ4s+t6jC3F5j1Nx7YDXxYQW+uproZg7lYS0b+WO3mZY2Fbs
	0i6LY7+jdF8RrJmkXXjTufmvh57/ogMyZ6fofcCYeBPvnWdr8zqWDEmrQ/fGkgPVUMFbQBQidua
	UmFaMQvXh3L6N/FcZwA1vrIXuM7A14VThBdwjyAWbeWOUYgO9BRP16emfnOuCXsaECCYnRsUPEa
	guBzrA+BoaC8IFKbm+VSH9IYxBPXJ0/Kxh/1PtLBkOp9nT7VXayrr+maTByDIvjRtMK7MVEmyC3
	eD8FhHJGv6Rgm2ls9BzFoBA0RpaqFooNAm5YikMsZJw6HYs3yCAdNdh+UShyAGaoTkpVLZ15Y2f
	xJDqczQM7mSVKkLF/NR/83HVylznAQq9NRsVDANDL9RJCHg=
X-Received: by 2002:a17:90b:5887:b0:3ae:3e9b:5265 with SMTP id 98e67ed59e1d1-3b41c93c24emr23651806a91.26.1796117517816;
        Tue, 01 Dec 2026 01:31:57 -0800 (PST)
Received: from nixos ([2409:8a28:ae4:7f20:f19c:719b:b7de:b33a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0a33fsm57819114a91.6.2026.12.01.01.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:31:57 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: darwi@linutronix.de
Cc: bigeasy@linutronix.de,
	frederic@kernel.org,
	john.ogness@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Zixin Wang <w1355457260@gmail.com>
Subject: Re: [PATCH v7] Documentation: real-time: Add runtime tuning guide
Date: Tue,  1 Dec 2026 09:31:46 +0000
Message-ID: <20261201093146.807098-1-w1355457260@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <aw2VBdwgmYWvwnN5@lx-t490>
References: <20261126114102.615558-1-w1355457260@gmail.com> <aw2QbdKENwxOIu_L@lx-t490> <aw2VBdwgmYWvwnN5@lx-t490>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Ahmed,

Thanks for your review.

On Mon, Nov 30, 2026 at 04:04:13PM +0100, Ahmed S. Darwish wrote:
> I think this should be 'expectation: enabled', with a severity low.
>
> Then, integrators can have the freedom to use rcu_nocbs=, or not.

On Mon, Nov 30, 2026 at 04:23:49PM +0100, Ahmed S. Darwish wrote:
> It's nice that we're linking to the official docs.  I would also advise
> adding a small real-world example related to PREEMPT_RT.
> ...
>     isolcpus=1-3 rcu_nocbs=1-3 irqaffinity=0

I have sent v8 with both changes: CONFIG_RCU_NOCB_CPU now uses
expectation enabled and severity low, and the CPU isolation section
includes the four-CPU example above.

Please let me know if the example looks right.

Thanks,
Zixin
