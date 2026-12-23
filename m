Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068772;
	b=d6oOvdZLb4+2sxKefMyBAgtYGMfZKGoPZ08FDcBoO2r+4NaFDsFRDXhtGAXobYaFtkaQ
	 9+bwwhlFss172Wv2AhL0wvHjnOkkkGB3SQxgmBzV1L0IQk78gaYEwFcGz0CK+w3S5DCmv
	 a/5T4Axv2dLdqnRPndA+KHggM08DsSOIDa8wfMjOZ5BXiC91Wzfjwo1zAJWjG8Ktn2Qfp
	 gnhBEPrb2maC6EwNqYfQzQVn5hQu0WW/YyYpcDLkM97mqDxjyJmUa/8jh1xJebXu4xI40
	 cOssZy3kXJ89JzV+qDRmBxFEWhcvqiTwFglexEYpFmHm7oqTlz2bSA/sXIoSC3ivZzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068772;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5OF65oYFM3WNvUbkXOf8hMs8P5I35CwdciZuoO9mg3I=;
	b=uEQpJjRh5k4PIU8CIBo6lZzbet2WuxL89hGE5vYtJ7vG0zM3PYZCugBkGD/umB0lYDI3
	 Xs2D9WxJqhjTDEjixh8AcRwGov/sElwR2smwSllybAR0egdQ6WGaCSgFlId2vAxsmth7m
	 UT7LPHOyLcDiqykDJu/2eexFAMrMZguD4PReduQaiJXoGEdpowYuiHMH8p7aWwxXJVtDl
	 kK8PJkDxImN5BTyUX+98kn6B+vKS78DLg/IjF/w4Wke0ZNcNF2+Fl5MGhSp/pV5NcAWGf
	 JR0JNZxCb7O71jMaQuxykNS/GnnXPIH+QkpFTnFuon8htqXiBi7Ts9Kt0lg2kJICTZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AT1qRO/S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D18606A33E
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 23:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AT1qRO/S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 176491F000D9;
	Wed, 23 Dec 2026 23:32:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798068771;
	bh=5OF65oYFM3WNvUbkXOf8hMs8P5I35CwdciZuoO9mg3I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AT1qRO/So5WIBYojI4wCb4wmfKamCIVyC4bioIrqGyUp5MIWv2tYLN9aTdgMlDz1h
	 GA4kDY2AuFc686kuBNGOBPUE3c7DsUQa9WvUB1UgF2UJsV0kLXuMqcJpPvpMQMdUU3
	 1Y9f28fBYWLbC3tLaCBy0Iebny+ekuIFtkR1ZCionaIo51Z3oNy8UKTL7IyGiTipQa
	 QQ8Frmx83/lEppIjRHGRWlzGQ3Hs1YEVcnoSzwJR/fcsg3tqalHYX+LAjf9vpeMzbA
	 G5dCJ5DIuo0zRvxiejOchHi9glH6L5fHobktQbqWBaaK0LYRghkcwuXHlNjAx9K3ED
	 6vFAgy4yJ2W3A==
Subject:
 Re: [PATCH] net: ftgmac100: Fix use-after-free of NC-SI device on remove
From: netdev-bot+sashiko@kernel.org
To: jacky_chou@aspeedtech.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, joel@jms.id.au, netdev@vger.kernel.org
Date: Wed, 23 Dec 2026 23:32:50 +0000
Message-ID: <179806877056.179043.16700979778074024525@kernel.org>
In-Reply-To: <20261221-b4-fix-ftgmac100-ncsi-remove-uaf-v1-1-a69b2dd513b0@aspeedtech.com>
References: <20261221-b4-fix-ftgmac100-ncsi-remove-uaf-v1-1-a69b2dd513b0@aspeedtech.com>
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

Critical: 0 · High: 1 (1) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch does not fully close the use-after-free its commit
  message says it fixes.
- [Medium] After ncsi_unregister_dev() frees the structure,
  ftgmac100_remove() leaves priv->ndev pointing at freed memory and…
- [Low] The commit message gives the wrong reason why simply swapping
  ncsi_unregister_dev() and unregister_netdev() would fail.

Pre-existing issues:
- [High] ncsi_unregister_dev() (net/ncsi/ncsi-manage.c:1955-1973)
  kfree()s ndp, which embeds ndp->requests[] and each request's…

--

net: ftgmac100: Fix use-after-free of NC-SI device on remove

This patch adds a dev_close() call under RTNL at the start of
ftgmac100_remove(). The interface is brought down and NC-SI is stopped
before ncsi_unregister_dev() frees the NC-SI device. The aim is to stop
unregister_netdev() from calling ftgmac100_stop() on the freed priv->ndev.

> Simply swapping the two calls isn't enough: ncsi_unregister_dev() also
> does dev_remove_pack() to drop the NC-SI packet type handler, and
> unregister_netdev() while the interface is still up would then run
> ndo_stop (closing it, dropping the packet handler reference) only
> *after* netdev_run_todo() has already checked dev->ptype_specific is
> empty, reintroducing the BUG_ON(!list_empty(&dev->ptype_specific))
> crash that commit 3d5179458d22 ("net: ftgmac100: Fix crash when
> removing driver") fixed by putting ncsi_unregister_dev() first.

[Severity: Low]
Is this description of the mechanism accurate?

ftgmac100_stop() only calls ncsi_stop_dev(). Neither of them adds or
removes a packet handler. The NC-SI ptype is added only by dev_add_pack()
in ncsi_register_dev() and removed only by dev_remove_pack() in
ncsi_unregister_dev().

Also, unregister_netdevice_many_notify() closes the device (ndo_stop)
well before rtnl_unlock()->netdev_run_todo() runs.

With a plain swap, dev_remove_pack() would only run after
unregister_netdev() returns. The NC-SI ptype would then still be on
dev->ptype_specific when netdev_run_todo() reaches:

    BUG_ON(!list_empty(&dev->ptype_specific));

Commit 3d5179458d22 also blames the BUG_ON on the NC-SI packet handler
still being registered.

The conclusion is right. Could the explanation of the mechanism be
corrected?

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index 6d2fe5c2f3903..7cfd9fb9a57e5 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c
> @@ -2107,6 +2107,18 @@ static void ftgmac100_remove(struct platform_device *pdev)
>  	netdev = platform_get_drvdata(pdev);
>  	priv = netdev_priv(netdev);
>  
> +	/*
> +	 * Bring the interface down (stopping NC-SI) while priv->ndev is
> +	 * still valid. ncsi_unregister_dev() frees it, and unregistering
> +	 * the netdev while it's still up would otherwise call ndo_stop,
> +	 * which touches priv->ndev, after it has already been freed.
> +	 * dev_close() is a no-op if the interface is already down, so
> +	 * unregister_netdev() won't try to close it a second time.
> +	 */
> +	rtnl_lock();
> +	dev_close(netdev);
> +	rtnl_unlock();

[Severity: High]
Can the interface be brought back up between this rtnl_unlock() and
unregister_netdev()?

RTNL is dropped here, but the netdev is still registered and still
marked present. The driver never calls netif_device_detach(), and
priv->use_ncsi stays true. __dev_open() only checks
netif_device_present().

Any RTNL holder can reopen the interface in this window. Examples are
"ip link set up", a network manager reacting to the NETDEV_DOWN event
that dev_close() sends, or a bond or bridge master. The sequence would
be:

ftgmac100_remove()
  rtnl_lock(); dev_close(netdev); rtnl_unlock();
                                     __dev_open()
                                       ftgmac100_open()
                                         ncsi_start_dev(priv->ndev)
  ncsi_unregister_dev(priv->ndev)
    kfree(ndp)
  unregister_netdev(netdev)
    ftgmac100_stop()
      ncsi_stop_dev(priv->ndev)   <-- ndp already freed

ncsi_stop_dev() leaves nd->state as ncsi_dev_state_functional through
ncsi_report_link(). So the ncsi_start_dev() call inside the window is
accepted, and it schedules ndp->work.

ncsi_unregister_dev() then frees ndp while the interface is up.
unregister_netdevice() sees IFF_UP and calls ftgmac100_stop(). That walks
the freed package list, writes nd->state and nd->link_up, and calls
nd->handler(). This is the same use-after-free the commit message
describes.

The reopen can also land after ncsi_unregister_dev() but before
unregister_netdev() takes RTNL. In that case ftgmac100_open() calls
ncsi_start_dev() on the freed ndp and does schedule_work() on a
work_struct inside the freed allocation.

Holding RTNL across ncsi_unregister_dev() would deadlock instead. That
function calls disable_work_sync(&ndp->work), and ncsi_configure_channel()
takes rtnl_lock() in the ncsi_dev_state_config_apply_mac state.

Would it work to latch the teardown state in the same RTNL section as
dev_close()? One option is netif_device_detach(), so that __dev_open()
returns -ENODEV. Another is to clear use_ncsi/ndev and check it in
ndo_open and ndo_stop.

> +
>  	if (priv->ndev)
>  		ncsi_unregister_dev(priv->ndev);

[Severity: Medium]
After ncsi_unregister_dev() frees the NC-SI device, priv->ndev still
points at the freed memory and priv->use_ncsi is still true. Should
priv->ndev be cleared here, as the error path in ftgmac100_probe_ncsi()
does?

ftgmac100_probe_ncsi() {
    ...
	if (priv->ndev)
		ncsi_unregister_dev(priv->ndev);
	priv->ndev = NULL;
    ...
}

The commit message lists "priv->ndev is never cleared afterwards" as part
of the bug, but the patch still doesn't clear it.

Clearing the pointer alone wouldn't be enough, though.
ftgmac100_open() and ftgmac100_stop() only check priv->use_ncsi:

	if (priv->use_ncsi)
		ncsi_stop_dev(priv->ndev);

ncsi_dev is the first member of ncsi_dev_priv, so ncsi_stop_dev(NULL) or
ncsi_start_dev(NULL) would oops on a NULL dereference. Those call sites
would need to check priv->ndev, or use_ncsi would need to be cleared
too.

The only path to the dangling pointer I found is the reopen window
described above. This is the pointer-invalidation side of the same
problem.

[Severity: High]
This is a pre-existing issue, not one introduced by this patch. Can
NC-SI request timers fire on freed memory after ncsi_unregister_dev()?

ncsi_xmit_cmd() arms a one second timer for every command it sends:

	nr->enabled = true;
	mod_timer(&nr->timer, jiffies + 1 * HZ);

That covers channel monitor GLS commands, configuration steps from
ndp->work and netlink-driven commands. ncsi_unregister_dev() then does:

	dev_remove_pack(&ndp->ptype);

	list_for_each_entry_safe(np, tmp, &ndp->packages, node)
		ncsi_remove_package(np);
	...
	disable_work_sync(&ndp->work);

	kfree(ndp);

ndp embeds ndp->requests[] and the timer_list of each request.

None of ncsi_stop_dev(), ncsi_remove_package()/ncsi_remove_channel() or
ncsi_unregister_dev() cancels these timers. Only nc->monitor.timer is
deleted, in ncsi_stop_channel_monitor(). Because dev_remove_pack() runs
first, no response can arrive to release a pending request.

Suppose a command was sent less than a second before unbind and has had
no response. ncsi_request_timeout() would then read nr->ndp and take
ndp->lock from freed memory. ncsi_free_request() would write to the
freed request and call consume_skb() on nr->cmd. If the memory is reused,
the armed timer_list inside the freed slab object could also corrupt the
timer wheel.

The new dev_close() before ncsi_unregister_dev() in ftgmac100_remove()
doesn't prevent this. Would ncsi_unregister_dev() need to shut down the
outstanding request timers before kfree(ndp)?

>  	unregister_netdev(netdev);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221-b4-fix-ftgmac100-ncsi-remove-uaf-v1-1-a69b2dd513b0%40aspeedtech.com
