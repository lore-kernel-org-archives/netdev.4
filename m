Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556502;
	b=BNDTTxlgh0xdJfh19dbkXqDgxHF+odJcttrdSif7eIIrVN2DpMGPJrN1HWOyqgDAEmJx
	 g1Iteyo3BXV7cU2F6Ko0wmyjfEeQPMBXWBMV+AG/wLR1SnH2aSoZRQ6sHIErYis/S+NoR
	 w6BzUxzjsYyVPIOgMGJqnoS53TOqidFCUnHJqS39sbsbJf5VmQdSWlQPX9KZIzEyjBqkM
	 HC7mH9bmyRTp+ZdIr4+Mnxe8TDO6n6XJcyq289x3OmQMplDg4m8HzPg09k3q89omhWxOW
	 Oo4PwcUL+gXFjQb2zFNJODEhJL84Am8vzx1sCVo5nZ88nCjljbQmIcRMtouPbx93fpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556502;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pflQeUlh+IUE0vDw10gDdNKYAo1mNQ0DCDkMkDTSy9A=;
	b=Obf+TQhox1WS7+z7sTqxvdMOc8qRAqRw0T/AoRy8rI/pZ2nPvlTvgmDKukzBttuk2/kK
	 +3KMPpHSdm/zEOzQatn9maA6DnyfxwP1cAurdB+ah2vdkwi7Ik4fGtW+kmjDSnBR1jVS+
	 XP8uB6P6Wejr+inx79hZ4C3J/+JvfSPLXM+IGyF0ZOCSImbGrtent09jZkp9eEFPRk7Ew
	 Raxt40fvUjlnNbrZH7FT7T7oz8GhXd9d6k1ClZ0ZTmHTJrpn2he+Wj/86CztXEguuamgk
	 1kKk5DZ7my2R5SZzMaV1GOkdxMeOAoyDy6aOJquRZmO29lSEizbYxSxEue1wZRfmx9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XQ/Ln+5G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF0B606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 15:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XQ/Ln+5G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14D071F000D9;
	Tue, 29 Dec 2026 15:01:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798556501;
	bh=pflQeUlh+IUE0vDw10gDdNKYAo1mNQ0DCDkMkDTSy9A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XQ/Ln+5GZ/Jl7qBzJmuFNydYj36JKg3bR5NJnu9/47KYRmRsPNHULC0iqCP5bMPDU
	 yYZbCcgh6ubxJZedPWccC6VAqJtygDhz98If667mCc3tqgNIkzaiZ6Ujco3872qg/H
	 UJzrDa+N5F+KUkWcP9rsJRT7igCDokJbwJIvcyN3UqsOGRSiCBIAimvu2pQj3f289a
	 K9fiP2ARvs3TIdNh7P7u0gbkfuI/JrLhoLOR72tRcSUoGmDedQbLX5b8gRaCqimpDK
	 x1vHoj4F7O244nzbwz38F70jvinZV061ZD9iAiUzHq5KB6Il9FxKqIuqKoaqrrT6FX
	 9k3u37m0MZjog==
Subject: Re: [PATCH net v2] net: airoha: ppe: program egress MTU across all
 PPE instances
From: netdev-bot+sashiko@kernel.org
To: yyh94306@gmail.com
Cc: lorenzo@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 netdev@vger.kernel.org
Date: Tue, 29 Dec 2026 15:01:40 +0000
Message-ID: <179855650062.2435140.14742509127337404569@kernel.org>
In-Reply-To: <20261227180136.75068-1-yyh94306@gmail.com>
References: <20261227180136.75068-1-yyh94306@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The fix leaves the GDM2 egress MTU slot unprogrammed when GDM3
  or GDM4 is the WAN port through the GDM2 loopback.

--

net: airoha: ppe: program egress MTU across all PPE instances

This commit makes airoha_ppe_set_xmit_frame_size() program the egress port MTU
on every PPE instance instead of only the one selected by the LAN/WAN role of
the calling netdevice. It also adds a spinlock to serialize the REG_PPE_MTU
updates, and reads sibling MTUs with READ_ONCE().

> diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
> index e1f7a90ec5607..b50f1608379cd 100644
> --- a/drivers/net/ethernet/airoha/airoha_ppe.c
> +++ b/drivers/net/ethernet/airoha/airoha_ppe.c

[ ... ]

> @@ -116,15 +120,18 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
>  
>  		netdev = netdev_from_priv(d);
>  		if (netif_running(netdev))
> -			len = max_t(u32, len, netdev->mtu);
> +			len = max_t(u32, len, READ_ONCE(netdev->mtu));
>  	}
>  	len += VLAN_ETH_HLEN;
>  
> -	ppe_id = !airoha_is_lan_gdm_dev(dev) && airoha_ppe_is_enabled(eth, 1);
> +	/* Each ingress PPE checks the MTU of the egress port. */
>  	index = port->id == AIROHA_GDM4_IDX ? 7 : port->id;
> -	airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
> -		      FP_EGRESS_MTU_MASK(index),
> -		      __field_prep(FP_EGRESS_MTU_MASK(index), len));
> +	for (i = 0; i < eth->soc->num_ppe; i++)
> +		airoha_fe_rmw(eth, REG_PPE_MTU(i, index),
> +			      FP_EGRESS_MTU_MASK(index),
> +			      __field_prep(FP_EGRESS_MTU_MASK(index), len));

[Severity: High]
Is the GDM2 egress MTU slot still left unprogrammed when GDM3 or GDM4 is the
WAN port through the GDM2 loopback?

In that mode, non-DSA flows towards the WAN netdevice are bound to PSE port 2
rather than to the port id of the netdevice:

drivers/net/ethernet/airoha/airoha_ppe.c:airoha_ppe_foe_entry_prepare() {
    ...
	if (dsa_port >= 0 || airoha_is_lan_gdm_dev(dev))
		pse_port = port->id == 4 ? FE_PSE_PORT_GDM4
					 : port->id;
	else
		pse_port = 2; /* uplink relies on GDM2
			       * loopback
			       */
    ...
}

airoha_ppe_set_xmit_frame_size() is the only place writing REG_PPE_MTU, and
it derives the slot from port->id alone: 3 for GDM3 and 7 for GDM4.

If GDM2 has no netdevice, airoha_ppe_hw_init() skips it, so nothing appears to
write slot 2 on any PPE. airoha_enable_gdm2_loopback() sets the GDM2 cpu port
on every PPE, but not the matching MTU slot:

drivers/net/ethernet/airoha/airoha_eth.c:airoha_enable_gdm2_loopback() {
    ...
	for (i = 0; i < eth->soc->num_ppe; i++)
		airoha_ppe_set_cpu_port(dev, i, AIROHA_GDM2_IDX);
    ...
}

This looks like the default setup on such boards, since airoha_dev_init()
marks the first GDM3/GDM4 device as WAN when no other WAN device exists, and
then enables the loopback.

If each ingress PPE checks the MTU of the egress port, as the new comment
says, would offloaded LAN-to-WAN traffic there hit a zero slot 2 and fail
with EXCEED_MTU, as described in the commit message for slot 7?

Before a7c6debfec17, airoha_ppe_hw_init() wrote AIROHA_MAX_MTU to all of the
slots on every PPE, so slot 2 was covered.

Two hardware details are not clear from the driver code:

- airoha_dev_set_xmit_frame_size() also programs REG_WAN_MTU0 for WAN
  devices. Does that replace the per-port slot check for this traffic?

- With flow stats enabled on EN7581, the PSE port in the FOE entry is
  rewritten to 6 and the original port is saved in the meter field. Which
  slot is checked in that case?

Could this be confirmed on hardware with GDM3 or GDM4 as WAN? If slot 2 is
checked, would it make sense to also program the AIROHA_GDM2_IDX slot on all
PPEs with the WAN device's frame size while the loopback is active?

> +
> +	spin_unlock(&ppe_mtu_lock);
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227180136.75068-1-yyh94306%40gmail.com
