Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506573;
	b=oOozib3Cb+XQKCgtPAWIOD7uEWpr8oC4p/nxxFpMD86JlGtkQu4k2G8rrLlL2LXjM5OO
	 lemsG3j9nim7MAfx6YgmwZ7hJx0tRL04FL0brPqend18qkJeDJXUvt9rU0cHRUuiqcQhI
	 TZN8HX3L6aqG4ugwr+yXAC+d9PWa4aXhXV3kGkzXE2pbfcYd/2vJcYyP4CzWr3RoU9ggm
	 yFTQQMm7KB2N1vMh5+MJXcKUdX8NFeracmiTCWgAcQNJXvAKlqQPMOWl+/2uIPjyKKz7c
	 ixJcAiyJqYHiOVZ/DuOitcRljAzlkcnx9am5v82ukbFdlYnvb8EnJLMPsON2CbmGq0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506573;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+4OWd5juPJV2MqaTNDQCwe9MxVFj0tmx+RV4WgCR5zk=;
	b=Ok8xtwBmCE/UA0WqqXXhnnSYIDV1DvecvW0iW6CnSZPS7QAcsG4qLjRRXxV4PrBIO1O5
	 SFSnvsnc9+LkAfe5EMCEHi/eMT0vXiRAxh3+d1ycoUp/ZRNo4k+zY5IQsDHHv/So88NDB
	 dlyJtIS8ePjfnIQmDPSwL4hSnFhhG+qglmLjdEZc5C/MJgcl4CI0rRAkZkaWueR0V2GPA
	 +A5YkvrRfgK8zj6nIWvTfATVaySTf2BnRhcGOIUSGDc+djSrCxl/lyvYUvLTaN0n34/d8
	 z4WoTjwmrO99NptoC6uTq9fJOvKs5SpWR/qJsA1PnVzGx+Q+clUkn9Mb2ssqIbRPRfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMhJSjJA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672E3606A684
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMhJSjJA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B599D1F00936;
	Thu, 17 Dec 2026 11:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506573;
	bh=+4OWd5juPJV2MqaTNDQCwe9MxVFj0tmx+RV4WgCR5zk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lMhJSjJAxBVbDQIHsmPfr9OmSO7ul4o9NK3PMIorxsWu1S5AynS18vAXV7/JkQ/n3
	 06+sgj9tyIK5Mhkd2Wp+8EcbA9YHxDLelwVD0bgpWU1Yf4kVB4M1ENP2y/GmqIMLWu
	 zHB3gGKuGQNWLJaGVai513YzM7BXj7RkHif3EuG6Y/lf0nMsKlG3Pd/NK1TE++EjOc
	 ywo3sij4XkdFWM27c+4BzZYoZcgaRFVEA6KCpzaKA/QFg1cDBljLwzdu2OWIGY0zkz
	 Hw+5jt5dmda8w2Uz1RIe96iwQnfbnjo6yMHz9K/6BS4rvRd+Ym23TuSD9NiZlkPI1x
	 Bn/q2IV0xNL0A==
Subject: Re: [PATCH net 5/5] dpaa2-switch: Stop the MAC before disconnecting
 it at runtime
From: netdev-bot+sashiko@kernel.org
To: josua@solid-run.com
Cc: ioana.ciornei@nxp.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux@armlinux.org.uk, ruxandra.radulescu@nxp.com, netdev@vger.kernel.org,
 andrew@lunn.ch
Date: Thu, 17 Dec 2026 11:22:52 +0000
Message-ID: <179750657232.3147.9479258148387695895@kernel.org>
In-Reply-To: <20261214-dpaa2-crashes-v1-5-6e48e8b23bb4@solid-run.com>
References: <20261214-dpaa2-crashes-v1-5-6e48e8b23bb4@solid-run.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] dpaa2_switch_port_connect_mac() now calls dpaa2_mac_start() when
  a PHY or BACKPLANE DPMAC is connected while the port netdev is running.
- [Medium] dpaa2_switch_port_disconnect_mac() now calls dpaa2_mac_stop()
  on a running port (lines 1715-1716).

--

dpaa2-switch: Stop the MAC before disconnecting it at runtime

This patch changes the endpoint changed IRQ path in dpaa2-switch. If the
port netdev is running, the MAC is now started after a runtime connect and
stopped before a runtime disconnect. Both paths are wrapped in rtnl_lock()
so the ASSERT_RTNL() checks in dpaa2_mac_start() and dpaa2_mac_stop() are
satisfied.

> diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
> index 8e76e59a54db7..759b49e6e8209 100644
> --- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
> +++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
> @@ -1682,10 +1682,15 @@ static int dpaa2_switch_port_connect_mac(struct ethsw_port_priv *port_priv)
>  		}
>  	}
>
> +	rtnl_lock();
>  	mutex_lock(&port_priv->mac_lock);
>  	port_priv->mac = mac;
>  	mutex_unlock(&port_priv->mac_lock);
>
> +	if (dpaa2_mac_is_type_phy(mac) && netif_running(port_priv->netdev))
> +		dpaa2_mac_start(mac);

[Severity: High]
Should the TX queues be restarted here before dpaa2_mac_start()?

In this driver the TX queues are stopped only by code that does not use
phylink. On a firmware link down, dpaa2_switch_port_link_state_update()
does this:

    } else {
        netif_carrier_off(netdev);
        netif_tx_stop_all_queues(netdev);
    }

dpaa2_switch_port_stop() also calls netif_tx_stop_all_queues() in non-PHY
mode. dpaa2_switch_port_open() never restarts the queues.

phylink only calls netif_carrier_on() and netif_carrier_off(), and
dpaa2-mac.c has no netif_tx_* calls. Once a PHY MAC is attached,
dpaa2_switch_port_link_state_update() returns early:

    if (dpaa2_mac_is_type_phy(port_priv->mac))
        return 0;

So if the queues were stopped while the port's link was managed by the
firmware, and a PHY or BACKPLANE DPMAC is then connected while the netdev
is running, the port gets carrier on but its TX queues stay stopped. An
ifdown/ifup does not recover it, because port_open and port_stop only call
dpaa2_mac_start() and dpaa2_mac_stop() in PHY mode.

The dpaa2-eth patch in this series, "dpaa2-eth: Stop the MAC before
disconnecting it at runtime", covers this case in dpaa2_eth_connect_mac():

    if (dpaa2_mac_is_type_phy(mac) && netif_running(priv->net_dev)) {
        netif_tx_start_all_queues(priv->net_dev);
        dpaa2_mac_start(mac);
    }

Its commit message says "Restart the TX queues before starting the MAC, as
they may have been stopped while the link state was not managed by
phylink."

Does the switch port need the same netif_tx_start_all_queues() call? As it
stands, the case "A MAC connected while the netdev is up is never started"
still seems to leave a port that cannot transmit.

> +	rtnl_unlock();
> +
>  	return 0;
>
>  err_close_mac:
> @@ -1701,11 +1706,16 @@ static void dpaa2_switch_port_disconnect_mac(struct ethsw_port_priv *port_priv)
>  {
>  	struct dpaa2_mac *mac;
>
> +	rtnl_lock();
>  	mutex_lock(&port_priv->mac_lock);
>  	mac = port_priv->mac;
>  	port_priv->mac = NULL;
>  	mutex_unlock(&port_priv->mac_lock);
>
> +	if (dpaa2_mac_is_type_phy(mac) && netif_running(port_priv->netdev))
> +		dpaa2_mac_stop(mac);

[Severity: Medium]
Can the port end up stuck with no carrier after this?

dpaa2_mac_stop() calls phylink_stop(), which brings the link down and turns
the carrier off. port_priv->link_state is not reset, and the firmware link
state is not read again.

Once port_priv->mac is NULL, only dpaa2_switch_port_link_state_update()
drives the carrier, and it only acts when the cached state differs:

    if (state.up != port_priv->link_state) {
        if (state.up) {
            netif_carrier_on(netdev);
            ...
        port_priv->link_state = state.up;
    }

link_state is not updated while the port is PHY-type (early return) or
while the netdev is down. So it can still be 1 from before the PHY period.

For example: the link is up in non-PHY mode, so link_state is 1. Then ifdown
runs and link-down IRQs are ignored. A PHY DPMAC is connected and the port
is opened. Then a runtime disconnect calls dpaa2_mac_stop() and the carrier
goes off.

If the new non-PHY endpoint's link is up, the next LINK_CHANGED IRQ sees
state.up == link_state and skips netif_carrier_on().

Also, dpaa2_switch_irq0_handler_thread() handles LINK_CHANGED before
ENDPOINT_CHANGED:

    if (status & DPSW_IRQ_EVENT_LINK_CHANGED)
        dpaa2_switch_port_link_state_update(port_priv->netdev);

    if (status & DPSW_IRQ_EVENT_ENDPOINT_CHANGED) {
        ...
        if (had_mac)
            dpaa2_switch_port_disconnect_mac(port_priv);

So nothing reads the link again after the disconnect.

The stale link_state itself predates this patch. But before this change,
phylink_destroy() ran without phylink_stop(), so this carrier off
transition did not happen. Would it make sense to reset port_priv->link_state
after dpaa2_mac_stop(), or call dpaa2_switch_port_link_state_update() after
the disconnect, so the carrier matches the firmware link state?

Whether link_state can go stale without the ifdown sequence depends on
whether the MC firmware sends a LINK_CHANGED when the old endpoint
disconnects. That could not be confirmed from the code.

> +	rtnl_unlock();
> +
>  	if (!mac)
>  		return;
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-dpaa2-crashes-v1-0-6e48e8b23bb4%40solid-run.com
