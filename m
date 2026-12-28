Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465871;
	b=pTvnArfHsrInmu6RJeF62h9OWQGZsOGkkMHohGTTBY9b1ZGILIYVkJCyPfV2ltqVstqv
	 9D54XGnUbz/owXYUpvoYQs9WalsHfTm+r/Ul42qOltDR6QDSabDcE81rl7+V5XADalhmQ
	 wqvccc7jUdo/tIN4WOkIhsnznpEEpexyAbktr80PCMyt19ZCAhL/QJTdkif9/rMU/dWnO
	 DD0oYnSA+r/P2KbQfgBt7oFfCWtVImxO9lLb9EunKSfIUByJJB2/3+RZ4/EvpoRLMU67Q
	 Yl4HlqvfXQvnqFa+SohPUuX15p9wq0FAtL4scdF1W6N61+yaUbd1TwvVtsJJ8iPeFGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465871;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jTReBCPlNZq/czNHuxn8ITyrygamNW6iFMM39V5WfTo=;
	b=GFYTcFcBc7/DO/H48Zv1YSfRcoJQr5khFltHdEG3ERAOEezqx6R4wjOJiwejpIE+MKFC
	 iL4+STeJNQ1FjgvU1VkzwdFO0lkhoXk7I6fs1JTsK+yP3Sz8x/OLUUn+hdN2qdXVWM4ZP
	 T+nTBXAB8hU17vOd2JZJv1xEJYfkjatJjyBQoyyY50smVxLGmC7j/+4B7DkHfDDc/ZXXj
	 xxjE8BjOuIxtn6WjgNyI57hnA5wW7jRhS3IrXsTYrm7JQjkVbwQo2oVqTDaIZj8rWJMYN
	 VBNoyWAqFvjyCL5mxQK9cXsaNaE2gKxxSt/cCpnNTO2SNyNV+QN4FXFWBv81w3MVsBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghRmEJnr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E88606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 13:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghRmEJnr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F77A1F000D9;
	Mon, 28 Dec 2026 13:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798465871;
	bh=jTReBCPlNZq/czNHuxn8ITyrygamNW6iFMM39V5WfTo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ghRmEJnrXB92nS+XFnf2Vp4dKyEU/Ku1COfgQDRtblkZEPbpo2RmM0gFQ22fpohAf
	 r0lmxhhuAoPtrRuET/KriNTgn9BNogx9pEln5dP/ytuO4dvF5DDisc/+6527fDCiVj
	 w3nWdegL34gIETiNns27yH3krKMyQULWc0J1Hu7/KCX/FZEe8zaNWDyqEQUUH1oNNf
	 JXjJDvp3VEQXOKVA0bFtgj/zqj0jtmPIg5nkP61IUEPGFnw/XapzlQP9bnyznSJXUM
	 sL0yK8jKoz0tcLTilzYctrNkcaQi8glMIjjYD8cjruK2iWUe2xLx4vkgG9fYF/csVb
	 ZSwB1Bv+FO+5g==
Subject:
 Re: [PATCH net] ethernet: enc28j60: don't read/write ethernet FCS as skb data
From: netdev-bot+sashiko@kernel.org
To: roeilev321_@outlook.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org
Date: Mon, 28 Dec 2026 13:51:10 +0000
Message-ID: <179846587060.179043.4965465217868346479@kernel.org>
In-Reply-To: <LV4PPF63A47B47AB88F09B6F905CE82DFC1DD26A@LV4PPF63A47B47A.namprd05.prod.outlook.com>
References: <LV4PPF63A47B47AB88F09B6F905CE82DFC1DD26A@LV4PPF63A47B47A.namprd05.prod.outlook.com>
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

Critical: 0 · High: 1 · Medium: 1 (4) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new `len -= ETH_FCS_LEN` in enc28j60_hw_rx()
  (drivers/net/ethernet/microchip/enc28j60.c:960) has no lower-bound…
- [Medium] enc28j60_hw_rx() calls eth_type_trans() without checking that
  a full Ethernet header was received, and this patch widens the…
- [Low] The commit has no Fixes: tag, although it corrects a user-visible
  receive bug.
- [Low] The commit message does not describe the user-visible effect of
  the bug or the change in statistics.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the sibling
  driver encx24j600 has the same receive pattern.
- [Medium] This problem wasn't introduced by this patch, but
  enc28j60_mem_read() (drivers/net/ethernet/microchip/enc28j60.c:367)…
- [Medium] This problem wasn't introduced by this patch, but an in-flight
  priv->tx_skb is leaked when the enc28j60 device is closed, restarted…
- [Medium] This problem wasn't introduced by this patch, but
  enc28j60_hw_rx() does not detect failed SPI writes when it completes a…

--

ethernet: enc28j60: don't read/write ethernet FCS as skb data

This commit subtracts ETH_FCS_LEN from the length taken from the Receive
Status Vector in enc28j60_hw_rx(), so that the trailing CRC is no longer
copied into the skb. The subtraction is done after the existing RXOK and
MAX_FRAMELEN checks, since MAX_FRAMELEN includes the FCS.

> However, according to the data sheet, the length field inside the rsv
> includes the CRC/FCS fields of the packet. It doesn't need to be included
> as part of the packet length forwarded to the network stack.

[Severity: Low]
This isn't a bug, but could the commit message describe the user-visible
effect? For example, packet sockets and frames forwarded at L2 currently see
4 trailing FCS bytes.

The reduced len in enc28j60_hw_rx() is also used for the byte counter:

	ndev->stats.rx_bytes += len;

so reported rx_bytes drops by 4 bytes per packet. The new value matches the
description in include/uapi/linux/if_link.h, which says to count Ethernet
frames excluding the FCS.

Could the statistics change be mentioned as well?

> Signed-off-by: Roi Levi <roeilev321_@outlook.com>

[Severity: Low]
Should this have a Fixes: tag? The length handling in enc28j60_hw_rx() in
drivers/net/ethernet/microchip/enc28j60.c appears to date from the
introduction of the driver, and it affects every good frame received:

Fixes: 3ec9c11da033 ("add driver for enc28j60 ethernet chip")

> diff --git a/drivers/net/ethernet/microchip/enc28j60.c b/drivers/net/ethernet/microchip/enc28j60.c
> index 5266912fbfa41..6e37ccb1f916a 100644
> --- a/drivers/net/ethernet/microchip/enc28j60.c
> +++ b/drivers/net/ethernet/microchip/enc28j60.c
> @@ -957,6 +957,7 @@ static void enc28j60_hw_rx(struct net_device *ndev)
>  		if (len > MAX_FRAMELEN)
>  			ndev->stats.rx_over_errors++;
>  	} else {
> +		len -= ETH_FCS_LEN;

[Severity: High]
Can len go negative here? It is a signed int built from RSV bytes read over
SPI, and the only validation in enc28j60_hw_rx() before this point is:

	if (!RSV_GETBIT(rxstat, RSV_RXOK) || len > MAX_FRAMELEN) {

If a malformed RSV has RXOK set and a byte count of 0..3, for example after
SPI corruption or with a wrong next_pk_ptr inside the FIFO, len becomes
-4..-1.

It looks like netdev_alloc_skb() would still succeed, because the unsigned
size wraps back to a small positive value once NET_SKB_PAD is added in
__netdev_alloc_skb().

skb_put(skb, len) then moves the tail backwards, so the tail > end check
doesn't fire and skb->len is left near 4 GiB.

The same negative value reaches spi_read_buf(), which has no range check:

	struct spi_transfer rx = {
		.rx_buf = rx_buf,
		.len = len,
	};
	...
	ret = spi_sync(priv->spi, &msg);
	if (ret == 0) {
		memcpy(data, rx_buf, len);

If spi_sync() returns 0, does the memcpy() overrun both spi_transfer_buf and
the skb head? If the transfer fails instead, enc28j60_mem_read() drops the
error and the skb with the bad length still goes to eth_type_trans() and
netif_rx().

Before this patch, the same byte counts only resulted in a 0..3 byte copy.

Would it make sense to reject short lengths before the subtraction, by
extending the existing error condition?

	if (!RSV_GETBIT(rxstat, RSV_RXOK) || len > MAX_FRAMELEN ||
	    len < ETH_HLEN + ETH_FCS_LEN) {

[Severity: Medium]
What happens in enc28j60_hw_rx() when the reported byte count is 14..17 with
RXOK set? Previously at least ETH_HLEN bytes were copied into the skb. With
the subtraction only 10..13 bytes are copied before this call:

	skb->protocol = eth_type_trans(skb, ndev);

Does eth_type_trans() then read h_proto from uninitialized skb head memory?

The skb_pull_inline(skb, ETH_HLEN) in eth_skb_pull_mac() would also fail for
these lengths, and its return value is ignored. The skb would then reach
netif_rx() with skb->data still pointing at the MAC header.

Byte counts of 4..13 already had this problem before the patch, but 14..17
are newly affected. The minimum length check suggested above would cover both
ranges.

>  		skb = netdev_alloc_skb(ndev, len + NET_IP_ALIGN);

[Severity: Medium]
This is a pre-existing issue in a sibling driver and was not introduced by
this patch, but does encx24j600 need the same change?

encx24j600_receive_packet() in drivers/net/ethernet/microchip/encx24j600.c
uses the raw RSV length throughout and never removes the FCS:

	struct sk_buff *skb = netdev_alloc_skb(dev, rsv->len + NET_IP_ALIGN);
	...
	encx24j600_raw_read(priv, RRXDATA, skb_put(skb, rsv->len), rsv->len);
	...
	dev->stats.rx_bytes += rsv->len;

If the RSV byte count on that chip also includes the CRC, every good frame
would be delivered with 4 trailing FCS bytes. Could this be checked against
the ENC424J600/624J600 data sheet?

>  		if (!skb) {
>  			if (netif_msg_rx_err(priv))

[Severity: Medium]
This isn't a bug introduced by this patch, but can enc28j60_hw_rx() act on
data that was never read from the chip?

enc28j60_mem_read() in drivers/net/ethernet/microchip/enc28j60.c returns void
and drops the error from spi_read_buf(), which only fills the destination
when spi_sync() returns 0.

If the SPI transfer for the status vector fails, the uninitialized on-stack
rsv[] is parsed as next_packet, len and rxstat:

	enc28j60_mem_read(priv, priv->next_pk_ptr, sizeof(rsv), rsv);

	next_packet = rsv[1];
	next_packet <<= 8;
	next_packet |= rsv[0];

ERXRDPT and priv->next_pk_ptr are then updated from those values, and
ECON2_PKTDEC is issued.

If the payload read fails instead, the skb_put() area is never written, but
the frame is still counted in rx_packets and passed to netif_rx().

Could enc28j60_mem_read() return the error so that enc28j60_hw_rx() can
handle it?

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but are
failed SPI writes missed when enc28j60_hw_rx() completes a packet?

nolock_regw_write() and nolock_reg_bfset() in
drivers/net/ethernet/microchip/enc28j60.c both discard the spi_write_op()
result, so next_pk_ptr advances even if the writes did not reach the chip:

	nolock_regw_write(priv, ERXRDPTL, erxrdpt);
	...
	priv->next_pk_ptr = next_packet;
	/* we are done with this packet, decrement the packet counter */
	nolock_reg_bfset(priv, ECON2, ECON2_PKTDEC);

If the ECON2_PKTDEC write is lost, EPKTCNT stays one too high. Would the
driver then process a packet that doesn't exist and parse stale FIFO contents
as an RSV?

[Severity: Medium]
This isn't a bug introduced by this patch, but is priv->tx_skb leaked when
the device is closed, restarted or removed with a transmit pending?

In drivers/net/ethernet/microchip/enc28j60.c, the only place that frees
tx_skb is enc28j60_tx_clear(), called from the IRQ thread.
enc28j60_net_close() disables interrupts and stops the queue without
releasing it:

	enc28j60_hw_disable(priv);
	enc28j60_lowpower(priv, true);
	netif_stop_queue(dev);

After a TX timeout, the sequence would be:

enc28j60_restart_work_handler()
    enc28j60_net_close()       <- tx_skb still set
    enc28j60_net_open()        <- chip reset, completion lost

enc28j60_send_packet()
    priv->tx_skb = skb;        <- old skb pointer overwritten

enc28j60_remove() also calls free_netdev() without freeing a pending tx_skb.

Could the close path free priv->tx_skb and set it to NULL?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/LV4PPF63A47B47AB88F09B6F905CE82DFC1DD26A%40LV4PPF63A47B47A.namprd05.prod.outlook.com
