Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506572;
	b=sSzR4nYgTjJRJt8HxrsxgIBZFoiZM+mmnW08RCt/njlppmD/rHfnDeA3ztx5/t+YuugB
	 UldZ/4La5fJ22QB23YlZPCnbJa3bTTxweynero2/2uraXQ/s+5tyBzK4IcMPJIN5zI0UZ
	 S5xfOaezU/qu2AqmFJR9B1kMrd38HJ6hgYRWFNRoK8rWZPuefbA2m7CzfoMMRpq5I1pmV
	 9/eGAwjIeQOXvURSgMxstFGl5RZhkwsIjaTq4L+NpsP54V2c4y3NolVwt9ZZeIYYgvrqK
	 fIbD5ihdKMAMsfw/YriOr/MY5R+UPg/V8pNLIQofau9UdCnoL7TnRkG+U6EaJzgxqoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506572;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/1SvHliQZl1OhlgwxuAZ9TJveIIs1Zk7hp0POPlFXn8=;
	b=4D4O6uzpAbyvsxTU8pjr+375+f2BKfpIJ0D51HQFl+nnpdMhKIskvbTl4AkVcvhaKtlG
	 zhFVeMizX/m0jdEmOYUBWJg5R9xh5XKd6Fw+6yvnbDPww+n+mJ9nZYQHFTHab1nq/+hM7
	 UIayKapdocBO02KBIaSo5DyZ6NSKypa0mTnG5x3/j5oS/VFYAI152V04TSb/bhTXcshTU
	 H3DpcqKO90lprSRVOhokzBtDQK5FI0EO6Nf52Ewa8gegDwamIgw5P1psCCUJaPy4R49i0
	 O287Yvl4Q3VqiAF/Z7M25czcpNjR6quK9r5F2NGlLDIFJxVJJsQiOawbmDJ/4x1HP0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ku734S8N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB58606A33F
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ku734S8N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9643E1F01565;
	Thu, 17 Dec 2026 11:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506572;
	bh=/1SvHliQZl1OhlgwxuAZ9TJveIIs1Zk7hp0POPlFXn8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ku734S8NmKCbAYdzqPh2zbikQPM9wcI6vZ6dIgNGfK+24FOjRchLVldB/xtrmaWfT
	 rVQXQKtw9b79FetHafFoIp6Id4b7MISccyL1r9hIHrpmCmsEc1y/GuUoHwVWz7g2o+
	 0rsBq/fuAsVNeAY2+55I4FTsoV4r9GLPz6KD0/S9v0p4VaUuFUo4rQ8dvNSWydldhX
	 QgPEWbsFVff5Gm6DcAdrCpQ6XePWkV+kUM4lv0zB0gtuYJN5K6Tibdn72CMYvnhO96
	 if4rUO6DS18u0Smkp+7Dk1e/+IZG23K2nDZbe/z66fNTra1rUytEUQ7LrgWkllBjn0
	 jKANoB0H2q2PA==
Subject: Re: [PATCH net 4/5] dpaa2-eth: Stop the MAC before disconnecting it
 at runtime
From: netdev-bot+sashiko@kernel.org
To: josua@solid-run.com
Cc: ioana.ciornei@nxp.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux@armlinux.org.uk, ruxandra.radulescu@nxp.com, netdev@vger.kernel.org,
 andrew@lunn.ch
Date: Thu, 17 Dec 2026 11:22:51 +0000
Message-ID: <179750657118.3147.378567442215225727@kernel.org>
In-Reply-To: <20261214-dpaa2-crashes-v1-4-6e48e8b23bb4@solid-run.com>
References: <20261214-dpaa2-crashes-v1-4-6e48e8b23bb4@solid-run.com>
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

- [High] This patch restarts the TX queues in only one of the two places
  where phylink takes over link management.
- [Medium] When a PHY-type MAC is disconnected while the netdev is
  running, dpaa2_eth_disconnect_mac() now calls dpaa2_mac_stop() (line…

--

dpaa2-eth: Stop the MAC before disconnecting it at runtime

The patch changes the endpoint changed IRQ path: if the netdev is running,
it now stops the MAC (phylink and SerDes phy) before disconnecting it, and
starts it after connecting it. It also restarts the TX queues before
starting a newly connected MAC, since they may have been stopped while
firmware was managing the link state.

> diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
> index 19427e16df114..0ee0b566be692 100644
> --- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
> +++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
> @@ -4698,10 +4698,17 @@ static int dpaa2_eth_connect_mac(struct dpaa2_eth_priv *priv)
>  		}
>  	}
>  
> +	rtnl_lock();
>  	mutex_lock(&priv->mac_lock);
>  	priv->mac = mac;
>  	mutex_unlock(&priv->mac_lock);
>  
> +	if (dpaa2_mac_is_type_phy(mac) && netif_running(priv->net_dev)) {
> +		netif_tx_start_all_queues(priv->net_dev);
> +		dpaa2_mac_start(mac);
> +	}

[Severity: High]
The commit message says the TX queues are restarted "as they may have been
stopped while the link state was not managed by phylink". Here the restart
only happens when netif_running() is true. What happens if a PHY-type DPMAC
is connected while the netdev is down?

Consider this sequence.

First, the netdev is up with no endpoint or with a non-PHY endpoint, and
is then brought down. dpaa2_eth_stop() takes the non-PHY branch:

	} else {
		netif_tx_stop_all_queues(net_dev);
		netif_carrier_off(net_dev);
	}

Next, an ENDPOINT_CHANGED IRQ connects a PHY or BACKPLANE type DPMAC.
dpaa2_eth_connect_mac() sees that netif_running() is false and skips the
new block above.

Finally, the netdev is brought up. dpaa2_eth_open() now sees that
dpaa2_eth_is_type_phy() is true, so it only does:

	if (dpaa2_eth_is_type_phy(priv))
		dpaa2_mac_start(priv->mac);

phylink_link_up() only calls mac_link_up() and netif_carrier_on(), and
neither one clears the stopped state of the TX queues. The only other
netif_tx_start_all_queues() call in dpaa2-eth.c is in
dpaa2_eth_link_state_update(), which returns early in PHY mode:

	if (dpaa2_mac_is_type_phy(priv->mac))
		goto out;

Would the interface then report carrier up but never transmit? Another
down/up cycle wouldn't fix it either, because in PHY mode neither
dpaa2_eth_open() nor dpaa2_eth_stop() touches the queue state.

The same scenario existed before this patch. Since this patch sets out to
handle queues stopped while phylink wasn't managing the link, should the
restart also be done in the PHY branch of dpaa2_eth_open(), or in a common
start helper?

[ ... ]

> @@ -4717,11 +4724,16 @@ static void dpaa2_eth_disconnect_mac(struct dpaa2_eth_priv *priv)
>  {
>  	struct dpaa2_mac *mac;
>  
> +	rtnl_lock();
>  	mutex_lock(&priv->mac_lock);
>  	mac = priv->mac;
>  	priv->mac = NULL;
>  	mutex_unlock(&priv->mac_lock);
>  
> +	if (dpaa2_mac_is_type_phy(mac) && netif_running(priv->net_dev))
> +		dpaa2_mac_stop(mac);

[Severity: Medium]
Can this leave the netdev without carrier once link handling passes back
to firmware?

dpaa2_mac_stop() calls phylink_stop(), which reaches
phylink_run_resolve_and_disable(). That calls netif_carrier_off() if the
link was up. After this, priv->mac is NULL, so dpaa2_eth_link_state_update()
takes over the carrier.

While phylink owned the link, dpaa2_eth_link_state_update() kept saving the
firmware DPNI state into the cache:

out:
	priv->link_state = state;

So priv->link_state.up can still be 1 at this point. The disconnect path
doesn't reset priv->link_state, doesn't stop the TX queues, and doesn't
re-read the DPNI link state.

Suppose firmware next reports up without the driver first seeing a down.
That could happen if there is no LINK_CHANGED event for the detach, or if a
down/up pair is merged between two dpni_get_link_state() reads. This check
then treats the report as no change:

	if (priv->link_state.up == state.up)
		goto out;

and netif_carrier_on() is never called. Before this patch, phylink was
destroyed without being stopped, so the carrier and the cached state stayed
consistent (both up).

Whether this triggers depends on the MC firmware always raising an
observable link down event for the DPNI when the DPMAC is detached. I
couldn't verify that.

Would it make sense to clear priv->link_state.up and stop the TX queues on
this path, or to resync from dpni_get_link_state() after the disconnect?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-dpaa2-crashes-v1-0-6e48e8b23bb4%40solid-run.com
