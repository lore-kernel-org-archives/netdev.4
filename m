Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765919;
	b=QMSyPO+InHD/10rK/pdFmMQ8pvymLcpP/oRW4UfPlnbWtVncOxN6iHDE8e/rJjihTuPn
	 efUVAEihqDzWN7tmH11GzaaHewZlIDM1Fdc4n1S2IUlLscaOxTnI63Xpk4ykAWT8zT4yy
	 VIcJtjty6k6TyNKVex68yqyfPfm/AmDnrAH8Jco2sGgCj5ELQyM9292CeYBWudp8hmDtM
	 qfUzQJvaVX1xLTxr7NjNxdh/UCPdbN/zPMJBBuftAZagdBOT3Es5k+mAfc6tAPcJBoK39
	 rSp/DM3B1g5d4ZM1tV8ag9ZwyOWZfzQu1nSIKp4Hhimj9+ebMYhUUHNKXoFdb1E2Knw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765919;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5Neccp6Wb6yVXKIeOHH4ndx7+vbu0nh8fPzspYhl/6k=;
	b=oHbxdncA4oKk3Sj+DCxjhA3IkQoPRPLPZQF3Xj+8X6baZX2dqopnzGdefOPVHPRTsOIi
	 Rvx6OBW2xLHRjrRmuRqVqB/+dwqci1xHuI+i638F7RZfs1bgPWMvF1OJ0EGSBqrpj2nja
	 7kHwDdWW/8Tf4cVnvnLje4oyZfzZltCCO79BEf8brO+JEFSgrD7fdZ6ChRdKzlCRGdOQY
	 lyCctIaFDbumgM23WoPDUWZ7xOP/ckhJSP3T/B0SOfXobYvI7mZ2cWYQSw4kh41Bxm2oT
	 dKrDBh2DMCG1HIl+AJJTvSzudaREclWxITfkSzarns5Nf1e+rpbaRvpCsKvQfue1AwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMoTogpv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D303606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 11:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMoTogpv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A26891F000D9;
	Sun, 20 Dec 2026 11:25:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797765919;
	bh=5Neccp6Wb6yVXKIeOHH4ndx7+vbu0nh8fPzspYhl/6k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QMoTogpvapVqhUcOF5YansoHYIp3tR34DiztFBn/nHECYywwqJanRMm2fgjRGtwni
	 2hhzBLBbrfylhAWOYxRfIVBHDp0nbM14jQriGkazliR3phXEmtQOCpmsGjoyA0p0cB
	 g5jG1oaupClOcj4X1eUwwvzHRZ6zUUekptBdjAwKc3ug3AftnbmcFeOfwPcieTwpPD
	 JzW1FzZH9YiioCH1aZcgNhcwrdVsujtTW0RRl+jP/AHuvnMWg1V0Rsbdtv66RZ/Nta
	 Hxn6X4W/uqLVqf8jVtgMovt8eC5kxLmDxzgt6nF6bPDDvghAllJfGkFHwHziih8Yui
	 EOls5iTlDS/bQ==
Subject:
 Re: [PATCH net v3 1/5] net: ipa: protect the QMI handshake state with a mutex
From: netdev-bot+sashiko@kernel.org
To: muralikrishna2444b@gmail.com
Cc: elder@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
Date: Sun, 20 Dec 2026 11:25:18 +0000
Message-ID: <179776591817.3147.14336044984756224295@kernel.org>
In-Reply-To: <20261216102231.10232-2-muralikrishna2444b@gmail.com>
References: <20261216102231.10232-2-muralikrishna2444b@gmail.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In ipa_client_init_driver_work() (drivers/net/ipa/ipa_qmi.c),
  the mutex is released after modem_sq is copied (line 437).
- [Low] Part of the commit message is wrong.

Pre-existing issues:
- [High] ipa_qmi_teardown() calls cancel_work_sync(&init_driver_work)
  (line 553) before qmi_handle_release(&client_handle) (line 555).
- [Medium] ipa_server_bye() never reads its `node` argument.

--

net: ipa: protect the QMI handshake state with a mutex

This adds a mutex to struct ipa_qmi that covers modem_sq and the handshake
flags. The server and client QMI handlers and init_driver_work take it.
ipa_client_init_driver_work() copies modem_sq under the mutex and waits
for the INIT_DRIVER response without holding it.

> And a flag set by one handler can be cleared by a BYE
> between the store and the readiness check that follows it.

[Severity: Low]
Is this part of the commit message accurate?

Earlier, the message names the server handle's two request handlers. Those
are ipa_server_indication_register() and
ipa_server_driver_init_complete(). qmi_handle_init() gives each handle an
ordered workqueue:

drivers/soc/qcom/qmi_interface.c:qmi_handle_init() {
    ...
	qmi->wq = alloc_ordered_workqueue("qmi_msg_handler", 0);
    ...
}

qmi_data_ready_work() handles control packets and requests in the same
loop. For the server handle, qmi_recv_ctrl_pkt()->qmi_recv_bye()->
ipa_server_bye() therefore never runs at the same time as the request
handlers. The client handle's ipa_client_ops has no .bye callback.

The only store-then-check sequence that a BYE seems able to interrupt is
in ipa_client_init_driver_work(), which isn't a handler. The mutex in the
server handlers still looks necessary, but the reason is init_driver_work
and ipa_client_new_server().

Could the commit message describe that case instead? Later patches in the
series change the code but leave this text as it is.

> diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
> index d771f3a71f94f..fd9cac6f0ec14 100644
> --- a/drivers/net/ipa/ipa_qmi.c
> +++ b/drivers/net/ipa/ipa_qmi.c

[ ... ]

> @@ -154,6 +160,8 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
>  
>  	ipa_qmi = container_of(qmi, struct ipa_qmi, server_handle);
>  
> +	mutex_lock(&ipa_qmi->mutex);
> +
>  	/* The modem client and server go away at the same time */
>  	memset(&ipa_qmi->modem_sq, 0, sizeof(ipa_qmi->modem_sq));

[Severity: Medium]
This is a pre-existing issue, but ipa_server_bye() never uses its node
argument. qmi_recv_bye() calls ops->bye(qmi, node) for every QRTR node that
goes away, not just the modem's.

Suppose an unrelated remote processor such as the ADSP, cDSP or WLAN stops.
Wouldn't this wipe modem_sq and clear modem_ready, indication_requested and
indication_sent while the modem is still running?

The comment above the function says "All QMI clients from the modem node
are gone", but nothing checks that. This patch only moves the unfiltered
reset under the new mutex.

Later in the series, "net: ipa: ignore BYE for nodes other than the
modem's" and "net: ipa: ignore BYE before the modem's node is known" add
node filtering here.

>  
> @@ -162,6 +170,8 @@ static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
>  	ipa_qmi->modem_ready = false;
>  	ipa_qmi->indication_requested = false;
>  	ipa_qmi->indication_sent = false;
> +
> +	mutex_unlock(&ipa_qmi->mutex);
>  }

[ ... ]

> @@ -415,6 +430,13 @@ static void ipa_client_init_driver_work(struct work_struct *work)
>  	ipa = container_of(ipa_qmi, struct ipa, qmi);
>  	dev = ipa->dev;
>  
> +	/* Send to a copy of the modem's address.  We can't hold the mutex
> +	 * while we wait for the response, and modem_sq can change then.
> +	 */
> +	mutex_lock(&ipa_qmi->mutex);
> +	sq = ipa_qmi->modem_sq;
> +	mutex_unlock(&ipa_qmi->mutex);
> +

[ ... ]

> @@ -432,8 +454,10 @@ static void ipa_client_init_driver_work(struct work_struct *work)
>  		dev_err(dev, "error %d awaiting init driver response\n", ret);
>  
>  	if (!ret) {
> +		mutex_lock(&ipa_qmi->mutex);
>  		ipa_qmi->modem_ready = true;
>  		ipa_qmi_ready(ipa_qmi);		/* We might be ready now */
> +		mutex_unlock(&ipa_qmi->mutex);

[Severity: Medium]
What happens if a BYE arrives while qmi_txn_wait() is waiting and the
mutex is not held?

ipa_server_bye() runs on the server handle's own workqueue. It can take
the mutex during the wait and reset the handshake:

ipa_server_bye()
    memset(&ipa_qmi->modem_sq, 0, sizeof(ipa_qmi->modem_sq));
    ipa_qmi->modem_ready = false;
    ipa_qmi->indication_requested = false;
    ipa_qmi->indication_sent = false;

If the departed modem's response has already completed the transaction,
this code sets modem_ready back to true. It doesn't check whether that
reset happened. Nothing is saved with the copy of modem_sq that could be
checked again here, such as a generation count.

After the first boot, initial_boot is false and uc_ready is never cleared.
Could ipa_qmi_ready() then call ipa_modem_start() immediately, or on the
restarted modem's first request, before that modem has answered its own
INIT_DRIVER?

Later in the series, "net: ipa: ignore a stale INIT_DRIVER response" adds a
modem_gen counter. ipa_server_bye() increments it, and this path checks it
before setting modem_ready.

[ ... ]

> @@ -530,4 +557,6 @@ void ipa_qmi_teardown(struct ipa *ipa)
>  
>  	qmi_handle_release(&ipa->qmi.server_handle);
>  	memset(&ipa->qmi.server_handle, 0, sizeof(ipa->qmi.server_handle));
> +
> +	mutex_destroy(&ipa->qmi.mutex);
>  }

[Severity: High]
This isn't a bug introduced by this patch, but can init_driver_work run
after this mutex_destroy()?

ipa_qmi_teardown() cancels the work before it releases the client handle:

drivers/net/ipa/ipa_qmi.c:ipa_qmi_teardown() {
	cancel_work_sync(&ipa->qmi.init_driver_work);

	qmi_handle_release(&ipa->qmi.client_handle);
	...
}

Between these two calls, the client handle's worker can still handle a
NEW_SERVER. ipa_client_new_server() then queues the work on system_wq
again:

	schedule_work(&ipa_qmi->init_driver_work);

qmi_handle_release() only waits for the handle's own worker, not for
system_wq. So ipa_client_init_driver_work() could run after client_handle
has been zeroed and the mutex destroyed. If ipa_remove() has finished, it
could also run after struct ipa has been freed. It would then call
mutex_lock() on the destroyed mutex and qmi_txn_init() on the zeroed or
freed handle.

This ordering predates the patch; the patch adds the mutex as one more
object that is torn down too early. Later in the series, "net: ipa: don't
let init_driver_work run after QMI teardown" replaces cancel_work_sync()
with disable_work_sync(), so a later schedule_work() does nothing.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216102231.10232-1-muralikrishna2444b%40gmail.com
