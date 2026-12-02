Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222491;
	b=h2dJR+px7Yp8CJsakkK/N+xXgYkbuli+YySfH2Ol3HjBTWAPrEYKrWQ/QGb4wGyrusMD
	 JvxbyBHwxsnbTVoyuVBPCJlo4t2yYSc1eu92q7AUr553eM4akTJnOfh0mdCjEzb0Ym6lv
	 dr0FtowC4oxt+mpMVbnXjufYckxjaU6G3SYmIlyWNjWfs+sGYyGulPQgoquIy8HRuyTTl
	 mF6IN3Cq2zFUBT2JSdjrbw4ukOFzBDJDkQtRCpwWfFPi1owBssGuwADo3xy3WcYWo1Rox
	 yAF2JxirjB9E+jl/xPXmNZtigbP/EAdhmaXWlCNqYkJpYqw05gqeHaqlSuzFPXwZwTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222491;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=hmVvwIKrhNBC3b3B8aUgHUMiN11blaotjOpTls56pa4=;
	b=hAkwviz4CXaVWo1tGAcxzysvT1Leo4XnmhGDO9N3xtP6AFvZ6HKEN4WBIZReez6GYmy6
	 HsSuD3viMWuaBR3/2ypTS9CtrJCau3DKFHkKPnpvGma7/2q9Ft2pqcsF7qhBRjMS2deKJ
	 rBBscjokdwhR4knZxpyBkD7A3axTSBXkEM5dJMJrPpbU/ARYDNEuSMEXFNtYZUyDXJF7s
	 IoNhmNfh+icOcdBrTDeBH2fu8CB3mGQ+BVfgxHCIUGHYaQqI32B+wOrXJz3n0e1Amrerc
	 GMgoWyaXGJVyIoh404rkzz0tDp3EcwrqXm9l4wWP4WXnrXW36FGZ26Jni5Sd6DPY8xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="PCp4Eu/p";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aO3gszm5;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="PCp4Eu/p";
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aO3gszm5;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0250606A322
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 14:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0250606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=PCp4Eu/p;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aO3gszm5;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=PCp4Eu/p;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aO3gszm5
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 3EF112268C;
	Wed,  2 Dec 2026 14:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796222488; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hmVvwIKrhNBC3b3B8aUgHUMiN11blaotjOpTls56pa4=;
	b=PCp4Eu/p8B8VuRmqB0+hf6GYSIJy/C7FTQLNhV3n3j9C6O64EPibLwZWjAOtB4rAdHb5+V
	T8HRM8PoZ4Eu/zitX98GZI9WeUncDJwBHuTh+ZDXI23z19/sw6iJgF6n9d2A4FJzk5G0pN
	89VfjU8+hKh6eYxYXh9ZuyBzYRSvp44=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796222488;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hmVvwIKrhNBC3b3B8aUgHUMiN11blaotjOpTls56pa4=;
	b=aO3gszm5M5gsmFWDGE8BxP0UgYrDS/E/LJg48n8ByJPk6UuCUx+vYHmfk28kRssnFNv7jK
	gIyuYDFxTbLD0ZBA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b="PCp4Eu/p";
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=aO3gszm5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796222488; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hmVvwIKrhNBC3b3B8aUgHUMiN11blaotjOpTls56pa4=;
	b=PCp4Eu/p8B8VuRmqB0+hf6GYSIJy/C7FTQLNhV3n3j9C6O64EPibLwZWjAOtB4rAdHb5+V
	T8HRM8PoZ4Eu/zitX98GZI9WeUncDJwBHuTh+ZDXI23z19/sw6iJgF6n9d2A4FJzk5G0pN
	89VfjU8+hKh6eYxYXh9ZuyBzYRSvp44=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796222488;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hmVvwIKrhNBC3b3B8aUgHUMiN11blaotjOpTls56pa4=;
	b=aO3gszm5M5gsmFWDGE8BxP0UgYrDS/E/LJg48n8ByJPk6UuCUx+vYHmfk28kRssnFNv7jK
	gIyuYDFxTbLD0ZBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 116D613505;
	Wed,  2 Dec 2026 14:41:28 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id rMEnORcuEGvPbQAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 02 Dec 2026 14:41:28 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 8B4378D3C6; Wed, 02 Dec 2026 15:41:27 +0100 (CET)
Date: Wed, 2 Dec 2026 15:41:27 +0100
From: Jan Kara <jack@suse.cz>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org, 
	jack@suse.cz, david@kernel.org, axboe@kernel.dk, 
	Christoph Hellwig <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org, brauner@kernel.org, 
	tz2294@columbia.edu, ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com, 
	bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, 
	mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net, 
	joshua.hahnjy@gmail.com, matthew.brost@intel.com, ying.huang@linux.alibaba.com, 
	clrkwllms@kernel.org, rostedt@goodmis.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com, 
	shakeel.butt@linux.dev, kernel-team@meta.com, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] mm/migrate: preserve PG_dropbehind across folio
 migration
Message-ID: <ecfuivjyi7urb77mv47zor3wjqd2dyszvb6cqw574vi2lyjyr4@cxaok4sywhs7>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-2-usama.arif@linux.dev>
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
In-Reply-To: <20261202142513.2951661-2-usama.arif@linux.dev>
X-Rspamd-Queue-Id: 3EF112268C
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-11.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_COUNT_THREE(0.00)[3];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.cz:dkim,suse.cz:email,linux.dev:email,suse.com:email];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[35];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	TAGGED_RCPT(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	R_RATELIMIT(0.00)[to_ip_from(RLzpx5pxryempfw56thk9gumsg)];
	MISSING_XM_UA(0.00)[];
	FREEMAIL_CC(0.00)[linux-foundation.org,infradead.org,suse.cz,kernel.org,kernel.dk,lst.de,cmpxchg.org,columbia.edu,gmail.com,didiglobal.com,nvidia.com,linutronix.de,suse.com,sk.com,gourry.net,intel.com,linux.alibaba.com,goodmis.org,kvack.org,vger.kernel.org,lists.linux.dev,surriel.com,linux.dev,meta.com];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[linux.dev:email,suse.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.cz:dkim,suse.cz:email]
X-Spam-Score: -11.51

On Wed 02-12-26 06:24:36, Usama Arif wrote:
> Migration moves PG_dirty to the new folio but not PG_dropbehind, so a
> migrated dirty dropbehind folio is cleaned without decrementing
> WB_DONTCACHE_DIRTY. The counter leaks, and every later RWF_DONTCACHE
> kick asks the flusher for that many more pages. Copy the flag along with
> PG_dirty, before the new folio becomes visible.
> 
> With RWF_DONTCACHE writes and compaction running for five minutes, 1313
> to 1709 pages leaked, all of them migrated.
> 
> Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
> Cc: stable@vger.kernel.org
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  mm/migrate.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/mm/migrate.c b/mm/migrate.c
> index 96b66a272379f9..81a8e46778610f 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -663,6 +663,9 @@ static int __folio_migrate_mapping(struct address_space *mapping,
>  		folio_clear_dirty(folio);
>  		folio_set_dirty(newfolio);
>  	}
> +	/* WB_DONTCACHE_DIRTY counts pages that are both dirty and dropbehind */
> +	if (folio_test_dropbehind(folio))
> +		folio_set_dropbehind(newfolio);
>  
>  	if (folio_test_swapcache(folio))
>  		__swap_cache_replace_folio(ci, folio, newfolio);
> -- 
> 2.53.1-Meta
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
