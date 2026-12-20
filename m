Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765921;
	b=VNR+jOCo8xyzd3Es4rvOoVoGpdOYV0Fcq76chWOWGWllO5zYLQcqj6fV47HABe6onWdP
	 zL1rs7CkI+il5Ekpyycb1kqGQtXM8jy+ueNlb+wmVXWjzi4IE4fn1iMSAiq/4okhyO5ui
	 yXvQvIzAX0Qp1tqox+jcqBTsKEVeaMmW85Nop/746I1EkArSa8jV3sy55QL555XzT/+NU
	 PxxJ+T/947DrPe4NPugrZhAOpXBa1y1urh+ZG8eDvEVnMPoVRvSKyAP07exuhed7fptkl
	 8fym6tlvbCzb+L6Jbjl35+wzf1NLztoWVu5qA3vrY8tj4Im+hYtJq+uwQfwxBYq8dpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765921;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qxXa/I/i2rdhgzgOSRUoQMifl6wvUA3XhY8kHEFLPFw=;
	b=mpDMkAesUT0ScDNaJlj2QLvdAJFENTn+nmnYxdP2YER7y8dIAK43wUy8EnrEUW+9tgbH
	 k0Ol/jFBqdqAEEWP40eO//TOJaCaX0KuvP6J8dm2Pwnsub2ZZxymdBMe0+3RaWkf/Y81k
	 /do9NGnVfYdqd2jwmPrW+Y94MiWGfIniuRAmEzd9u+iHiTUt4ExjO/SBukq8U68NEOoew
	 XKnLrgLA2x+ppojVu4StHpOQa3QI56GJ806okSteLXvuvzIGrbssQfZduFI1+8GENz97n
	 uxR/jXEXlWE7ZLU76Ij7gt1Zx3RSjxOlqzxO3qWat5eOZCopL2S3HfysTVoa+zsTonA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I3ard/86";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A69606A333
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 11:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3ard/86
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB9071F000DB;
	Sun, 20 Dec 2026 11:25:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797765921;
	bh=qxXa/I/i2rdhgzgOSRUoQMifl6wvUA3XhY8kHEFLPFw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=I3ard/86rQqgRq2pzIsOU6FUtnNc9XrlRXddUN4oZb47btILOSSW2FIXJw/bohg0o
	 oliNm2ccpgdf1BX/vLdDALDhtQReuVoRHBlSoGCa/O7TdpP0ZZN2UFsHrXb+9tyE8i
	 r0YpwkJRB0BuSfQhnK5P+H3/Rz6e+POf7PlX/lhaTLW41PZTt71Jrp6mdqD5/jjW7P
	 pK0Io5slGm85agRT+2VbAe189Wpxwu2gYXaVlK6R49e4uwA3FfrT1sYOE32v5slb68
	 OrEl/U30H+Mh7I/cQvW78swX9MT+GOc1KH2MKx5BQRhipT56Hi28v7LgLZh3e3s3wn
	 +7Z2yxxV4xCew==
Subject:
 Re: [PATCH net v3 4/5] net: ipa: ignore BYE before the modem's node is known
From: netdev-bot+sashiko@kernel.org
To: muralikrishna2444b@gmail.com
Cc: elder@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
Date: Sun, 20 Dec 2026 11:25:20 +0000
Message-ID: <179776592024.3147.2618402391786052340@kernel.org>
In-Reply-To: <20261216102231.10232-5-muralikrishna2444b@gmail.com>
References: <20261216102231.10232-5-muralikrishna2444b@gmail.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: ipa: ipa_client_new_server() accepts local QRTR services
- [High] net: ipa: incomplete sender check and first-remote latching in
  QMI server
- [Medium] This patch adds ipa_qmi_modem_node_from_request()
  (drivers/net/ipa/ipa_qmi.c:168-174).

--

net: ipa: ignore BYE before the modem's node is known

This patch records the modem's QRTR node in two ways. One is the modem's
QMI service in ipa_client_new_server(). The other is the first remote
INDICATION_REGISTER or DRIVER_INIT_COMPLETE request that arrives while no
node is known yet.

ipa_server_bye() then ignores every BYE until a node is known, and after
that only handles a BYE from the recorded node. The goal is to keep a BYE
from an unrelated node from clearing indication_requested before the
modem's service has been seen.

> diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
> index 53e8a5e7f1ec7..413ba524d3cc5 100644
> --- a/drivers/net/ipa/ipa_qmi.c
> +++ b/drivers/net/ipa/ipa_qmi.c
> @@ -153,6 +153,26 @@ static void ipa_qmi_ready(struct ipa_qmi *ipa_qmi)
>  		dev_err(ipa->dev, "error %d starting modem\n", ret);
>  }
>  
> +/* Record the modem's QRTR node.  Called with ipa_qmi->mutex held. */
> +static void ipa_qmi_modem_node_set(struct ipa_qmi *ipa_qmi, u32 node)
> +{
> +	ipa_qmi->modem_node = node;
> +	ipa_qmi->modem_node_known = true;
> +}
> +
> +/* A request from @sq may tell us the modem's node before its QMI service
> + * has been seen.  Any local socket can send us a request too, so take the
> + * node only from a remote sender, and only while no node is known; the
> + * modem's QMI service always sets it.  Called with ipa_qmi->mutex held.
> + */
> +static void ipa_qmi_modem_node_from_request(struct ipa_qmi *ipa_qmi,
> +					    struct qmi_handle *qmi,
> +					    struct sockaddr_qrtr *sq)
> +{
> +	if (!ipa_qmi->modem_node_known && sq->sq_node != qmi->sq.sq_node)
> +		ipa_qmi_modem_node_set(ipa_qmi, sq->sq_node);
> +}

[Severity: High]
The comment above the helper says any local socket can send these
requests, and the helper declines to record the node for them, but
nothing rejects the request itself. ipa_server_indication_register()
and ipa_server_driver_init_complete() still send a success response,
set indication_requested or uc_ready, and call ipa_qmi_ready(),
whoever the sender is.

Opening an AF_QIPCRTR socket needs no capability, and the server
handle's port can be found with a lookup for IPA_HOST_SERVICE_SVC_ID,
so an unprivileged local process can do either of these:

  - send INDICATION_REGISTER before the modem's node is known. That
    sets indication_requested while modem_node_known is still false,
    so on initial boot ipa_qmi_ready() acts as if the modem had asked
    for INIT_COMPLETE, and a BYE from the modem before its node is
    known can't clear it.

  - send DRIVER_INIT_COMPLETE at any time. That sets uc_ready for
    good, since ipa_server_bye() never clears it, so ipa_qmi_ready()
    can send INIT_COMPLETE and call ipa_modem_start() as soon as the
    INIT_DRIVER response arrives, before the modem has sent
    DRIVER_INIT_COMPLETE itself.

The first goes against the commit message, which says that
indication_requested is set in the same locked section that records
the node, and that none of the state ipa_server_bye() resets is set
before the node is recorded. The new comment in ipa_server_bye()
relies on the same thing.

The first-remote-sender latching raised above comes from the same
place: the helper decides whether to trust sq for the node, but the
request is trusted either way. A non-modem remote node that gets in
before ipa_client_new_server() can set these flags as well as take
over modem_node.

Accepting these requests from local sockets predates this patch, but
the patch now calls them out. Should the handlers drop a
request from qmi->sq.sq_node, and from any node other than modem_node
once it is known, rather than only skipping the node update? If the
local requests have to stay, the commit message and the comment in
ipa_server_bye() should probably not claim this invariant.

[Severity: Medium]

Can we be sure the first remote sender of one of these requests is the
modem?

The only check here is that the sender is not on the local node.
qmi_workqueue() passes every non-control packet to qmi_handle_message().
Neither ipa_server_indication_register() nor
ipa_server_driver_init_complete() looks at sq apart from this helper.

So consider another remote node X, for example ADSP, CDSP or SLPI firmware,
an MHI peer, or a node injected through /dev/qrtr-tun. If X sends one of
these requests before the modem's NEW_SERVER reaches
ipa_client_new_server(), X is recorded as modem_node. After that,
modem_node_known is true, so the real modem's requests don't change it.

Two sequences look possible in that window.

(a) The modem's state is reset by X's BYE:

    X sends a request                 modem_node = X
    modem sends INDICATION_REGISTER   indication_requested = true
    X restarts, ipa_server_bye(X) passes both new checks:
        modem_ready = false
        indication_requested = false
        modem_gen++
        modem_node_known = false
    modem's service appears, indication_requested is still false

On initial boot, ipa_qmi_ready() then never sends INIT_COMPLETE and never
calls ipa_modem_start(). That is the stall this patch is meant to fix.

(b) The modem's own BYE is dropped:

    X sends a request                 modem_node = X
    modem sends INDICATION_REGISTER, then goes away before its service
    is seen
    ipa_server_bye(modem) is ignored because node != modem_node
    indication_requested stays set for the modem's next boot

The parent commit would have handled the modem's BYE in (b).

Both sequences seem to go against these statements in the commit message:

  "indication_requested is set in the same locked section that records it"

  "And once the modem has sent a request, its own BYE is handled even if
  its QMI service was never seen"

ipa_server_indication_register() sets indication_requested even when a
different node is already recorded. The kernel-doc for @modem_node ("QRTR
node of the modem, once known") and the new comment in ipa_server_bye()
make the same assumption.

In normal operation only the modem sends these requests. Hitting this needs
a misbehaving remote processor or root access to /dev/qrtr-tun. The later
patch in this series, "net: ipa: don't let init_driver_work run after QMI
teardown", only changes ipa_qmi_teardown(), so this gap is still there at
the end of the series.

Should the commit message and comments say this, or can the node come from
a source that reliably identifies the modem?

[ ... ]

> @@ -491,6 +520,7 @@ ipa_client_new_server(struct qmi_handle *qmi, struct qmi_service *svc)
>  	ipa_qmi = container_of(qmi, struct ipa_qmi, client_handle);
>  
>  	mutex_lock(&ipa_qmi->mutex);
> +	ipa_qmi_modem_node_set(ipa_qmi, svc->node);
>  	ipa_qmi->modem_sq.sq_family = AF_QIPCRTR;
>  	ipa_qmi->modem_sq.sq_node = svc->node;
>  	ipa_qmi->modem_sq.sq_port = svc->port;

[Severity: High]
ipa_qmi_modem_node_from_request() deliberately ignores a request from
the local node, but ipa_client_new_server() records svc->node with no
such check. Is a service on the local node ever the modem?

As far as I can tell, nothing stops a local process from announcing
one. qrtr_create() has no capability check, and ctrl_cmd_new_server()
in net/qrtr/ns.c accepts a NEW_SERVER from any local port, using the
sender's own node and port. If an unprivileged process announces
IPA_MODEM_SERVICE_SVC_ID with the modem's version and instance,
qmi_recv_new_server() calls ipa_client_new_server() for client_handle,
and modem_node becomes the local node.

Nothing I can see sends a BYE for the local node, so modem_node_known
then stays true with the wrong node until the real modem announces
its service again. Any BYE from the real modem in between fails the
new node != ipa_qmi->modem_node test in ipa_server_bye(), so a modem
crash or shutdown no longer clears modem_ready, indication_requested
and indication_sent, and modem_gen isn't bumped. When the modem comes
back, indication_sent is still true, so it never gets INIT_COMPLETE
again. The stale modem_ready can also let ipa_qmi_ready() go ahead
before the new INIT_DRIVER exchange has completed.

The same spoofed service also replaces modem_sq, so init_driver_work
sends the INIT_DRIVER request, with the IPA memory layout and
endpoint IDs, to that local socket. With a forged response and local
INDICATION_REGISTER and DRIVER_INIT_COMPLETE requests, it looks like
ipa_qmi_ready() can reach ipa_modem_start() and register the modem
netdev without any privilege.

Redirecting modem_sq isn't new; the old BYE check compared against
modem_sq.sq_node, which was overwritten the same way. But this patch
makes modem_node the only filter in ipa_server_bye(), and treats the
local node as untrusted on the request path while trusting it here.
Should ipa_client_new_server() ignore a service whose svc->node is
qmi->sq.sq_node, or is there a setup where the modem's QMI service
really is on the local node?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216102231.10232-1-muralikrishna2444b%40gmail.com
