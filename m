Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444313;
	b=RSdWhKpACTDhfY2kGb+yUjyuoAS2popbNLhhGlN3ymSy0CkPWQvq0DaZYkgWy/LGOj+B
	 zzkOJ1f8BgpODGgMdkVNsv51fNUBHAWbvRCahzTeXuK59IGaliBGSV8tgFTFekTPzwNub
	 9wk9T+Vn5EyW3p8FZfkc1SIslvKUyIwCgjZUgiFPLHTQU8LzsygbuQBE5DGn1uv9psSSz
	 GUExKCJZ1uLlAWF5yUYFwlcwSU8+ndEOThrdnSturpm2sP4XK0AmBBZP2PZug2z0UC7DL
	 2+HDNq/1Ec73mU+vSMHxSjzx4RLC1n/a0FlM9wr7kA+TTY0eSpuTdFVdlYkNulWvB+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444313;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LptXrACdB4xzdPsCm606qsreSaYWVLUP9SD6h5c0SPo=;
	b=WpPuVZrGrUSiBw2kxXNHKT+rIHw3XbFGfpS+bzPjUytF7ijMdAJDXlNhTYiq2L8JRKnI
	 GaFLu3ac9sUJjY6eo87MoOhCHVg9iEgenKQz4slMYG26T3GekbuOkFy0DN83ibRnSlGRL
	 ZH1de/ADeTdxXaCljtBe44JwNExs/j9vkBWkOYftWmsiVsb1Z9dJ/ykw2nZTjStqiVJtt
	 0zZbZxNuaQmiKNEGmVisuMR6Uo+rFyyrpllKM4HALT39r0vG5RMt8j7BEqVJt2r0vCgZp
	 zwC8+7YUWMAx9+x8JbmmbOa7owwOkn8uX+svrxg8ccXUMxPAhUJhA8cCjYyKt9qp3tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aXkfQ0Sq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LNGWoUo8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E461D606A68A
	for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 07:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E461D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aXkfQ0Sq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LNGWoUo8
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pOgn3597112
	for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 07:51:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=LptXrACdB4x
	zdPsCm606qsreSaYWVLUP9SD6h5c0SPo=; b=aXkfQ0Sqfd/k1ykqv+QfaaMoZru
	2/V+EvadIMSeIq5NnZs0hE25z9mSUE+W/gM0N2TeWqPi7CWtl6is8/Yhk56U5xbD
	lRWlpoDNmK4170vuG6+eFli/tuFgdJiTo0GiJhnuPnCSErOHMMzqhk+sFWYBiY2d
	5A/Gdc8385wgVPMxpkPoeI9g6WMd61zTGK4LGMahlp/5hWvAw1KIuEaTsRMfGzUK
	uwJ38Do1vrmYeycd3nOApEClQ5aKbhKg+gfTb2aPdYO4H2q14/zfeBZSWKEJ/fKs
	Ln1N3DzseuQrbW0bTDz3eRj4RXfjFImmRqCEU1387/Qda8rcXvGmqOeNomg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k6cgy5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 07:51:51 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb9ad93808so5002168a91.1
        for <linux-rt-devel@lists.linux.dev>; Sun, 27 Dec 2026 23:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798444311; x=1799049111; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LptXrACdB4xzdPsCm606qsreSaYWVLUP9SD6h5c0SPo=;
        b=LNGWoUo8+EKQdnZeD9VJJfij36TSDhtlGqG0W34DQ9BZCFnO/QB3V4lVcwaP9zkAGc
         hE0jlR4x87PJ0RvLoq98O+zHR9Ebpj7gu+sHolHeenvtPzTyjaz60EzVLk2GGNnBqUsA
         0RrQ5FEmvYgC3pNaZEvTMU7T7dzzBHh3pmJWZ+ooEkrsiPEJghO7fVDO6OL0Cwzacw+Q
         Ol1jlfwBEXM11l9xHcUDXcC0F6k6G5LyXi+QKA1oHWigyZ0NEATnhHsUWwHr6EQMSPVR
         U6Ovw+a0+wDxRe5IbcZlw8NNwzBitxjyZiqWcxxJRiXM7gjjFG1Zqe8vDMGWjzTT03HW
         M3Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444311; x=1799049111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LptXrACdB4xzdPsCm606qsreSaYWVLUP9SD6h5c0SPo=;
        b=CdGaTWxeEWtspVABjUyZiMBa8zonWgpiDp+CrfRmKS9uAz2LdQ581a8zbyILvLERtl
         7SFusJI7XexMYYqHnO2hbwYS5Gqe2VgfUuRJ0jxTQcZamIOIuxzXiP6UyZK5oI+vZNp2
         Mt4to/M+sq29a3HtiDoNVuWBsb7Dljf2PAUgqJ8rUjpTs9JwytjR50ZPPGgZz1WLuQ7d
         9oc2nuB8emq9icPk1jt9SM3Op92/ELZ9/4XVxu7J4Ry2fstCQnnHY9bR7faw4hthAv88
         HOhkdZNd+H4I0+LTE/sNYp2dkxVjNEsOOKgGqzAF0C35Hr54SZDmFu2sZX1pKx5AWT3p
         /xgQ==
X-Forwarded-Encrypted: i=1; AL+hErE0vUMhnHnnkVLp/D5Xb6lstGRIlhaG5MrZyZZGpusydTnVhgzmxI8lJyPDY2afejcd3D6AgNpSx1/fqW24mw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGuia9GM3+FyoKk5i3b/syY4t1rrT2LBCnb9qnRv4dOPIY7WlhN
	CgKPv/igDV2I6HEgkQ4TkVB2lNPuel47GgXyOJvZJnDtnTRS5Jq3oJYIPTOgFrxBcWI4Boa88/I
	YRU2fVeqW+dQE8nRgGAEmMW0UYIJOGXuxB1nYJhmbYziEgNwSMvrkhfdi1Taq8slyUJNRqg==
X-Gm-Gg: AZFdTZeXcps3RzlTFYJL6HBoqTYB2pZBIw/Sv4859dGEpZ7mb7kJ9YsonKQ54mgWb7r
	4bpUely34gOT9UM4EAebRQ/I0r85dGe93Y9TUIYCPLrJThHp6Ul0g+0KiTF2zAVl8bvjezo+nWx
	W3uVQzdTt+I8U7D1ZKUQGcKmky87hGvXvFju7eUZrAwrNM+3dTHU2dxCgd8OS8TAsEA/caDSPi8
	YLYN+GX8/lkdB0mXbc/XcJXtBA6Nlp89L029puH6mBUOMxPS2HDouQupc3+qKzbr7kv/hpZz653
	TVbhmgoXGxokJL7hP1tpi751ik8SGSmB/0csExSA4NjjN/ldtNimVVc0Z7U23tVhMPpHLC3TEIK
	80MAt1IULsTCjM/nxtGBq0eZh7CgsvBWxLrebv1UDJq/v0WTytVe4v02VuhSfhQpB9q5cwEI5qW
	tRMEc=
X-Received: by 2002:a17:90b:442c:b0:3b9:c876:eb2a with SMTP id 98e67ed59e1d1-3bbbb4b918amr10369051a91.23.1798444310854;
        Sun, 27 Dec 2026 23:51:50 -0800 (PST)
X-Received: by 2002:a17:90b:442c:b0:3b9:c876:eb2a with SMTP id 98e67ed59e1d1-3bbbb4b918amr10369031a91.23.1798444310289;
        Sun, 27 Dec 2026 23:51:50 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm45426172a91.10.2026.12.27.23.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:51:49 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: [PATCH v2 4/4] firmware: arm: scmi: smc: Use scmi_chan_lock for shmem_lock
Date: Mon, 28 Dec 2026 15:51:16 +0800
Message-ID: <20261228075119.171128-5-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
References: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 2sCeLurFh8csOnmB4Dpmya3clP27wUo0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX6B0XcQ9obdnA
 zGMdBQDA2VWFXPlBsDsr8FvouCpFqzOkoXO45pj7oTtcSEx8UcmX9rhN5KM1fQccyuObb4KXoa5
 /w/Lm4rbnjNj3eETl1a5IRPqmsr0CL4=
X-Proofpoint-GUID: 2sCeLurFh8csOnmB4Dpmya3clP27wUo0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX2J+oRJ4HVGi6
 SqAP43XXdbt0PwMH9L6mKB502vRpXxYYyyeZHSpxbibiyiRO/l2UE07+qzT/7MTR/cT1W4pUh59
 8HBIQvkZunxvriRWbQst5JKNfPrty3mUDAPDUb/Er2CnbzXj6K1cFLfUkrY1sS4sGenjZ7rS2xo
 MhQaCImSTZeQGwYO8mEpk2/7KIf5crUspGCAz0Ha6Xxz4fBlSgqoRX4Du+lWfi3Nb6oBryUmWcT
 Z7JWz2wIMwHVjnnh3vFR5PfSz4CBfRNN7V2x5bXd5MYjJPAN4dAf72smNFCJLWh9qvBSPodWC/y
 ontbVP6wF4s47ovsMGavSOUVp+0eqkR4d44kO5C4AudT38P2Lv+WMbZdi8HEi0/p46mgIQ5NfIy
 dLBHc0RjAmkr7DfCekZvamgXNqxoUi2cey2IJWBKiKf9Wiz8AXCI5cYUn89hBT5akBy1RAunei4
 qHhc71O8gAIiz2ItY5A==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b321517 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=YccdeCJnp0bmUSdYwnAA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280030

When the SMC transport is not built for atomic mode, shmem_lock is taken
in smc_send_message() and released in smc_mark_txdone(). SCMI Raw mode
calls .mark_txdone() from its deferred worker, scmi_xfer_raw_worker(),
so the mutex is released by a task that does not own it. On PREEMPT_RT
a second Raw message written by the same task before the worker has
released the lock then blocks on that rtmutex for good, as shown for the
mailbox transport earlier in this series.

The lock cannot be dropped earlier: the reply has not been read from
the shared memory when .send_message() returns. In Raw mode it is read
by that same worker when completion is signalled by the return of the
SMC/HVC call, or by the a2p interrupt handler when that optional
interrupt is used.

Fix this by using struct scmi_chan_lock for shmem_lock, as done for the
mailbox transport. The atomic mode, which uses the inflight flag, is not
affected.

Found by code inspection; not tested on SMC hardware.

Fixes: 3c3d818a9317 ("firmware: arm_scmi: Add core raw transmission support")
Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/transports/smc.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/firmware/arm/scmi/transports/smc.c b/drivers/firmware/arm/scmi/transports/smc.c
index d8cc87e77738..0c0319fd4d20 100644
--- a/drivers/firmware/arm/scmi/transports/smc.c
+++ b/drivers/firmware/arm/scmi/transports/smc.c
@@ -63,7 +63,7 @@ struct scmi_smc {
 	struct scmi_shared_mem __iomem *shmem;
 	struct scmi_shmem_io_ops *io_ops;
 	/* Protect access to shmem area */
-	struct mutex shmem_lock;
+	struct scmi_chan_lock shmem_lock;
 #define INFLIGHT_NONE	MSG_TOKEN_MAX
 	atomic_t inflight;
 	unsigned long func_id;
@@ -105,7 +105,7 @@ static inline void smc_channel_lock_init(struct scmi_smc *scmi_info)
 	if (IS_ENABLED(CONFIG_ARM_SCMI_TRANSPORT_SMC_ATOMIC_ENABLE))
 		atomic_set(&scmi_info->inflight, INFLIGHT_NONE);
 	else
-		mutex_init(&scmi_info->shmem_lock);
+		scmi_chan_lock_init(&scmi_info->shmem_lock);
 }
 
 static bool smc_xfer_inflight(struct scmi_xfer *xfer, atomic_t *inflight)
@@ -124,7 +124,7 @@ smc_channel_lock_acquire(struct scmi_smc *scmi_info,
 	if (IS_ENABLED(CONFIG_ARM_SCMI_TRANSPORT_SMC_ATOMIC_ENABLE))
 		spin_until_cond(smc_xfer_inflight(xfer, &scmi_info->inflight));
 	else
-		mutex_lock(&scmi_info->shmem_lock);
+		scmi_chan_lock(&scmi_info->shmem_lock);
 }
 
 static inline void smc_channel_lock_release(struct scmi_smc *scmi_info)
@@ -132,7 +132,7 @@ static inline void smc_channel_lock_release(struct scmi_smc *scmi_info)
 	if (IS_ENABLED(CONFIG_ARM_SCMI_TRANSPORT_SMC_ATOMIC_ENABLE))
 		atomic_set(&scmi_info->inflight, INFLIGHT_NONE);
 	else
-		mutex_unlock(&scmi_info->shmem_lock);
+		scmi_chan_unlock(&scmi_info->shmem_lock);
 }
 
 static int smc_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
-- 
2.43.0

