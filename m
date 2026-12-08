Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697250;
	b=r6ttBNUoZHmWpCSmiZiovoBAJDHSS+30HvM0X9sEZXMUYPnC6bMIyaeUW7FmwkWMeDPY
	 xREdzJXdTPE19Zf4XYIFDuTBjUPhc+A5G+24lxi6G8weDZIWv1DiA41Iaaf9fve+1eVDm
	 eAycxnd3ds5N8GgPZBgTiO1h0pk61nDDJL9SkKkgt/kaCsAxVAoIGzoTHAdQzyTc9/kIS
	 4//R6ZXZTHQpVy/CoNd7yr6PsL6E6vdipZ0MDzdgFMpHaBPchuGaHLbFhDuo1K7iPXpIM
	 OASmtsxNe7GHmClSu+UZNXrevNfe0ofsaWzPA6Pp/qiKpJVs2JVxxg0bIgs/7QGkTQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697250;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=RCwS2ghDDIE9JePtGKXlbEIZIO74UyxiO7tUptyfZtc=;
	b=GQf+uzn5eWmsn/dcyKYDI9aFBngZUIJL3o8bBZuXPyWk0+YMydGC/+gffYplWpK7ak0J
	 7yzwTx8wrsJ3F5EoWQFsqRAxY5oL+rva20RARznE1DWENUSaw1HW5TbVqUEIXY5zFlqK8
	 cDFZv5W+dCaReeD9EvEDJryHqckIt6js7wax5KbJjiiUcjg1sL5tZyAU6/81GwKZzVAT7
	 Oe+WEszrSiwFZumeaAfhbU3RkMgJP+zNErnI3IoXqWnK0jAv7pposWlIfk71ZgNFZa9Dh
	 sYQ5TZCt7AKo6HgtzOqWUSXf68gPajsOySml6DtkFI9taY8VtFcSsBj3YYcsTRFd3YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="E2/yeSx8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF31606A682
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2/yeSx8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26BC31F00A04;
	Tue,  8 Dec 2026 02:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697250;
	bh=RCwS2ghDDIE9JePtGKXlbEIZIO74UyxiO7tUptyfZtc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=E2/yeSx8iku+PHJHa+7kkADHx7Nzq3Tlp5ufPxFm5QXevSnaOzn457ADXKlgVxjFs
	 QYO0nzjci9sA8VSciCoJmZP7No3fAT6g6aJR/7vznbOWP1jJU+O/GBP/vbVnuipdop
	 elmVx/JOe519mI3HAdBDZ6/9XJxXVpaH3wIhuMP3IjN14VlwBTmROCkodTlr8PkYNi
	 fTbH5uUa4GjwtyVoNnMkhh4AxvuBEjQGcjCsNbpnDO4CHEcttSKBB2aTVS2Ry1z2aR
	 M/gM+2+U8mT7HMko79uU0gJnlqlO/sqnONzN7E3czBpsOV+sfwSMptQr/0XHLVSASQ
	 2YSdaaN1Y/IKg==
Subject: Re: [PATCH net-next v6 7/7] net: dsa: motorcomm: Recompute redirect
 rules on bridge changes
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org
Date: Tue, 08 Dec 2026 02:34:09 +0000
Message-ID: <179669724969.3148.13810341676816472505@kernel.org>
In-Reply-To: <20261207022358.37700-8-mmyangfl@gmail.com>
References: <20261207022358.37700-8-mmyangfl@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 3 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] NULL pointer dereference in yt921x_isolation_calc()
  (drivers/net/dsa/motorcomm/chip.c:1379), reached through the new…
- [Medium] The new BR_HAIRPIN_MODE/BR_ISOLATED block in
  yt921x_bridge_flags() (chip.c:1551-1569) looks like two revisions…
- [Medium] yt921x_acl_refresh() can leave the hardware and the software
  flag out of sync.
- [Medium] net: dsa: motorcomm: yt921x_acl_refresh() skips sibling
  bridge/LAG ports
- [Low] The comment on yt921x_acl_refresh() (tc.c:1406) says "Return 1 if
  any skip_sw rules are now invalidated".
- [Low] Error paths skip the untrap pass and drop the trap-pass result.

--

net: dsa: motorcomm: Recompute redirect rules on bridge changes

This commit reloads non-skip_sw redirect ACL rules around bridge join,
leave and hairpin/isolated flag changes. A trap pass runs before the
isolation masks are updated and an untrap pass runs after. It also
exports yt921x_isolation_calc() for the new yt921x_acl_refresh() in tc.c,
and warns when skip_sw redirect rules get invalidated.

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
> index 0bc03ead8d36b..d7165de930594 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c

[ ... ]

> @@ -1496,12 +1496,41 @@ yt921x_bridge_join(struct yt921x_priv *priv, int port)

[ ... ]

>  static int
>  yt921x_bridge_flags(struct yt921x_priv *priv, int port,
> -		    struct switchdev_brport_flags flags)
> +		    struct switchdev_brport_flags flags,
> +		    struct netlink_ext_ack *extack)
>  {
>  	u32 mask;
>  	int res;
> +	int ret;
>  
>  	if (flags.mask & BR_LEARNING) {
>  		bool learning = flags.val & BR_LEARNING;
> @@ -1520,9 +1549,23 @@ yt921x_bridge_flags(struct yt921x_priv *priv, int port,
>  	/* BR_BCAST_FLOOD: we can filter bcast, but cannot trap them */
>  
>  	if ((flags.mask & BR_HAIRPIN_MODE) || (flags.mask & BR_ISOLATED)) {
> -		res = yt921x_isolation_refresh(priv, BIT(port), true);
> -		if (res)
> -			return res;
> +		int res1;
> +		int res2;
> +
> +		res1 = yt921x_acl_refresh(priv, port, false);
> +
> +		ret = yt921x_isolation_refresh(priv, BIT(port), true);
> +		if (!ret) {
> +			int res2 = yt921x_acl_refresh(priv, port, true);
> +
> +			if (!res)
> +				res = res2;
> +		}
> +		if (ret)
> +			return ret;
> +
> +		res2 = yt921x_acl_refresh(priv, port, true);
> +		yt921x_acl_refresh_extack(priv, port, res1, res2, extack);

[Severity: Medium]
The trap pass only looks at rules whose srcs or dsts include the port
being changed. But yt921x_isolation_refresh(priv, BIT(port), true) in
yt921x_bridge_flags() commits isolation for the whole bridge, because
yt921x_isolation_calc() widens the mask with bridge_ports_mask. Doesn't
that break the trap-then-isolate ordering for the other bridge ports?

For a bridged LAG, BR_ISOLATED and BR_HAIRPIN_MODE live on the shared
bridge port. br_setport() updates p->flags right after it queues the
deferred SWITCHDEV_ATTR_ID_PORT_BRIDGE_FLAGS. The deferred
__switchdev_handle_port_attr_set() then calls
yt921x_dsa_port_bridge_flags() for each lower port in turn.

Take bond0 with P0 and P1, and a non-skip_sw redirect rule from P1
back to P1 (hairpin being cleared) or from P1 to an isolated port. On
the call for P0:

  - the trap pass skips that rule, because P0 is in neither srcs nor
    dsts
  - the isolation commit right after tightens P1's isolation register
    from the already updated flags

The rule keeps redirecting in hardware until the call for P1 traps it.
Matching frames are dropped in between, which is what the comment
above yt921x_acl_refresh() says the two passes should prevent.

The same window exists without a LAG. If flag updates for two ports of
one bridge are both queued before the deferred work runs, the first
call commits the second port's new mask before that port's rules are
trapped.

yt921x_acl_refresh() already computes isolation_masks for every user
port. Could the BIT(port) filter just be dropped? Or could it use the
ports mask that yt921x_isolation_refresh() is about to commit?

[Severity: Medium]
Is this block left over from an earlier revision? A few things look off.

The untrap pass runs twice: once inside if (!ret) and again after it.

The inner int res2 shadows the outer res2. Its value goes into res, which
is never read after that. So the result of the untrap pass that actually
reprograms the hardware is thrown away.

res is only assigned in the BR_LEARNING branch. For a hairpin-only or
isolated-only change, if (!res) reads an uninitialized variable. Wouldn't
clang's -Wsometimes-uninitialized flag this?

yt921x_acl_refresh() updates aclrule->sw_assisting before it calls
yt921x_acl_commit(). If a commit fails in the first untrap pass, the
second pass skips that rule and returns 0 or 1. Does the failure then
never reach yt921x_acl_refresh_extack()?

The bridge_join and bridge_leave paths use a simple sequence: res1, then
the operation, then res2, then extack. Should this one do the same?

>  	}
>  
>  	return 0;

[ ... ]

> @@ -1609,13 +1652,25 @@ yt921x_dsa_port_bridge_leave(struct dsa_switch *ds, int port,

[ ... ]

>  	mutex_lock(&priv->reg_lock);
> +
> +	res1 = yt921x_acl_refresh(priv, port, false);
> +
>  	res = yt921x_bridge_leave(priv, port);
> +	if (res)
> +		goto end;

[Severity: Low]
If yt921x_bridge_leave() fails, the goto end skips the untrap pass and
also skips the yt921x_acl_refresh_extack() call for res1. Rules that the
trap pass already switched to FWD_TRAP keep sw_assisting set. Any error
or skip_sw result in res1 is never reported.

The same thing happens in two other places:

  - yt921x_dsa_port_bridge_join() when yt921x_bridge_join() fails
  - yt921x_bridge_flags() when yt921x_isolation_refresh() fails and it
    returns ret directly

In the join case, dsa_port_bridge_join() in net/dsa/port.c does not call
port_bridge_leave on this rollback. Nothing refreshes those rules, so
they stay trapped through the CPU until a later refresh touches the same
port.

Should these error paths still run the untrap pass against the restored
isolation, and report res1?

> +
> +	res2 = yt921x_acl_refresh(priv, port, true);
> +	yt921x_acl_refresh_extack(priv, port, res1, res2, NULL);
> +
> +end:
>  	mutex_unlock(&priv->reg_lock);

[ ... ]

> diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
> index b4c531ea96641..00c6f5ab02b30 100644
> --- a/drivers/net/dsa/motorcomm/tc.c
> +++ b/drivers/net/dsa/motorcomm/tc.c
> @@ -1394,6 +1394,86 @@ yt921x_acl_commit(struct yt921x_priv *priv, unsigned int entid, u8 entsmask)
>  	return 0;
>  }
>  
> +/* To ensure no frames are dropped during isolation update, two passes are
> + * required for refreshing: trap rules (redirect to software) which may be
> + * blocked by the new mask, then untrap fully offloadable ones after new mask
> + * is applied.
> + *
> + * Only non-skip_sw rules are refreshed: skip_sw rules cannot be degraded,
> + * port_bridge_leave() cannot be rejected (return value is void), nor can tc be
> + * told which rule got invalidated.
> + *
> + * Return 1 if any skip_sw rules are now invalidated.
> + */

[Severity: Low]
The function can also return a negative errno from yt921x_acl_commit().
Could the comment mention that?

Also, "now invalidated" doesn't seem to match what the code can detect.
For skip_sw rules, inability is set whenever the rule is blocked under
the current masks:

	if (!aclrule->sw_assisted) {
		if (assisting)
			inability = true;
		continue;
	}

No earlier state is kept, so a rule that was already invalid gets
reported again.

For example, take a skip_sw redirect rule from A to B, installed while
both ports are bridged. When A leaves the bridge, the warning fires, which
is correct. After that, every bridge leave or hairpin/isolated change on B
finds the same rule blocked. yt921x_acl_refresh_extack() then prints
"Could not reload some redirect rules ..." again for an unrelated event.

Is that intended?

> +int yt921x_acl_refresh(struct yt921x_priv *priv, int port, bool untrap)
> +{
> +	u16 isolation_masks[YT921X_PORT_NUM];
> +	bool inability = false;
> +	int res;
> +	int ret;
> +
> +	yt921x_isolation_calc(priv, NULL, isolation_masks);

[Severity: High]
Can this NULL ports_maskp be dereferenced? yt921x_isolation_calc() in
chip.c starts with:

	struct dsa_switch *ds = &priv->ds;
	u32 ports_mask = *ports_maskp;
	...
	ports_mask = dsa_user_ports(ds);
	if (ports_maskp)
		ports_mask &= *ports_maskp;

The initializer reads *ports_maskp before the if (ports_maskp) checks.
This is the first caller that passes NULL. The existing callers,
yt921x_isolation_calc_port() and yt921x_isolation_refresh(), both pass a
stack address.

The call happens before the ACL block loop. It is reached on every bridge
join, leave and hairpin/isolated change, even with no ACL rules
installed, and priv->reg_lock is held at that point.

ports_mask is overwritten by dsa_user_ports() right after. Could the
initializer just be dropped?

> +
> +	ret = 0;

[ ... ]

> +			entid = YT921X_ACL_ENT_PER_BLK * blkid + i;
> +
> +			if (aclrule->sw_assisting != assisting &&
> +			    assisting != untrap) {
> +				aclrule->sw_assisting = assisting;
> +				res = yt921x_acl_commit(priv, entid, 0);
> +				if (res && !ret)
> +					ret = res;
> +			}

[Severity: Medium]
What happens to the rule state if yt921x_acl_commit() fails here?
sw_assisting is updated before the commit and is not restored on failure.

yt921x_acl_commit() writes several registers in sequence: ACT, BLK_CMD
modify, BLK_KEEP, ACLn_ENTRY, then BLK_CMD commit. A failure can leave the
hardware entry in its old state or half-written, while software already
records the new state.

Later refreshes only commit when aclrule->sw_assisting != assisting, so
the entry would not be retried until the rule is deleted.

The callers also carry on after a trap-pass failure. In
yt921x_dsa_port_bridge_join(), yt921x_dsa_port_bridge_leave() and
yt921x_bridge_flags(), a negative res1 is only passed to
yt921x_acl_refresh_extack() as a message, and the tighter isolation masks
are committed anyway:

	res1 = yt921x_acl_refresh(priv, port, false);

	res = yt921x_bridge_leave(priv, port);

Port isolation is applied after the REDIR decision. Wouldn't a rule whose
trap commit failed keep redirecting in hardware to a port that isolation
now blocks, so those frames get dropped? That conflicts with the "no
frames are dropped during isolation update" goal in the comment above.

A failed untrap commit has the reverse effect: the hardware keeps
trapping while software thinks the rule redirects.

Should sw_assisting be restored when the commit fails? And where the
operation can still be rejected, should a trap-pass failure stop the
isolation update?

> +		}
> +	}
> +
> +	return ret ? ret : inability ? 1 : 0;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207022358.37700-1-mmyangfl%40gmail.com
