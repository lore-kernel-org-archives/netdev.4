Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882553;
	b=muUfNlO2enEcUtgaHZFpgRvAtdBInxRBTHcY4UnzK+HVz4SHaAaKlCPPUndZ6xy5DnAp
	 YRVguZtDZeYIBnwX3hm924Jl+NE5JIFRcU3WT9p3og0mbXddtvgIF0owrTDWy0UycNm0O
	 Ne4WTfz/zQ7+apS/ws0wBfqpBpzZurLErjKV/j0CsJ/lUoZAIGBxuiRk+3ifFQHBvCqLX
	 laZXCLw878CGIT9QD1U16jrcSxmFEpR+C5BXos60+v/1PQwl3h3jMZpZZBNNu2XtEZ8K0
	 hD2QJTkQZkxp/+pIAOxg7lj1nW4MeZN1rYtwyqlFYGMwvO7CKB4EEM/ela5rusPi4jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882553;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=E1UDZhqW3IquHCStJDI78Lu519ykz7IFuNnVHD62tDg=;
	b=frO6K7Xtmf1GoxlLg7u6dNCLjk55XPp5kxkonTQFHWG3McwEnOvn2TXlvKlu04/TuZ/7
	 oG6IOiOBkd5CUMfnbZOPp71D2yanIWS9kfrtAkqiFI/1jsX40OYbJZGAnv79cogYuEK87
	 wDzT+DoL6Y0hfYqFw6agNvjcyNjdbBpOTWyAng3V3nOvNebmnb5LHKnwbQpGPrCuZj5/C
	 uCj4A5gNxhUN9xlatbVCbFOpoqJ9pzgdLJ+j/ybkp15nGkXd0iALzHdQ3jj5oj13EUqNY
	 cuNbKSioKWLVAn7vqSvOaWTcAR5Iarsj2f3Q4FNnwkaqHRfagBzxlIYO3e8S4yXydKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oGW6VX/j";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04359606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGW6VX/j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FD991F0092B;
	Thu, 10 Dec 2026 06:02:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796882552;
	bh=E1UDZhqW3IquHCStJDI78Lu519ykz7IFuNnVHD62tDg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oGW6VX/j+NwKDeCRcSHmbWaNG8H2s3vv/95ulUXqxdvYUEOLJPQQKaj2MALFUFxCd
	 0QQxvun1JI4sye+kSJ9PGm2nEiSNKlOLyXSrf9oJEK/xj5OzQxCVUaJhsrG75v/fbq
	 Eix1r/3k2S1+CLyR4M2VbmXJ5Iv6HZ54h8hPrKr0FLCkTZLzlQuFf+djyr3gWa2/0j
	 lOh2YT9pXZXh0mM1UJ8Tixrl2YXpVH1pj52yGmr+LKqBcAnWYtEuU2032IUtJV7g1B
	 UU6nP5xDPuGiPJw9RpI3wsZLyb+bWuoMmO7iera+WT3B45NgPXLS4zZ/woBX+vKUfq
	 ZwkCqLDYaX7qA==
Subject:
 Re: [PATCH net-next v2 2/2] net: bcmgenet: add support for NETIF_F_RXFCS
From: netdev-bot+sashiko@kernel.org
To: florian.fainelli@broadcom.com
Cc: netdev@vger.kernel.org, opendmb@gmail.com, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Thu, 10 Dec 2026 06:02:31 +0000
Message-ID: <179688255176.3148.14129433101387896957@kernel.org>
In-Reply-To: <20261207180003.1342136-3-florian.fainelli@broadcom.com>
References: <20261207180003.1342136-3-florian.fainelli@broadcom.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] With rx-fcs enabled, bcmgenet_desc_rx() counts the forwarded
  4-byte FCS in the rx_bytes reported to userspace.
- [Low] The commit message says "The open and resume paths re-apply the
  current features and are not affected." That is not true of the…

--

net: bcmgenet: add support for NETIF_F_RXFCS

This patch lets the Ethernet FCS be passed up to the stack through
NETIF_F_RXFCS. It programs CMD_CRC_FWD and RBUF_SKIP_FCS from
bcmgenet_set_features() and drops priv->crc_fwd_en and the FCS trim in
bcmgenet_desc_rx(). An ndo_fix_features callback clears NETIF_F_RXCSUM
while RXFCS is set and keeps RXFCS unchanged while the interface is running.

> Frames already queued in the RX rings were written with the previous
> setting and cannot be told apart from new ones, so ndo_fix_features
> also pins NETIF_F_RXFCS to its current value while the interface is
> running. Other feature changes are not affected. The request is kept in
> the device's wanted features, and bcmgenet_close() calls
> netdev_update_features() so that it takes effect once the interface is
> down. Changing the feature while the interface is down only needs the
> register update. The open and resume paths re-apply the current
> features and are not affected.

[Severity: Low]
Is the statement "The open and resume paths re-apply the current features"
accurate for the successful Wake-on-LAN resume path?

In bcmgenet_resume(), the fast path returns before
bcmgenet_set_features(dev, dev->features) is called:

drivers/net/ethernet/broadcom/genet/bcmgenet.c:bcmgenet_resume() {
    ...
		if (priv->tx_cbs && (reg & CMD_RX_EN)) {
			/* Successfully exited WoL, just resume data flows */
			...
			enable_irq(priv->irq1);
			return 0;
		}
    ...
}

On that path, CMD_CRC_FWD only ends up correct because of the check in
bcmgenet_wol_power_up_cfg(). That check comes from the preceding commit,
"net: bcmgenet: keep FCS forwarding when exiting Wake-on-LAN":

	if (!(dev->features & NETIF_F_RXFCS))
		reg &= ~CMD_CRC_FWD;

RBUF_SKIP_FCS is not reprogrammed there; it keeps its value from before
suspend. The preceding commit itself says "On a successful WoL exit
bcmgenet_resume() does not re-apply the features".

The hardware state ends up consistent. Could the commit message describe
the resume behaviour accurately, and note that this patch depends on the
preceding commit?

> diff --git a/drivers/net/ethernet/broadcom/genet/bcmgenet.c b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
> index 93a773d0ccf34..233c955861c4f 100644
> --- a/drivers/net/ethernet/broadcom/genet/bcmgenet.c
> +++ b/drivers/net/ethernet/broadcom/genet/bcmgenet.c

[ ... ]

> @@ -2461,10 +2499,6 @@ static unsigned int bcmgenet_desc_rx(struct bcmgenet_rx_ring *ring,
>  		skb_reserve(skb, GENET_RSB_PAD);
>  		__skb_put(skb, len - GENET_RSB_PAD);
>  
> -		if (priv->crc_fwd_en) {
> -			skb_trim(skb, skb->len - ETH_FCS_LEN);
> -		}
> -

[Severity: Medium]
With rx-fcs enabled, will rx_bytes now include the 4-byte FCS for every
received frame?

Further down in bcmgenet_desc_rx(), the counted length is taken straight
from skb->len, which now still contains the forwarded FCS:

		len = skb->len;
		bytes_processed += len;
		...
		u64_stats_add(&stats->bytes, len);

bcmgenet_get_stats64() adds the per-ring bytes into stats->rx_bytes. Both
"ip -s link" and the STAT_RTNL(rx_bytes) entry in ethtool -S report that
value.

The kernel-doc for struct rtnl_link_stats64 in
include/uapi/linux/if_link.h says:

 * @rx_bytes: Number of good received bytes, corresponding to @rx_packets.
 *
 *   For IEEE 802.3 devices should count the length of Ethernet Frames
 *   excluding the FCS.

Other drivers correct for this. For example, e1000e does:

	if (netdev->features & NETIF_F_RXFCS)
		total_rx_bytes -= 4;

ring->dim.bytes is inflated the same way through bytes_processed.

Would subtracting ETH_FCS_LEN from the counted length when dev->features
has NETIF_F_RXFCS keep rx_bytes consistent with the uAPI definition?

>  		/* Set up checksum offload */
>  		if (dev->features & NETIF_F_RXCSUM) {
>  			rx_csum = (__force __be16)(status->rx_csum & 0xffff);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207180003.1342136-1-florian.fainelli%40broadcom.com
