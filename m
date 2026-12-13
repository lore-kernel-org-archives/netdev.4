Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156943;
	b=CnEIO506xo8ArUB5kTUIYPjh5qgv7cziLnIOXtN5x7lWvXIaeylCWvOUCwZwxsxLzLkV
	 NHw3/ZZRtvwrIqz5D1gxJSqKcFx28BB7SLSv1uy+iJErzGEG/TpDvM3Ztv2wFjoBOktnC
	 96tC5Lq6IofJ08LTAhzdOhBtTTO/ZtsWAqyYGGPJeTSyMBtQpVYD4zPYiVkfAEFbrThaF
	 4Za8oogypm6wSvmQmRih4kOvCY0zc4nXN1nfxQLzFRsSQZCRN7waguQiUF6+qdQ2URIrK
	 Wsn6qoh+qnbH61OJYdOYjvDQAEentMzTlFoj8kvi4d5/IiP4T9ezpz2A9LAWLOLJCTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156943;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mmuwG0b199Aw7c3jYXas9Rqfgv3XapAAMqgCn5armRs=;
	b=0BvfOjSwqpT4RM9pF1G3aHNB5xeJ2aLC4qjMBnS0Ui6bKFISuKxskHKDqwIuvj45LUYD
	 htvN6CCpNixvtNru3vqJm062Dj36E4LRMmQsd2CsMsAx0nx4fr8FOyB3j/4u64sB451l2
	 KqgFpQXK7cq8dSOtoQAtC3vXDkjmVolz3sFHMjonf6nyFtlDI6Wi9GIhVqDYdrNoL1vjb
	 fTjMJOvM+/TN0pbbNLvLZy4WpF8WS0MuxxM6jIW6Mzt586fBwGgNYJoUrm5+92quyp+tw
	 l/w4W3VI+xXYnDGbVVu75Bp/1sYFsyyRLOVqconPCrFW95VRilAbVzG/3WwDOA2y9SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAem7agB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03DB2606A691
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 10:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAem7agB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 655941F00936;
	Sun, 13 Dec 2026 10:15:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797156942;
	bh=mmuwG0b199Aw7c3jYXas9Rqfgv3XapAAMqgCn5armRs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BAem7agB6gYjsaLWO7wE5rI5FhM9mqBEFKhpjeCWLN+zBIdRfcjsIv6YVh5gOnE5/
	 IQ85E/iWOk0MmoHArFBKIi/r2im3E9esWFtCMWsWlVfLiAAfAdxFe8kQTwvnfZdCxV
	 n8nCjLhoepWMiEqUZ0bc7NE35YYCioaXwb5YSCTDF9xIfhlZrgVvT4yTTIFqjjwKby
	 WjEhzh9IrYgvDKPRNBPMQC1f7tT8Ej7A1NygtTRHVAd7r2MzqYYqnVIEycls14hN5s
	 YbBnveW51mJNCgvfATpWPVg9CyzDtKYkpdr1E9T602CTVbjDdgssYwTr9BNqtro9jd
	 SeOxmWyimZ1cw==
Subject: Re: [PATCH net v2 1/2] net: ipa: ignore BYE before the modem's QMI
 service is known
From: netdev-bot+sashiko@kernel.org
To: muralikrishna2444b@gmail.com
Cc: elder@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
Date: Sun, 13 Dec 2026 10:15:41 +0000
Message-ID: <179715694192.3136.16637119215550587304@kernel.org>
In-Reply-To: <20261209095540.13069-2-muralikrishna2444b@gmail.com>
References: <20261209095540.13069-2-muralikrishna2444b@gmail.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In ipa_server_bye() (drivers/net/ipa/ipa_qmi.c:164) the new
  check returns early for every BYE while modem_sq.sq_family is 0.
- [Medium] net: ipa: data race on modem_sq across ipa_server_bye() and
  client paths

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is a use-
  after-free.

--

net: ipa: ignore BYE before the modem's QMI service is known

This patch makes ipa_server_bye() return early until
ipa_client_new_server() has filled in modem_sq. A BYE that arrives
between server setup and the modem's NEW_SERVER then no longer resets
the QMI handshake flags. The patch also orders the modem_sq stores
using smp_store_release() on sq_family, paired with smp_load_acquire()
in ipa_server_bye().

> diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
> index d771f3a71f94f..f71e1e29c130c 100644
> --- a/drivers/net/ipa/ipa_qmi.c
> +++ b/drivers/net/ipa/ipa_qmi.c
> @@ -154,6 +154,16 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
>  
>  	ipa_qmi = container_of(qmi, struct ipa_qmi, server_handle);
>  
> +	/* The server handle is set up before the client handle, and the
> +	 * modem's address is only known once ipa_client_new_server() has
> +	 * filled in modem_sq.  A BYE that arrives before then can't be
> +	 * tied to the modem, so ignore it.  The acquire pairs with the
> +	 * release in ipa_client_new_server(), which runs on the client
> +	 * handle's workqueue.
> +	 */
> +	if (!smp_load_acquire(&ipa_qmi->modem_sq.sq_family))
> +		return;

[Severity: Medium]
Can this early return leave indication_requested set for a modem instance
that has already gone away?

ipa_server_bye() is the only place that clears modem_ready,
indication_requested and indication_sent. The SSR notifier
ipa_modem_notify() in ipa_modem.c only calls ipa_uc_power(),
ipa_smp2p_notify_reset() and ipa_modem_crashed(). None of those touch
ipa->qmi.

The window where sq_family is 0 exists at initial setup. It opens again
after every modem BYE, because the memset below clears modem_sq.
Consider this sequence:

1. A modem instance sends INDICATION_REGISTER before the client handle
   has processed NEW_SERVER. The commit message says this can happen.
   ipa_server_indication_register() then sets:

	ipa_qmi->indication_requested = true;

2. That instance crashes or is stopped before NEW_SERVER is seen. The
   new check above drops its BYE.

3. On the next modem boot, ipa_client_new_server() fills in modem_sq
   and INIT_DRIVER succeeds, so modem_ready becomes true. uc_ready is
   already true on any SSR boot.

   ipa_qmi_ready() then calls ipa_qmi_indication(). It sees the stale
   indication_requested and sends INIT_COMPLETE before the new instance
   has registered. ipa_server_init_complete() sets indication_sent to
   true. On initial boot, ipa_qmi_ready() also clears initial_boot and
   calls ipa_modem_start().

4. The new instance then sends its own INDICATION_REGISTER, and
   ipa_qmi_indication() returns early:

	if (ipa_qmi->indication_sent)
		return;

   The new instance never receives INIT_COMPLETE after registering.

Before this patch, the modem's BYE in this window cleared these flags.
The follow-up commit "net: ipa: ignore BYE for nodes other than the
modem's" keeps the sq_family check ahead of its node check, so this
still applies at the end of the series.

The commit message also says:

    Before then the BYE can't be tied to the modem, so a BYE from the
    modem itself in that window is ignored too.

Is that accurate? ipa_server_indication_register() and
ipa_server_driver_init_complete() both receive the requester's struct
sockaddr_qrtr *sq. The modem's node is known as soon as either request
arrives.

Could that node be recorded there and matched against the BYE node?
That would filter unrelated BYEs without dropping the modem's own.

>  	/* The modem client and server go away at the same time */
>  	memset(&ipa_qmi->modem_sq, 0, sizeof(ipa_qmi->modem_sq));
>  

[ ... ]

> @@ -451,9 +461,10 @@ ipa_client_new_server(struct qmi_handle *qmi, struct qmi_service *svc)
>  
>  	ipa_qmi = container_of(qmi, struct ipa_qmi, client_handle);
>  
> -	ipa_qmi->modem_sq.sq_family = AF_QIPCRTR;
>  	ipa_qmi->modem_sq.sq_node = svc->node;
>  	ipa_qmi->modem_sq.sq_port = svc->port;
> +	/* Set last: ipa_server_bye() reads the node once this is set */
> +	smp_store_release(&ipa_qmi->modem_sq.sq_family, AF_QIPCRTR);
>  
>  	schedule_work(&ipa_qmi->init_driver_work);

[Severity: Medium]
Can storing sq_family last leave modem_sq torn when this races with
ipa_server_bye()?

qmi_handle_init() gives server_handle and client_handle separate
ordered workqueues. ipa_server_bye() runs on the server handle's
workqueue, ipa_client_new_server() runs on the client handle's
workqueue, and ipa_client_init_driver_work() runs on the system
workqueue through schedule_work(). Nothing in struct ipa_qmi
serializes access to modem_sq across these three contexts.

The release/acquire pair orders the stores here. It does not exclude
the plain memset() of modem_sq in ipa_server_bye().

Suppose sq_family is still AF_QIPCRTR when NEW_SERVER for a rebooted
modem is handled. That happens if the BYE from the previous instance
is still queued on the server handle. The modem keeps its QRTR node
id, so that BYE would also pass the node check added later in the
series. With this patch alone, a BYE from any unrelated node works
here too. This interleaving is then possible:

1. ipa_client_new_server() stores sq_node and sq_port.

2. ipa_server_bye() sees sq_family set and does the memset() of
   all of modem_sq.

3. ipa_client_new_server() does the smp_store_release() of
   sq_family and schedules init_driver_work.

modem_sq is left with sq_family set to AF_QIPCRTR and with sq_node
and sq_port both 0. Before this patch, the same interleaving left
sq_family at 0, so qrtr_sendmsg() rejected the address with -EINVAL.
Now the address passes that check. ipa_client_init_driver_work() then
sends INIT_DRIVER to node 0 port 0 instead of the modem, and the
handshake can stall.

The send side has a related problem that predates this patch.
ipa_client_init_driver_work() and ipa_server_init_complete() pass
&ipa_qmi->modem_sq straight to qmi_send_request() and
qmi_send_indication(). qrtr_sendmsg() checks addr->sq_family and
looks up addr->sq_node. qrtr_node_enqueue() then reads to->sq_node
and to->sq_port again for qrtr_tx_wait() and for the packet header. A
memset() in ipa_server_bye() between those reads can build the packet
and the TX flow accounting from a mix of old and zeroed fields.

All three contexts can sleep. Would a mutex in struct ipa_qmi be
simpler here? It would cover modem_sq and the readiness flags. The
senders could copy modem_sq into a local struct sockaddr_qrtr under
the lock and send from the copy. The early return in ipa_server_bye()
would then be a plain sq_family check under the same lock.

[Severity: High]
This is a pre-existing issue that this patch did not introduce. Can this
schedule_work() queue init_driver_work again after ipa_qmi_teardown() has
already cancelled it?

ipa_qmi_teardown() cancels the work before it stops the client handle's
receive worker:

void ipa_qmi_teardown(struct ipa *ipa)
{
	cancel_work_sync(&ipa->qmi.init_driver_work);

	qmi_handle_release(&ipa->qmi.client_handle);
	...
}

The client receive worker is only stopped inside qmi_handle_release().
That function clears sock->sk->sk_user_data and calls
cancel_work_sync(&qmi->work).

The worker may handle a NEW_SERVER for the modem service in between.
That can happen if a modem restart races with ipa_remove() or shutdown,
or if a NEW_SERVER is already queued on the socket.
ipa_client_new_server() then queues init_driver_work on system_wq again,
and nothing cancels it. The destroy_workqueue(qmi->wq) call in
qmi_handle_release() does not flush work on system_wq.

After ipa_remove()->ipa_teardown()->ipa_qmi_teardown() returns,
ipa_remove() calls kfree(ipa). ipa_client_init_driver_work() can then
run on the freed struct ipa, starting with:

	ret = qmi_txn_init(qmi, &txn, NULL, NULL);

That call takes txn_lock and allocates from the txns idr of a
client_handle that has already been released and memset, or freed. If
the work runs before kfree(), it still operates on a client_handle that
is being released at the same time.

Would calling cancel_work_sync(&ipa->qmi.init_driver_work) after
qmi_handle_release(&ipa->qmi.client_handle) close this window? Moving
the existing cancel there would also work.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209095540.13069-1-muralikrishna2444b%40gmail.com
