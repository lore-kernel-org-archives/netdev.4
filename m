Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084674;
	b=ST5vHCAsf2bi1s+ZWHuaRcGbAJ/2CUS+EHmNkpdWnx+JEHkaph6/J59QWX9aAAxiY0p9
	 NOpxfotEVfUqIa/c8Fc5oahRTao+dK90E2VRlBk2VC216roKJlkGCi4ScS27ONEW2nPeq
	 Jj7yL3CFOLJvW76CD6pvFOhwQx8jyEB8D0ennxmmx9RXh4ZT7+cqUD18PECY6IKtPDT7d
	 tQGo+L86Rl+aGNYpnCuoHeBHglMWbP9UaWt8c7GE5SRBL44409dwZDO+jBDg/a4OIX77c
	 ioo5pONR96v6Fn+nT2YDBnRrSWpk7gH2KGr74J2ovrsXFIIAhbVplPk7dHOz9xrns9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084674;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/MSDL6wA1PlezV7X+JnwMRBgljH6Q6lt0AZLc+BoMZw=;
	b=ma5LLcMeQXjcG+g6gFYH9XmORxqKATrbez7dPY9ffhBt6cQYJlt4uPSLKFfQxRCC3FbL
	 3be+X3BTislHLy0vn2S/DyM/TndW0i6gqeRYDLzG2KYHiNflHpfuyHrdSRUNfqacaAZWG
	 wiDe7QjPIhf2RAn0078c4Y3gSiStLtLBi3+ux6nzEFfOT7NLQaBAhd0wuLy0adhS/F8nT
	 j7pH1ykmeIDPeKFY1MnB2KlYgxs3+7E04Vg8X3WZD44e+DEoIktV0vdvdOlXygmudULWp
	 Dx6LDIVEExZmazK9izeBg9nDVIKVvS/1BltOihD6EC3m8RikdHF9jo7NDTLcDryQ7OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LM/wSk8j";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0982A606A686
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 14:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LM/wSk8j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E5A41F01562;
	Sat, 12 Dec 2026 14:11:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084673;
	bh=/MSDL6wA1PlezV7X+JnwMRBgljH6Q6lt0AZLc+BoMZw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LM/wSk8jq7aEqDdbAtxU3Fg6wPYXGiNlGtBX+592FfCAVTR7QaTyg7sSjlmn72ogC
	 CG1P2+1hfeBnoVNbg2xNQxTP/n9ZCr6KhwecMGD7NaqYvo/1qO1E6qtCqGvWUXv1Dy
	 5Md3d1k4T5u7LL9Tykl2E9kpOzZkT2EJM5wyD7pkRkdaSjnvUQWz9wBvc17qYV0+o9
	 KhX0yx4OzTTRqATlzAJQPe2LpuY8WluaEfQa6+6XY+IX6QBwXkYv5KSV8Arg8p8/jP
	 eSyEk9Nr+6bPLkB/HgKbIbWK+ktIjN9z50eibqdwFrG50f6M5k2rQ3NtkQtNS3IKbJ
	 nKZ36Sqc/DHaw==
Subject: Re: [PATCH v3 09/11] net/xsc: report link state changes
From: netdev-bot+sashiko@kernel.org
To: tianx@yunsilicon.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, leon@kernel.org,
 huangjunxian6@hisilicon.com, weihg@yunsilicon.com, netdev@vger.kernel.org,
 kerneljasonxing@gmail.com
Date: Sat, 12 Dec 2026 14:11:12 +0000
Message-ID: <179708467259.3148.5607369837117993607@kernel.org>
In-Reply-To: <20261208120517.692010-10-tianx@yunsilicon.com>
References: <20261208120517.692010-10-tianx@yunsilicon.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] If the vport-state query fails, the carrier is left stale and
  nothing re-queries it.
- [Low] The commit message says the carrier now tracks the link 'instead
  of being set once at open'.
- [Low] The patch adds `struct mutex state_lock` to struct xsc_adapter
  and initialises it with mutex_init() in xsc_eth_probe(), but never…
- [Low] net/xsc: missing release-acquire ordering on link_event_handler

--

net/xsc: report link state changes

This patch adds a vport state query to the PCI layer. xsc_eth_open() and a
new link event handler registered with the PCI layer use it to set the
carrier. A state_lock mutex is added to serialize open and close against
the link event handler.

> The interface's carrier has to follow the physical link, which the
> firmware can change while the interface is up. Query the virtual port
> state and re-query it on every port event, so the carrier tracks the
> link instead of being set once at open.

[Severity: Low]
Is the "instead of being set once at open" part accurate?

In the parent commit ("net/xsc: add the single TX/RX channel"),
xsc_eth_open() never called netif_carrier_on(). The only carrier calls
were netif_carrier_off() in xsc_eth_netdev_init() and xsc_eth_close().

That parent commit also says the interface "must not be opened".

As far as I can tell, this patch is the first one that turns the carrier
on at all. Could the commit message say that, rather than describe it as a
change to existing behaviour?

> diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/main.c b/drivers/net/ethernet/yunsilicon/xsc/net/main.c
> index e259d47213d0c..172fd8cbc9853 100644
> --- a/drivers/net/ethernet/yunsilicon/xsc/net/main.c
> +++ b/drivers/net/ethernet/yunsilicon/xsc/net/main.c

[ ... ]

> @@ -839,24 +903,43 @@ static void xsc_set_port_admin_status(struct xsc_adapter *adapter,
>  static int xsc_eth_open(struct net_device *netdev)
>  {
>  	struct xsc_adapter *adapter = netdev_priv(netdev);
> +	bool link_up;
>  	int ret;
>  

[ ... ]

>  	adapter->opened = true;
> -
>  	xsc_set_port_admin_status(adapter, XSC_PORT_UP);
>  
> -	return 0;
> +	ret = xsc_eth_get_link_status(adapter, &link_up);
> +	if (ret) {
> +		netdev_warn(netdev, "failed to query link status, err=%d\n", ret);
> +		ret = 0;
> +	} else if (link_up) {
> +		netdev_info(netdev, "Link up\n");
> +		netif_carrier_on(adapter->netdev);
> +	} else {
> +		netdev_info(netdev, "Link down\n");
> +	}

[Severity: Medium]
If xsc_eth_get_link_status() fails here, open still returns success. The
HCA is enabled and the port is admin up, but the carrier stays off.

The carrier is always off when we get here, because xsc_eth_netdev_init()
and xsc_eth_close() both call netif_carrier_off().

What queries the link again after this? The only other path is
xsc_event_work()->xsc_eth_link_event_handler(). That path runs only when
the firmware reports XSC_CMD_EVENT_RESP_CHANGE_LINK:

xsc_event_work() {
    ...
		if (event & XSC_CMD_EVENT_RESP_CHANGE_LINK) {
			...
			handler = READ_ONCE(xdev->link_event_handler);
			if (handler)
				handler(xdev);
    ...
}

If the physical link is already up and stays up, can the interface show
no carrier indefinitely?

The link event handler has the same gap:

xsc_eth_link_event_handler() {
    ...
	err = xsc_eth_change_link_status(adapter);
	if (err)
		netdev_err(adapter->netdev, "failed to change linkstatus, err=%d\n",
			   err);
    ...
}

Say the query fails while handling a link-down event. The event is
consumed, and the carrier stays on over a dead link until the next event
or an admin down/up.

xsc_core_query_vport_state()->xsc_cmd_exec() can fail with -ETIMEDOUT. It
can also return an error that xsc_cmd_status_to_err() maps from a non-zero
firmware status.

Would it make sense to treat a failed query as link down, or to schedule a
retry? In either failure case the carrier no longer tracks the link, which
is what the commit message promises.

The same code is still present at the end of the series, in "net/xsc: add
the receive path".

> +
> +	goto out;
>  
>  err_sw_deinit:
>  	xsc_eth_sw_deinit(adapter);
> +out:
> +	mutex_unlock(&adapter->state_lock);
>  	return ret;
>  }

[ ... ]

> @@ -1027,6 +1114,8 @@ static int xsc_eth_probe(struct auxiliary_device *adev,
>  	adapter->xdev = xdev;
>  	xdev->eth_priv = adapter;
>  
> +	mutex_init(&adapter->state_lock);
> +

[Severity: Low]
Is anything ordering the adapter setup in xsc_eth_probe() against the
handler becoming visible to xsc_event_work()?

xsc_irq_event_register() stores xdev->link_event_handler with a plain
WRITE_ONCE(), and xsc_event_work() loads it with a plain READ_ONCE()
before calling handler(xdev). The event workqueue and the event IRQ
are already live when xsc_eth_probe() runs, since xsc_irq_eq_create()
is called before xsc_adev_init() in xsc_pci_init().

xsc_eth_link_event_handler() then reads xdev->eth_priv and passes
adapter->state_lock to mutex_lock(). Neither load has an address or
data dependency on the handler pointer, only a control dependency
through the call. On arm64, powerpc or riscv, can the worker observe
the new handler but stale contents of eth_priv or state_lock?

xsc_eth_probe() also sets xdev->eth_priv before calling mutex_init()
on state_lock, so a handler that sees the adapter can find a mutex
that was never initialized. With CONFIG_DEBUG_MUTEXES or lockdep
enabled, mutex_lock() would then warn on the lock magic or on the
zeroed dep_map.

On a non-debug build the mutex comes zeroed from alloc_etherdev() and
opened is still false, so the practical impact is small. The window in
this probe path is also narrow, since the firmware commands issued by
xsc_eth_nic_enable() sit between mutex_init() and the register call.
That only helps the writer side though; it does not order the loads on
the worker CPU.

Would it make sense to publish the handler with smp_store_release() in
xsc_irq_event_register() and read it with smp_load_acquire() in
xsc_event_work(), and to call mutex_init() before xdev->eth_priv is
set? xsc_irq_event_register() is exported, so any other caller would
depend on the same ordering.

This is still present at the end of the series.

[Severity: Low]
Is there a matching mutex_destroy() for state_lock?

The probe error paths (err_unregister_event and err_free_netdev) and
xsc_eth_remove() all call free_netdev(). free_netdev() frees the
netdev_priv memory that holds the mutex, and mutex_destroy() is never
called first.

Should mutex_destroy(&adapter->state_lock) be called before free_netdev()
on both paths? This is still missing at the end of the series.

>  	err = xsc_eth_nic_init(adapter);
>  	if (err) {
>  		netdev_err(netdev, "xsc_eth_nic_init failed, err=%d\n", err);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208120454.692010-1-tianx%40yunsilicon.com
