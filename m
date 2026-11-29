Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795983374;
	b=HsAJ0vmMPz9NEqcivCeQca/1TZ5koA5LqibOHxzR5gl+SocxXS7RE9vAJDED74zhMVst
	 o+zpjnBe2+m8ryVt04raioNB9Af+6MYGQpnGCZfSezPQs4d0U0qanSvgN/ZBX/qqdJ0X2
	 UUnOcfsptTufpVIPf/QOSmrCjz7yLKa77wuCHO5+elOSiOPwkUKJz52bWuJUA5A8cbybW
	 +naRy1wd3b4XbURYH3+kIS7OcXsIun9NVZxIOmKyypa9odbcfljGrobCiG7VwnFcrP7ey
	 yAMAioe/sFMtcM6aYy/XjpP2Q0VSb9YI7Y1GnfjtvoKo4h/mXVb3/B86ayR3XOXVtug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=G0napk7pFZIfSHn+lg06sjPKV9bqEVW3tlOkWc61qjs=;
	b=Le88+sDciBTXeW6xn/lO+23+cV38xmCgJKg7KpN9ci//tL/D5sp/Th+zmol4LrnvCt9X
	 6XhvqStu3cxBQJgcWZCdfX8KbVjof2fzPbdFQpkLaSo4IFVYThg79VaT1AkJbXGjHSLel
	 k75eKJCEvCzTeXktW3z+TI6TUpl/L/XO+yCncOU9hMzPx3UXwMiBRpMryeVfSsFzJnnw0
	 kJ/i0+0Bv3FDnFeUmkwaTaVxL3yMUylGy433cCeUI3ECus4pCHPONYOJVWNUclO8tm+HY
	 DebyUXiBt+IdsuZwOYvT7x76n7H6Ugm0xIN8OonWIkhBhBYCvKNTAStq6oAcaTQrC2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h2ZBZ8wX;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88CD606A32D
	for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 20:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D88CD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h2ZBZ8wX
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4ac95761c85so75249225e9.2
        for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 12:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795983372; x=1796588172; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G0napk7pFZIfSHn+lg06sjPKV9bqEVW3tlOkWc61qjs=;
        b=h2ZBZ8wXYWr4mx/CV6RNIT5KkmVi/N9X5500aGP0dcTZ72DgldsoePWKQ0czZjewTw
         H/LieSQHV1cBIMNHFqZZetjSVjBU8kYKL82quuqoKJ/al35cEaJU2JCqrUglgqc7NpDe
         +1yaELzuafBJAyXmpGKYvF0t7qqmab/vJuYXPbGfl/0ETXDagQJM9HmeW3EDMuwHPzWx
         lmyuFvcrS4jasEfil4NOUMXMltx5h9hDp+qQwTKQHIW7YL0BdbzY8pBYqDfEkotV3ALC
         uzmWO+hOZnINRW8hZxe0I2YT9MxIym7IpkuMgckjx8Wb7QiZEvOutMI+CX/aUmqPDDkh
         Daiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795983372; x=1796588172;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G0napk7pFZIfSHn+lg06sjPKV9bqEVW3tlOkWc61qjs=;
        b=M+vTFb+WCqxBHSHDyOXZUpexWlv3poiqB5kuIKAfR26srZ7KT+9obtx5yhedM9mbTx
         sk1vAzmRiwJVAh4hrMBIVN1bLX7peIGPHymzfD8nPoB+0354WFuXFjGSSM1g5BnsAFN/
         Au3C6ieHSMnRX6fh8JfK4yiwIpuc9IU8MNdAMGOX+gIPNt6Iw1lOz760Cs3QNjfH9xy9
         vZyOG5cnG0XCGnMI9aaLsnQqMY3yfdUXy1ycdGgZU1uEJQADDjSIiC+tQC5vnJVYb5sz
         f0k5+3VVQJFJfFUc9Dyd1ERHVL8hPVSKKmb7iSdvcuDX+29fpIQQMmF/HkyjNPH7OAu0
         4UhQ==
X-Forwarded-Encrypted: i=1; AL+hErEPNGHEVklpooUCTcDnQ4yQPn+ypFo6fz0JPRa7rb8Jk6u4Fvh3NRar/yZODLlo6B3NKaBQrQp115H0P8TPyw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9SgrwIfQOuo/t/DJcosyaiZGIgwyROYz+60MulU6nkNN3CXNsB
	ONcFi6bAVGqjbx6Lb4lwnu8vVDtaRYBPfseHfjQV/qY98ClMlgKxwemT
X-Gm-Gg: AZFdTZePceQKwKIpLBSLS4RMDDZv+VfH/9i9+fbXl9oO3u88hqgFWgOC+zSozGcgwIu
	EOCKgmpid3PV840Ok3wXPfVvZDT0lGV2MdspvBwF+rUzy8svlV8wLiZgDsigqcYRLw3uO0fmqnZ
	3BYxam4xx5Wkz73OCoK3qItJLGRhcS+pnKjy/orTp8iWrIXk5csc5BhSPo1GgE4oCeHC2pGksDu
	f1wMwFwDuAw2Ahc9NZfUx9z7CzxxodqbebVyQjQwO5UF28vfgbjBxfbjqX0oxvWuq99+U2kNGja
	pm1fompHCqWb/1NHg+VjIHwfXJ0u/iiQYGiDW0Iscl/I8ic78DrljhL8dq4T1ulCri60Ae9S6dm
	54EBYbHKExaaudZ6r1/26cPwINMHMGwRttmekwdw8vV0/kdUOvlEDmbld/ZjmDJHEZ2mOjw6Xwl
	I50NN0FFWIVeEOtN5qPdSvEKZEbYmQnGJLehrQKQC+duLFVYGxHJtgUUG447NJQ5Lhwh2GZ99x2
	JqTPNcnsvr+SAcpjDDP2mgmAzyxPXhaDATi8xB1RJjJJaGPUcelrTEX0czJtGGFTB7QA1urp1Bq
	DAe2TshQrrMiRF5R/2COoZCg
X-Received: by 2002:a05:600c:4e0b:b0:4bb:6f45:2a79 with SMTP id 5b1f17b1804b1-4bb88817920mr673569435e9.22.1795983372220;
        Sun, 29 Nov 2026 12:16:12 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1369686895e9.14.2026.11.29.12.16.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:16:11 -0800 (PST)
Message-ID: <8b84555f-06c1-4af2-94d8-5fed898977ef@gmail.com>
Date: Sun, 29 Nov 2026 21:16:08 +0100
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 10/32] mm/khugepaged: don't wait for userfaultfd
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> khugepaged and MADV_COLLAPSE can end up triggering userfaultfd faults if
> MADV_DONTNEED + UFFDIO_WRITEPROTECT races with collapse. The fault flags
> are FAULT_FLAG_ALLOW_RETRY alone, so handle_userfault() sleeps in
> TASK_UNINTERRUPTIBLE.
> 

maybe is worth mentioning that the hang also needs the range registered
with MISSING, IMHO.

other than that:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
