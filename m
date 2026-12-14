Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271772;
	b=P9SVX2qbaT0MSKVRRVilTq7Mji4SGEFCTIiOVPupMn5bERGuc0+wRZA6BjcLHvKxnCtn
	 2+/L2wHl+fLRuwRQqe8iCJshF4eFZdP8Mne4VxMSI2UMUChEm8I+E8pdAnhVEsYnfLWPk
	 Ez7mtMq0Py7+8MomsGY7vn1I4RbPk95NLhj0fQ+HlGSBP5Q52BRzHhWHr/DFcFfWf1CXw
	 k2q373BcJ4dF6kbraQE6lLPOPnbbAp0COrbK+BIBehzgU+IMXR4i+3V1h9vq3zk/Lga96
	 e2NFPD7Epx1jGN2VWIeAsrrnR1t3VxjHuSzvsPIt0xmDTHuIeF7a/WzWNwvtKcUDyVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271772;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XGdx7cE4yF3ORskBlFXG5WHGAE0TUFTG2A3+MQuqjfg=;
	b=IfFKc3Qp+LifhjM/j+qCRwqAFAtWgwHq1oSBlIQ6yISyitA8Jv0vE1LS7HRgNgEpQRdx
	 +QIBmDWuKq3QHm4Hjb7E0f+X4hyt6C40dre6KmKfHO6jUMKYetp+tkd5mF4pOvcP6EpFX
	 BqLpF3GYQHHtiRxc0/0ML0JJkR2ZsfGejYVBsLwu2goAlNxgQLvcw+MwPWeOIMcZfWgcv
	 IutEx549pPuW4mhQmGa5Qe4i7w76TB6oL5AgFSoJMsCuopSZG3/tgTbue9SdVUvdBdS4J
	 dJQYXS+hHrdHxOKJ5TPY9OzPn0BeqdGKOj2efVVkjv+T2HcNFzdvMx3QBAZawheZ52A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwJmEIMD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40AB9606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 18:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwJmEIMD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B68E1F01567;
	Mon, 14 Dec 2026 18:09:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271771;
	bh=XGdx7cE4yF3ORskBlFXG5WHGAE0TUFTG2A3+MQuqjfg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TwJmEIMD1Xi/CpQiVXNb0lPDhz9TMuXYQqEWdo2WEGYsMvU4S/eSyYrEI4A5KODub
	 8ss//SV/nPZWmyWZmUM2UT03bf8GGkxRh6MpxIkpquIuLISmAk0TreVmAS6ARXvu9u
	 n9Iz2Ruj6X+jcPfJdxaP1dHUlR32mHBuNfuwIL8cIeCZay5ACviMN+XotbaraXbKFa
	 ALs6G8P5CAx/E7O+63thzOhlsUb8h2262zp8vnQf6q+qjt0Ht0rTNuKNLHl55/uUSx
	 S8bwptRlxLDXx7MgA8k2S11NGtJNvjzqE4+2AAEsjBGUI6O92q2eTn5Dya25svXVlB
	 uEDMWWATnNILQ==
Subject: Re: [PATCH net-next v2 01/10] net: microchip: vcap: fix rule move for
 rules of coprime size
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horatiu.vultur@microchip.com, linux-arm-kernel@lists.infradead.org,
 netdev@vger.kernel.org
Date: Mon, 14 Dec 2026 18:09:30 +0000
Message-ID: <179727177065.3136.8159723141065088924@kernel.org>
In-Reply-To: <20261210-sparx5-l3-fib-tracking-v2-1-a267d9b3606a@microchip.com>
References: <20261210-sparx5-l3-fib-tracking-v2-1-a267d9b3606a@microchip.com>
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

- [Medium] Rule moves in vcap_fill_rule_gap() and vcap_insert_rule()
  (drivers/net/ethernet/microchip/vcap/vcap_api.c) no longer clear the…
- [Low] The patch changes how vcap_insert_rule() places a rule inserted
  before the first rule.

--

net: microchip: vcap: fix rule move for rules of coprime size

This commit changes vcap_insert_rule() and vcap_fill_rule_gap() to move
all rules below the insertion or deletion point as one block. The offset
is a multiple of the LCM of the rule sizes in the block. On delete, only
the removed rule's own addresses are initialized before the move, the
post-move init in vcap_del_rule() is dropped, and the kunit tests are
updated to the new addresses.

> diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api.c b/drivers/net/ethernet/microchip/vcap/vcap_api.c
> index 0f8d98f2094d0..4fed72509422a 100644
> --- a/drivers/net/ethernet/microchip/vcap/vcap_api.c
> +++ b/drivers/net/ethernet/microchip/vcap/vcap_api.c

[ ... ]

> @@ -2501,59 +2558,51 @@ int vcap_mod_rule(struct vcap_rule *rule)

[ ... ]

>  /* Rules needs to be moved to fill the gap of the deleted rule */
>  static int vcap_fill_rule_gap(struct vcap_rule_internal *ri)
>  {

[ ... ]

> +	block_lcm = vcap_find_move_block_lcm(admin, ri);
> +	vcap_move_from_block(addr, block_first, block_last, block_lcm, &move);
>  
> -	/* Update the address in the remaining rules in the list */
> -	elem = ri;
> -	list_for_each_entry_continue(elem, &admin->rules, list)
> -		vcap_adjust_rule_addr(elem, ri->size + gap + offset);
> +	/* Apply move to SW representation */
> +	vcap_move_rules_sw(admin, ri, &move);
>  
> -	/* Update the move info */
> -	move.addr = admin->last_used_addr;
> -	move.count = ri->addr - admin->last_used_addr - gap;
> -	move.offset = -(ri->size + gap + offset);
> +	/* Initialize space used by ri, as it may not be overwritten by move */
> +	ri->vctrl->ops->init(ndev, admin, ri->addr, ri->size);
>  
> -	/* Do the actual move operation */
> +	/* Apply move to HW. Move operations disable the rules they move, as
> +	 * VCAP_UPDATE_CTRL documents, so the vacated positions need no init.
> +	 */
>  	vcap_move_rules(ri, &move);

[Severity: Medium]
Can this leave stale copies of moved rules in the VCAP?

Before this patch, vcap_del_rule() cleared the vacated source range after
the move:

    vctrl->ops->init(ndev, admin, admin->last_used_addr, ri->size + gap);

Now only the deleted rule's own range is initialized, and that happens
before the move. When the block below moves up (negative offset), nothing
writes the addresses between the old and the new block_last->addr.

The insert path in vcap_insert_rule() looks similar. Take the example from
the commit message: an X3 at 24, an X2 at 22, and a new X6 at 24.
vcap_move_from_block() gives block_lcm 6, offset 6 and count 5, so
addresses 22..26 move to 16..20. The new X6 is written at 24..29, but
22..23 (the old X2) are written neither by the move nor by
vcap_write_rule(). Inserts that move the block up also leave the bottom
addresses as they were.

The only thing that makes this correct is the hardware claim in the
comment. The client move implementations send a plain move and never
clear the source. For example, sparx5_vcap_super_move() does:

	spx5_wr(VCAP_SUPER_CTRL_UPDATE_CMD_SET(cmd) |
		VCAP_SUPER_CTRL_UPDATE_ENTRY_DIS_SET(0) |
		VCAP_SUPER_CTRL_UPDATE_ACTION_DIS_SET(0) |
		VCAP_SUPER_CTRL_UPDATE_CNT_DIS_SET(0) |
		...

lan966x_vcap_move(), es0_move() and es2_move() also leave the source
alone. The register description could also mean that the entries are
disabled only while the move is in progress.

If the source entries stay valid, the stale X2 at 22..23 in the example
sits above the live X3 at 18 and would match first. A later delete or
modify of the live rule only touches its current address. The stale copy
would therefore keep matching.

This also affects the existing lan966x and sparx5 users whose rule sizes
form a divisibility chain. Their move offset and count are unchanged, but
the post-move init they had before is gone.

Could the vacated source range be initialized after the move, as the old
code did? Alternatively, can the source-invalidation behaviour of the move
command be confirmed for all clients?

[ ... ]

> diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c b/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
> index 83de384d3e3bd..675289001a001 100644
> --- a/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
> +++ b/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c

[ ... ]

> @@ -1622,40 +1635,54 @@ static void vcap_api_rule_insert_reverse_order_test(struct kunit *test)
>  		},
>  	};
>  	struct vcap_rule_internal *elem;
> -	u32 exp_addr[] = {780, 774, 771, 768, 767};
> +	u32 exp_addr[] = {804, 792, 786, 783, 780};
>  	int idx;
>  
> +	/* Existing X12 rule at last_used_addr */
> +	struct vcap_rule_internal ri0 = {
> +		.data = {
> +			.id = 2001,
> +		},
> +		.addr = 804,
> +		.size = 12,
> +		.sort_key = vcap_sort_key(12, 12, 0, 0),
> +		.admin = &admin,
> +		.counter_id = 2002,
> +		.vctrl = &test_vctrl,
> +	};
> +
>  	vcap_test_api_init(&admin);
> +	list_add_tail(&ri0.list, &admin.rules);

[Severity: Low]
Does this remove the only kunit coverage for inserting before the first
rule?

ri0 has sort_key vcap_sort_key(12, 12, 0, 0), which is 0, so every rule
added after it sorts after it. Before this patch the test started from an
empty list. Each X3, X6 and X12 insert then landed in front of the current
first rule.

With ri0 in place, no test reaches the case where block_first is the
first rule in vcap_insert_rule():

	addr = admin->last_valid_addr + 1;
	if (!list_is_first(&block_first->list, &admin->rules))
		addr = list_prev_entry(block_first, list)->addr;

This patch changes that case on purpose. The new rule is now placed below
last_valid_addr + 1, and the existing block can move up by a large amount.

The other insert tests only append, and vcap_api_rule_remove_in_front_test()
only covers deletion. Would it make sense to keep or add a test that
inserts in front of the first rule?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-sparx5-l3-fib-tracking-v2-0-a267d9b3606a%40microchip.com
