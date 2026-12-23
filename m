Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037065;
	b=fBN6Jc1OSfC1uUZnS+ubPPf+V13zbtB2CJlQnWaOBU3IOJsgiRnqyxP6TWs5JZjUP+VK
	 iB97ycVP6EjyBD+2FQSoLRFdE9jtgYUsNHOSO2EYoNxBSQuXrqqWSEvW6Iox51yrD+uhs
	 fxmPeA7yk2dK799Gu2aCDT8kKB4OXqWY1N9qmlez2XuakQzzfxDqFUJwyQ0rNjKXsw/UD
	 NARM5a9LyjsBSOUdRT4Egb6BifLtpD6P2+7/sl5wT/b16EXCkdwCIMIhQPIl8KrWQIHH5
	 GGDFqeubKaUxqekrvdMVhY6xMvkOLJ83yuc5FVUQit00jrdEvAV+IKrctmk/9zDN6mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037065;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/s2TgxFUxAV9WuQx6X44OwdIdm8VhIAMZRAWVlJNUBo=;
	b=o0C+uqEhesUP3klaQYPQbhW+fgVFtH7ABZsh6Erkk3KsKVd6ZRfxyXH+tICDFV73XZOn
	 vm4sq9UVtd8L//HPZ1L26Uk6CvzI0+kh70PaJ2gwjwjEGgPOCnjS2CLiqX0ctS6vip6ui
	 3Va52PDNFJvfIfh8TVYRG+nc6OHJWIh5kkp+7qJMeOh76rakfV3CPCLVso7RypB5mAbVd
	 GkleySA7hh6CHJZfbrSR1n8uWcMRsTmYXBaAAkqHj6azkTKMeid8EDbBUG+YsjIo3C8/y
	 kjB3wqRmr4JHVRxS1pelStWGVA0XKkK8cZOqAP+5V3GtNRVR18ush8wmWwCuGTHkeFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyK4Fgjl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4854606A686;
	Wed, 23 Dec 2026 14:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyK4Fgjl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 057271F000DD;
	Wed, 23 Dec 2026 14:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037065;
	bh=/s2TgxFUxAV9WuQx6X44OwdIdm8VhIAMZRAWVlJNUBo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hyK4FgjlvMjW8buzyG3Ipj3KWvoTCO13hmM86dQ1FTxLYtNSWwh+xl43Ei+/g93Yw
	 3gukYrd/kLAN+m3eoO0qns+exZALkiMQGjTAgxFfDENFQKaJ92n9erR+HtIbqCIfxh
	 ciyDVOxGXfC707/Ezuyh2IPq9uqj16Gvm+7ka7eQInTTxF8WfvK6zLcVXU5Yla2Ki2
	 3PK96QiVv5ZxrYfhrJZFTkuO/PZcV93TQHe91hPjwMdytjPDDIxTGfAN4hovCey9j2
	 YpdEmmbipQU7Y7/NUNGq6NFbqxZ0vNJhz+5bzdEn9aqbRhWecdngq1CZbhQ2FVogJ2
	 +LiivBg8IksGA==
Message-ID: <sashiko-outbox-286303@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 08/16] net: ipa: add support for IPA v2.x commands
 and table init
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261222-qcom-ipa2-support-v4-8-ac7b6601260d@mainlining.org>
References: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
 <20261222-qcom-ipa2-support-v4-8-ac7b6601260d@mainlining.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 14:44:24 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] net: ipa: ipa_server_bye() conflates cleared modem_sq with QRTR
  node 0
- [High] net: ipa: v2.x QMI server exposes OOB decode and alloc churn to
  local users
- [Medium] net: ipa: timed-out pipeline-clear tag races with
  reinit_completion()
- [Medium] net: ipa: clean modem stop skips pipeline clear across all
  IPA versions
- [Medium] net: ipa: TOCTOU race lets stale QMI filter rules install
  after SSR table reset
- [Medium] net: ipa: cross-workqueue race in ipa_server_bye() wipes
  restarted modem_sq
- [Medium] net: ipa: ipa_table_reset() reloads stale UL rules and undoes
  SSR reset
- [Medium] net: ipa: ipa_table_install_filter_rules() marks unknown
  ip_type installed
- [Medium] net: ipa: ipa_server_filter_notif() reports flat request
  index
- [Medium] net: ipa: permanent DMA leak in
  ipa_table_install_filter_rules()
- [Medium] net: ipa: hardcoded modem route index 2 in
  ipa_table_install_filter_rules()
- [Medium] net: ipa: synchronous qmi_txn_wait() in
  ipa_server_filter_notif() blocks wq
- [Medium] net: ipa: ipa_trans_free() on unused cmd trans races NAPI and
  wedges ring
- [Low] net: ipa: reaches into private struct qmi_handle sock_lock and
  sq fields
- [Low] net: ipa: excessive stack usage in filter-rule QMI handlers
--

commit 3f570ca052b8a506299184cbc834e74a63233770
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add support for IPA v2.x commands and table init

This commit adds IPA v2.x 32-bit immediate command and filter/route table
support, QMI handling for v2.x modem filter-rule installation and system
header table setup, command-channel mutex serialization, and a timeout in
ipa_cmd_pipeline_clear_wait().

> diff --git a/drivers/net/ipa/ipa_cmd.c b/drivers/net/ipa/ipa_cmd.c
> index 920676953acfc..e6b11aa9fff1c 100644
> --- a/drivers/net/ipa/ipa_cmd.c
> +++ b/drivers/net/ipa/ipa_cmd.c

[ ... ]

> @@ -616,7 +708,10 @@ u32 ipa_cmd_pipeline_clear_count(void)
> =20
>  void ipa_cmd_pipeline_clear_wait(struct ipa *ipa)
>  {
> -	wait_for_completion(&ipa->completion);
> +	unsigned long timeout =3D msecs_to_jiffies(1000);
> +
> +	if (!wait_for_completion_timeout(&ipa->completion, timeout))
> +		dev_err(ipa->dev, "%s timed out\n", __func__);
>  }

[Severity: Medium]
Can a delayed tagged status packet from a timed-out pipeline clear race with
reinit_completion() on a later crash SSR?

SSR1 (process)                    AP_LAN_RX (NAPI/poll)
ipa_cmd_pipeline_clear_add()
  reinit_completion(&ipa->completion)
ipa_cmd_pipeline_clear_wait()
  times out after 1000 ms
... next crash SSR (SSR2) ...
ipa_cmd_pipeline_clear_add()
  reinit_completion(&ipa->completion)
                                  ipa_endpoint_status_tag_valid()
                                    complete(&ipa->completion)  <-- stale t=
ag
ipa_cmd_pipeline_clear_wait()
  returns immediately

After a timeout here (or in ipa_trans_commit_wait()), the tagged packet
(always encoded with tag 0) can remain in flight on AP_LAN_RX.
reinit_completion() does an unlocked store to done that data-races with a
concurrent complete(), and a stale completion arriving right after it wakes
the next wait prematurely so ipa_modem_crashed() unpauses modem endpoints a=
nd
zeroes modem memory before the new pipeline clear finishes.

> diff --git a/drivers/net/ipa/ipa_endpoint.c b/drivers/net/ipa/ipa_endpoin=
t.c
> index a57a5d1ac7b0d..dea536ccc9533 100644
> --- a/drivers/net/ipa/ipa_endpoint.c
> +++ b/drivers/net/ipa/ipa_endpoint.c
> @@ -596,23 +596,39 @@ void ipa_endpoint_modem_pause_all(struct ipa *ipa, =
bool enable)
>  	}
>  }
> =20
> -/* Reset all modem endpoints to use the default exception endpoint */
> -int ipa_endpoint_modem_exception_reset_all(struct ipa *ipa)
> +/* Reset all modem endpoints to use the default exception endpoint.  The
> + * pipeline-clear confirmation is a status packet that travels through t=
he
> + * modem-side pipeline; on a clean modem stop that pipeline is being torn
> + * down and the confirmation can never arrive, so wait_clear is false and
> + * the pipeline clear is not issued at all: issuing it would arm the
> + * completion, and a stray tag from this stop could then complete a later
> + * SSR's wait prematurely.
> + */
> +int ipa_endpoint_modem_exception_reset_all(struct ipa *ipa, bool wait_cl=
ear)

[ ... ]

> -	ipa_cmd_pipeline_clear_add(trans);
> +	if (wait_clear)
> +		ipa_cmd_pipeline_clear_add(trans);
> =20
>  	ret =3D ipa_trans_commit_wait(trans);
>  	if (ret)
> -		return ret;
> +		goto out_unlock;
> =20
> -	ipa_cmd_pipeline_clear_wait(ipa);
> +	if (wait_clear)
> +		ipa_cmd_pipeline_clear_wait(ipa);

[Severity: Medium]
Should a clean modem stop skip the pipeline clear on all IPA versions?

ipa_modem_crashed() passes notify_data->crashed as wait_clear for every IPA
version (v3.1+ as well as v2.x), and the preceding ENDP_STATUS writes pass
clear_full =3D false.  That removes the full pipeline drain barrier before
unpausing modem endpoints, stopping the modem netdev, and zeroing modem
memory on clean stops.

The comments here and in ipa_modem_crashed() also state that the confirmati=
on
travels through the modem-side pipeline, whereas ipa_cmd_pipeline_clear_add=
()
sends the tagged packet from IPA_ENDPOINT_AP_COMMAND_TX directly to
IPA_ENDPOINT_AP_LAN_RX, and this behavioral change is not mentioned in the
commit message.

> diff --git a/drivers/net/ipa/ipa_modem.c b/drivers/net/ipa/ipa_modem.c
> index 7c92ed8c12994..fc4c872b630ef 100644
> --- a/drivers/net/ipa/ipa_modem.c
> +++ b/drivers/net/ipa/ipa_modem.c

[ ... ]

> @@ -409,12 +410,23 @@ int ipa_modem_stop(struct ipa *ipa)
>  	return 0;
>  }
> =20
> -/* Treat a "clean" modem stop the same as a crash */
> -static void ipa_modem_crashed(struct ipa *ipa)
> +/* Handle the modem going away: a clean stop is treated like a crash,
> + * except that the pipeline clear is not issued, since the modem-side
> + * pipeline is being torn down and the confirmation can never arrive.
> + */
> +static void ipa_modem_crashed(struct ipa *ipa, bool crashed)
>  {
>  	struct device *dev =3D ipa->dev;
>  	int ret;
> =20
> +	/* The modem is going away: forget its QMI address before the table
> +	 * reset, so that in-flight or delayed filter-rule requests from the
> +	 * dying modem are rejected (they would otherwise republish its rules
> +	 * after ipa_table_reset()).  The next boot's service announcement
> +	 * repopulates it.
> +	 */
> +	ipa_qmi_modem_clear(ipa);

[Severity: Medium]
Can an in-flight QMI filter-rule request still install stale rules after
ipa_table_reset() finishes?

SSR notifier                      QMI server wq
ipa_modem_crashed()               ipa_server_install_filter_rule()
                                    ipa_qmi_modem_sq_get()  (valid)
  ipa_qmi_modem_clear()
  ipa_table_reset()
    lock(&ipa->cmd_lock)
    ... resets tables ...
    unlock(&ipa->cmd_lock)
                                    ipa_table_install_filter_rules()
                                      pm_runtime_get_sync()
                                      lock(&ipa->cmd_lock)
                                      ... installs stale rules  <-- undoes =
reset

ipa_server_install_filter_rule() drops modem_sq_lock before calling
ipa_table_install_filter_rules(), which sleeps in pm_runtime_get_sync() and
acquires ipa->cmd_lock without re-checking that the modem address is still
valid.  Re-checking modem_sq after taking ipa->cmd_lock closes this TOCTOU
window.

> diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
> index d771f3a71f94f..3831209709934 100644
> --- a/drivers/net/ipa/ipa_qmi.c
> +++ b/drivers/net/ipa/ipa_qmi.c

[ ... ]

> +static bool ipa_qmi_modem_sq_get(struct ipa_qmi *ipa_qmi,
> +				 struct sockaddr_qrtr *sq)
> +{
> +	u32 local_node;
> +
> +	mutex_lock(&ipa_qmi->modem_sq_lock);
> +	*sq =3D ipa_qmi->modem_sq;
> +	mutex_unlock(&ipa_qmi->modem_sq_lock);
> +
> +	/* The framework updates the client handle's bound address under
> +	 * sock_lock (e.g. on ENETRESET), so read sq_node under that lock.
> +	 */
> +	mutex_lock(&ipa_qmi->client_handle.sock_lock);
> +	local_node =3D ipa_qmi->client_handle.sq.sq_node;
> +	mutex_unlock(&ipa_qmi->client_handle.sock_lock);
> +
> +	return sq->sq_family =3D=3D AF_QIPCRTR && sq->sq_port &&
> +	       sq->sq_node !=3D local_node;
> +}

[Severity: Low]
Should this driver lock qmi_handle.sock_lock and read qmi_handle.sq.sq_node
directly (here and in ipa_client_new_server())?

Both fields are private to drivers/soc/qcom/qmi_interface.c and no other QMI
consumer touches them; reaching into them couples the driver to QMI core
locking and risks lock-ordering inversions if QMI internals change.  Exposi=
ng
a helper from the QMI core would avoid touching internal fields.

[ ... ]

> +	mutex_lock(&ipa_qmi->modem_sq_lock);
> +	/* QRTR broadcasts BYE when any remote node goes away; only the
> +	 * modem's own BYE may touch this state.  sq_node =3D=3D 0 means the
> +	 * address was already cleared (e.g. by the SSR path), in which
> +	 * case the matching BYE still needs to reset the handshake flags.
> +	 */
> +	if (ipa_qmi->modem_sq.sq_node =3D=3D node ||
> +	    ipa_qmi->modem_sq.sq_node =3D=3D 0) {
> +		/* The modem client and server go away at the same time */
> +		memset(&ipa_qmi->modem_sq, 0, sizeof(ipa_qmi->modem_sq));
> +
> +		/* initial_boot doesn't change when modem reboots */
> +		/* uc_ready doesn't change when modem reboots */
> +		ipa_qmi->modem_ready =3D false;
> +		ipa_qmi->indication_requested =3D false;
> +		ipa_qmi->indication_sent =3D false;
> +	}
> +	mutex_unlock(&ipa_qmi->modem_sq_lock);

[Severity: High]
Does checking ipa_qmi->modem_sq.sq_node =3D=3D 0 conflate a cleared modem_s=
q with
a live modem on QRTR node 0?

On Qualcomm SoCs the modem commonly uses QRTR node 0 (while AP qrtr_local_n=
id
defaults to 1), and ipa_qmi_modem_sq_get() treats node 0 as valid.  When the
modem is on node 0, any QRTR_TYPE_BYE from an unrelated remoteproc (or from=
 an
unprivileged local AF_QIPCRTR socket sending QRTR_TYPE_BYE to QRTR_PORT_CTR=
L)
matches sq_node =3D=3D 0, zeroes modem_sq, and resets the handshake flags, =
causing
every later IPA_QMI_INSTALL_FILTER_RULE request to be dropped until the mod=
em
reboots.  Checking sq_family !=3D AF_QIPCRTR (or !sq_port) avoids conflating
node 0 with cleared state.

[ ... ]

> +	count =3D min_t(u32, req->filter_spec_list_len, IPA_QMI_MAX_FILTERS);
> +	notif.source_pipe_index =3D source_pipe;
> +	notif.install_status =3D QMI_RESULT_SUCCESS_V01;
> +	notif.filter_index_list_len =3D ndone;
> +	for (i =3D 0; i < count; i++) {
> +		if (!(installed & BIT_ULL(i)))
> +			continue;
> +		notif.filter_index_list[h].filter_handle =3D h + 1;
> +		notif.filter_index_list[h].filter_index =3D i;
> +		h++;
> +	}

[Severity: Medium]
Should filter_index be the 0-based hardware rule index within each IP family
rather than the flat index i in req->filter_spec_list[]?

ipa_table_install_filter_rules() packs accepted IPv4 and IPv6 rules separat=
ely
starting at index 0 in modem_flt_rule_virt[0] and modem_flt_rule_virt[1],
skipping rejected specs.  Whenever a request skips a spec or mixes IPv4 and
IPv6 rules, i no longer matches the rule's hardware index, misaligning
modem-side rule tracking.

[ ... ]

> +	/* On success qmi_txn_wait() returns the number of decoded bytes */
> +	ret =3D qmi_txn_wait(&txn, msecs_to_jiffies(1000));

[Severity: Medium]
Can sleeping in qmi_txn_wait() here block server_handle.wq for up to 1000 m=
s?

ipa_server_install_filter_rule() calls ipa_server_filter_notif() synchronou=
sly
on server_handle.wq, which is a single-threaded ordered workqueue servicing
all incoming QMI server requests and QRTR_TYPE_BYE.  If the modem crashes
before replying, server_handle.wq stalls for the full timeout while
QRTR_TYPE_BYE sits unread, stalling other requests and letting a fast modem
restart process NEW_SERVER on client_handle.wq before the delayed
ipa_server_bye() wipes the new boot's state.  Deferring the notification to=
 a
separate work item (cancelled in ipa_qmi_teardown() before releasing
client_handle) avoids blocking server_handle.wq.

[ ... ]

> +static void ipa_server_install_filter_rule(struct qmi_handle *qmi,
> +					   struct sockaddr_qrtr *sq,
> +					   struct qmi_txn *txn,
> +					   const void *decoded)
> +{
> +	struct ipa_qmi *ipa_qmi =3D container_of(qmi, struct ipa_qmi, server_ha=
ndle);
> +	struct ipa *ipa =3D container_of(ipa_qmi, struct ipa, qmi);
> +	const struct ipa_install_fltr_rule_req *req =3D decoded;
> +	struct sockaddr_qrtr modem_sq;
> +	struct ipa_install_fltr_rule_rsp rsp =3D { };

[Severity: Low]
Does allocating rsp here and notif in ipa_server_filter_notif() on the stack
push the combined frame over CONFIG_FRAME_WARN?

Both struct ipa_install_fltr_rule_rsp and struct ipa_fltr_installed_notif_r=
eq
are 524 bytes, and ipa_server_install_filter_rule() is the sole caller of
static ipa_server_filter_notif().  Inlining places both structs plus struct
qmi_txn and two struct sockaddr_qrtr locals in one frame (>1.1 KB), which c=
an
exceed the 1280-byte default on 32-bit ARM or under KASAN/lockdep.  Both
functions run in sleepable workqueue context and can allocate them with
kzalloc().

[ ... ]

> +static const struct qmi_msg_handler ipa_server_msg_handlers_v2[] =3D {

[ ... ]

> +	{
> +		.type		=3D QMI_REQUEST,
> +		.msg_id		=3D IPA_QMI_INSTALL_FILTER_RULE,
> +		.ei		=3D ipa_install_fltr_rule_req_ei,
> +		.decoded_size	=3D sizeof(struct ipa_install_fltr_rule_req),
> +		.fn		=3D ipa_server_install_filter_rule,
> +	},
> +	{
> +		.type		=3D QMI_REQUEST,
> +		.msg_id		=3D IPA_QMI_FILTER_INSTALLED_NOTIF,
> +		.ei		=3D ipa_fltr_installed_notif_req_ei,
> +		.decoded_size	=3D sizeof(struct ipa_fltr_installed_notif_req),
> +		.fn		=3D ipa_server_filter_installed,
> +	},
> +	{
> +		.type		=3D QMI_REQUEST,
> +		.msg_id		=3D IPA_QMI_CONFIG,
> +		.ei		=3D ipa_ignore_ei,
> +		.decoded_size	=3D 1,
> +		.fn		=3D ipa_server_config,
> +	},
> +	{ },
> +};

[Severity: High]
Can an unprivileged local AF_QIPCRTR socket trigger out-of-bounds reads in
qmi_decode() and 16 KB allocation churn on server_handle.wq before
ipa_server_install_filter_rule() checks the sender node?

Because ipa_server_ops has no .msg_handler, qmi_invoke_handler() allocates
sizeof(struct ipa_install_fltr_rule_req) (~13.6 KB, order-2) and calls
qmi_decode_message() before handler->fn() checks sq->sq_node.  qmi_decode()
does not verify that tlv_len fits in the remaining qmi->recv_buf, so a craf=
ted
IPA_QMI_INSTALL_FILTER_RULE packet with TLV 0x10 and count 64 can read up to
11,008 bytes past the 16 KB recv_buf, and minimal 7-byte packets force
repeated 16 KB allocations on the ordered workqueue.  In addition,
ipa_server_filter_installed() and ipa_server_config() do not validate
sq->sq_node at all.

[ ... ]

>  	ipa_qmi->modem_sq.sq_family =3D AF_QIPCRTR;
>  	ipa_qmi->modem_sq.sq_node =3D svc->node;
>  	ipa_qmi->modem_sq.sq_port =3D svc->port;
> =20
> +	/* Schedule under the lock: checking the flag and scheduling must
> +	 * be atomic with respect to ipa_qmi_teardown().
> +	 */
>  	schedule_work(&ipa_qmi->init_driver_work);
> =20
> +	mutex_unlock(&ipa_qmi->modem_sq_lock);
> +
>  	return 0;
>  }

[Severity: Medium]
Can a delayed QRTR_TYPE_BYE from the previous modem boot run on
server_handle.wq after ipa_client_new_server() and wipe the restarted modem=
's
state?

client_handle.wq                  server_handle.wq
                                  ipa_server_install_filter_rule()
                                    ... delayed (e.g. notif wait) ...
ipa_client_new_server()
  lock(&modem_sq_lock)
  modem_sq =3D <restarted modem>
  schedule_work(init_driver_work)
  unlock(&modem_sq_lock)
                                  ipa_server_bye(old_modem_node)
                                    lock(&modem_sq_lock)
                                    modem_sq.sq_node =3D=3D node
                                    memset(&modem_sq, 0, ...)  <-- wipes new
                                    modem_ready =3D false
                                    unlock(&modem_sq_lock)

Because the modem keeps the same QRTR node ID across SSR and the two handles
use separate workqueues, modem_sq_lock does not order an old BYE before a n=
ew
NEW_SERVER, causing ipa_client_init_driver_work() to abort and later filter
requests to be rejected.  During initial boot before NEW_SERVER arrives, the
sq_node =3D=3D 0 check in ipa_server_bye() also lets any unrelated node's B=
YE
clear indication_requested and stall ipa_qmi_ready().  Clearing modem_sq fr=
om
a .del_server callback on ipa_client_ops keeps its lifecycle ordered on
client_handle.wq.

> diff --git a/drivers/net/ipa/ipa_table.c b/drivers/net/ipa/ipa_table.c
> index bed0304d71ecd..6f7e2780fea4a 100644
> --- a/drivers/net/ipa/ipa_table.c
> +++ b/drivers/net/ipa/ipa_table.c

[ ... ]

> +	/* On IPA v2.x the reset above cleared the AP-owned default
> +	 * downlink and route entries, and setup_complete stays true
> +	 * across an SSR, so restore the defaults here; the modem
> +	 * reinstalls its own rules via QMI when it comes back.
> +	 */
> +	if (ipa->version <=3D IPA_VERSION_2_6L) {
> +		ret =3D ipa_v2_dl_setup(ipa);
> +		if (ret)
> +			dev_err(dev, "error %d restoring v2.x DL defaults\n",
> +				ret);
> +
> +		/* ipa_v2_dl_setup() only rewrote the DRAM shadow tables;
> +		 * reload them into hardware, or the modem TX pipe keeps
> +		 * pointing at the zero rule and downlink traffic is
> +		 * dropped until the modem reinstalls its rules via QMI.
> +		 * (The route tables are reloaded below.)
> +		 */
> +		if (ipa->filter_table_virt && ipa->filter_table_virt_v6) {
> +			trans =3D ipa_cmd_trans_alloc(ipa, 6);
> +			if (!trans) {
> +				dev_err(dev,
> +					"no transaction for v2.x filter restore\n");
> +				ret =3D -EBUSY;
> +			} else {
> +				ipa_table_init_add(trans, true, false);
> +				ipa_table_init_add(trans, true, true);
> +
> +				ret =3D ipa_trans_commit_wait(trans);
> +				if (ret)
> +					dev_err(dev,
> +						"error %d restoring v2.x filter table\n",
> +						ret);
> +			}
> +		}
> +
> +		ret =3D ipa_ap_route_setup(ipa);
> +		if (ret)
> +			dev_err(dev, "error %d restoring v2.x route defaults\n",
> +				ret);
> +	}

[Severity: Medium]
Does ipa_table_reset() reload stale modem uplink filter rules and undo the
SSR reset on IPA v2.x?

ipa_table_install_filter_rules() overwrites filter_table_virt[ul_slot] and
filter_table_virt_v6[ul_slot] with modem_flt_rule_addr[0..1], and this block
reloads both shadow tables without restoring ul_slot to ap_filter_rule_addr,
leaving the dying modem's uplink rules active across SSR.  In addition,
ipa_v2_dl_setup() and ipa_ap_route_setup() immediately overwrite the
just-reset dl_slot and modem route entries 0..modem_route_count - 1 with
active match-all rules before ipa_modem_crashed() finishes resetting except=
ion
endpoints, unpausing modem endpoints, and stopping the modem netdev.

[ ... ]

> +		installed_mask |=3D BIT_ULL(i);
> +		ip_type =3D spec->ip_type;
> +		if (ip_type =3D=3D IPA_QMI_IP_TYPE_V4)
> +			count[0]++;
> +		else if (ip_type =3D=3D IPA_QMI_IP_TYPE_V6)
> +			count[1]++;
> +	}
> +
> +	*installed =3D installed_mask;
> +
> +	if (!count[0] && !count[1]) {
> +		dev_warn(ipa->dev, "no installable filter rules\n");
> +		ret =3D 0;
> +		goto out_power_put;
> +	}

[Severity: Medium]
Does setting installed_mask |=3D BIT_ULL(i) before checking spec->ip_type
falsely report unrecognized ip_type specs as installed?

Specs whose ip_type is neither IPA_QMI_IP_TYPE_V4 nor IPA_QMI_IP_TYPE_V6 are
skipped when writing hardware rules, yet remain set in *installed.  If every
spec in a request has an unrecognized ip_type, this returns 0 early without
touching hardware while *installed is non-zero, causing
ipa_server_install_filter_rule() to reply QMI_RESULT_SUCCESS_V01 with
fabricated handles and send IPA_QMI_FILTER_INSTALLED_NOTIF.

[ ... ]

> +		/* Stock uses a plain header-table entry for the WAN route
> +		 * (hdr_offset into the system header table), not a header
> +		 * processing context; follow it.  Pipe 5 is the AP's WAN
> +		 * consumer (IPA_ENDPOINT_AP_MODEM_RX).
> +		 */
> +		ptr =3D ipa_rt_rule_write_match_all(wan_route_virt, 5);
> +		put_unaligned_le32(0, ptr);
> +		ipa->wan_route_rule_virt =3D wan_route_virt;
> +		ipa->wan_route_rule_addr =3D wan_route_addr;
> +	}
> +
> +	/* Uplink rule sets: the modem's rules plus a catch-all that keeps
> +	 * normal traffic on its original route table (entry 2).
> +	 */
> +	for (i =3D 0; i < 2; i++) {

[ ... ]

> +		ptr =3D ipa_flt_rule_write_match_all(ptr, 2);
> +		put_unaligned_le32(0, ptr);
> +	}

[Severity: Medium]
Should the uplink catch-all rule use ipa->modem_route_count instead of
hardcoded route table index 2?

On IPA v2.5 and v2.6L, modem_route_count is 7, so entries 0..6 belong to the
modem (ipa_table_init() initializes the AP default uplink rule to
ipa->modem_route_count).  Routing unmatched AP uplink packets through index=
 2
lets modem per-flow route writes or ipa_route_reset(ipa, true) overwrite or
clear it, misrouting or dropping unmatched uplink traffic.  Similarly,
ipa_rt_rule_write_match_all(wan_route_virt, 5) hardcodes pipe 5 instead of
using ipa->name_map[IPA_ENDPOINT_AP_MODEM_RX]->endpoint_id as
ipa_v2_dl_setup() does.

[ ... ]

> +	trans =3D ipa_cmd_trans_alloc(ipa, 8);
> +	if (!trans) {
> +		dev_err(ipa->dev, "no transaction for filter table update\n");
> +		ret =3D -EBUSY;
> +		goto err_free;
> +	}
> +
> +	ret =3D ipa_hdr_table_setup(ipa, trans);
> +	if (ret) {
> +		ipa_trans_free(trans);
> +		goto err_free;
> +	}

[Severity: Medium]
Can calling ipa_trans_free(trans) on an unused command transaction here race
with NAPI and wedge the AP command TX channel?

If an earlier command transaction T0 timed out in ipa_trans_commit_wait() a=
nd
is still pending in BAM/NAPI, and ipa_hdr_table_setup() returns -ENOMEM bef=
ore
adding any command, ipa_trans_free(trans) enters the !trans->used_count path
and performs unlocked non-atomic increments on
trans_info->{committed_id, pending_id, completed_id, polled_id}.  That
data-races with bam_channel_update() in NAPI softirq, skips retiring T0
(leaking its TRE credits), and points pending_id at the never-submitted slot
whose dma_done and cancelled flags remain false, wedging the command channel
until reset.  Allocating ipa->hdr_table_virt before ipa_cmd_trans_alloc()
avoids freeing an unused transaction.

[ ... ]

> +	ret =3D ipa_trans_commit_wait(trans);
> +	if (ret)
> +		goto out_power_put;
> +
> +	/* The header table arming command was delivered */
> +	ipa->hdr_table_armed =3D true;
> +
> +	/* Free the replaced rule buffers.  If the commit above had
> +	 * failed they are deliberately not freed (the hardware might
> +	 * still reference them); they leak rather than hand hardware a
> +	 * dangling pointer, and the next successful installation frees
> +	 * whatever stayed current.
> +	 */

[Severity: Medium]
Does jumping to out_power_put on commit failure permanently leak
old_virt[0..1] and dl_old_virt?

The struct ipa fields were already overwritten with the new allocations, so
the stack-local old_virt[0..1] and dl_old_virt hold the only references to
those coherent DMA buffers; neither a later successful installation nor
ipa_table_exit() can ever free them, contrary to the comment.  Keeping reti=
red
buffers on a deferred-free list in struct ipa (and reusing the static
dl_flt_rule_virt) avoids both hardware use-after-free and permanent DMA lea=
ks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qcom-ipa2-=
support-v4-0-ac7b6601260d@mainlining.org?part=3D8
