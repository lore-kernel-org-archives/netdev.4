Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585503;
	b=TzxB6S7KfhYWWoiOZeDBquBOtQXaQ2iYbZjMX9088kg4k2gczkJnenFRUD2LQhdKYoQ5
	 24XRygpJfVNbl5xvp7X8ZmidkbCRFuc31opaHHqajPcgT1sZ1NgGOlHzbIZ+KvIvbUamU
	 x84NW2JOEf89qLvOHKw0rP3uRC9mYxzO8JRDi7PPG3pzCBCYttkaWPgRYI0vtgqbnWGtb
	 vWN//bWNUs0s8kTnjYmlgY5GMAuc5WzaV2Lca4B+Q/zY5v+oy55UELEIhOKJWmnYLKIc2
	 A0M6n5nVqdLWomzDvpAgt7d+QMM0+MQLKbiXCL/tgj8KH6LBePR5wGh2Nn73KDjp90g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585503;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3gpe74B55Ie1Loj6IaJRvsm9doZiUg8PBFEmWrIKEl8=;
	b=ehiHsIWhT43BPLTy9m/yFdCozcukyJHwGe1NXrh/2AgnUmVhEcv6XCEyyhCJRrM/uKMb
	 bOtfyo+TqKgfP3XDLj5VFXUSP73nvwLwkV9TulH1Brcl98lr0zedL7II+/nfZGr3N3Y0K
	 W7BHc729pIHSAyU8o+p+lNMcAYzQNNts9U0yt2swyiKK41cWGxTqcc14Q+iWKq4oDzVAU
	 Fd2eIIDhjeLJw71FeO1ztJkN3Ys32Aioz6UxkPt0dLEsk2Sig8kFkhbPQgiFwHSyJtRBv
	 sZl8o1qhygud6qIPPBJ+pg2c3CjXO0IgUmeuIzPVaPjunWgJEp1X/ujukdlzTDHS/Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RC8ffilS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB97B606A684
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 23:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RC8ffilS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7BF31F000DC;
	Tue, 29 Dec 2026 23:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798585503;
	bh=3gpe74B55Ie1Loj6IaJRvsm9doZiUg8PBFEmWrIKEl8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RC8ffilSBYf6yPofuGR7vB0mmnon0XG+r3vbPy4Ob7tnBfD2kTamAXGuJj4DJSiXc
	 uZudIQAGlTUO63AfrLZjJGtQhyPZU2d6WZxUA572S4o3cnxgJCnMepHT96wA4c11QM
	 VyhBJhzfMyh17heEGyHrT3BAPa8LwmQOoMUKNbgNuY/xaOnuTd8qrUhvtyjW1LdAel
	 QRrSyFDEDtS1iTvtpG9/qfPKy4WzBEnIrZ+LpMuTC1YjBjsenUHfEyI5ge0XZYoSAi
	 Gogs5E76XoGkXQ2Fs8AiLLyAzfWqohTncQ7u0x1K0CJVRWu4joAOnNDt6HoyGpRGnO
	 joHhVzVpvi5+Q==
Subject: Re: [PATCH net 3/3] net: dsa: mv88e6xxx: clear the trunk flag when
 loading a static address
From: netdev-bot+sashiko@kernel.org
To: rosenp@gmail.com
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 vivien.didelot@gmail.com, tobias@waldekranz.com, netdev@vger.kernel.org
Date: Tue, 29 Dec 2026 23:05:02 +0000
Message-ID: <179858550245.2435140.17514534862877425544@kernel.org>
In-Reply-To: <20261225225030.435296-4-rosenp@gmail.com>
References: <20261225225030.435296-4-rosenp@gmail.com>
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

Critical: 0 · High: 1 · Medium: 0 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix clears entry.trunk in mv88e6xxx_port_db_load_purge()
  (drivers/net/dsa/mv88e6xxx/chip.c:2310-2315) only when state ==…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the purge
  path of mv88e6xxx_port_db_load_purge() (state == 0,…

--

net: dsa: mv88e6xxx: clear the trunk flag when loading a static address

This commit clears the trunk flag in mv88e6xxx_port_db_load_purge() when a
static unicast address is loaded over an ATU entry that was learned on a LAG.
Previously the port vector was overridden but the flag was kept, so the switch
read the new port vector as a trunk ID and forwarded frames to the wrong
ports.

> diff --git a/drivers/net/dsa/mv88e6xxx/chip.c b/drivers/net/dsa/mv88e6xxx/chip.c
> index 2a6ada147c80e..1848ed4a4f9ec 100644
> --- a/drivers/net/dsa/mv88e6xxx/chip.c
> +++ b/drivers/net/dsa/mv88e6xxx/chip.c
> @@ -2307,10 +2307,12 @@ static int mv88e6xxx_port_db_load_purge(struct mv88e6xxx_chip *chip, int port,
>  		if (!entry.portvec)
>  			entry.state = 0;

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but should
the purge path in mv88e6xxx_port_db_load_purge() also check entry.trunk?

When state is 0, the port bit is cleared without looking at the flag:

	if (!state) {
		entry.portvec &= ~BIT(port);
		if (!entry.portvec)
			entry.state = 0;

If the current ATU entry for the address is a trunk entry, portvec holds the
trunk ID. Can this then either write the entry back with a different trunk ID,
or purge it while the LAG is still using it?

One sequence that appears to get here:

- add two ethtool discard rules for the same unicast address on the same
  port, one matching destination and one matching source; both share one ATU
  entry
- delete the first rule, which purges the shared entry
- the address is then learned on a LAG
- delete the second rule:

mv88e6xxx_set_rxnfc()
  mv88e6xxx_policy_apply()              action normal, state = 0
    mv88e6xxx_port_db_load_purge()      finds the trunk entry

With trunk ID 3 and port 0, the entry would be reloaded with trunk ID 2.

A trunk entry has no individual port to remove, so could the purge path leave
it alone when entry.trunk is set? mv88e6xxx_port_db_dump_fid() already checks
the flag before using portvec as a port bitmap:

	if (addr.trunk || (addr.portvec & BIT(port)) == 0)
		continue;

>  	} else {
> -		if (state == MV88E6XXX_G1_ATU_DATA_STATE_UC_STATIC)
> +		if (state == MV88E6XXX_G1_ATU_DATA_STATE_UC_STATIC) {
>  			entry.portvec = BIT(port);
> -		else
> +			entry.trunk = false;
> +		} else {
>  			entry.portvec |= BIT(port);
> +		}

[Severity: High]
Can the stale trunk flag still be kept for static unicast addresses loaded
with MV88E6XXX_G1_ATU_DATA_STATE_UC_STATIC_POLICY?

mv88e6xxx_policy_apply() in drivers/net/dsa/mv88e6xxx/chip.c uses that state
for unicast discard rules, and it takes the else branch here:

mv88e6xxx_set_rxnfc()
  mv88e6xxx_policy_insert()
    mv88e6xxx_policy_apply()            state = UC_STATIC_POLICY
      mv88e6xxx_port_db_load_purge()
        entry.portvec |= BIT(port);     entry.trunk stays true

If the address was learned on a LAG, the entry read back has trunk set and
portvec holding the trunk ID. Adding a rule such as:

  ethtool -N <port> flow-type ether dst <mac> action -1

then ORs a port bit into the trunk ID. mv88e6xxx_g1_atu_data_write() writes
both the flag and the modified value to the ATU as they are.

For example, a rule on port 1 would turn trunk ID 0 into trunk ID 2. Would
frames for the address then go to the wrong trunk, or to no port if that
trunk has no members?

Deleting the rule may not repair this, since the state 0 path only clears
BIT(port). With trunk ID 1 and port 1, the ID becomes 3 on insert and 1 again
on delete, so portvec is not zero and the entry is written back as a static
policy trunk entry that outlives the rule.

Setting entry.trunk = false in the else branch doesn't look sufficient, as the
leftover trunk ID bits would then be read as port bits.

When entry.trunk is set, should the old portvec be discarded, or translated to
the LAG member ports, before BIT(port) is ORed in for any non-zero state?

>  
>  		entry.state = state;
>  	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225225030.435296-1-rosenp%40gmail.com
