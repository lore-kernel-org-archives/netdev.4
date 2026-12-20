Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765920;
	b=SqhX3BnmwGlkIuF0dxrM3d6rGGbRlVmYlru2big2Xm+3++loZ2yAgTLCKgXqPhgdVfXi
	 IZcKB61G55e8PqK5agwfLLhWdHUIyPclP4QWKCjg6uYRzKHU0zToPLWhld+/vBAkHeqZI
	 Tj/xEbbNezThUffy700h/R5p7mzzN6bU63EkP7oUUpCqOUvm8Gmv78HnB6d1gh8g3GyRc
	 tNO8x/6Ui7OTos0zATaDQ2vn3z3LT7vtuOUh2ZCUVaC3dRBE8/iKFdK0b3huwTug8mPIF
	 21Z+/bxKRkNLRbFfDzTTrWsxBs0Ohx7HTEHXxJwvliEj1lVdeLyPpqftHAxlu001tMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765920;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UmIAJ2wGk5+bHOS0E4dtpMxNKDJsIb1h0igni6xzNZw=;
	b=q0CWKhqClMP0roeAGt/YQ8YcLfpLKu9ldyjiCGf0a+hSFCvsC+FdArO6d6cTKUmHsIcb
	 YPpm5KHx4rzY6/SjRj5dMEz/UOD72mKr5t04Yi1W7guzNGfSa+6NPZ/6gHOo7Hans3A17
	 nKcm/gakNU+i7ZTw6A30iPeBW6poHfMXpxtTmJK8s0DvRS4xakDIpkjytcNP8J/aC4m0M
	 UeL6yNR5OGQBIpos9BSU7vRWF7bXIwQtQVOeDT9qbhcr2eV+FX+aB6a8/jXcjrClaI2iK
	 r64FGkFgy0mgPHJn900/9dICE2aKHuwrG/URH4agDq9Pq5HC6L9437m7kkp9N2eR6iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3LSP1LQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D74606A336
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 11:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3LSP1LQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8FD51F000D9;
	Sun, 20 Dec 2026 11:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797765920;
	bh=UmIAJ2wGk5+bHOS0E4dtpMxNKDJsIb1h0igni6xzNZw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=M3LSP1LQxOfq/5PMnfG5z7skxuBl8bJSshFt3VQX3t0p7L/izP0awaXsRUj5M0SR5
	 id4waUg3k1mLykJ5UdpEy7L+MjrdZmALegPNARa/XcTmVDIRO8kYwDqRYK4ewCaNHc
	 kQmZcRUEUhPzqvi7hcYLnCB7a4+vzjw317tZtsGNyuc+ZAPLEHgb1ceUYavaI8Rqlw
	 qkH0TnjRJGMC7Ojj79UUllCIo5ZLvBJ3GA5XKm3L6JZoWlwoLSRb/pf9T83yFMu6/z
	 r/UggVfriaKRY8LJveq5AHvgQMXzIuZKWSKN6Ro1g6ZrPmL3eAXeYCJREjS4N81fQB
	 keuOjmtIe//Ag==
Subject: Re: [PATCH net v3 3/5] net: ipa: ignore a stale INIT_DRIVER response
From: netdev-bot+sashiko@kernel.org
To: muralikrishna2444b@gmail.com
Cc: elder@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
Date: Sun, 20 Dec 2026 11:25:19 +0000
Message-ID: <179776591927.3147.8311146446101383226@kernel.org>
In-Reply-To: <20261216102231.10232-4-muralikrishna2444b@gmail.com>
References: <20261216102231.10232-4-muralikrishna2444b@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In the commit "net: ipa: ignore a stale INIT_DRIVER response",
  modem_gen is bumped only in ipa_server_bye(), which runs on…
- [High] The generation check does not close the stale-response case the
  commit message targets: "a response the modem sent before it went away…
- [Low] The new inline comment in ipa_client_init_driver_work() says that
  when the generation changed, "the modem went away while we waited, the…
- [Low] The kernel-doc for struct ipa_qmi does not match how modem_gen is
  handled.

--

net: ipa: ignore a stale INIT_DRIVER response

This patch adds a modem_gen counter. ipa_server_bye() increments it when
it resets the modem handshake state. ipa_client_init_driver_work() saves
the counter along with modem_sq, and sets modem_ready and calls
ipa_qmi_ready() only if the counter is unchanged when the INIT_DRIVER
response arrives.

> diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
> index ed13d9458fe1f..53e8a5e7f1ec7 100644
> --- a/drivers/net/ipa/ipa_qmi.c
> +++ b/drivers/net/ipa/ipa_qmi.c
> @@ -176,6 +176,7 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
>  	ipa_qmi->modem_ready = false;
>  	ipa_qmi->indication_requested = false;
>  	ipa_qmi->indication_sent = false;
> +	ipa_qmi->modem_gen++;

[Severity: High]
Can a late BYE from the old modem instance leave the restarted modem's
data path down for good?

ipa_server_bye() runs on the server_handle worker. ipa_client_new_server()
and the INIT_DRIVER response handling run on the client_handle worker.
qmi_handle_init() gives each handle its own ordered workqueue:

drivers/soc/qcom/qmi_interface.c:qmi_handle_init() {
    ...
	qmi->wq = alloc_ordered_workqueue("qmi_msg_handler", 0);
    ...
}

So nothing orders instance A's BYE against instance B's NEW_SERVER and
INIT_DRIVER response. Suppose the modem restarts as B on the same node:

client_handle worker
  ipa_client_new_server()  (B)
    schedule_work(&ipa_qmi->init_driver_work)

init_driver_work
  ipa_client_init_driver_work()
    sq = B, gen = N
    qmi_send_request(INIT_DRIVER)

server_handle worker
  ipa_server_bye()  (A, same node)
    memset(&ipa_qmi->modem_sq, 0, ...)
    ipa_qmi->modem_gen++     /* now N + 1 */

init_driver_work
    qmi_txn_wait() returns B's valid response
    modem_gen != gen, so modem_ready stays false

ipa_client_new_server() is the only place that queues init_driver_work,
and B won't announce itself again. B's later DRIVER_INIT_COMPLETE and
INDICATION_REGISTER requests call ipa_qmi_ready(), which returns early
because modem_ready is false.

ipa_modem_start() then never runs, and the rmnet netdev isn't registered
until the modem restarts again. Without this patch, that same response
would have set modem_ready.

The commit message mentions this ordering. It doesn't say that the result
is a stall with no retry. The later patch "net: ipa: ignore BYE before the
modem's node is known" changes only the BYE filter, so the stall is still
possible at the end of the series.

Would it work to increment the counter from a del_server callback on
client_handle instead? In net/qrtr/ns.c, ctrl_cmd_bye() sends DEL_SERVER
for A to the lookup (client) socket before NEW_SERVER for B can be sent:

net/qrtr/ns.c:ctrl_cmd_bye() {
    ...
	xa_for_each(&node->servers, index, srv)
		server_del(node, srv->port, true);
    ...
}

qmi_recv_del_server() calls ops->del_server on the client_handle worker.
That would keep the counter in order with NEW_SERVER and the response.

[ ... ]

> @@ -462,8 +465,13 @@ static void ipa_client_init_driver_work(struct work_struct *work)
>  
>  	if (!ret) {
>  		mutex_lock(&ipa_qmi->mutex);
> -		ipa_qmi->modem_ready = true;
> -		ipa_qmi_ready(ipa_qmi);		/* We might be ready now */
> +		/* If the modem went away while we waited, the response came
> +		 * from it and says nothing about the modem that is up now.
> +		 */

[Severity: Low]
Is this comment accurate? A changed modem_gen only means that
ipa_server_bye() handled a BYE for the modem's node after the work saved
the counter. It doesn't show which instance sent the response.

Take the ordering above, where the old instance's BYE is handled after the
new instance's NEW_SERVER. There the dropped response is the live
instance's valid one. The comment is unchanged at the end of the series.

> +		if (ipa_qmi->modem_gen == gen) {
> +			ipa_qmi->modem_ready = true;
> +			ipa_qmi_ready(ipa_qmi);	/* We might be ready now */
> +		}

[Severity: High]
Does this check close the stale response case the commit message
describes?

  "a response the modem sent before it went away can still complete the
  transaction, and the work then sets modem_ready for a modem that has
  gone ... ipa_qmi_ready() can then start the modem at once"

The check only sees a BYE that the server_handle worker has already
handled. On a crash, remoteproc stops subdevices in reverse order:

drivers/remoteproc/remoteproc_core.c:rproc_stop_subdevices() {
    ...
	list_for_each_entry_reverse(subdev, &rproc->subdevs, node) {
		if (subdev->stop)
			subdev->stop(subdev, crashed);
    ...
}

qcom_q6v5_mss.c adds the SSR subdev after the glink subdev. So
QCOM_SSR_BEFORE_SHUTDOWN reaches ipa_modem_notify(), and
ipa_modem_crashed() runs, before glink is torn down. The QRTR BYE does not
exist yet at that point.

A's stale response can complete the transaction in that window. If it
does, modem_gen still equals gen. After the first boot, ipa_qmi_ready()
then calls ipa_modem_start() for the crashed instance. The BYE that comes
later clears modem_ready, but nothing stops the modem again, because
BEFORE_SHUTDOWN has already run.

When B finishes its own handshake, ipa_modem_start() returns 0 straight
away:

drivers/net/ipa/ipa_modem.c:ipa_modem_start() {
    ...
	state = atomic_cmpxchg(&ipa->modem_state, IPA_MODEM_STATE_STOPPED,
			       IPA_MODEM_STATE_STARTING);

	/* Silently ignore attempts when running, or when changing state */
	if (state != IPA_MODEM_STATE_STOPPED)
		return 0;
    ...
}

So the modem has been started since before B answered its own INIT_DRIVER.
This is still possible at the end of the series. Should the check also be
tied to the SSR stop path in ipa_modem_crashed(), and not only to the BYE?

>  		mutex_unlock(&ipa_qmi->mutex);
>  	} else {
>  		/* If any error occurs we need to cancel the transaction */
> diff --git a/drivers/net/ipa/ipa_qmi.h b/drivers/net/ipa/ipa_qmi.h
> index 41d1d144c2325..8016d9344ac1b 100644
> --- a/drivers/net/ipa/ipa_qmi.h
> +++ b/drivers/net/ipa/ipa_qmi.h
> @@ -20,6 +20,7 @@ struct ipa;
>   * @server_handle:	Used to handle QMI requests from the modem
>   * @mutex:		Protects @modem_sq and the readiness flags
>   * @modem_sq:		QMAP socket address for the modem QMI server
> + * @modem_gen:		Counts the modem's BYEs, so a stale INIT_DRIVER response is ignored

[Severity: Low]
This isn't a bug, but at this commit the kernel-doc doesn't quite match how
modem_gen is updated. ipa_server_bye() filters with:

	if (ipa_qmi->modem_sq.sq_family && node != ipa_qmi->modem_sq.sq_node)
		goto out_unlock;

So while modem_sq is zero, a BYE from any QRTR node also increments
modem_gen. That happens before the first NEW_SERVER and after a modem BYE.
The later patch "net: ipa: ignore BYE before the modem's node is known"
makes "Counts the modem's BYEs" accurate.

Also, every read and write of modem_gen is done under ipa_qmi->mutex, but
the @mutex description doesn't list it, either here or at the end of the
series. Could @mutex mention @modem_gen too?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216102231.10232-1-muralikrishna2444b%40gmail.com
