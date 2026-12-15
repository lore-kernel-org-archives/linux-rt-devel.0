Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353060;
	b=sbR3VTlDeVDPvZsf91Imnw2csZqvt2yqoxIJ5yHua6hrWtcT5UkCLwR1FlUMf5XG+elq
	 XcOE/JLxBJInL5lneBLSul34Im6uDIZl21DC2QufCZAh5MuBR1Ji3cz+Zw8c2oyf4ckuu
	 CuV5mvBnbYcGqpCi+ecstKspmJ3Uwt5Ylt3CkYXXVTOBWrnFFI2mEvvUnoZaCNS0YV8Z+
	 OAKmCsainSoP/ABUlAOiWcZy09WBp2AYIzE9B+TV6CXc3YbuVvBBRXaAH5O/Kmx/067br
	 4sldCwR+JarLHXHSq+YCj3C9x7ZPiDv83gdzCGQ87EWIHq2M99fE2DRJXp55EeFeyEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gXQE+d30KUODBXpOe/ca0fyeXUbiDL4J3rUY2/Q5ISc=;
	b=Y0mdZBDNzyic80M1YDqv8MGNWkNGyDIGKentWnclLSIl0NS/ajvPgmdjHHZRE0DONGol
	 jWY2LmBQ0eRQsvyC+b3rqW7wep/AWL0QheY2IhUCcSKEMbp8EIJlCfbCk5U/rcBL150ms
	 3Cfz+buLTl1CmmG4eCj6b82kgmQ3/ELCPEPGMOUErMDa+mvqsBtFfh1qCCfqkTMbBJ6/r
	 uhVgV58dkuTlSLj923MKqKmgir2yjCLLUsSWfK2uzUTcmeAoDFYR3DPLXs22J4CAwdHBv
	 Y1XUcR0JKe6UUorTfZH7/Oi8/EVNQQWTnH0T/lpE2FSy4/v8xJSoXiQe4vJlnva9u6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bGETFD1B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C61B606A31D
	for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 16:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C61B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bGETFD1B
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so7961385e9.2
        for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 08:44:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797353057; cv=none;
        d=google.com; s=arc-20260327;
        b=k49n1KaDyVS3FMW39soh/P/3yvap44n3l5BBCFmDGHip4lzk/hsx06tR/BB7bHN6SQ
         0q1FytU0B0C/i/9LZqQI8KkoedG2tfTnwPsQDsu35xMqmD/7wPRVtruluzi2Bx6dOYdB
         EBSmEA4puUVQXBso4GX2HteRCdW4420V+3S9dmaiBJMUg3mOXJxFAyieN5n4Tjf+NO2L
         9gFznzNi3Xz4ysaHKTzpD+FfAld6Gdnz6kKuK+O4gT1Bm9ZA1TrSAQevQi8/qQrUXKaV
         YLtarNwIkzWANzLHdilykprjyFUo4ZaGn0b49vgPD/kh/oIa3P2d9c0wJqA4sccBnP/F
         eqcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gXQE+d30KUODBXpOe/ca0fyeXUbiDL4J3rUY2/Q5ISc=;
        fh=T82hgV/Jya+GYopK0A/oJbN1cLCvYj3yQC+pmGtf8dw=;
        b=s0+tmIey937deFgWkFH50guCFtHLqMU7MhNFA+lclDyDG6+FM7cApdl2gbRgobEw3D
         a6G650fqGxyK0FMas4JA2E3VzRhClnB7NsgLE2C19/qER0eAkBljiBS0rng2qDLi9TQ2
         cx1gV03oMEskXN4WOLPaRpwLQnOiEYhVBmGA0qTG1136jyBHsOEebgjZuqDeIDmY/hpg
         Dcg5HYTiDeLUC8tNqMeszXKmBVe4jC4YxLQ6cf0kjy1CmTf7GQ4WzfqlidvzxOggvWRJ
         GA3q6G6wuYEi0MVpli2+HB8Kjy9nSEY1t86KAvx9HRjBHZO7wYb8kLVNLOcKEub47CpH
         o+Qw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797353057; x=1797957857; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gXQE+d30KUODBXpOe/ca0fyeXUbiDL4J3rUY2/Q5ISc=;
        b=bGETFD1BEQ9Gc6RvT6FiItVmp3qdAsMRAOzDHFrhQ9xIni6H4zLMoBQ/wEQktCkYZT
         x3ddUbI38pVuVp+4IsBZUsfFrgPDHWegtvTeSf6CYdKULNpb87+wX/MsgsfqQwtjns1r
         mjsRCUDDoRoib1ids+Cnd/K0jI99Opb3yxChnzqfOgYh6X/MdOzor50uhyLnsDBfF/Kj
         jgED7iIrxfzrQD1NyMVCxswXXsARVEXYqhMs2jFjg/dmJ3N4y7VOrXc5EPHnr1AzgRbi
         Hj3tHNd9iQrgHnpuKZNvL8+urFwbGVggTzkJEuPGovJmhvRZEgDDoKPpf+IXaJkz57cv
         PEuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353057; x=1797957857;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gXQE+d30KUODBXpOe/ca0fyeXUbiDL4J3rUY2/Q5ISc=;
        b=CGKswad9bmQhnKgaELA8LNCeSLcF1PaAoyMa+iIID9OalDyxE8eFDl7uRzJicH1Nj/
         +E944n/CZO1DYi7bZ8qLsOUb25dIcUa9LZnWi79xVad1M2BqcXaw8ZYFeha4EkL/gUeT
         omGeyULA8ORUNnkelQc7brYmJz0XmriPWS2Tu9dcqu2lPtkmuek4nVCzJnUT1GBU9F4y
         kQ2RqIWwF1/S6vlS/Iv0Umb0estBSYf0J0g1GKKODQGRzbbZxY4qvChrfiFyQE8/jk2j
         pmkzSKiBVnTG9gAzrzLeEgHu28IfwvM4EMcwkt2E6Lij9hqfrnk7zOc7pK6wDlQlOQw3
         0dRA==
X-Forwarded-Encrypted: i=1; AL+hErEFcuWLxcmuHejVKyjXMKtDT8wZxMJc0XLne79IWsUQ1GKrU7YjZdRAOnjH/MYyx+CiO8fHXs71+46F2WplUA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEicCiolUoGwPYjreUUQ4MRSPEbz/lwcmtxqMnZ2Ph2I+bPBKws
	hX6aE5B96fpqtfFIYPztZmZhv/r/bK+CZpZO+/UBFB94/EHg/rd3Ytw1F6lFV35hIob8szXrb5k
	zmbRnE3e6FYaIOrWC7bPiYsvfmnIRpps42Dr5Ta8s3A==
X-Gm-Gg: AZFdTZeghvTHQgC5rCRjEESzGYm9KOyWs33Rkw93i6ou0QGcvEyw6J96qo80Wryf64Y
	2J6+GezK0ycar15hYqlpd/4IMTa/ZTZGsEpQPMjjAOWmN5PceopxZ10upT4LgOlp9X8RPn2Slr7
	e5/3sm7VBpe2ev4PHdFtsyBaMU5SE1a2BUrQuv117ZMFKiZlyCPiNvQLywl8O6XHercA1D2Efo6
	JZ3wI9bR/eEcIExOoxhY4BA/yDLyg2cGQUM2qqxJm7pgBy7blAB1o0/WubdA1niWvvgraadHLfh
	i1TseR0U2ml1MwroP0yvdWZH+dAeEy216TCEMPPfMGCEjnSAi6yl7/Wz4jDys0B+D93Iph4PU2s
	/8RCL2ZTFBOs6Bl39C4slWQs4LNH5u9UL7vfO5U6gWxIjkXOkbanDDLwSC/wF3p6sf78QRrO0JQ
	74UlGjwZ5duGqpI+XxUc9jPsrOLl7CGKeSWWSBEt2Ox1sY1RIvG6ZtlPQ=
X-Received: by 2002:a05:600c:3e83:b0:4a1:fa27:df7c with SMTP id
 5b1f17b1804b1-4bd8c50fc26mr47305695e9.34.1797353057399; Tue, 15 Dec 2026
 08:44:17 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <2026121513-creative-circus-9015@gregkh> <20261215145612.1295861-1-neelx@suse.com>
 <CAL3q7H5H3gwB8LGTBUkW8Z44Bj_pk6AYzFhqipfJPO9DF=2ojA@mail.gmail.com>
In-Reply-To: <CAL3q7H5H3gwB8LGTBUkW8Z44Bj_pk6AYzFhqipfJPO9DF=2ojA@mail.gmail.com>
From: Daniel Vacek <neelx@suse.com>
Date: Tue, 15 Dec 2026 17:44:06 +0100
X-Gm-Features: Aa3M54q42GMEFCdJ2Nr18_1NsLLLUvNqlNNPFs0NYxoKCvrjc0VdsLBraLGjM3g
Message-ID: <CAPjX3FeXjQN0Yo4yK2gpS7qAofuVZj88BvVKj0y-kKB28b0ezw@mail.gmail.com>
Subject: Re: [PATCH] btrfs: fix a livelock in wait_for_commit() on PREEMPT_RT
To: Filipe Manana <fdmanana@kernel.org>
Cc: gregkh@linuxfoundation.org, Chris Mason <clm@fb.com>, 
	Josef Bacik <josef@toxicpanda.com>, David Sterba <dsterba@suse.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Filipe Manana <fdmanana@suse.com>, Omar Sandoval <osandov@fb.com>, 
	PeterNaulls@eaton.com, stable@vger.kernel.org, wqu@suse.com, 
	linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 15 Dec 2026 at 17:37, Filipe Manana <fdmanana@kernel.org> wrote:
> On Tue, Dec 15, 2026 at 2:56=E2=80=AFPM Daniel Vacek <neelx@suse.com> wro=
te:
> > Peter reported [1] that running multiple RR tasks doing sync() on fully
> > preemptible kernel may starve other/normal sync() tasks due to
> > fs_info::trans_lock turned into rt_mutex.
> >
> > This is caused by RR tasks contending over the mutex with priority over
> > other tasks, which in turn lack progress and they are no longer able to
> > remove TRANS_STATE_COMPLETED transactions from the fs_info::trans_list.
> >
> > The offenders start looping in wait_for_commit() expecting the complete=
d
> > transactions to get off the trans_list but since they're bouncing the
> > trans_lock the tasks with other/normal priority which are about to deli=
st
> > such transactions never get a chance to do so due to lower priority.
> >
> > A simple reproducer can be found in the mentioned email thread [1].
> >
> > The situation can be resolved by boosting the priority of the starved
> > tasks or dropping priority of the offenders. Thought this fix prevents
> > the situation from happening in the first place. We simply delist the
> > transactions before changing them to completed state. That breaks the
> > loop condition.
> >
> > [1] https://lore.kernel.org/linux-btrfs/SJ0PR17MB4288C46458DCE2C015839D=
0FBB9E2@SJ0PR17MB4288.namprd17.prod.outlook.com/
> >
> > Reported-by: Naulls, Peter <PeterNaulls@eaton.com>
> > Fixes: 5fd76bf31ccfe ("btrfs: fix relocation crash due to premature ret=
urn from btrfs_commit_transaction()")
> > CC: stable@vger.kernel.org # 5.15+
> > Tested-by: Naulls, Peter <PeterNaulls@eaton.com>
> > Reviewed-by: Qu Wenruo <wqu@suse.com>
> > Signed-off-by: Daniel Vacek <neelx@suse.com>
> > Signed-off-by: David Sterba <dsterba@suse.com>
> > (cherry picked from commit 6b456f4640f5319f1f3223cba5faddb5970ae809)
> > Signed-off-by: Daniel Vacek <neelx@suse.com>
>
> Why are you sending this again?
>
> It's in v7.4-rc5+, with the stable tag and so on.
> There's also a repeated Signed-off-by tag in this submission.
>
> Or is this meant to be sent to a specific stable branch where the
> original patch does not apply?

Yep, exactly. My mistake. I used my alias for sending patches but this
was meant for 6.12.y, which I realised just afterwards. Sorry about
the noise.

--nX

> > ---
> > cherry-pick: A simple prototype change:
> >
> > --      btrfs_cleanup_one_transaction(trans->transaction);
> > +-      btrfs_cleanup_one_transaction(trans->transaction, fs_info);
> > -+      btrfs_cleanup_one_transaction(cur_trans);
> > ++      btrfs_cleanup_one_transaction(cur_trans, fs_info);
> >
> > ---
> >  fs/btrfs/disk-io.c     | 18 +++++++-----------
> >  fs/btrfs/transaction.c | 15 +++++----------
> >  2 files changed, 12 insertions(+), 21 deletions(-)
> >
> > diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
> > index c6b43e61460f..b5781ff4c813 100644
> > --- a/fs/btrfs/disk-io.c
> > +++ b/fs/btrfs/disk-io.c
> > @@ -4178,10 +4178,6 @@ static void warn_about_uncommitted_trans(struct =
btrfs_fs_info *fs_info)
> >                            trans->transid, dirty_bytes);
> >                 btrfs_cleanup_one_transaction(trans, fs_info);
> >
> > -               if (trans =3D=3D fs_info->running_transaction)
> > -                       fs_info->running_transaction =3D NULL;
> > -               list_del_init(&trans->list);
> > -
> >                 btrfs_put_transaction(trans);
> >                 trace_btrfs_transaction_commit(fs_info);
> >         }
> > @@ -4848,7 +4844,13 @@ void btrfs_cleanup_one_transaction(struct btrfs_=
transaction *cur_trans,
> >                                      EXTENT_DIRTY);
> >         btrfs_destroy_pinned_extent(fs_info, &cur_trans->pinned_extents=
);
> >
> > -       cur_trans->state =3DTRANS_STATE_COMPLETED;
> > +       spin_lock(&fs_info->trans_lock);
> > +       if (cur_trans =3D=3D fs_info->running_transaction)
> > +               fs_info->running_transaction =3D NULL;
> > +       list_del_init(&cur_trans->list);
> > +       spin_unlock(&fs_info->trans_lock);
> > +
> > +       cur_trans->state =3D TRANS_STATE_COMPLETED;
> >         wake_up(&cur_trans->commit_wait);
> >  }
> >
> > @@ -4884,12 +4886,6 @@ static int btrfs_cleanup_transaction(struct btrf=
s_fs_info *fs_info)
> >                 }
> >                 btrfs_cleanup_one_transaction(t, fs_info);
> >
> > -               spin_lock(&fs_info->trans_lock);
> > -               if (t =3D=3D fs_info->running_transaction)
> > -                       fs_info->running_transaction =3D NULL;
> > -               list_del_init(&t->list);
> > -               spin_unlock(&fs_info->trans_lock);
> > -
> >                 btrfs_put_transaction(t);
> >                 trace_btrfs_transaction_commit(fs_info);
> >                 spin_lock(&fs_info->trans_lock);
> > diff --git a/fs/btrfs/transaction.c b/fs/btrfs/transaction.c
> > index ea0382b1a8b3..c430f70799f6 100644
> > --- a/fs/btrfs/transaction.c
> > +++ b/fs/btrfs/transaction.c
> > @@ -2091,12 +2091,7 @@ static void cleanup_transaction(struct btrfs_tra=
ns_handle *trans, int err)
> >
> >         spin_unlock(&fs_info->trans_lock);
> >
> > -       btrfs_cleanup_one_transaction(trans->transaction, fs_info);
> > -
> > -       spin_lock(&fs_info->trans_lock);
> > -       if (cur_trans =3D=3D fs_info->running_transaction)
> > -               fs_info->running_transaction =3D NULL;
> > -       spin_unlock(&fs_info->trans_lock);
> > +       btrfs_cleanup_one_transaction(cur_trans, fs_info);
> >
> >         if (trans->type & __TRANS_FREEZABLE)
> >                 sb_end_intwrite(fs_info->sb);
> > @@ -2588,6 +2583,10 @@ int btrfs_commit_transaction(struct btrfs_trans_=
handle *trans)
> >                 btrfs_clear_space_info_full(fs_info);
> >
> >         btrfs_set_last_trans_committed(fs_info, cur_trans->transid);
> > +
> > +       spin_lock(&fs_info->trans_lock);
> > +       list_del_init(&cur_trans->list);
> > +       spin_unlock(&fs_info->trans_lock);
> >         /*
> >          * We needn't acquire the lock here because there is no other t=
ask
> >          * which can change it.
> > @@ -2596,10 +2595,6 @@ int btrfs_commit_transaction(struct btrfs_trans_=
handle *trans)
> >         wake_up(&cur_trans->commit_wait);
> >         btrfs_trans_state_lockdep_release(fs_info, BTRFS_LOCKDEP_TRANS_=
COMPLETED);
> >
> > -       spin_lock(&fs_info->trans_lock);
> > -       list_del_init(&cur_trans->list);
> > -       spin_unlock(&fs_info->trans_lock);
> > -
> >         btrfs_put_transaction(cur_trans);
> >         btrfs_put_transaction(cur_trans);
> >
> > --
> > 2.53.0
> >
> >
