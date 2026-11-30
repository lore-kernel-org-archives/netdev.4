Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041555;
	b=d65whVzNePChsBdInq5uX/3WZ5w9oQVHDNrC7bE+ct9LsHz1afujuG+/GFMDGUmN1M7i
	 DhBfSxhUZWF1gqg6aKq8cz1q76eZH2I8khNIWSIRHPpXHx2h2oUylMX4sYzERZHmQvY/o
	 MAC3M6Y+H1+93V6kY4+g37ZMDve42cMjt4J2u3CYZz7IvtJYhTGj2LZFCATPL2Sf2NcaA
	 Zp8hDnnP7KzbINpIumv9e0J5zbVaAbc2ouOroP3Hfx+odxGUoRV08DB5kfI4IwjZTrB+D
	 D9NadW/pxzyNvfw3ht59mNqhzo3UEeKNoUtIRTkwrHdy9akjVbnHbuvku8Vru8S4YNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041555;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nezJSMi9DsOqTttxxgHsdS/ldYc7PC73fYBqUOcxBfM=;
	b=TT/8aE3gLUAh8U2hvVzBfbtaeS/HWp25T50muZUXjjM+aUHmMMCRpClLdyWif4sG7mVZ
	 lgmnTRKxNaTIT97R3ejTgYym0oVIWHB/apYKt124YSBbblPbk1dLMOR5RukqlHqvCr7Zk
	 Xo0/StXZqI4B5A8wFBqgFjhEXOYxs2EI6MmmnjMPIXKUCrQnHmFnAIPcaZ64gqM/LKRlB
	 OIqZeouXarnUeTwtaGUTjLh5ba23e7Ok2tlX0+2r++MfcPw/1PoE68N07S/IS0C3kty2A
	 p53olOGbkE+Wq5xjHOnmJSm94ccHOoGsxeSRs5XjIYD7zoRljksxOKvDwQy8S7ZDdbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6dN+ogV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1BE5606A320
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 12:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6dN+ogV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E72CA1F00896;
	Mon, 30 Nov 2026 12:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041555;
	bh=nezJSMi9DsOqTttxxgHsdS/ldYc7PC73fYBqUOcxBfM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=M6dN+ogVAvVfvSU5B5i8EBfclvxjB4gUxB8gRdkNYLG84lS2NdQ4cay4QQhEDTyKV
	 ndoyuwFmguAynoozp+mXKWtOpmTs8X6yHpBTQPma5NImRnFQU+AekY4aOw8sv8I5sq
	 8eFbLO9CiWBelDRy5vRILNL3GfweAweDB1KOkMw5cfNQBnCDuEcr9/ixEDBjcuhHBf
	 mMZxhVPy4OL5hjcOChoou1kKpyzBu9mOHkTrZITe9hNI7hocBR5yzkY2KvUXvtgSF8
	 A9g7UN7J3XbonF8bjd+iP2klfo0rL/sdVuqcqHeThmMy9jRcGVxAWS5KcBtHM/xCbb
	 pRcLOfkrGmzGg==
Subject:
 Re: [PATCH net-next v2 2/5] net: dsa: motorcomm: Cache port isolation masks
From: netdev-bot+sashiko@kernel.org
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Mon, 30 Nov 2026 12:25:54 +0000
Message-ID: <179604155444.3146.15503517660024089754@kernel.org>
In-Reply-To: <20261129115556.1669188-3-mmyangfl@gmail.com>
References: <20261129115556.1669188-3-mmyangfl@gmail.com>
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

- [Low] This patch adds `isolation_mask` to `struct yt921x_port`
  (drivers/net/dsa/motorcomm/chip.h) and sets it in four places in…

--

net: dsa: motorcomm: Cache port isolation masks

This commit adds an isolation_mask field to struct yt921x_port. It keeps
a software copy of each port's YT921X_PORTn_ISOLATION register, updated
after each successful register write.

[ ... ]

> diff --git a/drivers/net/dsa/motorcomm/chip.h b/drivers/net/dsa/motorcomm/chip.h
> index d5ed580f8a78e..39b7721cff402 100644
> --- a/drivers/net/dsa/motorcomm/chip.h
> +++ b/drivers/net/dsa/motorcomm/chip.h
> @@ -464,6 +464,8 @@ struct yt921x_port {
>
>  	unsigned short acl_cnt;
>
> +	u16 isolation_mask;
> +

[Severity: Low]
This isn't a bug, but nothing reads isolation_mask at this commit. Only
these functions write it:

  yt921x_userport_standalone()
  yt921x_isolate()
  yt921x_bridge()
  yt921x_port_setup()

The commit message only says:

  Keep a software copy of PORTn_ISOLATION values for future use.

The code that reads it seems to come later in the series. It is in the
redirect handling in drivers/net/dsa/motorcomm/tc.c, added by "net: dsa:
motorcomm: Reject isolated redirect targets" and "net: dsa: motorcomm:
Recompute redirect rules on bridge changes".

Could the commit message say which later patches use the cache?

>  #if IS_ENABLED(CONFIG_NET_DSA_YT921X_LEDS)
>  	unsigned char led_duty;
>  	unsigned short led_cycle;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261129115556.1669188-1-mmyangfl%40gmail.com
