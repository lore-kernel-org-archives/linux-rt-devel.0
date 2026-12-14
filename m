Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275707;
	b=UJTvgfKDe7DSnmMRG4iy+R2kiGUTV5oyFxQuWhtoAymB2BeXWUfJjt6hAfhCAwSgv6Iz
	 8iifbUUYLmlDxePHqisnQdaRxMi2qOqkayDq64gEEAjxj/9gxqHQUkG8gKqFKGaLhoRXy
	 b5z7phiTaPEGQwRbSheKe40nCuQxqQqyV9bVWe+vZdjYyad+m8U8P0bHl4hU4+m3Id6zQ
	 lWSWiOYoiUCXAXnqnWtF/tJotDy4p39KZssbRkvTrhdS1J0tKHm4wcMkZvqLYyrQdnttd
	 v8KlSh9MMCP/GqQC0POqG1XANqXKiQXjXtn2q313R4x7jywKIKZX8icbh5AhJOSUjiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275707;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GzQ9STLY1xfFv/EF4HylIxRacGzcj2hPSkmvoxjrPeg=;
	b=NjYtfZdAmAhNF9TtcCEZzrYnKf0J4vIfCl+Nw4muI/RwcuoX9+BED2H31b10V86TXD/b
	 hDDM/LWKEul1AzHS4asar3DbbOMoj0tPG1JskJG0QJHtLC+fJC5k6N6rETwcA8GUON1iS
	 wJRCqe156ZwlgO6PIvmF3U9KfwPRFV9Xoe4XPAwo47yjH+/xILMfuUI9fMHpfyCBHn/wW
	 QbcOUN1+CTlG7uHqWzdqorfs3Ijq0/xOAdj2VcMvcbUYar707ihEB7dSHfobyYciLgBlR
	 cvlnpd1DmmXt8sWeGYCW/GMLbW6uliiEslu3uGVjGBJLTRKpd8WnF3+oHHtBKkg1mxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Od6VPxp9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F973606A32D;
	Mon, 14 Dec 2026 19:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Od6VPxp9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EC511F01567;
	Mon, 14 Dec 2026 19:15:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275706;
	bh=GzQ9STLY1xfFv/EF4HylIxRacGzcj2hPSkmvoxjrPeg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Od6VPxp9XVft5ue7WnUujd5VFgvGTyRdNHCpDHwFZToVzkupWp8ppA+l9MXLjeaRG
	 3oVjkNIdIPf94f1uLDo5RGU8EUQP6mpvbUlhqCwA222aYOznUrf4ieVEij7M/fO/fh
	 aXNE0dyqYhMEsq3ci6xYu72C2NWwUVITc25KgXHPNqVzRf7eile9vcKyCVAECbnRVG
	 UZ4booSAiaK1pb2CZdlGcDkx/5JKfJSn9CRXVySg6ayPlyzNOL6RZn6zMMYNp6tgSd
	 KKB2ESlQ+fpHuwpZM+AaAzNmR8EaXuL0fNmEj3Znbp0gJx5BO+j6XlXQU/rHIxnsiK
	 4dzuhhU/O6Q7Q==
Message-ID: <sashiko-outbox-269339@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 08/16] net: ipa: add support for IPA v2.x commands
 and table init
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213-qcom-ipa2-support-v3-8-1f3397d83fa1@mainlining.org>
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-8-1f3397d83fa1@mainlining.org>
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
Date: Mon, 14 Dec 2026 19:15:05 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] net: ipa: ipa_server_bye() wipes modem_sq for any node and
  races new_server
- [High] net: ipa: v2.x QMI handlers expose OOB decode and alloc churn
  to local users
- [Medium] net: ipa: skipping pipeline-clear wait on clean modem stop
- [Medium] net: ipa: concurrent filter install races with modem SSR
  table reset
- [Medium] net: ipa: false success and mismatched indices in QMI filter
  rule reply
- [Medium] net: ipa: ipa_table_reset() reloads stale UL rules and undoes
  modem SSR reset
- [Medium] net: ipa: permanent DMA leak in
  ipa_table_install_filter_rules()
- [Medium] net: ipa: hardcoded modem route index 2 in
  ipa_table_install_filter_rules()
- [Medium] net: ipa: unawaited pipeline-clear tag races with
  reinit_completion()
- [Medium] net: ipa: ipa_trans_free() on unused cmd trans races NAPI and
  wedges ring
- [Low] net: ipa: missing hdr_table_armed kernel-doc and contradictory
  rule comments
- [Low] net: ipa: excessive stack usage in filter-rule QMI handlers
- [Low] net: ipa: unlocked read of qmi_handle.sq.sq_node in
  ipa_qmi_modem_sq_get()
- [Low] net: ipa: v2.x QMI recv buffer sizes overshoot slab page order
- [Low] net: ipa: unused proc_ctx alloc and doc mismatch in
  ipa_hdr_proc_ctx_setup()
--

commit e010626de9e825931dcdbfbbba04edaae3af2c19
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add support for IPA v2.x commands and table init

This commit adds 32-bit IPA v2.x command formats, system-memory filter and
route table management, QMI filter-rule installation handlers, command
channel serialization, and a timeout for pipeline-clear waits.

> diff --git a/drivers/net/ipa/ipa.h b/drivers/net/ipa/ipa.h
> index f65ca52dbb89e..f8dc1e8b51cf3 100644
> --- a/drivers/net/ipa/ipa.h
> +++ b/drivers/net/ipa/ipa.h

[ ... ]

> @@ -140,10 +144,21 @@ struct ipa {
>  	size_t dl_flt_rule_size;
>  	dma_addr_t wan_route_rule_addr;
>  	void *wan_route_rule_virt;
> -	/* Processing context for the QMAP mux */
> +	/* QMAP header template table and processing context used by the
> +	 * WAN route (IPA v2.x); armed during filter rule installation.
> +	 */
> +	void *hdr_table_virt;
> +	dma_addr_t hdr_table_addr;
> +	size_t hdr_table_size;
>  	void *proc_ctx_virt;
>  	dma_addr_t proc_ctx_addr;
>  	size_t proc_ctx_size;
> +	/* True once the tables above have been armed in hardware.  A
> +	 * commit failure leaves them allocated but unarmed, so a later
> +	 * installation re-issues the commands with the same buffers
> +	 * (which must not be freed: hardware may reference them).
> +	 */
> +	bool hdr_table_armed;
>  	dma_addr_t route_table_addr;
>  	void *route_table_virt;
>  	size_t route_table_size;

[Severity: Low]
hdr_table_armed is missing from the struct ipa kernel-doc comment, which
triggers a W=3D1 scripts/kernel-doc warning.

In addition, hdr_table_{virt,addr,size} duplicates the existing
system_hdr_{addr,virt,size} fields in struct ipa.  Several comments in this
patch also contradict the implementation: ipa_table.h and ipa_qmi_msg.h say
INSTALL_FILTER_RULE installs rules on the modem TX pipe and updates every
referenced route entry, whereas ipa_table_install_filter_rules() installs
them on the AP uplink TX pipe and only updates AP-owned entry IPA_V2_WAN_RT;
ipa_table.c labels that single entry "selected modem route entries" above a
batched loop over BIT(wan_rt), and ipa_table_init() still says QMI 0x23 is
ACKed without programming.

[ ... ]

> diff --git a/drivers/net/ipa/ipa_endpoint.c b/drivers/net/ipa/ipa_endpoin=
t.c
> index 914cdfdc63d24..eff6d9770de64 100644
> --- a/drivers/net/ipa/ipa_endpoint.c
> +++ b/drivers/net/ipa/ipa_endpoint.c

[ ... ]

> @@ -639,11 +650,16 @@ int ipa_endpoint_modem_exception_reset_all(struct i=
pa *ipa)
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
Can an unawaited or timed-out pipeline-clear transfer race with
reinit_completion() on a later SSR?

ipa_endpoint_modem_exception_reset_all() still queues
ipa_cmd_pipeline_clear_add(trans) when wait_clear is false, and
ipa_cmd_pipeline_clear_wait() now returns after a 1-second timeout.  Because
AP_LAN_RX stays enabled across modem stop and restart, a delayed tagged
packet from the earlier stop can arrive during a subsequent SSR:

SSR 1 / AP_LAN_RX (NAPI)          SSR 2 (notifier)
ipa_endpoint_modem_exception_reset_all(ipa, false)
  ipa_cmd_pipeline_clear_add()
  ipa_trans_commit_wait()
  (returns without waiting)
                                  ipa_endpoint_modem_exception_reset_all()
                                    ipa_cmd_pipeline_clear_add()
                                      reinit_completion(&ipa->completion)
ipa_endpoint_status_tag_valid()
  complete(&ipa->completion)      <-- data race / premature wakeup
                                    ipa_cmd_pipeline_clear_wait()
                                      (returns early before clear finishes)

reinit_completion() performs an unlocked write to completion.done that races
with complete(), and a late completion wakes the next wait prematurely so
ipa_modem_crashed() proceeds before the hardware pipeline clear finishes.
Skipping the tag-status transfer when wait_clear is false (or matching a
per-request tag with locking around completion reset) avoids this.

[ ... ]

> diff --git a/drivers/net/ipa/ipa_modem.c b/drivers/net/ipa/ipa_modem.c
> index d84c1dbd3b1a8..e87da9dd152de 100644
> --- a/drivers/net/ipa/ipa_modem.c
> +++ b/drivers/net/ipa/ipa_modem.c
> @@ -404,8 +404,12 @@ int ipa_modem_stop(struct ipa *ipa)
>  	return 0;
>  }
> =20
> -/* Treat a "clean" modem stop the same as a crash */
> -static void ipa_modem_crashed(struct ipa *ipa)
> +/* Handle the modem going away: a clean stop is treated like a crash,
> + * except that the pipeline-clear confirmation is not waited for, since
> + * the modem-side pipeline is being torn down and the status packet can
> + * never arrive.
> + */
> +static void ipa_modem_crashed(struct ipa *ipa, bool crashed)
>  {
>  	struct device *dev =3D ipa->dev;
>  	int ret;
> @@ -429,7 +433,7 @@ static void ipa_modem_crashed(struct ipa *ipa)
>  	if (ret)
>  		dev_err(dev, "error %d flushing hash caches\n", ret);
> =20
> -	ret =3D ipa_endpoint_modem_exception_reset_all(ipa);
> +	ret =3D ipa_endpoint_modem_exception_reset_all(ipa, crashed);
>  	if (ret)
>  		dev_err(dev, "error %d resetting exception endpoint\n", ret);

[Severity: Medium]
Should ipa_modem_crashed() skip waiting for the pipeline clear on a clean
modem stop across all IPA versions?

ipa_cmd_pipeline_clear_add() sends the tagged transfer from
IPA_ENDPOINT_AP_COMMAND_TX directly to IPA_ENDPOINT_AP_LAN_RX, not through
the modem-side pipeline as the new comments state.  Because the transfer is
still committed, skipping the wait lets ipa_endpoint_modem_pause_all(ipa,
false), ipa_modem_stop(), ipa_mem_zero_modem(), and runtime PM release race
with the in-flight pipeline clear on all IPA versions, and this behavioral
change is undisclosed in the commit message.

[ ... ]

> diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
> index d771f3a71f94f..445d79a70979c 100644
> --- a/drivers/net/ipa/ipa_qmi.c
> +++ b/drivers/net/ipa/ipa_qmi.c

[ ... ]

> +static bool ipa_qmi_modem_sq_get(struct ipa_qmi *ipa_qmi,
> +				 struct sockaddr_qrtr *sq)
> +{
> +	mutex_lock(&ipa_qmi->modem_sq_lock);
> +	*sq =3D ipa_qmi->modem_sq;
> +	mutex_unlock(&ipa_qmi->modem_sq_lock);
> +
> +	return sq->sq_family =3D=3D AF_QIPCRTR && sq->sq_port &&
> +	       sq->sq_node !=3D ipa_qmi->client_handle.sq.sq_node;
> +}

[Severity: Low]
Is reading ipa_qmi->client_handle.sq.sq_node here without holding
client_handle.sock_lock safe against qmi_handle_net_reset()?

ipa_qmi_modem_sq_get() reaches into private struct qmi_handle state from
server_handle.wq and system_wq, while qmi_handle_net_reset() overwrites
qmi->sq under qmi->sock_lock on client_handle.wq whenever QRTR signals
ENETRESET.  Without a net_reset or del_server callback, ENETRESET also
leaves modem_sq stale.

[ ... ]

> @@ -155,7 +185,9 @@ static void ipa_server_bye(struct qmi_handle *qmi, un=
signed int node)
>  	ipa_qmi =3D container_of(qmi, struct ipa_qmi, server_handle);
> =20
>  	/* The modem client and server go away at the same time */
> +	mutex_lock(&ipa_qmi->modem_sq_lock);
>  	memset(&ipa_qmi->modem_sq, 0, sizeof(ipa_qmi->modem_sq));
> +	mutex_unlock(&ipa_qmi->modem_sq_lock);

[Severity: High]
Can ipa_server_bye() wipe modem_sq when an unrelated remoteproc restarts,
or race with ipa_client_new_server() during modem SSR?

QRTR broadcasts QRTR_TYPE_BYE to all local servers when any remote node dies
(such as ADSP or WiFi), and ipa_server_bye() ignores its node parameter.
Zeroing modem_sq here causes the new ipa_qmi_modem_sq_get() check in
ipa_server_install_filter_rule() to silently reject all subsequent filter
requests from a healthy modem until the modem reboots.

During modem SSR, ipa_client_new_server() and ipa_server_bye() also run on
separate workqueues, so a delayed BYE from the old modem can wipe the new
modem's address:

client_handle.wq                  server_handle.wq
ipa_client_new_server()
  mutex_lock(&modem_sq_lock)
  modem_sq =3D new_modem
  schedule_work(&init_driver_work)
  mutex_unlock(&modem_sq_lock)
                                  ipa_server_bye()  (old modem BYE)
                                    mutex_lock(&modem_sq_lock)
                                    memset(&modem_sq, 0, ...)  <-- wipes new
                                    mutex_unlock(&modem_sq_lock)

Checking node against modem_sq.sq_node in ipa_server_bye() and clearing
modem_sq from a client_handle del_server callback avoids both problems.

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
Does allocating both struct ipa_install_fltr_rule_rsp (524 bytes) here and
struct ipa_fltr_installed_notif_req (524 bytes) in ipa_server_filter_notif()
on the stack exceed the 1024-byte frame warning limit on 32-bit ARM or KASAN
builds?

ipa_server_filter_notif() is a single-caller static helper, so when inlined
their combined stack frame exceeds 1100 bytes; heap-allocating them with
kzalloc() (slab.h was already included above) avoids the warning.

[ ... ]

> +	ret =3D ipa_table_install_filter_rules(ipa, req);
> +	if (ret) {
> +		dev_err(ipa->dev, "error %d installing filter rules\n", ret);
> +		rsp.rsp.result =3D QMI_RESULT_FAILURE_V01;
> +		rsp.rsp.error =3D QMI_ERR_INTERNAL_V01;
> +	} else {
> +		rsp.rsp.result =3D QMI_RESULT_SUCCESS_V01;
> +		rsp.rsp.error =3D QMI_ERR_NONE_V01;
> +
> +		count =3D req->filter_spec_list_valid ?
> +			req->filter_spec_list_len : 0;
> +		count =3D min_t(u32, count, IPA_QMI_MAX_FILTERS);
> +		if (count) {
> +			rsp.filter_handle_list_valid =3D 1;
> +			rsp.filter_handle_list_len =3D count;
> +			for (i =3D 0; i < count; i++) {
> +				rsp.filter_handle_list[i].filter_spec_identifier =3D
> +					req->filter_spec_list[i].filter_spec_identifier;
> +				/* Handles are only meaningful to this driver */
> +				rsp.filter_handle_list[i].filter_handle =3D i + 1;
> +			}
> +		}
> +	}

[Severity: Medium]
Should ipa_server_install_filter_rule() report QMI_RESULT_SUCCESS_V01 with
handles and flat indices for filter specs that
ipa_table_install_filter_rules() skipped?

ipa_table_install_filter_rules() skips specs with unsupported mux IDs or
invalid route indices and returns 0 even when zero rules were installed.
This reply still fabricates handles for every input spec, and
ipa_server_filter_notif() sends flat sequential filter_index values across
skipped, IPv4, and IPv6 specs (and sends an empty notification when
filter_spec_list_len is 0), corrupting modem-side filter tracking.

[ ... ]

> @@ -245,6 +487,27 @@ static const struct qmi_msg_handler ipa_server_msg_h=
andlers[] =3D {
>  		.decoded_size	=3D IPA_QMI_DRIVER_INIT_COMPLETE_REQ_SZ,
>  		.fn		=3D ipa_server_driver_init_complete,
>  	},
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

[Severity: High]
Does registering these large VAR_LEN_ARRAY handlers unconditionally expose
an out-of-bounds read and 16 KB allocation churn to unprivileged local
users?

Any unprivileged local process in init_net can open an AF_QIPCRTR socket and
send requests to IPA_HOST_SERVICE_SVC_ID.  qmi_invoke_handler() allocates
handler->decoded_size (~13.6 KB, order-2) and runs qmi_decode_message()
before ipa_server_install_filter_rule() checks ipa->version or sq->sq_node.

Because qmi_decode() does not validate the 16-bit wire tlv_len against the
remaining input buffer before decoding QMI_STRUCT elements, an 11-byte
IPA_QMI_INSTALL_FILTER_RULE packet with tlv_len =3D 11009 and count =3D 64 =
reads
up to ~11 KB sequentially past qmi->recv_buf on all IPA versions (including
v3.0+).  Minimal 7-byte packets also force order-2 kzalloc/kfree churn on
the single-threaded server workqueue and flood logs via the unratelimited
dev_warn() on v2.x, while ipa_server_filter_installed() and
ipa_server_config() do not validate the sender node at all.

[ ... ]

> diff --git a/drivers/net/ipa/ipa_qmi_msg.h b/drivers/net/ipa/ipa_qmi_msg.h
> index 1924ac2dfa905..66c4421c8228f 100644
> --- a/drivers/net/ipa/ipa_qmi_msg.h
> +++ b/drivers/net/ipa/ipa_qmi_msg.h

[ ... ]

> +#define IPA_QMI_V2_SERVER_MAX_RCV_SZ		16384

[ ... ]

> +#define IPA_QMI_V2_CLIENT_MAX_RCV_SZ		4096

[Severity: Low]
Do these exact power-of-two buffer sizes overshoot the slab page order once
qmi_handle_init() adds sizeof(struct qmi_header)?

qmi_handle_init() adds 7 bytes before calling kzalloc(), pushing 16384 to
16391 (32 KB, order-3) and 4096 to 4103 (8 KB, order-1) and wasting ~20 KB
of contiguous memory on v2.x devices.  Subtracting sizeof(struct qmi_header)
keeps them at order-2 and order-0 while still holding the 11012-byte max
request and 7-byte notification response.

[ ... ]

> diff --git a/drivers/net/ipa/ipa_table.c b/drivers/net/ipa/ipa_table.c
> index bed0304d71ecd..b015a03ba0a5c 100644
> --- a/drivers/net/ipa/ipa_table.c
> +++ b/drivers/net/ipa/ipa_table.c

[ ... ]

> @@ -340,6 +373,51 @@ void ipa_table_reset(struct ipa *ipa, bool modem)
>  	if (ret)
>  		dev_err(dev, "error %d resetting route table for %s\n",
>  				ret, ee_name);
> +
> +	/*
> +	 * On IPA v2.x the reset above cleared the AP-owned default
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
> +		/*
> +		 * ipa_v2_dl_setup() only rewrote the DRAM shadow tables;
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
Does ipa_table_reset() reload the crashed modem's stale uplink filter rules
and immediately undo the modem SSR table reset?

ipa_table_install_filter_rules() overwrites ul_slot in the shadow filter
tables with modem_flt_rule_addr[0..1], and ipa_v2_dl_setup() never restores
ap_filter_rule_addr, so ipa_table_init_add() reloads the crashed modem's
rules back into IPA SRAM.  ipa_ap_route_setup() then refills all route
entries=E2=80=94including modem-owned 0..modem_route_count - 1 just cleared=
 by
ipa_route_reset()=E2=80=94with active match-all rules targeting
IPA_ENDPOINT_MODEM_LAN_RX before modem endpoints are unpaused and
ipa_modem_stop() completes.

[ ... ]

> +		ipa->proc_ctx_virt =3D dma_alloc_coherent(ipa->dev, PAGE_SIZE,
> +							&ipa->proc_ctx_addr,
> +							GFP_KERNEL);
> +		if (!ipa->proc_ctx_virt) {
> +			dma_free_coherent(ipa->dev, ipa->hdr_table_size,
> +					  ipa->hdr_table_virt,
> +					  ipa->hdr_table_addr);
> +			ipa->hdr_table_virt =3D NULL;
> +			return -ENOMEM;
> +		}
> +		ipa->proc_ctx_size =3D PAGE_SIZE;
> +		memset(ipa->proc_ctx_virt, 0, ipa->proc_ctx_size);
> +	}
> +
> +	ipa_cmd_hdr_init_system_add(trans, ipa->hdr_table_addr);
> +
> +	/*
> +	 * The proc-ctx hardware and its base register exist only on IPA
> +	 * v2.5 among the v2.x versions (see ipa_mem.c); program the
> +	 * context table and the base register there only.
> +	 */
> +	if (ipa->version =3D=3D IPA_VERSION_2_5) {

[Severity: Low]
Why does ipa_hdr_proc_ctx_setup() allocate a 4 KB proc_ctx_virt DMA buffer
on all IPA v2.x versions when no route rule uses a processing context?

Both ipa_v2_dl_setup() and ipa_table_install_filter_rules() pass proc_ctx =
=3D
false to ipa_rt_rule_write_match_all(), and the comment in
ipa_table_install_filter_rules() states the WAN route uses a plain
header-table entry rather than a processing context, contradicting the
commit message and ipa_hdr_proc_ctx_setup() comment.  On IPA v2.0 and v2.6L,
proc_ctx_virt is never even initialized or programmed into hardware.

[ ... ]

> +	mutex_lock(&ipa->cmd_lock);

[Severity: Medium]
Can a concurrent INSTALL_FILTER_RULE request acquire cmd_lock right after
ipa_table_reset() unlocks and re-install the dying modem's rules during SSR?

SSR notifier                      server_handle.wq
ipa_modem_crashed()
  ipa_table_reset(ipa, true)
    mutex_lock(&ipa->cmd_lock)
    ...
    mutex_unlock(&ipa->cmd_lock)
                                  ipa_server_install_filter_rule()
                                    ipa_table_install_filter_rules()
                                      mutex_lock(&ipa->cmd_lock)
                                      (re-installs dying modem's rules)
  ipa_modem_stop(ipa)

Because ipa_table_install_filter_rules() does not check whether SSR teardown
is underway or whether ipa->modem_state is still running, an in-flight
request from the dying modem can undo the SSR table reset and leave stale
uplink rules referencing reset modem route entries.

[ ... ]

> +		ptr =3D ipa_flt_rule_write_match_all(ptr, 2);
> +		put_unaligned_le32(0, ptr);

[Severity: Medium]
Should this catch-all uplink filter rule use ipa->modem_route_count instead
of hardcoded route table index 2?

On IPA v2.5 and v2.6L, modem_route_count is 7, so entry 2 belongs to the
modem and can be overwritten by modem route updates or cleared by
ipa_route_reset(ipa, true), misrouting or dropping unmatched AP uplink
traffic (ipa_table_init() and ipa_ap_route_setup() both use
ipa->modem_route_count).  Similarly, the WAN route rule above hardcodes pipe
5 instead of ipa->name_map[IPA_ENDPOINT_AP_MODEM_RX]->endpoint_id.

[ ... ]

> +	trans =3D ipa_cmd_trans_alloc(ipa, 8);
> +	if (!trans) {
> +		dev_err(ipa->dev, "no transaction for filter table update\n");
> +		ret =3D -EBUSY;
> +		goto err_free;
> +	}
> +
> +	ret =3D ipa_hdr_proc_ctx_setup(ipa, trans);
> +	if (ret) {
> +		ipa_trans_free(trans);
> +		goto err_free;
> +	}

[Severity: Medium]
Can calling ipa_trans_free() on an unused command transaction here race with
NAPI and permanently wedge the command TX channel?

If an earlier command transaction T0 timed out in ipa_trans_commit_wait()
and remains pending in BAM/NAPI, and ipa_hdr_proc_ctx_setup() then fails
with -ENOMEM, ipa_trans_free(T1) enters the !trans->used_count branch in
process context and performs unlocked increments on trans_info indices:

Process (QMI server wq)           NAPI softirq
(T0 timed out, still pending)
ipa_table_install_filter_rules()
  T1 =3D ipa_cmd_trans_alloc()
  ipa_hdr_proc_ctx_setup() -> -ENOMEM
  ipa_trans_free(T1)
    pending_id++                  bam_channel_update()
    completed_id++                  reads pending_id / committed_id  <-- ra=
ce
    polled_id++                     (pending_id now points at T1, stalls)

Even without concurrent overlap, advancing pending_id skips T0 (leaking its
TREs) and leaves pending_id pointing at the never-submitted T1 whose
dma_done and cancelled flags are both false, so bam_channel_update() stalls
permanently.  Allocating hdr_table_virt and proc_ctx_virt before
ipa_cmd_trans_alloc() avoids calling ipa_trans_free() on an unused
transaction.

[ ... ]

> +	ret =3D ipa_trans_commit_wait(trans);
> +	if (ret)
> +		goto out_power_put;

[Severity: Medium]
Does jumping to out_power_put on commit failure permanently leak the
replaced coherent DMA rule buffers (old_virt[0..1] and dl_old_virt)?

The struct ipa pointers were already overwritten with the newly allocated
buffers, so returning here drops the only references to the old buffers.
Contrary to the comment below, neither the next successful installation nor
ipa_table_exit() can free them; tracking retired buffers on a deferred-free
list in struct ipa avoids both hardware use-after-free and the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-qcom-ipa2-=
support-v3-0-1f3397d83fa1@mainlining.org?part=3D8
