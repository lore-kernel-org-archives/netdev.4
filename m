Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798314618;
	b=gOA/3+L5x7e85bQh6atX66OMBcS51abEI4vo6Iq6hCcY+ulFU68fzdclOSpwzpRFD4LN
	 NuKuaYqsndwklIzsLPPoDDjV9rdQKChV40MVjpqNSR3SbBRLkentJ0TNC3/UUZuVcL+b0
	 Vrl11WwBBsFg35heAkoOr/JX6IJ6WyP33Y3thcPW9es9tCl3xq5me6i70UEri7YozMP8G
	 BLyeMrd1iwkrdOnvwVnXqsVYLpuLr70gVg5ocUT+SknZ/w17EWnfyvLCqPa6E78Q9VcyJ
	 W52HjAoto25B6MoHzU3VzgeMUGOSGQGjXP16/v/lSqePc2cCtjKmzq6sJcoHWNBlAdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314618;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=kk634CK61mYZzxG0Dewc5OZkfgBhG469xozI/X8z2Hw=;
	b=z+I2dWGeHOeDr39mlrCdcAuYHaHEtLxZUmrk3DYWhY7wqczfRo7A05I8CH/cA3QZt6Sz
	 pD0BgsbRsV2m7k/AcqGkeW4i94U/0P/C8/ozGrtUPM2iOPgDxyUMZw/MC9W1ssWwHtTMO
	 2AyWsjSDS1e9MOOW0A67uchoD8DRtzwwSvousQfWpw+JvYVtV/veAxKEdEVDbj/c9awYz
	 TL3tnTOUCW06SnkC4r2cp9PrP/p4nRs+KWd/a2mV+vqUkVHyPKdl4PLCHsW2R2ytFqbzl
	 o9R1rLAVJ3Gn2wn/BqWQCFhO+UnI6Rot6/3JebU2HsOUPjhViq4eNVLGghy42ZJHPmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlysQc9t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8FD606A321
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 19:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlysQc9t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C013A1F000DE;
	Sat, 26 Dec 2026 19:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798314617;
	bh=kk634CK61mYZzxG0Dewc5OZkfgBhG469xozI/X8z2Hw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=RlysQc9tcChSFBgEsasKImUMmtLOH1kXhyLetqOLMiGQQnVpLpHta/go5+G9CVLbP
	 5YjKURNHlvAcN60yTpQuLrKGgH6ECWZgTmr/QrV2j3G+g3zdq5M6lii6CAPfQj9n3P
	 7Z4YYptVzfYoQUk6WsNZbmUWKJzmhWjNCVoVeTiDhMC7OTOMXv7zyD5ICBlgJZzLw3
	 8r5gyrKO+ZJ/aKNeiBMhyvZG/P9MdC9SWXB1osERXC7ZI8cEHAagvV7Oxv4P1cyfg0
	 7evUd+Ivtry3tqF8I75vq5CeL6J32kCvTRiiSfED4vkm+SncXOpT+4MggEv3Bnn7Jb
	 oesYLIRkrstGg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6C3D39253DF;
	Sat, 26 Dec 2026 19:50:17 +0000 (UTC)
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
Subject: Re: [PATCH net] net: hns3: fix double free of skb when padding a
 tunnel frame fails
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179831461629.1012555.15146266596669994283.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 19:50:16 +0000
References: <20261223-kbug-l3936-v1-1-93254c5ca4e1@illinois.edu>
In-Reply-To: <20261223-kbug-l3936-v1-1-93254c5ca4e1@illinois.edu>
To: Weidong Wang <weidongw@illinois.edu>
Cc: shenjian15@huawei.com, shaojijie@huawei.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 23 Dec 2026 12:15:30 -0600 you wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> hns3_set_l4_csum_length() pads short frames with skb_put_padto(), which
> frees the skb on failure. The error is returned up to
> hns3_nic_net_xmit(), which frees the skb again. Use __skb_put_padto()
> with free_on_error set to false.
> 
> [...]

Here is the summary with links:
  - [net] net: hns3: fix double free of skb when padding a tunnel frame fails
    https://git.kernel.org/netdev/net/c/a7a4a8a01513

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


