Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797723471;
	b=3GX+Pw0RVtrtcHjxTKzbI9TcXdF//w6mVxg373HV9BX1oAjeu6YZYtm5EzvvFpU+siwz
	 GSEmHl09XXEDLdU+uUhUvcUV+xdeMlj51t8IZAOuy7A4tSsGjzBCMi6ifzLTe1aNyGHhm
	 pw0aC++mSwd4OZ6Zl+pNuocT1k6yRLlN/C7soys+AbWexwAc2YGuzVimwvUK3RkcK7HCP
	 EiUwVvUzwBK3N9t0JXmYQXN1aYNLnuPF3/QohP33LLp1IQvtHV8HNZfM4xUzA9qDvfC5U
	 Nq8k/PmgrsekqInAesPlu7NQFOHM/ZafCVH1u49iPNf6CiG6AD7UdRkBsRUmGwFGRzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723471;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WQ12XCwGySpR0YQRbzfZnOPCq7jIQu6S5FwXXN71qTc=;
	b=YdQXz1mnDv6m3WlAGNP3Qblo5d0Gh/PVOEgajANZDtckNVzLZPczmQ5z/L3mNC9WDATr
	 tUB/geRA3LBF4Sb19KDdU/CghLQC04i9unJNInziB11iOee1a9UKqwGTzb2fh7BDhtkzS
	 BsykmBwrxiKqH0NgaJhM8IYuYff0DHNCIte9qaqkoawbFSLnv2QtSdjwYs9RgIkswMw8L
	 FRJr0FnfwrX3ye2sYbEK4cOzLDhsDWQMRb5cQf+FZPBAqlczrCHnhitsg7zCA92HSzZLE
	 sJ3YkWidPndCbewNQ64gUYXh23BGhV9wRNwwPTNEypNX4ydbdSYJbFZgtoo4GXNUnDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QddLL8sw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A66E606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 23:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QddLL8sw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 796E11F000D9;
	Sat, 19 Dec 2026 23:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797723470;
	bh=WQ12XCwGySpR0YQRbzfZnOPCq7jIQu6S5FwXXN71qTc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QddLL8swISI3dRequ02kkf0v18wkzHyS5puc+qLcm3FIBhxY0hGujHWxZs2EzcIwL
	 25O9XsIOT+PHYQwX/opfcz4f/2NlNG2YwXqRElcUqsDqeO4SUHua5d3UnL4wAQCo9b
	 x2Rip+8DJLZSMkZi+72atyp9J9uNAP1VB8JMV9gtjc1XWYH/f+cgeHST7WHj4aaOOW
	 v5syz5yYVGAoE00gY0SbpFz56EJn2iBrc5fcHOl1YPvUEBWwWbZwjkaQHfe1759zlE
	 hIGXbREdTjcXCoQelRlk50L5dr94UzjPSZue6KJsATS4Gclh+IbyZwZyPGvE7arX5A
	 /sM5FbrL/AzEw==
Subject:
 Re: [PATCH net-next v10 1/2] net: dsa: motorcomm: Refactor yt921x_acl_find
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Sat, 19 Dec 2026 23:37:50 +0000
Message-ID: <179772347000.3147.6037187766514115130@kernel.org>
In-Reply-To: <20261216213505.3217962-2-mmyangfl@gmail.com>
References: <20261216213505.3217962-2-mmyangfl@gmail.com>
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

- [Low] The patch changes how yt921x_acl_find()
  (drivers/net/dsa/motorcomm/tc.c) treats its `ports_mask` argument.

--

net: dsa: motorcomm: Refactor yt921x_acl_find

This commit changes yt921x_acl_find() to return the matching struct
yt921x_acl_rule pointer and to report the entry id through an optional
entidp out parameter. It also lets a zero ports_mask match any source
port. yt921x_acl_del() is updated to use the new interface.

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

[ ... ]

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
This isn't a bug, but could the new contract of yt921x_acl_find() be
documented, either in a comment above the function or in the commit
message?

Before this change, the source-port mask was always compared. With the
new ports_mask && check, a ports_mask of 0 now acts as a wildcard and
returns the first rule that matches tag and type. entidp is also allowed
to be NULL.

The only caller in this patch is yt921x_acl_del(), reached from
yt921x_cls_flower_del() with BIT(port) and a non-NULL &entid, so the
"No functional changes on existing code" statement holds.

The follow-up "net: dsa: motorcomm: Add limited ACL flow statistics
support" passes a literal 0 from yt921x_acl_del() and yt921x_acl_add()
as the shared ingress block wildcard. A short note that 0 means "any
source port" would keep a later caller from passing a computed mask
that happens to be 0. In yt921x_acl_del(), that would remove a
different rule with the same cookie.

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
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216213505.3217962-1-mmyangfl%40gmail.com
