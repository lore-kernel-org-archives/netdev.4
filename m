Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110358;
	b=TdMgdj02opbluPcQUcCyCPr/twZ1PVfH0I28tvlZgfxXmrqf2Vs9vkwe3+fM4rP9rsEM
	 ulW4NQUFqxqnEwyK1J1Sul8ICTwJNSsMmRHXpmxMvFCmDAL7lJ2O/b1+0MTbwXn8+1Zc8
	 4/nVZsxBhPL/5QVy69Rxo3pnO/IZphPlQuJ/6++5PPV3ncha24SUJd08qadPvOMIopprR
	 1PCswXv73rp+9p8Ulf/lS7xAnbDLzfPQLLsSKmW7km+7I7/4YMAG/8FfXaW0gRqH2Z0ES
	 o9l6UGD1Z73ybtAiejdK/MVf40vh7e5hOHFiHAERIElLRtuS/Yulw3S5i0EWNzoIC2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110358;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LSYok24RpDXBPU1u6KzbtsufSlZYvjY2p8Cw6HdA/tk=;
	b=22bOlF2CfPAwqs6xhx+FEoSOtTL8r5OFUuGVKQp6JHpiflqcj1I4OKC0PuLY5X35x1Dy
	 HW497S090lEha7WK52LgH8F7FjsAVYCslN9bJI5ZreuM3rLell/b9KqdC2+G4BR0fDV2q
	 GJMwpNmNlG8GO/Vg26uc5bt26a4zWnjAEE8oQI9Kp4aWB6GbkxpcVhc4lSR/OyZ8PKYiE
	 RS4XHyg/hzo798pqWZAcOHZQZrPSDx7niiAUi67g2dVdZ6m8hrolpcLWxgzzUiM/NH1oa
	 5oLOx3WEzNIaVfVeCupdOKF+l4N7OXxjYl/WmuX8Z2MnmXC5C2hzlJkiAy0KLUi0ftA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcS5ArTI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A17D606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcS5ArTI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA4DC1F00936;
	Sat, 12 Dec 2026 21:19:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797110358;
	bh=LSYok24RpDXBPU1u6KzbtsufSlZYvjY2p8Cw6HdA/tk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LcS5ArTIu9YQXZAtFSkBlT68BWir84+DZgv7xNg5YWXYOKVgbYFPXRqHHyyOwc09K
	 e958shF4UGbO7tATkU564XLwLG/eEKDZiuW6I/gazagJffm6CZ2uu0+oKOGTkbxzav
	 3MR+Zrb6hx8BX6yS/jJdvgg+bCl0StqNQUSU93PxLIr+X3J/FQZoAxGJi3ZCVmPToT
	 UKZvYg8AyyrE44mPtot0eYnhbMf8K1vjSR9uIREj8MY852kdDRt89FDovsgHKbgawC
	 nP+i5kBkP8pLhRUMNBC8ZClN8/Wj9TdYtyRZUZnbmnb0lZ8CIuvJIq1mPRFW+zEqJ1
	 ksfCT5WiD/+dQ==
Subject:
 Re: [PATCH net-next v8 1/2] net: dsa: motorcomm: Refactor yt921x_acl_find
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Sat, 12 Dec 2026 21:19:17 +0000
Message-ID: <179711035731.3136.9004705033357815168@kernel.org>
In-Reply-To: <20261211202402.1381466-2-mmyangfl@gmail.com>
References: <20261211202402.1381466-2-mmyangfl@gmail.com>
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

- [Low] In drivers/net/dsa/motorcomm/tc.c, yt921x_acl_find() changes what
  its ports_mask argument means, and neither the commit message nor a…

--

net: dsa: motorcomm: Refactor yt921x_acl_find

This commit changes yt921x_acl_find() to return a pointer to the matching
rule instead of an entry index. The entry index is now passed back through
an optional entidp out-parameter. The only caller, yt921x_acl_del(), is
updated to match.

> diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
> index e3f057ed580f5..d3c24679d86a5 100644
> --- a/drivers/net/dsa/motorcomm/tc.c
> +++ b/drivers/net/dsa/motorcomm/tc.c
> @@ -1224,9 +1224,9 @@ static u16 yt921x_acl_activated_ports(const struct yt921x_priv *priv)
>  	return mask;
>  }
>
> -static unsigned int
> +static struct yt921x_acl_rule *
>  yt921x_acl_find(const struct yt921x_priv *priv, enum tc_setup_type type,
> -		unsigned long tag, u16 ports_mask)
> +		unsigned long tag, u16 ports_mask, unsigned int *entidp)
>  {
>  	for (unsigned int blkid = 0; blkid < YT921X_ACL_BLK_NUM; blkid++) {
>  		const struct yt921x_acl_blk *aclblk = priv->acl_blks[blkid];
> @@ -1234,16 +1234,26 @@ yt921x_acl_find(const struct yt921x_priv *priv, enum tc_setup_type type,
>  		if (!aclblk)
>  			continue;
>
> -		for (unsigned int i = 0; i < YT921X_ACL_ENT_PER_BLK; i++)
> -			if (aclblk->rules[i] && aclblk->rules[i]->tag == tag &&
> -			    aclblk->rules[i]->type == type &&
> +		for (unsigned int i = 0; i < YT921X_ACL_ENT_PER_BLK; i++) {
> +			struct yt921x_acl_rule *aclrule = aclblk->rules[i];
> +
> +			if (!aclrule)
> +				continue;
> +			if (aclrule->tag != tag || aclrule->type != type)
> +				continue;
> +			if (ports_mask &&
>  			    FIELD_GET(YT921X_ACL_KEYb_SPORTS_M,
> -				      aclblk->rules[i]->entries[0].key[1]) ==
> +				      aclrule->entries[0].key[1]) !=
>  			    ports_mask)
> -				return YT921X_ACL_ENT_PER_BLK * blkid + i;
> +				continue;

[Severity: Low]
This isn't a bug, but this changes the matching behaviour, not just the
signature. Could the commit message and a comment on yt921x_acl_find()
say so?

Before this patch, ports_mask was compared with == against the SPORTS
field. A ports_mask of 0 only matched a rule whose source ports field was
exactly 0, and since rules are installed with BIT(port), that matched
nothing.

With the new ports_mask && ... != ports_mask test, a ports_mask of 0
becomes a wildcard. It returns the first rule with a matching tag and type
on any ports.

The commit message only says:

  Improve the function signature for future use.

Nothing changes at runtime in this commit. The only caller is
yt921x_acl_del(), and the flower delete path passes BIT(port), which is
never 0.

The follow-up patch "net: dsa: motorcomm: Add limited ACL flow statistics
support" does rely on the wildcard. It calls
yt921x_acl_find(priv, type, tag, 0, NULL) in yt921x_acl_del() and in the
counter reuse path. Even at the end of the series, yt921x_acl_find() has
no comment saying that 0 means any ports.

> +
> +			if (entidp)
> +				*entidp = YT921X_ACL_ENT_PER_BLK * blkid + i;
> +			return aclrule;
> +		}
>  	}
>
> -	return UINT_MAX;
> +	return NULL;
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211202402.1381466-1-mmyangfl%40gmail.com
