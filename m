Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982332;
	b=XxN/iToKZj/n2wYUmZDzWz5Dfrx8JwauyFLDo6WDmxFZDLQYl/fjLDKE1bdVhM7CrBeC
	 L65r4kfOvFT70BmPK6MSNFIRiKdAmanAzlX4kG0MAOgGJ/TLvXZ6H2vc4fxFHm7d8bwzr
	 syCrKg9ekRinYn1tvgfhZnoK/gHHvxaVtn9idvXhNwLpt1xnw5jvlv73Qyt1IqZaI0ubj
	 48dHJcIVtzdWfB8/IZ6FDfJYw6yP3UiDIYi7HMp02bymGCLtZ0KeGVLdAdD8bjNj/wjjD
	 kU+UudzdAkQi1RRm2JunQuqhbmsl7uPmpJqtszi+HlrjrNpev11Qm1QIOhqAn0R/8GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ViH0S7/UpxnIdS9Bw1i7+pFRZ9JRIszEWkqCmJcMzs8=;
	b=dvn4bsUhqadcyYw+sWz93NuJiLUgksOP9wkd2b1fnju/u2x7t7md8Pinz/pwRuECtAK5
	 /PcqXwJSfHnuEU4Ni0wNq8SACPqfywOJOl3zF8LX+iRpTBDVrGm+jHGmEUD/rc/6LlKEM
	 5ope3R+wrerwQ+5ZZLC2GsBl/Dlyml+Ngt/evkPNvtT9xoBslOFK6OA6f0VXcToot1ZQe
	 3EVQiJdhcYbf6YO7IQIOx1MJ9XgIe0jPBIkhNnc2tFbGluLL4C7o7hbtzJLXlYZJB3pZe
	 K64jQme32snwnbyAuDAMTk7+uyzd+Y9A+InadctdAVBgx1JqZ0TGmsYNSMLwOKehVEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdnWCODY;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FDD606A31C
	for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 19:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09FDD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdnWCODY
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so65177375e9.0
        for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 11:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795982330; x=1796587130; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ViH0S7/UpxnIdS9Bw1i7+pFRZ9JRIszEWkqCmJcMzs8=;
        b=IdnWCODYM+cKLOqj6Hes3BrEkmAXOb/tUGHIMZpSuxcGnc3tV4sGZuJCUMQBcr1ns2
         v0sQAN6y8dlJaZsYq70BiHR9tfcWhftcEkuZTqu/lyM8B//YRapPsXCzLSd2CGyZvpR0
         rrFL261BP3OmsXgrYjrQiXG/1bbIcuOpno9qXvrRtGH8sUZ4lXAP6D6XowwhQtF2otzr
         owKvUKRYNYZsgiBDgftxyXQAmwq3bNLXFJjXFedX1P1HkyRJ14etlnd+D2LXF1Wja7G4
         FFBevQtmqsfV/84MecBHuRw19t165dlEQXS77QSqil9bdi0jdhrhMa7a8efCSLe5fjKj
         XXDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982330; x=1796587130;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ViH0S7/UpxnIdS9Bw1i7+pFRZ9JRIszEWkqCmJcMzs8=;
        b=zgb2M1uLpVFrcZDaX9uncE+KXYA4BSdl8HJgYeFlcs4AMshiES21KILgItyYR5sE6X
         oAr9Od56srLZjxu1J4DvPrLruqx8Epf2PTLeyQJNifB7CWQoetZGuY4OwIjuAoQRA3la
         cB9ny7zulRrgtUSMXQckoRQ1LDJgjJxUTm3NijjuS7zFFX+XRpKXgmF7SwWUKtUQ5Wk9
         pA6AWAq6cCmtzTFufvxFKhqi02HjIoc2RZmNSmgVS4j4DXySKRWoccxy7gmVUxlTuhrX
         aqXyxj/jheoS5vVDsMqAKlAJEuBXv/fUt4LTM0SrG+e3o+uGgOtFR27UvUUdc0SDZM0z
         BaRA==
X-Forwarded-Encrypted: i=1; AL+hErE04aXkIriO0Bx95APF5VnldhLXTUsH+KhwJ1Ep5uwe6ZCm4iAUC2XafVSseclV8Am8tEk7S7ug4+SBRwOHnw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9UqUVGjtrNdbZKzHzXI9+xCgv9BblxzmXBFk4BsTLFKnr8t0K4
	6T/4VZZs73ekktuflKr2fy1pc6UZcEvG791XqpzRK4/Xt3FL+7IPMudj
X-Gm-Gg: AZFdTZeamJlJ2BzzYo3PFHQ/TiIqszIot/5qveAL1rDfnT4WGGYpj+S2qmdPznp2oV8
	6kQAvODnZ1c+CelJ1E5U695bIre8PiySlo4fdRsSJKwJJnYJtgxTH4KYdNusVS5OWR9ig7xw1re
	QbsSiUpVHhXZbEk6aQ+TyDjoX2NddCXoJDlsE4h4Z2GKncgyRELgEf3hQeTvwFL7KQ+43eGu64d
	eOtFv/OeLuCkCstuqwzr8nTPFWETokE/iBFLnfLSy3ueAky8P+xzRfRmrSTkM9eZOwEPWHcH/vH
	9WrR4zYT8Yw3XqMrW9hDUA/yl874Sz6D44ox8mDvuC5uR+QXHS6L3YknBQ1fcihEJ0AXGqwzuP3
	jKBxQmVAOPVYlWIcxrIfyyjjRPVJWymsELAV2IfzGULukzxolMDEAeHN0TNja/TImGZbIdrKTCZ
	63GuYxgtSZkwxXtdgsQPNJ/x211zYjWW77KCpG1Y2jKeHYAVlPtoSmkZfW+MUAV4tt9NGm0P+NL
	7zwaG4VChRlwHSceextyCv8s0J15WWCQsz/fNt/DvL5+1HR/YKBg7g+PFdPSOYOOu4sgM6/pV1R
	G9XCGPEyN6ZLxBL4+1dV3VxDkQ==
X-Received: by 2002:a05:600c:4f84:b0:4bb:8701:a2df with SMTP id 5b1f17b1804b1-4bb88809950mr632227615e9.17.1795982330255;
        Sun, 29 Nov 2026 11:58:50 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm744855165e9.2.2026.11.29.11.58.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 11:58:49 -0800 (PST)
Message-ID: <3e51b81c-7ad2-45f4-aaa8-2f3bc950f370@gmail.com>
Date: Sun, 29 Nov 2026 20:58:45 +0100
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
Subject: Re: [PATCH 08/32] mm/khugepaged: flush file after unlocking folios in
 collapse_file()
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> collapse_file() calls filemap_flush() when it encounters a dirty folio in
> a file that is not open for writing. At that point, source folios earlier
> in the range are still locked. The writable-open check is racy: a writer
> can open the file after the check.
> 
> On ext4, the flush may need a journal handle, while EXT4_IOC_MOVE_EXT
> takes a journal handle before locking folios, and a journal commit blocks
> new handles while waiting for existing handles to be released.
> 
> Consequently, we can deadlock: collapse_file() waits for a handle, the
> commit waits for extent movement to finish, and extent movement waits for
> a source folio lock.
> 
> Let's fix it by deferring filemap_flush() until rollback has unlocked all
> source folios.
> 
> This has medium urgency, as it can deadlock ext4 in some scenarios.
> 
> Fixes: 75f360696ce9 ("mm/thp: flush file for !is_shmem PageDirty() case in collapse_file()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; simplify comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
