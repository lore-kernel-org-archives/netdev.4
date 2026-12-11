Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027019;
	b=27rxXo20YIqKVb4qwBzqF1cGwZ3TSaC/9zHDxczgRN8waRRfV+Skk0Q1Izzj2hs/VxpA
	 BpQnVlywFKFx6XKX6rxWMOiO1IWZuSxJnmL6+l6+kRughTSeFAiz3sBZHE0mYdYxBEF1s
	 i0ytNhzHEPnEaZHlA5dO6+rm3obL8yHluQU6JIjV2LfpXP4qlV6iA5yELQENX9B4eSBnl
	 QuVe0GdlP5InZKGXnO8b82KyLPQ39ZDRdcWwSfQvo4cx5UqoQhGdaASPPqtjUMQdyCPSv
	 087MSeXI1G3eA0nK6YwWdOlhxqi4GiAl5YV+lxQC/SJmJ28Fz/RSU+DYG4KyGrYbasA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027019;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=zIrK5DUgquVvpXAUJheRj3YcQ7hjYW7fV3Uf6m+jvHk=;
	b=I7yAeqbIONPWpsRJfhZ0D54+niHZQhOD8LQiuHyAKsrfAnuHKCsgU10xHIUtkPklg64T
	 K1c7jOz063SbQ4OTzWZVwp0IdJziwzGxQgTKNVp9gUj+iYh8TQIJXo+wJXg94zpJptm3l
	 ZrHIc6vtJ3+rZEbMupuDwD8e8955rc+yimvBPDP87R2qKb+0zWmjDDsoFuOLqEXYpPWbh
	 PYeCoB5c7R+6w87WEhSVH4/Z6B5ACF81UHzX3/+EW21TvoY9ZvtJCJ0mi1/ohng+4LdJm
	 bFgrvqWTlBhpJSkhr1B06rVPMTfRinU54YSplrQEi8kaRNA0ylSsIxv3XZc8bYRYlCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=imkSLTAn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB471606A682
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 22:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=imkSLTAn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67CD81F01565;
	Fri, 11 Dec 2026 22:10:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027019;
	bh=zIrK5DUgquVvpXAUJheRj3YcQ7hjYW7fV3Uf6m+jvHk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=imkSLTAngs04WZzzEURk+zMtfdzA9DTbl4YuaCnkvIdZYqaCOftkttcMCbxyJttfh
	 fZqXfPO6fXcUynPm1HmPxvAql3NYvI80KCcXz6oglxk1Lj2QsKiXezRWBjdj+8Vx8X
	 1z2vGkMqOcrB5d6ITDSGPFCJV6oQ/6RA30a3pySeo8AZN3GIFwhsu9i5r2pyyDlE4t
	 GbIMBIBmspdI03ud/farhoPxxr6skIY/zFmLSGZS+p10YzoEf9CAjYJHL+7mgDXmZY
	 fXf2etXzh9arpeCbFsjmF874Hr8xZYnyp+cKnxZi0BlYvJ5bDJCtOme0g+ry77BFby
	 +SLMpvI1nhIoA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59BAD3808236;
	Fri, 11 Dec 2026 22:10:19 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net v2] macsec: reject lower device type changes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179702701789.976783.11183252707950644817.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 22:10:17 +0000
References: <179643369147.1996725.4430652842052899369@skku.edu>
In-Reply-To: <179643369147.1996725.4430652842052899369@skku.edu>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: sd@queasysnail.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 radu-nicolae.pirea@oss.nxp.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat,  5 Dec 2026 10:51:17 +0900 you wrote:
> MACsec devices require Ethernet lower devices for their entire lifetime,
> but a stacked lower device can change its type after a MACsec device is
> attached. If the lower device gains a longer address,
> macsec_set_mac_address() passes its six-byte old_addr buffer to
> dev_uc_del(), whose lookup uses the lower device addr_len and reads beyond
> the stack buffer.
> 
> [...]

Here is the summary with links:
  - [net,v2] macsec: reject lower device type changes
    https://git.kernel.org/netdev/net-next/c/ad8aa9a565df

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


