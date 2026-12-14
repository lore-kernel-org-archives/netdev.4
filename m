Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225924;
	b=OtrHMkn9whMwozFxNsFfYVAyWudyX3cWhpk8SeO7X1c02JRY+Eas2KnRbVkZ9CD1/Nf5
	 WJ7AFtnta+guyZB353Gi4hAtYM+QY31OYwyZNrpppy7JKO023uHoqpBt3aKG0E7inebLR
	 HVceGqfw4Ntc21gUk5S7ieSIIv9EyQPIL5myyUyIdhW7pdcW43W7i2rqSK2h1CjEDJPA1
	 iXZ0w02M4Pn1FGDD4m6EBeMrHzUj9tpbOU4L3IhiRCzbm4+cRpy+KiLPnP/AUwSjhBruk
	 lId6bgEpc4wG7ksTA+Je6grpC8Dj9zprjH5lxpSEL02jsczIhnyZgwiCPSMdhrUU0lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=IPzkwJ7RqciB3V7T7L+9EsUzEX7oPvCwoQRLks8SZ/c=;
	b=JZFYia89crwwWVi7Wqvv5BfGR0Z94CjRtdvv9aVAqdruLlooTbEF40N1LlCtG43vmYJ0
	 qcw6LjXFUC/GUY1YvDQWfyhEao4Ns9F9TeEw6H/TksGZ3eEwkcS4fgvonNS8A3loAyipH
	 qLZYziAkPMmr/DzgxtNgVFvNurPLdxPi5x5CSU3UrfybhYmp82N9cpGj1yrP+Q0o/nNLX
	 RISYGuvu5JXvUUUzVaqZ/vneXteIr8sGnQPpDJG8lLhQCrcNsWETgvUOejjhW1FAVze9i
	 6eTo2K6rNn56/d4uy4kWdhutoWs8tyw9J4adap0fFMsZP3dP8rwiDy7Ieg7xCw+Gk9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/O/53wU";
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D2C606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 05:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D2C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/O/53wU
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5058906c88.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 21:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797225923; x=1797830723; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IPzkwJ7RqciB3V7T7L+9EsUzEX7oPvCwoQRLks8SZ/c=;
        b=k/O/53wUjQBqVqf2TYRbZ0/xC6RjBVAu/wO6Lp0/KtZIz7LdBZhe93xAjQ9THhA/Ue
         o+5ohxA2DXnsR+uj+moBnACw109ln6VuJmbxHiz/kwmYdAMGhrzmLeHVGLnq++OuV4AR
         qpeUTvYIa5op0Il61ym21GM/rmASwTqJT/5VOkgnIRCCMFZU5ASarUiZq65BvRrcJvqy
         tqOb1bTLQpeTP32iGr6mwTeRov0lZW2Lv+u4y3Sgu6XNTWeICQDmPces12P2G/higi+h
         93dVU2VnJgkm6affzImAlaqIjMZHf4QEqttY/n2Bo8EfrsECHCOl/y2hGPsCEPYr/snc
         LY7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225923; x=1797830723;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPzkwJ7RqciB3V7T7L+9EsUzEX7oPvCwoQRLks8SZ/c=;
        b=F0wzVJSkMeEHEU1Q8bOdOgcrOI3+B5nkfh3exN4i3Hrs8vPgHmiHuPUuY6cxJNe6sH
         EMQmN2wsb5isceS9dYFN/MII2Wh44Cmq+/e7lm1XRMTIozrV7F8eNGF6LAJeIR7GrUNd
         Kl2qbeXW6Q1U5bdjWkMjtALVPSmFwp84amxFyr0d/fmSsVwAl3qtqGwcGWBOS7MZxKpf
         p7UdO7+R+BA25vUqZBn0HR5C3ep1O0E9iZXOZs3QRP700HzXjtEHNgbVLr57XTykTHdE
         AgZxplDMJF2zS/fdQzhFWEUVVUndE6KYvWLJCoFYhCfuU90b7TIrBYZvNRPK/O+dFS3m
         R3Tg==
X-Gm-Message-State: APuU4Z8JVRjEDOLfc1TetwzUrEbSKsdxBn0boDqlQLOKndOBAB/dPqK/
	nM9jAcqixxTmLZs7FVAeN0RIkWt+PpxOZlvbeGalVstlB2R4Vhl5LZ1j
X-Gm-Gg: AZFdTZfKMo1ZreBY3MgeRTlLANv4WPgkHb73FqWQsCEDITBLRUdKgeMQKj3z43XTg8x
	Mu/xpCsKD9T6dLuqny+ZtP5Ovouo7TB8q84jIapTx7dTdgOngof/2S5CB5b8TKA11P77PLuN3+J
	r2AZDi0qUrKmEayzsppSrBBR7g5vryGTSZdpNDeywN4hkC/31o75EIOLhQ71B8dqCnwfZ/KNLrF
	Lt1NqXqPIN0dvkrv9QF25/EBOs5KKMYvgsNWGsnPY6ug+excCAMj4CVD2CVjdVMegwqj/baEC4h
	SPv8GoAHWBUgowleHN9Yoa356dw76KF6IvCqzy77xE7F/yAuAm/tEmas0wVxXg9wO/7g2+3jOCk
	YyFNR+d1sz24/tMZzP0ZbxFhoKRkthp/lHlofLOKhSUKuYf/LmsfAzxe4fenLkfE48xCYnF+VBU
	1eyLDlE0Uzcm51aehFXbP4xpk83NRC28VPOcA/G95M5k1k4YfK9K22FkgJyh7HVvoywpA4ScYZw
	UUlHF5O52J+MbD9/p1lmeOKKhVCd20tkkomYsJ7urkc+MmDTUtXEayHMd+t77nRHHOV0kr6pBtP
	Gt8C1Z4fJXJrsC6eBQyeEmUQfd61SV9ErPOY6JlRBdDI1U6bSqg=
X-Received: by 2002:a05:701b:4582:20b0:1b6:21ea:e5b4 with SMTP id a92af1059eb24-1b6252f0297mr3236642c88.40.1797225923273;
        Sun, 13 Dec 2026 21:25:23 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:40::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7755ce247sm2874360c88.12.2026.12.13.21.25.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:25:22 -0800 (PST)
Date: Sun, 13 Dec 2026 21:25:10 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: David Yang <mmyangfl@gmail.com>
Cc: netdev@vger.kernel.org, Vikas Gupta <vikas.gupta@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>,
	Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>,
	Bhargava Marreddy <bhargava.marreddy@broadcom.com>,
	Ajit Kumar Khaparde <ajit.khaparde@broadcom.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: Re: [PATCH net 1/2] bng_en: Linearize TX SKB if the fragments exceed
 the max
Message-ID: <ax99trV7tZfYUJWB@gmail.com>
References: <20261211080403.1140438-1-mmyangfl@gmail.com>
 <20261211080403.1140438-2-mmyangfl@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211080403.1140438-2-mmyangfl@gmail.com>

On Fri, Dec 11, 2026 at 04:03:53PM +0800, David Yang wrote:
> ndo_features_check is not called for every skb that reaches
> ndo_start_xmit. Direct transmitters such as pktgen and netpoll call
> ndo_start_xmit without passing through validate_xmit_skb(), and skbs
> produced by software GSO segmentation are not checked again. A skb with
> more than TX_MAX_FRAGS is silently truncated modulo 32, so the chip
> consumes fewer descriptors than the driver recorded and the completion
> accounting diverges.
> 
> Mirror commit b91e82129400 ("bnxt_en: Linearize TX SKB if the fragments
> exceed the max"): If skb_shinfo(skb)->nr_frags exceeds what the chip can
> support, linearize the SKB and warn once to let the user know. Drop the
> SG check in ndo_features_check() as ndo_start_xmit covers everything.
> 
> Fixes: 4d6a60057c34 ("bng_en: Add RX support")
> Signed-off-by: David Yang <mmyangfl@gmail.com>
> ---
>  drivers/net/ethernet/broadcom/bnge/bnge_txrx.c | 13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c b/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c
> index 472b02cc43b3..a97039b5507d 100644
> --- a/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c
> +++ b/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c
> @@ -1479,6 +1479,15 @@ netdev_tx_t bnge_start_xmit(struct sk_buff *skb, struct net_device *dev)
>  	txr = &bn->tx_ring[bn->tx_ring_map[i]];
>  	prod = txr->tx_prod;
>  
> +#if (MAX_SKB_FRAGS > TX_MAX_FRAGS)
> +	if (skb_shinfo(skb)->nr_frags > TX_MAX_FRAGS) {
> +		netdev_warn_once(dev, "SKB has too many (%d) fragments, max supported is %d.  SKB will be linearized.\n",
> +				 skb_shinfo(skb)->nr_frags, TX_MAX_FRAGS);
> +		if (skb_linearize(skb))
> +			goto tx_free;
> +	}
> +#endif

Hi David, thanks for the patch!
I noticed that bnge has the same 16-bit TX BD length problem that was fixed in
bnxt in [1]. A buffer larger than 64KB can't fit in a single BD,
and bnge can get such skbs once BIG TCP is enabled, because it sets
tso_max_size to GSO_MAX_SIZE.

The skb_linearize() added here can produce a head larger than 64KB from
a big GSO skb. That's a pre-existing issue though, since the
NETIF_F_SG check in ndo_features_check() made the core do the same
linearize before this patch. Up to you whether you want to fix this.
I thought I'd mention it since this patch touches that area of code.

Maybe a small partial fix could be to also clear NETIF_F_GSO_MASK
for these skbs in ndo_features_check(), as bnxt does, so the stack segments
them instead of linearizing them. However, an skb frag that is 64KB or larger
on its own would still need the BD splitting from [1].

[1] https://lore.kernel.org/netdev/20261208054141.95947-1-narcisav.kernel@gmail.com

> +
>  	free_size = bnge_tx_avail(bn, txr);
>  	if (unlikely(free_size < skb_shinfo(skb)->nr_frags + 2)) {
>  		/* We must have raced with NAPI cleanup */
> @@ -1651,10 +1660,6 @@ netdev_features_t bnge_features_check(struct sk_buff *skb,
>  	u32 len;
>  
>  	features = vlan_features_check(skb, features);
> -#if (MAX_SKB_FRAGS > TX_MAX_FRAGS)
> -	if (skb_shinfo(skb)->nr_frags > TX_MAX_FRAGS)
> -		features &= ~NETIF_F_SG;
> -#endif
>  
>  	if (skb_is_gso(skb))
>  		len = bnge_get_gso_hdr_len(skb) + skb_shinfo(skb)->gso_size;
