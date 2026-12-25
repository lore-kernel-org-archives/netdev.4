Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163608;
	b=C14/AObwpDOyHtN64X5kwpCgfh6cxlm9sA8vZCNvYaUcfChNQYu/7lnbeuJgWQ+KBK2v
	 dxmdPezbbYhwaDpo/n+832zMJjawesL0863JNdfMPjjVgCNJPuUBRonEYif0mcu+FJseg
	 nHiFPZD4eBj5gd9g7AY42DYLcw/2d6wcZ1si7TjndDvQHho3KN2sN2al26PoJxsRIzghg
	 rCGfJoewOBcWJeTjNkbLqpZYI6Pyl8qv9ziP3CeWR+slFPTJXPCo0XXDyVSPZgIP50KZE
	 w39pMcLr+7w7ARDIehdGjp5evEvFmK5HsTVwf5L/wdRSsaxxojWHR3t15BTQHPa+f5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163608;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0h5lFeSYF6+Y3EMUleW3pGUq8GJFUtOAWEVVmBr7/xQ=;
	b=hU3eMIkg/aRT82eXf2jLIIqD985uHxPKyATTcjPgtYRnxTiGP5ImYWY19fxgbD5CDKyt
	 TS2VZK8BblByoN3JRTf3bZwedo5vP6RvpojV9D6/B5gFbNRo1mnAGxW+P8JKqWNsHNzE/
	 NQ4YPALQBAInON62vJXLaJd+OlokRoQ0o3opcnLjJMY/vbhI5cKa4VNR4rZSlVLEFo0X0
	 6M8P419v7CZdzhPzeo8agFM8YN0wPXW93wuY5Uz0i5KWlDoQPXg+kAZkbzTSFPGws+Kj6
	 LrZQTqShPh6vrFrs9W48LI0FUoddvCm+9ZUoYhu2OZJqbbVVNKfgGtfyc0xThXhAj2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9Xvr5Yz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51EC6606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 01:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9Xvr5Yz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81D5C1F000D9;
	Fri, 25 Dec 2026 01:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798163608;
	bh=0h5lFeSYF6+Y3EMUleW3pGUq8GJFUtOAWEVVmBr7/xQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=n9Xvr5Yz2/20+H6aDs4VURXDH5N01IRM976HpbDrthkuzuwb2q46oDEhkwg+uy5qB
	 G0x5Za0iLFhb9e38d9NsfAb4PgdwXXEvzZOwukGDgRDuOd2+BmrAK7mTQePP0goBVi
	 mAkjzKbgVxzuRgzUCoJKSU4RTv5fo+e5f+GqjQ21pGOCL2UzXaHR7ph0M10EFBsAZC
	 /FLNrRGpL/+2r/6J+CWzPF0hch7bGofyXAIc8HBwpTa1QHbP8Oo5+swrFjV4PyBDFP
	 eZvvwb+yCKkzFtteJASiYO/K39EwTCOvfkONDUcPFQ3/cvBZ9wN8Bw30XQBDbhuXn8
	 bzmhW4lV20XHA==
Subject: Re: [PATCH net] net: stmmac: reset the flow action before parsing it
From: netdev-bot+sashiko@kernel.org
To: Anandu.Padinhare@electrifex.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, muhammad.nazim.amirul.nazle.asmade@altera.com,
 rohan.g.thomas@altera.com, j.raczynski@samsung.com, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com
Date: Fri, 25 Dec 2026 01:53:27 +0000
Message-ID: <179816360706.179043.15100614837074555244@kernel.org>
In-Reply-To: <MA0PR01MB9217AA53B80DEE7EFAA09B3DFD27A@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References: <MA0PR01MB9217AA53B80DEE7EFAA09B3DFD27A@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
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

Critical: 0 · High: 1 (6) · Medium: 0 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch makes an 'action pass' rule program non-inverted match
  bits and treats that as the correct result, but in this hardware a…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but on
  dwmac4/GMAC5 a flower rule that matches both src_port and dst_port is…
- [High] This problem wasn't introduced by this patch, but tc_add_flow()
  reports success when no L3/L4 hardware filter was programmed.
- [High] This problem wasn't introduced by this patch, but
  tc_parse_flow_actions() accepts every action it does not implement.
- [High] This problem wasn't introduced by this patch, but adding or
  deleting an offloaded flower or u32 filter while the interface is down…
- [High] This problem wasn't introduced by this patch, but partial
  address and port masks are silently turned into exact matches.
- [High] This problem wasn't introduced by this patch, but offloaded
  L3/L4 filters are lost after any MAC soft reset and are never…
- [Medium] This problem wasn't introduced by this patch, but the IPv4
  branches of dwmac4_config_l3_filter() and dwxgmac2_config_l3_filter()…
- [Medium] This problem wasn't introduced by this patch, but
  tc_del_flow() frees the software flow entry even when disabling the…

--

net: stmmac: reset the flow action before parsing it

This patch clears entry->action at the start of tc_parse_flow_actions(), so
that a DROP action left behind by a rejected flower rule is not inherited by
the next L3/L4 rule using the same free entry.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
> index 5df6ef1dd4389..b1124fad39395 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
> @@ -424,6 +424,8 @@ static int tc_parse_flow_actions(struct stmmac_priv *priv,
>  	struct flow_action_entry *act;
>  	int i;
>  
> +	entry->action = 0;
> +

[Severity: High]
With this reset, a pass rule is programmed with inv=false. Does that make
the hardware drop traffic that does not match the rule?

For the example in the commit message (ip_proto udp dst_port 5001 action
pass), tc_add_ports_flow() reaches dwmac4_config_l4_filter(), which does:

	value |= GMAC_PACKET_FILTER_IPFE;
	...
	value |= GMAC_L4DPM0;
	if (inv)
		value |= GMAC_L4DPIM0;

A drop rule uses the same setup with the inverse bit set, and
__stmmac_test_l4filt() expects the exactly matching packet not to be
received. That suggests the MAC drops packets that fail an enabled filter.

If so, with 0x00110000 in GMAC_L3L4_CTRL(0), would UDP packets to ports
other than 5001 be dropped? Before the patch, the stale DROP state dropped
port 5001 instead.

A pass rule on a clean entry was already programmed this way, but the patch
treats this value as the correct result, and the notes say traffic through a
pass rule was not tested. The effect on other protocols could not be
confirmed from the source alone.

Would it be better for tc_parse_flow_actions() to return -EOPNOTSUPP for
anything other than FLOW_ACTION_DROP? Every programmed entry would then have
DROP set, and this reset would not be needed.

[Severity: Medium]
This is a pre-existing issue, but can an L3 pass rule still end up with the
inverse bit set, even when inv is false?

The IPv4 branch of dwmac4_config_l3_filter() only ever sets the bit:

	value |= GMAC_L3SAM0;
	if (inv)
		value |= GMAC_L3SAIM0;

The IPv4 branch of dwxgmac2_config_l3_filter() does the same with
XGMAC_L3SAIM0 and XGMAC_L3DAIM0. The L4 callbacks do clear their inverse
bits when inv is false.

The rejected-rule case in the commit message never writes the register, so
this patch does fix that case. The slot has to be reprogrammed while
L3L4_CTRL is still non-zero, which seems possible in two ways:

- On XGMAC, dwxgmac2_config_l3_filter() returns -EBUSY during a delete,
  before the final clear, and tc_del_flow() still frees the entry.

- An L3 drop rule is installed, hw-tc-offload is turned off, and the rule is
  deleted. stmmac_setup_tc_block_cb() then returns -EOPNOTSUPP without
  calling tc_del_flow(), so the entry and the hardware bits stay. If offload
  is turned back on and a new filter happens to get the same cookie, the slot
  is reprogrammed over the old bits.

Should the IPv4 branches clear the inverse bits when inv is false?

>  	if (!flow_action_has_entries(action))
>  		return -EINVAL;
>  

[Severity: High]
This isn't a bug introduced by this patch, but does tc_parse_flow_actions()
accept every action it does not implement?

Later in the function:

	switch (act->id) {
	case FLOW_ACTION_DROP:
		entry->action |= STMMAC_FLOW_ACTION_DROP;
		return 0;
	default:
		break;
	}
	...
	/* Nothing to do, maybe inverse filter ? */
	return 0;

For a rule such as:

  flower skip_sw ip_proto udp dst_port 5001 action mirred egress \
          redirect dev X

the parser sees FLOW_ACTION_REDIRECT and returns 0. tc_add_flow() then
programs a plain match filter and reports the rule as offloaded.

fl_classify() does not run skip_sw rules, so is the redirect ever performed?
Mangle and police actions look to be handled the same way.

[Severity: High]
This is a pre-existing issue, but can tc_add_flow() report success when no
L3/L4 filter was programmed?

	for (i = 0; i < ARRAY_SIZE(tc_flow_parsers); i++) {
		ret = tc_flow_parsers[i].fn(priv, cls, entry);
		if (!ret)
			entry->in_use = true;
		else if (ret == -EOPNOTSUPP)
			return ret;
	}

For flower skip_sw ip_proto tcp action drop:

tc_add_basic_flow()
  returns 0 without touching the hardware, so in_use is set
tc_add_ip4_flow()
  returns -EINVAL because there is no address key, ignored
tc_add_ports_flow()
  returns -EINVAL because there is no ports key, ignored

The rule is then reported as offloaded, with no software fallback because of
skip_sw.

A dst_port range takes the same path, since FLOW_DISSECTOR_KEY_PORTS_RANGE is
never examined. Other unsupported keys are also silently ignored because
dissector->used_keys is not checked, so the installed match can be broader
than requested.

On XGMAC, -EBUSY from dwxgmac2_config_l3_filter() or
dwxgmac2_config_l4_filter() is discarded by the same loop. Could that leave a
partly programmed filter reported as installed?

[Severity: High]
This isn't a bug introduced by this patch, but does a rule with both src_port
and dst_port lose the source port match on dwmac4?

tc_add_ports_flow() calls stmmac_config_l4_filter() for the source port and
then for the destination port, on the same entry->idx. Each call to
dwmac4_config_l4_filter() does:

	value &= ~(GMAC_L4SPM0 | GMAC_L4SPIM0);
	value &= ~(GMAC_L4DPM0 | GMAC_L4DPIM0);
	...
	if (sa) {
		value = FIELD_PREP(GMAC_L4SP0, match);
	} else {
		value = FIELD_PREP(GMAC_L4DP0, match);
	}

	writel(value, ioaddr + GMAC_L4_ADDR(filter_no));

The second call clears the source port match bits and overwrites the source
port value. Would ip_proto udp src_port A dst_port B action drop then drop
all UDP traffic to port B?

The port overwrite was fixed for XGMAC in commit 9fcf274d93af ("net: stmmac:
xgmac: fix l4 filter port overwrite on register update"), but dwmac4 was not
changed.

[Severity: High]
This is a pre-existing issue, but are partial address and port masks turned
into exact matches?

tc_add_ip4_flow() passes only the masked value to the hardware callback:

	hw_match = ntohl(match.key->src) & ntohl(match.mask->src);
	if (hw_match) {
		ret = stmmac_config_l3_filter(priv, priv->hw, entry->idx, true,
					      false, true, inv, hw_match);

The callbacks have no mask argument, and XGMAC_L3HSBM0 and XGMAC_L3HDBM0 are
defined but never used. Nothing rejects a partial mask either.

Would src_ip 10.0.0.0/8 action drop be installed as an exact match on
10.0.0.0 and reported as offloaded? tc_add_ports_flow() handles partial port
masks the same way.

[Severity: Medium]
This isn't a bug introduced by this patch, but can tc_del_flow() leave a
filter active in the hardware on XGMAC?

dwxgmac2_config_l3_filter() and dwxgmac2_config_l4_filter() can return -EBUSY
from an earlier register access, before reaching:

	if (!en)
		return dwxgmac2_filter_write(hw, filter_no, XGMAC_L3L4_CTRL, 0);

tc_del_flow() keeps that error in ret, but releases the entry anyway:

	entry->in_use = false;
	entry->cookie = 0;
	entry->is_l4 = false;
	entry->action = 0;
	return ret;

The delete can't be retried after that, and the next IPv4 L3 rule in the slot
can inherit the old inverse bits. The dwmac4 callbacks always return 0, so
the board used for testing here is not affected.

[Severity: High]
This is a pre-existing issue, but can adding or deleting an offloaded flower
or u32 filter hang when the interface is down?

stmmac_setup_tc_block_cb() has no netif_running() check:

	if (!tc_cls_can_offload_and_chain0(priv->dev, type_data))
		return ret;

	__stmmac_disable_all_queues(priv);

After __stmmac_release(), or if the interface was never opened, the NAPI
instances are already disabled with SCHED and NPSVC set. napi_disable() then
waits in napi_disable_locked():

	while (val & (NAPIF_STATE_SCHED | NAPIF_STATE_NPSVC)) {
		usleep_range(20, 200);
		val = READ_ONCE(n->state);
	}

The callback runs with RTNL held, so ndo_open can't run to re-enable NAPI.
Does anything else end this loop? This comes from reading the code and was
not reproduced.

[Severity: High]
This isn't a bug introduced by this patch, but are offloaded L3/L4 filters
lost after a MAC soft reset?

stmmac_hw_setup() resets the core through stmmac_init_dma_engine() on resume,
on interface down/up, and on MTU changes that restart the interface.

It then restores the RX parser table with stmmac_rxp_config(), and
__stmmac_open() and stmmac_resume() call stmmac_vlan_restore(). Nothing
appears to replay priv->flow_entries, which is only used in stmmac_tc.c, and
struct stmmac_flow_entry does not store the match values needed to do so.

The entries stay in_use, so would a skip_sw drop rule stop filtering after
suspend/resume while tc still reports it as offloaded? The register state
after reset is assumed from normal soft reset behaviour and was not checked
on hardware.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/MA0PR01MB9217AA53B80DEE7EFAA09B3DFD27A%40MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
