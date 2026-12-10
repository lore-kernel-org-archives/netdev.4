Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873319;
	b=AwRuPdMON4/BiwoYkFp2gHcTrXTkHAFmPJ0DELkhNzckx8hn8Lf1zHyAVllbWA/dXM4v
	 LmoDvc5XFSIKIboOmQLWpmhBf5nSmJPxzkMyGXuC27LApeQbjNNhLuMFHi9giISDfgV1X
	 iaImWdwB2hnMFJRKw01sswkMNHArHKP1qNRGfBUvfG4LYu1ffjXehqm/OamHSBfLTZz8c
	 PfmJ31lh1nasWBG5eROgtqAJiq9Jbjhicg5wNM8/8FWOH+op4l7zqGT+GFqew/vhI55bU
	 3rmfiriG1zSlSSRfvvKOnYVBPWYZmNZ72NWGHy53qSOLR/xEAT7lBj7rUQzWbBpoyog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873319;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9pGwe7EQKBxr6Jrw2bnjzbXHYrzb37vrXdLaAOwgU3A=;
	b=XBDuM4XU8+mNAhRxlTbtxHvClM+yX5gt5HMciXQXpqf3swLKzfa/fvOthB/WQWBjCjLt
	 esRoCFVgfat0hEdwIekXPCa5onvJUCynHNotqqllBbVuTM2vaDISkF304oEBIYyguNin5
	 +ocq4JElinPtG4bGYEHkGFBgxSrUJowTDfzOEuoINabeVYGhKbeN6Kx/lAIUVtW4tsL5N
	 ACtMRZr2ykPpf3ED0JWb6Kb02kz/h0vvDj5rwftOBpadtm8LOjqjN2cTrAJHRtLL42beM
	 fCYIv7UfU/PRbDpIXnDL8YbjSBwSWCh3X6bqijbI9gjpDZuuXHclS5o/c3W7YHOqsJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AE1J9bxZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2C8606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AE1J9bxZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 722091F00936;
	Thu, 10 Dec 2026 03:28:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873319;
	bh=9pGwe7EQKBxr6Jrw2bnjzbXHYrzb37vrXdLaAOwgU3A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AE1J9bxZ00/IG+sLICaaUs1/e9sRYDM/jTvjkA7U7rlbUretLmXofQr6Wb9sAQWhh
	 Sdan8PKBDxFzfj+CqnkJbgtV/4JsFSzvwCOA0eZm2Z+ngx4DwAu/Zl8x67Zi3g7GlC
	 KyRxr+ErMVj8lYswZB4WAqVfK9UTOBkcNoJun8+gjX5J9at2+0kuHMeI/mcnxJCFPY
	 BC2TQg4wNZ9c5pH+GiFAP4x0vWQM3jyOIjYsZP4IKaANWG0oDNXmhO/U2PjW23QMN+
	 XUosYISt6fqMI74qAGsOlsvbN3PjqzZ5YCmxT3eRPmkHHRZ95MI5NHF3sN9xe7Y1Nr
	 EP8WhkshtSPfw==
Subject: Re: [PATCH net-next 1/9] net: microchip: vcap: fix rule move for
 rules of coprime size
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org
Date: Thu, 10 Dec 2026 03:28:37 +0000
Message-ID: <179687331790.3148.8022734801643793277@kernel.org>
In-Reply-To: <20261207-sparx5-l3-fib-tracking-v1-1-bb83dbbff918@microchip.com>
References: <20261207-sparx5-l3-fib-tracking-v1-1-bb83dbbff918@microchip.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] After this patch, the shared VCAP API relies on the hardware
  MOVE command (VCAP_UPDATE_CTRL UPDATE_CMD MOVE_UP/MOVE_DOWN) to…
- [Low] vcap_insert_rule() gains behaviour changes that the commit
  message does not describe.
- [Low] No kunit test reaches the new front-insert branch of
  vcap_insert_rule() any more: `addr = admin->last_valid_addr + 1` at…

--

net: microchip: vcap: fix rule move for rules of coprime size

This commit changes VCAP rule insertion and deletion so that all rules
below the insertion or deletion point move as one block. The block moves
by an offset that is a multiple of the LCM of the rule sizes in it.

On delete, only the addresses of the removed rule are initialized, before
the move. The patch relies on the hardware move to disable the source
rules. The kunit tests are updated to the new offsets and addresses.

> diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api.c b/drivers/net/ethernet/microchip/vcap/vcap_api.c
> index 0f8d98f2094d0..4fed72509422a 100644
> --- a/drivers/net/ethernet/microchip/vcap/vcap_api.c
> +++ b/drivers/net/ethernet/microchip/vcap/vcap_api.c

[ ... ]

> @@ -2142,10 +2193,13 @@ static int vcap_insert_rule(struct vcap_rule_internal *ri,
>  		return 0;
>  	}
>  
> -	/* Reuse the space of the current rule */
> -	addr = elem->addr + elem->size;
> +	block_last = list_last_entry(&admin->rules, typeof(*ri), list);
> +
> +	/* Reuse the space and padding of the current rule */
> +	addr = admin->last_valid_addr + 1;
> +	if (!list_is_first(&block_first->list, &admin->rules))
> +		addr = list_prev_entry(block_first, list)->addr;
>  	ri->addr = vcap_next_rule_addr(addr, ri);
> -	addr = ri->addr;
>  
>  	/* Add a copy of the rule to the VCAP list */
>  	duprule = vcap_dup_rule(ri, ri->state == VCAP_RS_DISABLED);
> @@ -2153,29 +2207,33 @@ static int vcap_insert_rule(struct vcap_rule_internal *ri,
>  		return PTR_ERR(duprule);
>  
>  	/* Add before the current entry */
> -	list_add_tail(&duprule->list, &elem->list);
> +	list_add_tail(&duprule->list, &block_first->list);
>  
> -	/* Update the current rule */
> -	elem->addr = vcap_next_rule_addr(addr, elem);
> -	addr = elem->addr;
> +	/* Collect block move info in struct move, to update VCAP HW later */
> +	block_lcm = vcap_find_move_block_lcm(admin, duprule);
> +	vcap_move_from_block(ri->addr, block_first, block_last, block_lcm,
> +			     move);
>  
> -	/* Update the address in the remaining rules in the list */
> -	list_for_each_entry_continue(elem, &admin->rules, list) {
> -		elem->addr = vcap_next_rule_addr(addr, elem);
> -		addr = elem->addr;
> +	if ((int)block_last->addr - move->offset < admin->first_valid_addr) {
> +		list_del(&duprule->list);
> +		vcap_free_rule(&duprule->data);
> +		return -ENOSPC;
>  	}

[Severity: Low]
This isn't a bug, but vcap_insert_rule() gets several behaviour changes
that the commit message doesn't mention.

The new -ENOSPC return here can fail vcap_add_rule() for a rule that has
already passed the vcap_rule_space() checks in vcap_alloc_rule() and
vcap_val_rule().

It also fixes an older problem. The previous middle-insert code had no
such check, so it could move the block below first_valid_addr. In the
shared sparx5 super VCAP, that moves rules into other blocks or wraps
the u32 address.

When there is a gap between the previous rule and block_first,
vcap_move_from_block() now returns a non-positive offset:

	else
		move->offset = (unaligned_offset / block_lcm) * block_lcm;

As a result, adding a rule can now issue a hardware MOVE_UP. Insert moves
used to go down only.

A rule inserted before the current first rule is now placed against
admin->last_valid_addr + 1. It used to go directly above the old first
rule (elem->addr + elem->size). This seems to be why the kunit insert
tests now need the X12 anchor rule at 804.

Could the commit message describe these changes, especially the new late
-ENOSPC failure and the fix for moves below first_valid_addr?

[ ... ]

> @@ -2501,59 +2558,51 @@ int vcap_mod_rule(struct vcap_rule *rule)

[ ... ]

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
Is it safe for the shared VCAP API to rely on the hardware move to
invalidate every source address it vacates?

Before this patch, vcap_del_rule() cleared the vacated range after the
move:

	vctrl->ops->init(ndev, admin, admin->last_used_addr, ri->size + gap);

This patch removes that call. vcap_fill_rule_gap() now clears only the
span of the deleted rule, and it does so before the move. When the block
moves up, software no longer clears the lowest addresses of the old
range.

The insert path has a similar gap. vcap_move_from_block() rounds the
offset up to the block LCM:

	move->offset = roundup(unaligned_offset, block_lcm);

This lets the block move farther than the new rule needs. Take the
example from the commit message: an X6 inserted above an X3 at 24 and an
X2 at 22. That gives offset 6 and count 5, so the block moves from
[22,27) to [16,21), and the new X6 is written at [24,30).

Addresses 22-23 are not a move destination, and vcap_write_rule() does
not write them either.

The only support for this behaviour is the reference to VCAP_UPDATE_CTRL
in the code comment and commit message. Nothing in the tree documents
it. sparx5_vcap_move() (super VCAP IS0/IS2, ES0, ES2) and
lan966x_vcap_move() both issue a bare move with no init afterwards:

	lan_wr(VCAP_UPDATE_CTRL_UPDATE_CMD_SET(cmd) |
	       VCAP_UPDATE_CTRL_UPDATE_ENTRY_DIS_SET(0) |
	       VCAP_UPDATE_CTRL_UPDATE_ACTION_DIS_SET(0) |
	       VCAP_UPDATE_CTRL_UPDATE_CNT_DIS_SET(0) |
	       VCAP_UPDATE_CTRL_UPDATE_ADDR_SET(addr) |
	       VCAP_UPDATE_CTRL_CLEAR_CACHE_SET(false) |
	       VCAP_UPDATE_CTRL_UPDATE_SHOT,
	       lan966x, VCAP_UPDATE_CTRL(admin->tgt_inst));

The change affects every existing client (sparx5, lan969x and lan966x),
not only the upcoming LPM VCAP. Does the "move disables the source"
behaviour hold for all of them, including lan966x?

If any instance leaves source entries valid after a move, stale copies of
the moved rules stay active in the TCAM, and software no longer tracks
them. A later delete of a moved rule clears only its new location. A
deleted tc flower drop, police or redirect rule could then keep matching
traffic.

The kunit move and init stubs only record their arguments, so the tests
can't catch stale entries.

The old insert path could also leave vacated addresses unwritten in some
layouts. For example, inserting an X12 above an X2 at 798 moved the X2 by
20 and left 798-799 unwritten. The old delete path did clear vacated
addresses explicitly, though, and this patch removes that for all
clients.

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
With this anchor in place, does any kunit test still reach the
front-insert branch of vcap_insert_rule()?

	addr = admin->last_valid_addr + 1;
	if (!list_is_first(&block_first->list, &admin->rules))
		addr = list_prev_entry(block_first, list)->addr;

ri0 has sort_key vcap_sort_key(12, 12, 0, 0), which is 0. Every test rule
has priority 10 or more, so its sort key is positive. The check
ri->sort_key < iter->sort_key is therefore never true for ri0, and
block_first is never the first list entry.

Before this patch, this test covered that path: the X2 was appended, and
the X3, which sorts before it, was inserted in front of it.

The other tests that add rules (remove_at_end, remove_in_middle and
remove_in_front) only append. So the new last_valid_addr + 1 base, and
any upward insert move from it, is no longer tested.

The anchor seems to be needed because the fixtures (last_used_addr 804
with last_valid_addr 3071) don't match the new assumption that the top
rule sits just below last_valid_addr + 1.

Would a fixture with a consistent last_valid_addr, plus one front-insert
case, restore the coverage?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-sparx5-l3-fib-tracking-v1-0-bb83dbbff918%40microchip.com
