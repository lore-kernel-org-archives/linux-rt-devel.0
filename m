Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874558;
	b=b1nEEhtETNW0bNvi+k6LxNzzJrEcsVP6XDuc45a4pDp/RJDzWl+5gssAa0Rc9M2rK92l
	 IAvIXWtDCq29fIOzFRXtMORCVLZMlu18NcPbwgcTR0M78CTk7oycALo0aa8TvD8jk/Nou
	 016L/dWxCi0GnuAIMDTT9RmK9rZeEMWVnzuSs7WL9ofus99bTlkbMHzNf45m4LUNFlPAA
	 8lnZ5n4p83FUJ/yvg0rZ25o3LAM/mHRGTgIJXl3ZO2vR1oEdtyGvtDOo/1BlRELdhtAbL
	 mDlFxMphEAB5CW4aDVZdPZ+AHzrtSTCuV54zJ1qLBh5S3VNcJWf02Mr2f76RuwnJnNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=Nv2O1XFM6vKZ+0Mob6urBHEASkVNMRBGaUPEtgxl4/dWaqH5jeH8GnSrW5runPpn93hJ
	 atYxqZzWh7Cdt2nxXUFfzZa51nWdDOsgNn9h3nB+e7zXoyIrqhTPPIsm0FltbTUJo8zsb
	 WU1/03JoVBv//KrPxT3Di5h2ZXGqHVUlapkqZ3o5JXht4w+iKBM5x7Mt5GivHa/l3Xa7T
	 0t8Gl2sLWbH2rFMwDVdRljJOayYg3CD59OKswi7/EgT/P9nmwCM69P0mipnP1O0kiig5A
	 pz4PhHML736PVwrlUPqcqoKjW55LasLrD/NtU+5UIqQAUL6Bcmrzfq1hZQTvr4san6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vlJepji2;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A20A606A327
	for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 03:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A20A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vlJepji2
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b5c0d8a835so19289387b3.2
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 19:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796874557; x=1797479357; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=vlJepji2+SWlHRg2ki5rSrfMO4N4iyJDSSDSyQno5GOUWlVpAWUG00Ufm0YD/arPzQ
         cl28il91muSRTbCgAIolCwXbUjq+/8Z9sQ0MaV9xFAyCS9rOX4UgsPiDmhLUClj/2SsU
         d/h/lEDtJVI2OHoaMZ0dVN+JaqFdEZ6zN6yPk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874557; x=1797479357;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=rrWpIhG1crPRjHf+/r3Uo5ICsV/ecVnLWaCVDGmzRJIVlvpx0JGIU0gNod18Kwtkuo
         l7UuBXCwLcxgNSHNkgn5aiijOsfoU53wpykm3pDwF14sK/SvGj49WVoxcnVOhwoajWbr
         29nN5dglfvkxOLK5NDmw7vC8qP8q55tCbF9Yed1BLTQKTVofQVilc5xTj2MR+8vwyvdg
         C5xv6Q/JGu7GOILF8mYHJnK4LneOoSwHdPcaogbWr1ka/yfAx2hfDHYgdh3DBZmqFgYG
         vuiq5DYMMsthn/j6JZ7z5AY8khuY2jr5cE418+wIC925aMQlchUCNkJuOmi11hM3JZwm
         unSA==
X-Forwarded-Encrypted: i=1; AL+hErHuHw/fF/oK75YmTDuUTFIHQ1BZy2AC6EQmW3oigfisMDoBZvGn9lmJofu3e9j1GGBGSySam5+OBQDoWgwKog==@lists.linux.dev
X-Gm-Message-State: APuU4Z8W5hR1LZu+p1H7dxKDfXnLrDDG/qLV2cDc/xHOLDFSiOUpalmc
	rY8fd0h2NYNcmR0u7D05liRLfmfXW+9ErO2M9LhN3dmGzwdKNb2xkRnh6BJM8aaMaS8=
X-Gm-Gg: AZFdTZdUNjsyfusgXYxVarsY7rFko8oNuqVQp2Y6hZtTDEYywGAU4R2+xJsCUQPD7q6
	r5hBrEvEQwuI6hOd7t8ZugPNQ+xdZrTEm/ZVfCQr1IXzka4AV6p50z6GQN/WcUXMrM4hBdf1QKG
	nbqiygX2u5/OGtvWxnGLh3zCq2b4hP0DcRmsu/pkDvFMeXT5UeQJldUq/4pSKUn03g2LEbnlPPT
	kCbx+tJyS/3xI4Bfyg8p6fQU8fybOl+L8E3Laz0CXGDhTOH1iddmVivvmenuXPiFPQPDppw5XCG
	S5r8f6+iy3Uc8CFqCSZ/aKoqiT/OZ3LKQYTaXZSQGxSbUCmYbEbEpDAoMuwm1bnwWnr5GVCh8BF
	I3s9s02MwJZvZNZb67W4/i1n00qotF52aRFj52CpKZH9ZrxVxyyA+v8eyLNP5AclxKndT7EElBP
	uH3zQ0XeHawlTrHJKHCX/HGsl2PIH4f8KfnWolxWObEBTThyFbiJ1U2Scx2LbRVOAmBsn4BDlWY
	u0wra8dcoNr9nM5jWZdh5WHxgZnf+dbVqjDhI9Zhct7rXcoT+4uxhjZ36ZKVeW8BkxhLTRY5u/X
	xZnbqB/yHrtuLmnhGqhScXQOler7pUGqS8wjtPVORPjJS5PB+/GTpsIvTPtNne1JQgk0EopOYke
	Oxth1VZJ3S4NyUGYaQlwkHQiWovLCnocHCGpIpkdNF8aeSlWWYMjzXGjS1pGbAdkg2S41nFPIpe
	mFvXhkpSu14M9lEBKn/2xxEQj010x7FrH8Zie+bzohjr7YXuB9V2XtbfPkwxspIDHI5WPT3rXPj
	jmAuM5rc8C8CTIh9jY=
X-Received: by 2002:a05:690e:168d:b0:67d:a7cb:7a1d with SMTP id 956f58d0204a3-6802db43afcmr2717183d50.64.1796874556565;
        Wed, 09 Dec 2026 19:49:16 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6b3asm2366840d50.8.2026.12.09.19.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:49:15 -0800 (PST)
Date: Wed, 09 Dec 2026 22:49:13 -0500
From: Chris Down <chris@chrisdown.name>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
 jack@suse.cz, david@kernel.org, axboe@kernel.dk,
 Christoph Hellwig <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org,
 brauner@kernel.org, tz2294@columbia.edu, ritesh.list@gmail.com,
 chentaotao@didiglobal.com, ziy@nvidia.com, bigeasy@linutronix.de,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
 apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net,
 joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, stable@vger.kernel.org
Subject: Re: [PATCH 3/4] mm/filemap: don't drop dropbehind folios with
 interrupts disabled
In-Reply-To: <20261202142513.2951661-4-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-4-usama.arif@linux.dev>
Message-ID: <axohOZZzSwegDjmb@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Reviewed-by: Chris Down <chris@chrisdown.name>
