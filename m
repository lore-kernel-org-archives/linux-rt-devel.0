Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444308;
	b=4Ffzui/9unZFd2/ckT/OmCssWYs7+pji+E0gP1QyPQOSWIMZsuUv7EJpN9hKgdcNDMmX
	 QVxtmBzxzoCmkaOSVE8jIrt0M/njK9JvcDsPs/qcROFvZyAXmTcPnyGGMOBv7N5DyFOR2
	 RRzm7kWxGR4GPZ51TUlH0zrb1YdN+8fOAu7LjMeeZWzIt2t+ag8CJneLEDDveqCbmHCys
	 NyIECL3SU/Kqa2HJIlvlHOziTE4mI7l05Y5a0/m39h79+4VyjlHTLBGrpM/FlTDKl8q7I
	 tUZxnO9sRVJJkrETkIxwOwSrBTaYg2FyyXsF4HIndl8FtSC2H9yk7pM/hgWHO56gcCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LpWM7AcIjyRoQcLYnaUjkkC6UZTi420Av6CuJlKRHv8=;
	b=pPCG5Q0jB2VY3f9eCtpcrY/c01pWvkkSyP+6ewfUKK664q/ezJMuiim7JgLM9Qz2weYy
	 LFEcSj5Ild6Y40YlyB3blE1mLszs+FSkz69hkraTKftUY0/ajnrpxjpofV7I98UWCDyTj
	 ywOYq9Znlh4Cmj8sWnsLbATquu1hSlkvqraxMzEm9HwIOJ4VSTFwtC6yw/gCXOKf6fId/
	 /VpqS3rTrK/tvukuXd4vG2lo2pxbMuIgWS944TI1pCoiicBeBQ6SjR5lX3pygnXVxwM4s
	 ++HWoz123JsjPKLrH6DZr1TCfX6aw5DsKa1WHMwzDeLQpQdk9zrDZNO8cDKyKpPUG3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1pivle4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AAuLDDiN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C53606A686
	for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 07:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1C53606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1pivle4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AAuLDDiN
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pODb3597103
	for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 07:51:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=LpWM7AcIjyR
	oQcLYnaUjkkC6UZTi420Av6CuJlKRHv8=; b=P1pivle46tzjLh32sa74GJxNrmn
	TaHkfaO+3xovluWqhKOeZ15WyOe60GKUahKDH91SpqL0FHkf7m0evGRFYdgupHTz
	lM67/JEa/rr4D+Zu4Ao/6s0jug9ACWnIHdL0jXJJD9fuHRseFoxzsZbcs5HMJc+3
	HaFXc0RgY+spHV2ABR3/GS5uWaiWIdgwmYiSx0lvWenziLP8CMdfdtPmRvVqpii2
	o/12hNNbox9PfvpG1qFOkwM1e+z0OjyStz51awQYBNOqeJ9qN7PM2YKTvdsso/RF
	dfkS7mB+wN3kMyN5xZgZ+VVeV1w1y/Vk2N64ZcL7RU7FEu8rxWfaQyrBWGw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k6cgxu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 07:51:46 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso4563040a91.0
        for <linux-rt-devel@lists.linux.dev>; Sun, 27 Dec 2026 23:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798444306; x=1799049106; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LpWM7AcIjyRoQcLYnaUjkkC6UZTi420Av6CuJlKRHv8=;
        b=AAuLDDiNLH3l6Y5kgDTxa2u71X4H7+sooAggX6dys7PC16jXK1C55Q4UprzUYtw4Zt
         7Moa/zIGuAiTFMmormtUWF0mgsZi+lU9Ev1w/kizPKa4s9BtUIK3so0j+qarmBU5QsvA
         mZYvgYI8OAFQAR66qOt31jigA5y/3eiRATOIIRlnOIDzYPcBkF9tz7QKs/aEL9CxsAtO
         LQbmacF21Oj5s7ghS63HO9zEAMr9NoWZ5/5m0yEcz4pPB7Xxc0y6Hcq3ConUBPUQ12uK
         n6TKSww4D0oiy6waLBiOdcnvcZUlHbOFrb4Ibdfv2oKHJMiCtajCrPV/l/RG+isVMpPG
         oJeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444306; x=1799049106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LpWM7AcIjyRoQcLYnaUjkkC6UZTi420Av6CuJlKRHv8=;
        b=TeoDs9EzLcpNs+C6R5caA7KcU0A8/I3KqCWwrAycVItGoNOwMJAByf6iQ2NTwIsibN
         I1S0wxhNLjEahPpX1UtF1pCWYtsplwcgErD+Ws4xuRNTldIDBu/8eG/6tPnk6A70A3W7
         Ar6sUcvuaG/QDFZll2X+VfJy5nUmuWHqCcejdymFusFqhuF3Rn6XhEqCxLnoN6XChCAB
         GNRJCIfC7Dfhff4IViyOYYRKSydLEf9cL/Iw4KbVvA6KYTz/0E5kq3jyBs2RIXKYxulF
         jyWtg+ioVpNoAO+viUNgOMRhHXYkul+mZX8dGNNyeKxRZ58ZtMmry0mR7NhTB532FWWF
         qjYg==
X-Forwarded-Encrypted: i=1; AL+hErFcfbs/ZL5J2YS4MBiaWoHIjgoreCBV3Lae7O2iin7GCnaK+ZHv+RRsN1EqgiDw9h3xY6zaG9Ok7jt6XSJYBA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGdz64yNgK477FAYM0lqubyTzHyV0SekbEh8sXYNGAdh27bShJf
	/mdNtuIZXlgerLaBsb6PVkOKevvwyDIM89AATF8uIcpqFyZShcxL9+6IU5B3abjyut1MM6PwL/G
	afCZ3+8tU1lwtfZtKVJhkr7H6hUKwatbh+3ewUphqDxzBBJjnSntA+oWAl1ZTSBGWjUgFrw==
X-Gm-Gg: AZFdTZfj28vUjxvgJaCMzVF441yF8v2nmtdwqmaZ6J7uQygrmXASHIp6XavXTbnazWf
	niJ1VHhFZTUGgFUcZx1d1SjQxYHe9zo0pHPSXBjqO3+peqaI9WABiHBoL+AchOUMB/b3pZ/78jJ
	SHoEg1ztDWxZ2D8n5prLD61+8OipcdI9kRiMPc7yHHCc78WtDJwSl6emNrXnR4dAp91fgugngWp
	BEp0DZcJTY8SGmeYQIQmPjc0fpSa2h9gHGbV0/SUhiJwfzo1HKZTvRWmQfujLnK9K/eUxUauTyn
	R5MbKMrG2YiQchzCWZPVl3RWBLRQm4+XFYFAF24AV+4Cw2JL8yUSJJaNbK3BOZYXXL+v38Qz809
	eRuu89yAHXID4YSTLOnti49VCIj3+fKZJefniZcmQvAm8sRHrSqLK+tiA1fDrUh6XV4fJ63qO8w
	tUsLs=
X-Received: by 2002:a17:90b:17ca:b0:3b9:53f8:d4d1 with SMTP id 98e67ed59e1d1-3bbbb491063mr14760921a91.40.1798444305704;
        Sun, 27 Dec 2026 23:51:45 -0800 (PST)
X-Received: by 2002:a17:90b:17ca:b0:3b9:53f8:d4d1 with SMTP id 98e67ed59e1d1-3bbbb491063mr14760900a91.40.1798444305212;
        Sun, 27 Dec 2026 23:51:45 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm45426172a91.10.2026.12.27.23.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:51:44 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: [PATCH v2 3/4] firmware: arm: scmi: optee: Use scmi_chan_lock for the channel lock
Date: Mon, 28 Dec 2026 15:51:15 +0800
Message-ID: <20261228075119.171128-4-xin.liu@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: qH2NPlDeL4PfNqB9DBs_5acCIbM2cNke
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfXwsp3xqUCIppv
 IJ9lw//R+ELRCFreeGR82YO36FjifMXjbBIQpL0eSzPehx8jVJRXnMHJX3G8DW9J6z7NiHQdSWj
 pOQgceTMjmyX6cTbyRFY/GhMKoRG1HI=
X-Proofpoint-GUID: qH2NPlDeL4PfNqB9DBs_5acCIbM2cNke
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX88tKJPtu/3M6
 FPPPlnsuEmuAwDtg818guZTTXXlHVC05WU3VwU16XXWAoaopbg7Io7cSCqPq/eP6llzzvGkXW/Q
 VqbPKUVjOV1o7ahNu3feum+e4WElB/vtkJMTsise27IbANJpzmfZIeAJqFgU6aIuGfNXxW5FePC
 C6hRxuSvtEJ8Ws062TP2vGuiCgfAf2Th8ZCy+z7qPFha2Yu/6rIEweJcK0k7xGl4L9ArFz7n2fo
 SeNkAIqHL6YLeIwG/w+bXODtaY3nwAGasheKeN8bRB5stx2oGMFWSYJsodc4R46An+5/PNh0UPc
 3ENUL9cne+InjmvOmez7gDyc04mxrkOOWIdenoV3D2YGM2c+U+aamL9P/2x/XOcqWUuh5vG27dn
 yg7t/ND2MHUe2nRnuUfgBjBfZRkhkLso9iTbRcl9tdAXhEgq5e5FNmaq4ZPm4o5pgFsBNC6MbuU
 dwa5lptjot+lUpcxOQQ==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b321512 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=WniqMUz2O7rHeUJTV78A:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280030

The channel lock mu is taken in scmi_optee_send_message() and released
in scmi_optee_mark_txdone(). SCMI Raw mode calls .mark_txdone() from its
deferred worker, scmi_xfer_raw_worker(), so the mutex is released by a
task that does not own it. On PREEMPT_RT a second Raw message written
by the same task before the worker has released the lock then blocks on
that rtmutex for good, as shown for the mailbox transport in the
previous patch.

The lock cannot be dropped earlier: although OP-TEE has completed the
command when .send_message() returns, in Raw mode the reply is read
from the shared memory by that same worker.

Fix this by using struct scmi_chan_lock for the channel lock, as done
for the mailbox transport.

Found by code inspection; not tested on OP-TEE hardware.

Fixes: 3c3d818a9317 ("firmware: arm_scmi: Add core raw transmission support")
Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---
 drivers/firmware/arm/scmi/transports/optee.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/arm/scmi/transports/optee.c b/drivers/firmware/arm/scmi/transports/optee.c
index c4e9f4a8242a..9d6f38f43ba0 100644
--- a/drivers/firmware/arm/scmi/transports/optee.c
+++ b/drivers/firmware/arm/scmi/transports/optee.c
@@ -106,7 +106,7 @@ enum scmi_optee_pta_cmd {
  * @tee_session: TEE session identifier
  * @caps: OP-TEE SCMI channel capabilities
  * @rx_len: Response size
- * @mu: Mutex protection on channel access
+ * @mu: Lock protecting channel access
  * @cinfo: SCMI channel information
  * @req: union for SCMI interface
  * @req.shmem: Virtual base address of the shared memory
@@ -121,7 +121,7 @@ struct scmi_optee_channel {
 	u32 tee_session;
 	u32 caps;
 	u32 rx_len;
-	struct mutex mu;
+	struct scmi_chan_lock mu;
 	struct scmi_chan_info *cinfo;
 	union {
 		struct scmi_shared_mem __iomem *shmem;
@@ -395,7 +395,7 @@ static int scmi_optee_chan_setup(struct scmi_chan_info *cinfo, struct device *de
 	cinfo->transport_info = channel;
 	channel->cinfo = cinfo;
 	channel->channel_id = channel_id;
-	mutex_init(&channel->mu);
+	scmi_chan_lock_init(&channel->mu);
 
 	ret = setup_shmem(dev, cinfo, channel);
 	if (ret)
@@ -466,7 +466,7 @@ static int scmi_optee_send_message(struct scmi_chan_info *cinfo,
 	struct scmi_optee_channel *channel = cinfo->transport_info;
 	int ret;
 
-	mutex_lock(&channel->mu);
+	scmi_chan_lock(&channel->mu);
 
 	if (channel->tee_shm) {
 		core->msg->tx_prepare(channel->req.msg, xfer);
@@ -479,7 +479,7 @@ static int scmi_optee_send_message(struct scmi_chan_info *cinfo,
 	}
 
 	if (ret)
-		mutex_unlock(&channel->mu);
+		scmi_chan_unlock(&channel->mu);
 
 	return ret;
 }
@@ -502,7 +502,7 @@ static void scmi_optee_mark_txdone(struct scmi_chan_info *cinfo, int ret,
 {
 	struct scmi_optee_channel *channel = cinfo->transport_info;
 
-	mutex_unlock(&channel->mu);
+	scmi_chan_unlock(&channel->mu);
 }
 
 static const struct scmi_transport_ops scmi_optee_ops = {
-- 
2.43.0

