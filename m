Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271774;
	b=4v0h+Wl0uKAg4nnFbabycnT8kZk3QnvqFtdAGhsPGIdAL0BBNMy/T2eGztoRaHLO+LjU
	 aU0zWZPqa8Ca+vpMfrsCKjz4UpsEDGwQiCbf2USHIXrvHBGtHQvAOrjhKsLikL/xVCxqd
	 TsTSbCugtjzRWVCSr+CJJGfvCtWb+0k1gttooW/phpRK0ZzhvDeqIyH+zjELnXx4tP7Xw
	 hplRC90qujQ8HRTfZBfhfqjc/JcseA0bIn0+59dKoM0uwP+irWoIyiTEAKajmuT02BIfG
	 j2fC3iYNHW2kiVanoCEAgCXNAavFND/HUL2u1+IalcCTR3v4toLS6eknV2lJd7AycfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271774;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Oa/6t1CKKSexC8xzfE78dQWM1QUrLhMFgggoBQy3bbs=;
	b=Jckd62CNyc4PDIC8VULOO1PkmcVZh803H/ZO1tdfLFFXsH37dxZIE1RHjY/HmN8WQ59t
	 3OPPyo6RXVtnyndYGMxmxhG2GAImvgSdEJALJ6EgIyx/LjDqMl05E4tM2gdGYbjO7NDgf
	 5K2OMpnTwiMqT+IAfZcQlCU2Pn54ylE2QN9fFViabHW+67lh9DZB7rF0ZRBcfHuebs7kW
	 AiMQQ7Ps1exprp/eE/yt+yKcW6eVgifQgKOGLgdz5JSrIy3kilWSGbmtEGXF62XFXl6sE
	 T8A+LOcg67/kPYVPjRmAlUfOY1a9qaw46KwrXjsOK0LGNuWcQEYogYqok+1UXUjfodQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxiOLzL1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C84606A33C
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 18:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxiOLzL1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC79B1F00936;
	Mon, 14 Dec 2026 18:09:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271774;
	bh=Oa/6t1CKKSexC8xzfE78dQWM1QUrLhMFgggoBQy3bbs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VxiOLzL12+r7QHfG92uaWjyeaBpCvAHkWElK+uMU00QHdkka2Pni/doKLWW36IVpC
	 vjuladdEYa5bd0C7Ynna9mbRcoOya13ZfPX2Y9CmJKn2X6GLFxSC2aWfXSYmecuQKZ
	 AD/pGZ1eCaJ6aXX8LkOLJ5J5wbUlW1/E9Ozqfi5YqZBOoMiMP/Qhj5j1RZvLzCiICq
	 wQvWYDbb73mcdiskT23MV+6crUApMo7fynVMz/wYQMrEC145IQ65dIDx5xeKiY2NcE
	 LXxn/cryU+6WsKw/5baHHkWdwjhq5leFThzsT62abKUD4yQQET1DZW23HG6EXnoVI5
	 Mu1AsXC76Fd5w==
Subject:
 Re: [PATCH net-next v2 07/10] net: sparx5: vcap: add lpm vcap implementation
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horatiu.vultur@microchip.com, linux-arm-kernel@lists.infradead.org,
 netdev@vger.kernel.org
Date: Mon, 14 Dec 2026 18:09:33 +0000
Message-ID: <179727177325.3136.6065623176778547040@kernel.org>
In-Reply-To: <20261210-sparx5-l3-fib-tracking-v2-7-a267d9b3606a@microchip.com>
References: <20261210-sparx5-l3-fib-tracking-v2-7-a267d9b3606a@microchip.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] On sparx5 the patch moves Super VCAP block 9 from IS0 CLM-0
  (which drops from 2 blocks to 1, halving the address space for chains…
- [Low] The commit message does not mention the new tc-side guards.
- [Low] sparx5_vcap_validate_keyset() gains a static LPM keyset list
  through sparx5_vcap_lpm_get_port_keysets().

--

net: sparx5: vcap: add lpm vcap implementation

This commit adds an LPM VCAP instance for sparx5 and lan969x. It reuses
the Super VCAP accessors for range init, cache read/write, update, move
and block allocation. On sparx5, Super VCAP block 9 moves from IS0 CLM-0
to LPM, and on lan969x the unused block 5 is used. The tc flower and
matchall paths are also changed to reject the new LPM chain range.

> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_tc_flower.c b/drivers/net/ethernet/microchip/sparx5/sparx5_tc_flower.c
> index a171439535025..ad32894d17907 100644
> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_tc_flower.c
> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_tc_flower.c

[ ... ]

> @@ -314,8 +315,10 @@ static int sparx5_tc_flower_action_check(struct vcap_control *vctrl,
>  	 */
>  	if (last_actent->id == FLOW_ACTION_GOTO) {
>  		/* Check if the destination chain is in one of the VCAPs */
> +		admin = vcap_find_admin(vctrl, last_actent->chain_index);
>  		if (!vcap_is_next_lookup(vctrl, fco->common.chain_index,
> -					 last_actent->chain_index)) {
> +					 last_actent->chain_index) ||
> +		    (admin && admin->vtype == VCAP_TYPE_LPM)) {
>  			NL_SET_ERR_MSG_MOD(fco->common.extack,
>  					   "Invalid goto chain");
>  			return -EINVAL;
> @@ -1569,7 +1572,7 @@ int sparx5_tc_flower(struct net_device *ndev, struct flow_cls_offload *fco,
>  	/* Get vcap instance from the chain id */
>  	vctrl = port->sparx5->vcap_ctrl;
>  	admin = vcap_find_admin(vctrl, fco->common.chain_index);
> -	if (!admin) {
> +	if (!admin || admin->vtype == VCAP_TYPE_LPM) {
>  		NL_SET_ERR_MSG_MOD(fco->common.extack, "Invalid chain");
>  		return err;
>  	}
> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_tc_matchall.c b/drivers/net/ethernet/microchip/sparx5/sparx5_tc_matchall.c
> index 4961b49fe1831..2d7f6f493a98b 100644
> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_tc_matchall.c
> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_tc_matchall.c

[ ... ]

> @@ -68,6 +69,23 @@ static int sparx5_tc_matchall_replace(struct net_device *ndev,
>  	}
>  	action = &tmo->rule->action.entries[0];
>
> +	if (action->id == FLOW_ACTION_GOTO) {
> +		admin = vcap_find_admin(port->sparx5->vcap_ctrl,
> +					tmo->common.chain_index);
> +		if (admin && admin->vtype == VCAP_TYPE_LPM) {
> +			NL_SET_ERR_MSG_MOD(tmo->common.extack, "Invalid chain");
> +			return -EINVAL;
> +		}
> +
> +		admin = vcap_find_admin(port->sparx5->vcap_ctrl,
> +					action->chain_index);
> +		if (admin && admin->vtype == VCAP_TYPE_LPM) {
> +			NL_SET_ERR_MSG_MOD(tmo->common.extack,
> +					   "Unsupported goto chain");
> +			return -EOPNOTSUPP;
> +		}
> +	}
> +

[Severity: Low]
This isn't a bug, but the commit message only covers the VCAP setup and
the Super VCAP block accounting. Could it also mention these tc changes?

Once the LPM admin is registered, vcap_find_admin() and
vcap_is_next_lookup() accept chains 6000000-6099999, which they rejected
before. The new checks in sparx5_tc_flower(),
sparx5_tc_flower_action_check() and sparx5_tc_matchall_replace() keep tc
out of that range.

This also changes what users see. Before this patch, a matchall goto into
chain 6000000 failed with -ENOENT from vcap_enable():

	admin = vcap_find_admin(vctrl, dst_cid);
	if (!admin)
		return -ENOENT;

With this patch it fails with -EOPNOTSUPP from the new check above.

>  	mall_entry = kzalloc_obj(*mall_entry);
>  	if (!mall_entry)
>  		return -ENOMEM;
> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_vcap_impl.c b/drivers/net/ethernet/microchip/sparx5/sparx5_vcap_impl.c
> index f9f2ec8e4b098..b5ea0b35ca4c8 100644
> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_vcap_impl.c
> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_vcap_impl.c
> @@ -54,8 +54,8 @@ const struct sparx5_vcap_inst sparx5_vcap_inst_cfg[] = {
>  		.lookups_per_instance = SPARX5_IS0_LOOKUPS / 3,
>  		.first_cid = SPARX5_VCAP_CID_IS0_L0,
>  		.last_cid = SPARX5_VCAP_CID_IS0_L2 - 1,
> -		.blockno = 8, /* Maps block 8-9 */
> -		.blocks = 2,
> +		.blockno = 8, /* Maps block 8 */
> +		.blocks = 1,
>  		.ingress = true,
>  	},
>  	{
> @@ -124,6 +124,18 @@ const struct sparx5_vcap_inst sparx5_vcap_inst_cfg[] = {
>  		.count = 12288, /* Addresses according to datasheet */
>  		.ingress = false,
>  	},
> +	{
> +		.vtype = VCAP_TYPE_LPM,
> +		.vinst = 0,
> +		.map_id = 6,
> +		.lookups = SPARX5_LPM_LOOKUPS,
> +		.lookups_per_instance = SPARX5_LPM_LOOKUPS,
> +		.first_cid = SPARX5_VCAP_CID_LPM_L0,
> +		.last_cid = SPARX5_VCAP_CID_LPM_MAX,
> +		.blockno = 9,
> +		.blocks = 1,
> +		.ingress = true,
> +	},
>  };

[Severity: Low]
Can anything place rules in the LPM VCAP at this commit? Both tc entry
points now reject the LPM chain range. On sparx5 this means IS0 CLM-0
gives up block 9 before the new instance has a user. Chains
1000000-1199999 drop from 6144 to 3072 addresses.

The user arrives later in the series, in "net: sparx5: trap tracked FIB
entries to the CPU". There, sparx5_rr_lpm_arp_entry_create() calls
vcap_alloc_rule() with VCAP_CID_PREROUTING_L0 and VCAP_USER_L3. The
commit message already states the capacity trade-off.

Would it help to say in the commit message that the LPM VCAP is first
populated by that later patch?

[ ... ]

> @@ -760,6 +792,9 @@ sparx5_vcap_validate_keyset(struct net_device *ndev,
>
>  	/* Get a list of currently configured keysets in the lookups */
>  	switch (admin->vtype) {
> +	case VCAP_TYPE_LPM:
> +		sparx5_vcap_lpm_get_port_keysets(&keysetlist, l3_proto);
> +		break;
>  	case VCAP_TYPE_IS0:
>  		lookup = sparx5_vcap_is0_cid_to_lookup(rule->vcap_chain_id);
>  		sparx5_vcap_is0_get_port_keysets(ndev, lookup, &keysetlist,

[Severity: Low]
This isn't a bug, but sparx5_vcap_validate_keyset() now handles the
static LPM keysets and the related helpers do not:

  sparx5_vcap_get_port_keyset() has no VCAP_TYPE_LPM case. It would hit
  sparx5_vcap_type_err() and return -EINVAL.

  sparx5_vcap_set_port_keyset() has no VCAP_TYPE_LPM case either, so it
  would also log the "not supported" error.

  sparx5_vcap_is_known_etype() falls into its default case and returns
  false for LPM.

These helpers seem to be called only from sparx5_tc_flower.c, through
sparx5_tc_flower(), and that function now rejects LPM admins. The later
consumer, sparx5_rr_lpm_arp_entry_create(), doesn't call any of them.

Could they get matching LPM cases to keep the switch statements
consistent?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-sparx5-l3-fib-tracking-v2-0-a267d9b3606a%40microchip.com
