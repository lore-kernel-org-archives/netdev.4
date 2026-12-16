Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415400;
	b=0gAI9tfHlhvgFMgvxKkv22gkgiSJGow5ACGCmzaFHazPX/LnTroDBNFOTXzS9IhZIMMA
	 lcEcM71OTrNptU+T+BvwUrkxipemoQ/BQaSqzSixLQIzfxjcMD8PzcttgVZf7wF/n42VO
	 ZYYO4UduUhYn6W6dOMNYoFZTRVraeNZvtjRlM4TfTNPOAS68aZcgN0dl9+5WI+/M3dYZE
	 FQDJ+WA6ymbVC+Qm+2t1KcNXQL8fjl9d90BX9alm+dhOS579NvkyeqtFjb+m87E2W236m
	 jebeDaijtaPK9iX//lENcybix6tyzex8GwP7sWPU4GSPIOk8i6KnXBZWafLTs8v4B/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415400;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=B1VT9WOWVfFu/FJU/BhuDtslgltxS3p0HLvc/vUngKc=;
	b=uD0nMxvJ5peMSJ1Zp8lG52pDC257uoIZBHkEJOEHJnV9Pmz6qQc/KvDgD2id6XeczrP9
	 XQ14876BuYEngqC7aaxQoioCm3s6N5fs668VDVdfIZGwPQvFq5v5MOtLsyAgGEoxlf3z0
	 SSgC5PRzMXx91yAyIk31iMCaIdABnyeManVpy7LzKM8uQmy0bYMDb6OvK316OwEbMmfvw
	 7h9jUt7GuliS1Ubf52OqsFlvhWcvIYNvHHnAIbemOobX9MEW+AqJ42XcIkzu2pUVxHbN7
	 6OXYpq9ExlCqSrTKageFwjMTkojX5kKi0ZGFxL8ssP1TCzPe6e1oJqUJYSut/Srxtgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bB0AHrzO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B74F606A322
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bB0AHrzO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A4C71F01567;
	Wed, 16 Dec 2026 10:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415399;
	bh=B1VT9WOWVfFu/FJU/BhuDtslgltxS3p0HLvc/vUngKc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bB0AHrzO3jnUaunSEIZoLO6oYUoxUfetn9aN/BDWbI3iVsdg0wd5Zozs4k5uqBrux
	 kdvy99GOjYxSRC7XIduY1butyASlXxhbGBvgt/1spfK48NPHWP03AbudQy4aNbyGSJ
	 7+5BwB9Fuw6eTl3fFNwFH6FWmLaezDvu/UYziqGoBgpTr7QczzSlfmvixAL9X7GMgV
	 w4dI7IRili5/LO9u/XAm8aZDkLMz1t3la7OP9nubGiZPV6dgWjG8pkTiiv45WMxm/Q
	 QC5ggqcM7EoUrTozzWFbMhB5xUINB+xwE18Pa8P01p9LsGLJXtr3Yq+1mb+RRoDdca
	 r9+1N6r1t8mcA==
Subject:
 Re: [PATCH net-next v3 07/10] net: sparx5: vcap: add lpm vcap implementation
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horatiu.vultur@microchip.com, linux-arm-kernel@lists.infradead.org,
 netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 10:03:18 +0000
Message-ID: <179741539868.3136.4563821036678994377@kernel.org>
In-Reply-To: <20261215-sparx5-l3-fib-tracking-v3-7-5f6325333bea@microchip.com>
References: <20261215-sparx5-l3-fib-tracking-v3-7-5f6325333bea@microchip.com>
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

- [Low] The commit message does not mention that this patch changes TC
  flower and TC matchall offload, which userspace can see.

--

net: sparx5: vcap: add lpm vcap implementation

This adds an LPM VCAP instance for sparx5 and lan969x. It is allocated
from the Super VCAP blocks: block 9 is taken from IS0 CLM-0 on sparx5,
and the previously unused block 5 is used on lan969x. The existing Super
VCAP helpers are reused for LPM, with a static keyset selection and no
default fields.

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
This isn't a bug, but should the commit message mention these tc
changes? Userspace can see them, and the commit message doesn't
describe them.

Before this patch, no vcap_admin covered chains 6000000-6099999. tc
requests on that range were rejected only because vcap_find_admin()
returned NULL. With the new LPM admin, vcap_find_admin() and
vcap_is_next_lookup() now succeed for that range. The patch therefore
adds explicit rejections in four places:

  sparx5_tc_flower(): "Invalid chain" (-EINVAL)
  sparx5_tc_flower_action_check(): "Invalid goto chain" (-EINVAL)
  sparx5_tc_matchall_replace(): "Invalid chain" (-EINVAL) for an LPM
    source chain
  sparx5_tc_matchall_replace(): "Unsupported goto chain" (-EOPNOTSUPP)
    for an LPM goto target

The error for a matchall goto to chain 6000000 also changes. It used to
fail in vcap_enable_lookups()->vcap_enable() with -ENOENT ("Could not
enable VCAP lookups"). It now fails earlier with -EOPNOTSUPP
("Unsupported goto chain").

These checks reserve the LPM block for the L3 user. They are also the
only thing keeping tc away from helpers that don't handle LPM, such as
sparx5_vcap_get_port_keyset(), sparx5_vcap_set_port_keyset() and
sparx5_vcap_is_known_etype().

Could the commit message describe this policy and the dependency on
these checks?

>  	mall_entry = kzalloc_obj(*mall_entry);
>  	if (!mall_entry)
>  		return -ENOMEM;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea%40microchip.com
