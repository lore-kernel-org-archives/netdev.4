Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866242;
	b=uvesJu1PssQ2su2zRZUhbNguoq2AfR4q9qJaJ23Dyf9fBBEIdKW+xaiBrxAbSALwnbAd
	 9PjG3Gv7zCUMuFa+iZxza+CEgv4y9kBO4feWCZlAK/hzRoVQH9dQHnV9JXRYpjj/mpwpw
	 ig79t9F95/rHJeMz8dBsyQIor2W4rXuFxe7neBG2Rt51hCKPTMZ8W7E+kR9f1TrvBtXHJ
	 txLTexJ9XLa6MwZcK1d097v3IwPiSYaw/Nju9duFaIHfLwaUqSu6c6okJOsBklgc0BVlb
	 qFKcuCAjJ5YmwsTR0/U8CHFx/K3hUAYUOtq83o+7MRA8JgjywzVhP3CZdDkTSCL5STA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NBRxwcylunMpyXWedzNR0ii+wIvcpPvCMEpBNN/6Wyw=;
	b=RURgSB0a/XPsVv+ZQcuKqumx9e3fKmmrp6M2yxPtS0Ph66wDsCTDAlbXAbbzirNSNGL7
	 0z/HMUzYYBRdxtTCOva8v2klN5P4w4Vuf8LP7900iOvi8uhXFRH+EYw+Z8TKZEU0Ye2Ja
	 C8l2KKeXn8RchwDzLRkR9J2Mbz4GxVJkHQb9ih8ebMiaYXGIXI57ZAP3ldVIGKI914QMI
	 pCBQwQ0RBU5qC34Wwz3yb41c4HGS7EfdqR5X/PkfDY9LDMcHPMiTAVHnDxTwWa5JJ51B3
	 7u/3Qs1G6voUdEO1W4xXV9dNkuef2l8yx7L+N3wLA6c4PD13DEUxUwW2bx7yQWDPAZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YIMWLMHS;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C2C606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3C2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YIMWLMHS
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-537548d4bc0so29395461cf.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 17:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796866241; x=1797471041; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NBRxwcylunMpyXWedzNR0ii+wIvcpPvCMEpBNN/6Wyw=;
        b=YIMWLMHSuf/Z9ftCDSf24zsD0Nd6xsWBA7XfoTEihb/se5ETbsm705SOlOCZU0uMgg
         xVQaemHiYDEMJbSQCDoR6g8KmtgGR/Yn/BB/QcpP2knVsswmKOKb9NYSGtVLMororcsk
         x5QIqR2nOgcSk0nRcvYLNrJcKxvO1nr56bXjeVzb8iy+5C4bPGffn+XZVlyQo5hzjOTI
         hJN2meynWF5ohxpQsWXwII78UfaTMtfb2WWNP7Hshc+5iu9ucaB8TdITuvr8U5iVh7Eb
         TxUOTNCEUGywoqt2tq8y9+YinyWMdotAS7lJKMNjp1jTukeWUssHmYzI1BRDNrsA4SzJ
         RTOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796866241; x=1797471041;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NBRxwcylunMpyXWedzNR0ii+wIvcpPvCMEpBNN/6Wyw=;
        b=Ki62L35I+78Y+pFgNNv2mFzvkoFbgYQvq1R7qdoSffzyuK5/Nz7vhej/7QFQYyc5m8
         wBfwT1rTG0y1w0nypeldSZ1DPLYBjCCg+jzIhNutkB89lnMB2vm9Sv4rlD4UQ74uYHcN
         cctwvfqPs2H7nQkm766XMrNcdZsNuEwOK1tCCZ5cLQSWP/tAXaYsCMn2bTrsUjbzYl/O
         tEDEke2COMXhQypeP3BQX/to+tiURg88l/ZQnVlUOYhD3A0dch6qRZpEEnpuQeFskyP6
         z205+JX9HgQVuz5u4zZOnEDBv1eE6JXVWl9JwGCo1mDRcXFVtfvn+lJ3fYVYRPehGmRc
         4BQA==
X-Forwarded-Encrypted: i=1; AL+hErHQA7DdokBGkU20tpjKh3ZJtvS8ef8eOrSOAv8dgtaDj8r3YYeLOtjRg22voCR/SFwx1tBD9wg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZW2uyedZjgbQ+VuiFx4wjRRxDRJGg3YaypAB8ECgAXL19+3OW
	HeL1Bt5gzRz+PGw5AsTqYrUSGuqbN0Y84p2V1acuRxuhRvsVchQ+eXnwj6oSmtsUOiZoDmT6E52
	JMv3pf/CB3A==
X-Received: from qtog4.prod.google.com ([2002:ac8:4684:0:b0:55e:29c9:8a2f])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:4c6:b0:538:10e7:da7f
 with SMTP id d75a77b69052e-55e7da59662mr69695841cf.46.1796866240607; Wed, 09
 Dec 2026 17:30:40 -0800 (PST)
Date: Wed,  9 Dec 2026 20:30:06 -0500
In-Reply-To: <20261201221556.251018-7-bharat@chelsio.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201221556.251018-7-bharat@chelsio.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210013007.2815080-1-willemb@google.com>
Subject: Re: [PATCH net-next v6 06/12] cxgb4: update PTP register access for T7
From: Willem de Bruijn <willemb@google.com>
To: bharat@chelsio.com
Cc: Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, davem@davemloft.net, 
	kuba@kernel.org, edumazet@google.com, pabeni@redhat.com, 
	andrew+netdev@lunn.ch, harshitha.vr@chelsio.com
Content-Type: text/plain; charset="UTF-8"

This is an AI-generated review of your patch. The human sending this
email has considered the AI review valid, or at least plausible.
---
--- Patch [6]: [PATCH net-next v6 06/12] cxgb4: update PTP register access for T7 ---
commit 0a32f588d35f7b75e4196c2c0a48eb65225cde62
Author: Potnuri Bharat Teja <bharat@chelsio.com>

cxgb4: update PTP register access for T7

This patch picks the T7 location of the Tx timestamp registers and the
PTP clock sum register based on chip version. PTP register accesses and
firmware PTP commands now use pi->lport. It also switches the Tx PTP
classifier to ptp_classify_raw(), limits Tx timestamping to immediate
work requests, and adds length checks on the receive side.

> diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ptp.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ptp.c
> index cbd06d9b95d4e..abc817525f0c6 100644
> --- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ptp.c
> +++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ptp.c
> @@ -54,17 +54,15 @@
>   * cxgb4_ptp_is_ptp_tx - determine whether TX packet is PTP or not
>   * @skb: skb of outgoing ptp request
>   *
> + * Return: true if @skb is an untagged IPv4/UDP PTP event message, the only
> + * kind whose looped back copy cxgb4_ptp_is_ptp_rx() recognises.
>   */
>  bool cxgb4_ptp_is_ptp_tx(struct sk_buff *skb)
>  {
> -	struct udphdr *uh;
> +	unsigned int ptp_class = ptp_classify_raw(skb);
>  
> -	uh = udp_hdr(skb);
> -	return skb->len >= PTP_MIN_LENGTH &&
> -		skb->len <= PTP_IN_TRANSMIT_PACKET_MAXNUM &&
> -		likely(skb->protocol == htons(ETH_P_IP)) &&
> -		ip_hdr(skb)->protocol == IPPROTO_UDP &&
> -		uh->dest == htons(PTP_EVENT_PORT);
> +	return (ptp_class & (PTP_CLASS_PMASK | PTP_CLASS_VLAN)) ==
> +	       PTP_CLASS_IPV4;

[Severity: High]
[Finding: main-1-2]
[Sources: opus-5-5]
Do the Tx and Rx classifiers really match? The kernel-doc above says
cxgb4_ptp_is_ptp_tx() accepts only packets whose looped back copy
cxgb4_ptp_is_ptp_rx() recognises, but there seem to be two gaps.

ptp_classify_raw() only checks the UDP destination port (319).
cxgb4_ptp_is_ptp_rx() also requires the source port:

    return uh->dest == htons(PTP_EVENT_PORT) &&
           uh->source == htons(PTP_EVENT_PORT);

ptp_classify_raw() also looks only at skb data. An skb with a
hardware-accelerated VLAN tag (skb_vlan_tag_present()) is therefore
classified as PTP_CLASS_IPV4 without PTP_CLASS_VLAN. cxgb4_eth_xmit()
then still inserts the tag on the wire:

    if (skb_vlan_tag_present(skb)) {
        q->vlan_ins++;
        cntrl |= TXPKT_VLAN_VLD_F | TXPKT_VLAN_V(skb_vlan_tag_get(skb));

If the looped back copy keeps the 802.1Q header in its data,
cxgb4_ptp_is_ptp_rx() rejects it at the eth->h_proto != htons(ETH_P_IP)
check.

In both cases t4_ethrx_handler() never calls t4_tx_hststamp(), so
adap->ptp_tx_skb is never released. After that, every later PTP event
packet on any port of the adapter hits this check in cxgb4_eth_xmit():

    if (adap->ptp_tx_skb)
        goto out_free;

The slot is only cleared again by cxgb4_ptp_stop() on PCI remove.

Once hardware timestamping is enabled on a port, an unprivileged user
can reach this state. They set SOF_TIMESTAMPING_TX_HARDWARE on a UDP
socket and send a PTP-shaped payload to port 319 from an ephemeral
source port.

The source port mismatch existed before this patch. The commit message,
though, says a failed transmit no longer leaves adap->ptp_tx_skb set and
blocking later PTP packets. Should cxgb4_ptp_is_ptp_tx() also check the
UDP source port and skb_vlan_tag_present(), so the two sides actually
agree?

>  }
>  
>  bool is_ptp_enabled(struct sk_buff *skb, struct net_device *dev)

[ ... ]

> @@ -99,16 +110,23 @@ bool cxgb4_ptp_is_ptp_rx(struct sk_buff *skb)
>  void cxgb4_ptp_read_hwstamp(struct adapter *adapter, struct port_info *pi)
>  {

[ ... ]

>  	skb_ts->hwtstamp = ns_to_ktime(tx_ts);
>  	skb_tstamp_tx(adapter->ptp_tx_skb, skb_ts);
>  	dev_kfree_skb_any(adapter->ptp_tx_skb);

[Severity: High]
[Finding: main-5-13]
[Sources: opus-5-5]
This is a pre-existing issue and was not introduced by this patch. Since
cxgb4_ptp_read_hwstamp() and cxgb4_ptp_is_ptp_rx() are both being
reworked, though: can two NAPI contexts free adapter->ptp_tx_skb at the
same time?

t4_tx_hststamp() checks the adapter-wide pointer without ptp_lock:

    if (!is_t4(adapter->params.chip) && adapter->ptp_tx_skb) {
        cxgb4_ptp_read_hwstamp(adapter, pi);

cxgb4_ptp_read_hwstamp() then uses and frees the skb before it takes
the lock to clear the pointer:

    skb_tstamp_tx(adapter->ptp_tx_skb, skb_ts);
    dev_kfree_skb_any(adapter->ptp_tx_skb);
    spin_lock(&adapter->ptp_lock);
    adapter->ptp_tx_skb = NULL;

t4_ethrx_handler() runs per rx queue, and cxgb4_ptp_is_ptp_rx()
recognises the loopback only by its UDP ports. Take this case: the real
looped back copy is handled on port A. At the same moment, on another
CPU, port B handles a frame from the network with sport == dport == 319.
Port B has ptp_enable set with, for example, HWTSTAMP_FILTER_ALL, so the
frame arrives as a plain CPL_RX_PKT. Both contexts can pass the unlocked
check.

Would the second context then use and free an skb that is already freed?
Or, if the first one has already cleared the pointer, would it call
skb_hwtstamps(NULL)?

[ ... ]

> @@ -179,11 +197,11 @@ int cxgb4_ptp_redirect_rx_packet(struct adapter *adapter, struct port_info *pi)
>  	c.op_to_portid = cpu_to_be32(FW_CMD_OP_V(FW_PTP_CMD) |
>  				     FW_CMD_REQUEST_F |
>  				     FW_CMD_WRITE_F |
> -				     FW_PTP_CMD_PORTID_V(pi->port_id));
> +				     FW_PTP_CMD_PORTID_V(pi->lport));
>  
>  	c.retval_len16 = cpu_to_be32(FW_CMD_LEN16_V(sizeof(c) / 16));
>  	c.u.init.sc = FW_PTP_SC_RDRX_TYPE;
> -	c.u.init.txchan = pi->tx_chan;
> +	c.u.init.txchan = pi->lport;

[Severity: Medium]
[Finding: main-1-1]
[Sources: opus-5-5]
Is pi->lport the right value for c.u.init.txchan? The firmware ABI header
names this byte as a TX channel:

    struct fw_ptp_init {
        __u8   sc;
        __u8   txchan;
        ...

On T7 the driver keeps the two values separate. t4_init_portinfo() does:

    pi->tx_chan = t4_get_tp_port_chan(pi->adapter, port);
    pi->lport = port;

t4_get_tp_port_chan() returns the port index only up to T6:

    if (CHELSIO_CHIP_VERSION(adap->params.chip) <= CHELSIO_T6)
        return pidx;

    return adap->params.tp.channel_map[pidx];

On a T7 port whose channel_map entry differs from its index, the Rx
redirect command would carry the port number where the header says a TX
channel is expected.

The commit message says this is intended ("as does the channel of the Rx
redirect command") but gives no reason. If T7 firmware does expect the
logical port here, could the commit message explain why, or could the
field be renamed?

>  	c.u.init.absid = cpu_to_be16(receive_q->rspq.abs_id);
>  
>  	err = t4_wr_mbox(adapter, adapter->mbox, &c, sizeof(c), NULL);

[ ... ]

> diff --git a/drivers/net/ethernet/chelsio/cxgb4/sge.c b/drivers/net/ethernet/chelsio/cxgb4/sge.c
> index 71d9368106962..b33ded33a9f26 100644
> --- a/drivers/net/ethernet/chelsio/cxgb4/sge.c
> +++ b/drivers/net/ethernet/chelsio/cxgb4/sge.c
> @@ -1529,13 +1529,18 @@ static netdev_tx_t cxgb4_eth_xmit(struct sk_buff *skb, struct net_device *dev)
>  #endif /* CHELSIO_TLS_DEVICE */
>  
>  	qidx = skb_get_queue_mapping(skb);
> +	chip_ver = CHELSIO_CHIP_VERSION(adap->params.chip);
> +
> +	/* A PTP packet is timestamped only if it fits in an immediate work
> +	 * request: the timestamp is read back through adap->ptp_tx_skb, which
> +	 * the SGL path would orphan and keep mapped.
> +	 */
> +	if (ptp_enabled && (skb_is_gso(skb) || !is_eth_imm(skb, chip_ver)))
> +		ptp_enabled = false;

[Severity: Medium]
[Finding: main-1-0]
[Sources: opus-5-5]
This isn't a bug, but this T7 patch also carries several fixes for T5/T6
adapters already in the field, and none of them has a Fixes: tag:

  - The PTP Tx slot is now claimed after the credit and cxgb4_map_skb()
    checks. Before, NETDEV_TX_BUSY or a mapping failure left
    adap->ptp_tx_skb set for good.

  - PTP packets no longer take the SGL path. That path calls
    skb_orphan(), so skb_tstamp_tx() found no socket.

  - cxgb4_ptp_is_ptp_rx() now has bounds and protocol checks before it
    parses received data.

  - T5_PORT_REG() Tx timestamp reads and FW_PTP_CMD port IDs now use
    lport instead of port_id. The two differ when params.portvec is
    sparse.

This patch also depends on T7-only symbols (T7_PORT_REG,
T7_MAC_PORT_TX_TS_VAL_*, MAC_PTP_SUM_LO_A, CHELSIO_T7), so these fixes
can't be backported on their own.

Could they be split out as separate patches for net, with Fixes: tags?

> +
>  	if (ptp_enabled) {
> -		if (!(adap->ptp_tx_skb)) {
> -			skb_shinfo(skb)->tx_flags |= SKBTX_IN_PROGRESS;
> -			adap->ptp_tx_skb = skb_get(skb);
> -		} else {
> +		if (adap->ptp_tx_skb)
>  			goto out_free;
> -		}
>  		q = &adap->sge.ptptxq;
>  	} else {
>  		q = &adap->sge.ethtxq[qidx + pi->first_qset];

[ ... ]

> @@ -1581,6 +1585,12 @@ static netdev_tx_t cxgb4_eth_xmit(struct sk_buff *skb, struct net_device *dev)
>  		goto out_free;
>  	}
>  
> +	/* Claim the PTP Tx slot only once nothing can fail any more */
> +	if (ptp_enabled) {
> +		skb_shinfo(skb)->tx_flags |= SKBTX_IN_PROGRESS;
> +		adap->ptp_tx_skb = skb_get(skb);
> +	}

[Severity: High]
[Finding: main-5-12]
[Sources: opus-5-5]
This isn't a bug introduced by this patch, but moving the claim down
widens an existing window. Does the PTP path in cxgb4_eth_xmit() always
run under adap->ptp_lock?

t4_start_xmit() decides whether to take the lock from one call to
is_ptp_enabled():

    if (is_ptp_enabled(skb, dev)) {
        struct adapter *adap = netdev2adap(dev);
        netdev_tx_t ret;

        spin_lock(&adap->ptp_lock);

cxgb4_eth_xmit() then calls it a second time:

    bool ptp_enabled = is_ptp_enabled(skb, dev);

pi->ptp_enable is a plain bool, and cxgb_hwtstamp_set() writes it with
no synchronisation against the transmit path. If the flag flips from
false to true between the two reads, this skb takes the PTP path without
ptp_lock. Meanwhile another CPU may be sending on adap->sge.ptptxq with
the lock held.

If that happens, both CPUs could see adap->ptp_tx_skb == NULL and write
a WR at the same ptptxq pidx. Both would advance the ring and ring the
doorbell at the same time. Both would also store skb_get() into
adap->ptp_tx_skb, so one reference leaks.

The claim now comes after reclaim_completed_tx(), calc_tx_flits() and
cxgb4_map_skb(), so the gap between the NULL check and the claim is
larger than before. Could is_ptp_enabled() be evaluated once and the
result passed down to cxgb4_eth_xmit()?

> +
>  	wr_mid = FW_WR_LEN16_V(DIV_ROUND_UP(flits, 2));
>  	if (unlikely(credits < ETHTXQ_STOP_THRES)) {
>  		/* After we're done injecting the Work Request for this
> @@ -3509,7 +3519,15 @@ static noinline int t4_systim_to_hwstamp(struct adapter *adapter,
>  
>  	data = skb->data + sizeof(*cpl);
>  	skb_pull(skb, 2 * sizeof(u64) + sizeof(struct cpl_rx_mps_pkt));
> -	offset = ETH_HLEN + IPV4_HLEN(skb->data) + UDP_HLEN;
> +
> +	if (skb->len < ETH_HLEN)
> +		return RX_PTP_PKT_ERR;
> +
> +	/* IEEE 802.3 PTP carries the PTP message right after the MAC header */
> +	if (((struct ethhdr *)skb->data)->h_proto == htons(ETH_P_1588))
> +		offset = ETH_HLEN;
> +	else
> +		offset = ETH_HLEN + IPV4_HLEN(skb->data) + UDP_HLEN;

[Severity: Medium]
[Finding: main-1-4]
[Sources: opus-5-5]
Does this handle frames that are neither ETH_P_1588 nor untagged IPv4?
Only the MAC header length is checked, and the return value of
skb_pull() is still unchecked. Every frame whose EtherType isn't
ETH_P_1588 is parsed as untagged IPv4.

A frame of exactly ETH_HLEN bytes passes the new check, and IPV4_HLEN()
then reads skb->data[14], one byte past skb->len.

Now take a VLAN-tagged L2 PTP frame (h_proto 0x8100) whose tag is still
in the CPL_RX_MPS_PKT payload. Byte 14 is the high byte of the TCI, so
VID bits 11:8 end up as the IHL, and offset can grow to 14 + 60 + 8.
This check then rejects valid 60-64 byte Sync and Delay_Req frames:

    if (skb->len < offset + OFF_PTP_SEQUENCE_ID + sizeof(short))
        return RX_PTP_PKT_ERR;

t4_rx_hststamp() then frees those frames and counts them as rx_drops.
IPv6 frames with a non-zero traffic class nibble look like they are
misparsed the same way.

cxgb_hwtstamp_set() still accepts HWTSTAMP_FILTER_PTP_V2_EVENT and
programs it as PTP_TS_L2_L4. In this same patch, cxgb4_ptp_is_ptp_rx()
checks h_proto == ETH_P_IP and ETH_HLEN + sizeof(struct iphdr) before it
reads ihl. Should t4_systim_to_hwstamp() do the same before using
IPV4_HLEN()?

>  	if (skb->len < offset + OFF_PTP_SEQUENCE_ID + sizeof(short))
>  		return RX_PTP_PKT_ERR;
>
