Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798325919;
	b=gLdp0DeSA5RYNvNF4ZnrUegW7/I0T22pvio62Rnt+LChKsji6bn/+CneaNZrBiIY6wzO
	 3uwz5nc5R31jql+0rGPULqSHEpgBCiHvdtRMjyzyPreRyB08Iz9jYVelXYPPd0bLN44sf
	 77Mwd4tt14ch2rNYmtSyOSzpN9uet6QEh2WY2MISoBfparLPX75fYSqZEheI9r/ON0a7z
	 4KEMMUXRG+5X0o2wf5CnewWeoUuXcCaXXaRTyb7S99HZYKnnkEwqFIKJSSm6tePFAreza
	 WfjuBqM2wCHohUp//1aAXlmVMQfKSrOsBw2VJjp7WuG6xKeeIvarEj9ZVr37jqTAe0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798325919;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+dFSAEwL6QyTeDIhEVfUpENrnlpTGH2pwQsb9hY3tAM=;
	b=0LqhePxqWbn3v5K5LIN2j6nRQi69AN4YIQzZ7Al+UJDB3g5zf6hjffcxWk2vur3ycEYM
	 i+fhH0YnW8R84dHyyxnPk4593DD62U+NHl1O+/WTw+FxUG9Bm7ng4hG8bNsqt7mnvdSMI
	 Q6eF18kMl16+WlLsGZOb0aB4wuk6+6ZOgONPA06uSsBtqYhsnHQZs8BNos/RQDG7MYnX1
	 8CgnVQySoeGHsL5N03eEJSHuOjN1L3FAtyhWVQ3UY1pUP8xqVEbLCr3un4eU9xFiR2YWj
	 u8rZStuBXhYp9iVVWEkg53HHBaF8x8dtbkJGab4txRSgrKGX5yDhbHEWgp0Frlc80fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjA2+gLi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3982B606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 22:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjA2+gLi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3AC81F000D9;
	Sat, 26 Dec 2026 22:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798325919;
	bh=+dFSAEwL6QyTeDIhEVfUpENrnlpTGH2pwQsb9hY3tAM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MjA2+gLiz1AiC+Ymt104VA2LcdCkXYAML6Lq5NhxHHAcSqw4+sty1dFH3L6RA0FfI
	 CcfN90GExuZgV27OuufhLthQ0+cf6HjEl20YMOkOUHedro0ufPXcnRo8rD5ageRcGQ
	 TNwQcxXhVDMuKwu4Io+AepHoNcTSRUtDmKfmWvCoJsiswiSDGTPOL0CzbhOebbd1hp
	 8psNmPNCLGw32e0Ge8ucjZ9mBBnPpDwfDvJDJEOaZ9CGVqFmcSZs4DyxbDVVBfuhFI
	 y2lL6xtubo9xHrkR2wIZ7wYkb4VIsdpKBf1DvOP7O5X/tSKpSvRcSYR1GKFB1WhrCx
	 KEJE1TiUIOwQA==
From: Jakub Kicinski <kuba@kernel.org>
To: linusw@kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	luizluca@gmail.com,
	alvin.sipraga@analog.com,
	andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	f.fainelli@gmail.com,
	idosch@nvidia.com,
	kurt@linutronix.de,
	vladimir.oltean@nxp.com,
	netdev@vger.kernel.org
Subject: Re: [PATCH net-next v2] net: dsa: realtek: rtl8366rb: accept the first VID above 15
Date: Sat, 26 Dec 2026 14:58:36 -0800
Message-ID: <20261226225837.1269923-1-kuba@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261219-rtl8366rb-vlan-15plus-fix-v2-1-1d6b03befb11@kernel.org>
References: <20261219-rtl8366rb-vlan-15plus-fix-v2-1-1d6b03befb11@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This is an AI-generated review of your patch. The human sending this
email has considered the AI review valid, or at least plausible.
---
net: dsa: realtek: rtl8366rb: accept the first VID above 15

This commit makes rtl8366rb_is_vlan_valid() check against the full
4096-entry VID range whether or not 4K lookup is enabled. Previously,
adding VID 100 before any other VLAN failed because the check used the
16-entry member table limit. The private-data argument is removed from
the helper and from its three callers.

> diff --git a/drivers/net/dsa/realtek/rtl8366rb.c b/drivers/net/dsa/realtek/rtl8366rb.c
> index 2e6ce1261a8c9..37b9af7c02446 100644
> --- a/drivers/net/dsa/realtek/rtl8366rb.c
> +++ b/drivers/net/dsa/realtek/rtl8366rb.c
> @@ -1631,18 +1631,9 @@ static int rtl8366rb_set_mc_index(struct realtek_priv *priv, int port, int index
>  	return ret;
>  }
>  
> -static bool rtl8366rb_is_vlan_valid(struct realtek_priv *priv, unsigned int vlan)
> +static bool rtl8366rb_is_vlan_valid(unsigned int vlan)
>  {
> -	struct rtl8366rb *rb = priv->chip_data;
> -	unsigned int max = RTL8366RB_NUM_VLANS - 1;
> -
> -	if (rb->vlan4k_enabled)
> -		max = RTL8366RB_NUM_VIDS - 1;
> -
> -	if (vlan > max)
> -		return false;
> -
> -	return true;
> +	return vlan < RTL8366RB_NUM_VIDS;
>  }

[Severity: Low]
This isn't a bug, but this removes the only reader of
rb->vlan4k_enabled. Should the field be removed as well?

After this patch the field is only written. Here is
rtl8366rb_set_vlan4k_enabled():

	struct rtl8366rb *rb = priv->chip_data;
	...
	rb->vlan4k_enabled = enable;
	return 0;

And here is rtl8366rb_set_vlan_enabled():

	struct rtl8366rb *rb = priv->chip_data;
	...
	if (!enable) {
		rb->vlan4k_enabled = false;
		ret = rtl8366rb_enable_vlan4k(priv, false);
	}

The declaration and its kernel-doc are still in struct rtl8366rb in
drivers/net/dsa/realtek/rtl8366rb.h:

 * @vlan4k_enabled: whether 4K VLAN mode is enabled
...
	bool vlan4k_enabled;

Could this patch also drop the field, its kernel-doc line, and the two
assignments? The rb locals in both setters would then be unused and
could go too.

[ ... ]
-- 
pw-bot: cr
