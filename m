Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627333;
	b=JjX+sedXa9Vqc/V+J4vMvo2KPAjo0PaTlgDbLmP/Lzq61LXSYIyQLsUwMLUw/3gYN1il
	 yHmZY+kT2iEem8JvolMBeQsleVP79Z6YbuP/jufuEDXELFVIUHrZp8WFqyD67DHSu6iSb
	 Jm+Sw6/SlwcI86lCyIum1FM+03bBDjrONJ+TQaRea3RwkTDsXdLAMnQc2WYVc/RXgrtiU
	 uaEXXCsy+MaIpFE/yN44rQ66cbPw8awZ8gh/FnjrVyCn1zfclgDANIV+e07mYePJr3Vcw
	 kWqd2NWoxWAcKMnebWfAA1HarhhWjZLTTBtAPfDWxxQmoT7osTnCD+KNggMkqjVAf0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627333;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qZ88MEbtzqzc2/Kt2OKN0zE6TfU6RUv0gbbOvS99yNs=;
	b=OkAffMg3m+EGepqVme78eOhQJ8Yhx8Udst7SuU0LsS8zR7z/oyxtviZ3pMk8ISP1xtzp
	 8bUI++go3fzZkqjNxq3aOMQZJq05EqM4Ror2v+ZgMBhoAOtmtE3fi6YHz0SdPpEt58siZ
	 vyh+KEu/qzUC1pLcqy2cX0b7SCJqhAbS8SLtvMlh3sMGZl6tj+tb0yil4f5cJlFVkrmaQ
	 gu7zUETUJdzvPLt1641X4bJb8dvdYy6adrH3a5nA7nIZ5ZP4jKXxFECur0TWZpfiHAiJf
	 Ycns5E+j8RSdt0hOUEmYGi+iEc16Q5bBXVjOWoYS2eyd1kJ60gZgp6PlXbU11wG7MYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXdJQlzr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F2D606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 10:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXdJQlzr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D856F1F000DA;
	Wed, 30 Dec 2026 10:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798627333;
	bh=qZ88MEbtzqzc2/Kt2OKN0zE6TfU6RUv0gbbOvS99yNs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AXdJQlzrpgtd3cZXD8W+1sSWnroZfFQY7XVLKP3uR+xJweGY84TPgAcIK2waiHULM
	 FKMRY0UBZ+wBcmA0atCk6nJaz6ZC8Olkyh2hdHQX0fh0aadTCkMYAPh35+mQ7qXIWW
	 IM6fS8u790WdzYkscgOtloaH3waiwq/IhiPuK+YwtCU5L8+oBC0yG317WOT64uF887
	 tH9xF7aycYXDWRIY8TO/Lej7xUQEt+MOalX45ohq6W7k8ip9U0TbOwcDAQ3KS4aCow
	 uGIq1BkRgWj4Caxrg07bBs3SDjOMxRkB3XRbX7umEzOaCvF4lCW8tWvvZPO8odr8Sl
	 3G4EbhZQZAp5A==
Subject: Re: [PATCH net v2] ethernet: enc28j60: don't read/write ethernet FCS
 as skb data by default
From: netdev-bot+sashiko@kernel.org
To: roeilev321_@outlook.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org
Date: Wed, 30 Dec 2026 10:42:12 +0000
Message-ID: <179862733242.2435140.6300466987683049507@kernel.org>
In-Reply-To: <LV4PPF63A47B47A503F73FA1E41627671D4DD24A@LV4PPF63A47B47A.namprd05.prod.outlook.com>
References: <LV4PPF63A47B47A503F73FA1E41627671D4DD24A@LV4PPF63A47B47A.namprd05.prod.outlook.com>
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

Critical: 0 · High: 1 (2) · Medium: 1 (1) · Low: 2 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] enc28j60_hw_rx() subtracts ETH_FCS_LEN from the device-reported
  byte count without checking that the count is at least 4.
- [Medium] enc28j60_hw_rx() now keeps the FCS only when NETIF_F_RXFCS is
  set in ndev->features, but the driver never advertises that feature.
- [Low] The patch fixes a user-visible receive bug in enc28j60_hw_rx() (4
  FCS bytes delivered as skb data and counted in rx_bytes) but has no…
- [Low] The commit message describes the code flow in enc28j60_hw_rx()
  but not the user-visible symptom or the full behaviour change.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  enc28j60_hw_rx() cannot detect a failed SPI read, because…
- [High] This problem wasn't introduced by this patch, but the close/open
  and TX-timeout restart paths reset the chip and RX FIFO state without…
- [Medium] This problem wasn't introduced by this patch, but the in-
  flight TX skb in priv->tx_skb is leaked when the interface is closed,…
- [Low] This problem wasn't introduced by this patch, but
  enc28j60_hw_rx() would still count the FCS in rx_bytes when…

--

ethernet: enc28j60: don't read/write ethernet FCS as skb data by default

This patch changes enc28j60_hw_rx() to subtract ETH_FCS_LEN from the length
reported in the receive status vector, so the FCS is no longer passed up as
skb data. The FCS is kept only when NETIF_F_RXFCS is set in ndev->features.

> ethernet: enc28j60: don't read/write ethernet FCS as skb data by default

[ ... ]

> Note that I've put the subtraction of the len variable only after the
> various validations of the packet, as MAX_FRAMELEN is set to MAMXFLL which
> does include the CRC/FCS in its calculation.

[Severity: Low]
This isn't a bug in the code, but could the commit message describe the
user-visible effect of the change?

It doesn't say what goes wrong when received skbs carry 4 extra bytes. It
also doesn't mention that rx_bytes now drops by 4 per packet, since the
reduced len is used later in enc28j60_hw_rx():

	ndev->stats.rx_bytes += len;

The subject says "don't read/write", but only the receive path is changed.
Should "write" be dropped?

The statement "MAX_FRAMELEN is set to MAMXFLL" also looks reversed.
enc28j60_hw_init() writes the constant into the register:

	locked_regw_write(priv, MAMXFLL, MAX_FRAMELEN);

> Signed-off-by: Roi Levi <roeilev321_@outlook.com>

[Severity: Low]
Should this have a Fixes: tag? enc28j60_hw_rx() in
drivers/net/ethernet/microchip/enc28j60.c has delivered the 4 FCS bytes as
skb data, and counted them in rx_bytes, since the driver was first added.

That would suggest:

Fixes: 3ec9c11da033 ("add driver for enc28j60 ethernet chip")

> diff --git a/drivers/net/ethernet/microchip/enc28j60.c b/drivers/net/ethernet/microchip/enc28j60.c
> index 5266912fbfa41..34b2c53117155 100644
> --- a/drivers/net/ethernet/microchip/enc28j60.c
> +++ b/drivers/net/ethernet/microchip/enc28j60.c
> @@ -957,6 +957,8 @@ static void enc28j60_hw_rx(struct net_device *ndev)
>  		if (len > MAX_FRAMELEN)
>  			ndev->stats.rx_over_errors++;
>  	} else {
> +		if (likely(!(ndev->features & NETIF_F_RXFCS)))

[Severity: Medium]
Can NETIF_F_RXFCS ever be set in ndev->features for this device?

enc28j60_probe() calls register_netdev() without adding the flag to
dev->hw_features, and the features added automatically at registration don't
include it. A request such as ethtool -K <dev> rx-fcs on is then masked out.

net/ethtool/features.c:ethnl_set_features() does:

	dev->wanted_features |= ethnl_bitmap_to_features(req_wanted) & dev->hw_features;

and net/ethtool/ioctl.c:ethtool_set_features() does:

	if (valid & ~dev->hw_features) {
		valid &= dev->hw_features;
		ret |= ETHTOOL_F_UNSUPPORTED;
	}

It looks like this condition is always true, so the FCS is always stripped
and the "user requested that the FCS should be appended" case from the commit
message can't happen.

Would adding this before register_netdev() in enc28j60_probe() make the
opt-in work?

	dev->hw_features |= NETIF_F_RXFCS;

> +			len -= ETH_FCS_LEN;

[Severity: High]
Can len become negative here? The only validation in enc28j60_hw_rx() before
this point has no lower bound:

	if (!RSV_GETBIT(rxstat, RSV_RXOK) || len > MAX_FRAMELEN) {

If the status vector has RXOK set and a byte count of 0 to 3, len becomes
-4 to -1. Before this patch it stayed non-negative.

>From there:

enc28j60_hw_rx()
  netdev_alloc_skb(ndev, len + NET_IP_ALIGN)
    the size wraps back to a small value, so the allocation succeeds
  skb_put(skb, len)
    tail wraps below its old value, so skb_over_panic() isn't reached, and
    skb->len ends up near 4 GiB
  enc28j60_mem_read()
    spi_read_buf()
      .len = len gives a transfer of about 4 GiB into spi_transfer_buf[]
      memcpy(data, rx_buf, len) runs with a size near SIZE_MAX if
      spi_sync() returns 0

If the SPI core or controller rejects the transfer, enc28j60_mem_read()
discards the error and the skb with the bogus length still goes to
netif_rx().

spi_write_buf() rejects len <= 0, but spi_read_buf() has no such check.

It wasn't verified whether the MAC can report such a short good frame from
the wire. A corrupted or misread status vector would be enough to trigger it.

Would it make sense to also reject len < ETH_HLEN + ETH_FCS_LEN in the
existing validation, before the subtraction?

[Severity: Low]
This is a pre-existing issue, but should rx_bytes exclude the FCS even when
NETIF_F_RXFCS is set? In that case len is not trimmed before enc28j60_hw_rx()
does:

	ndev->stats.rx_bytes += len;

include/uapi/linux/if_link.h says this about rx_bytes:

	For IEEE 802.3 devices should count the length of Ethernet Frames
	excluding the FCS.

This can't happen today because the driver doesn't advertise NETIF_F_RXFCS,
but it would appear once hw_features is updated.

>  		skb = netdev_alloc_skb(ndev, len + NET_IP_ALIGN);
>  		if (!skb) {
>  			if (netif_msg_rx_err(priv))

[Severity: High]
This is a pre-existing issue, but what happens in enc28j60_hw_rx() when an
SPI read fails? spi_read_buf() fills the destination only on success, and
enc28j60_mem_read() is void and drops the return value:

	spi_read_buf(priv, len, data);
	mutex_unlock(&priv->lock);

If spi_sync() fails while reading the status vector, the uninitialized rsv[]
stack array is decoded as the next packet pointer, length and status.

enc28j60_hw_rx() then writes ERXRDPT, stores next_packet in
priv->next_pk_ptr and sets ECON2_PKTDEC from that data. The recovery check at
the top of the function only catches next_pk_ptr > RXEND_INIT, so a wrong
pointer inside the receive area would go unnoticed.

If the payload read fails instead, skb_put() has already extended the skb.
Does this pass uninitialized heap memory to netif_rx() as a received frame?

Could enc28j60_mem_read() return the SPI status, so that enc28j60_hw_rx() can
drop the frame or reset the receive logic on error?

[Severity: Medium]
This is a pre-existing issue, but is the skb in priv->tx_skb leaked when the
interface is closed, restarted or removed with a transmit in flight?

The only place that frees it is enc28j60_tx_clear(), which is called from the
transmit branches of enc28j60_irq(). Neither enc28j60_net_close() nor
enc28j60_hw_init() frees or clears it.

After a transmit timeout:

enc28j60_tx_timeout()
  schedule_work(&priv->restart_work)

enc28j60_restart_work_handler()
  enc28j60_net_close()
  enc28j60_net_open()
    enc28j60_hw_init()      <- chip reset, old completion never arrives
    netif_start_queue()

The next enc28j60_send_packet() then overwrites the pointer:

	priv->tx_skb = skb;

In the removal case, enc28j60_remove() calls free_netdev() without freeing a
pending priv->tx_skb.

[Severity: High]
This is a pre-existing issue, but can enc28j60_hw_rx() race with a chip reset
from the close/open or transmit timeout restart paths?

enc28j60_hw_rx() takes and drops priv->lock separately for the status vector
read, the payload read and the final pointer update. The driver never calls
disable_irq() or synchronize_irq(), and enc28j60_net_close() only masks
interrupts in the chip. The rtnl_lock() in enc28j60_restart_work_handler()
doesn't help, since the threaded handler doesn't take it.

Could this sequence happen?

CPU1 (threaded irq)
enc28j60_rx_interrupt()
  enc28j60_hw_rx()
    enc28j60_mem_read(rsv)
    next_packet = old value

CPU2
enc28j60_restart_work_handler()
  enc28j60_net_close()
  enc28j60_net_open()
    enc28j60_hw_init()
      enc28j60_soft_reset()
      nolock_rxfifo_init()
        priv->next_pk_ptr = start;

CPU1
    nolock_regw_write(priv, ERXRDPTL, erxrdpt);
    priv->next_pk_ptr = next_packet;
    nolock_reg_bfset(priv, ECON2, ECON2_PKTDEC);

CPU1 would then replace the freshly initialized next_pk_ptr with the stale
one and issue the packet decrement against the reset chip. Later receives
would parse the wrong FIFO bytes as status vectors.

enc28j60_rx_interrupt() also samples EPKTCNT once and uses that count for the
whole loop, even if the chip is reset partway through.

Would the close path need disable_irq() or synchronize_irq(), or should the
whole receive sequence be serialized against the reset?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/LV4PPF63A47B47A503F73FA1E41627671D4DD24A%40LV4PPF63A47B47A.namprd05.prod.outlook.com
