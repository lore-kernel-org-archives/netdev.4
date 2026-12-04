Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360425;
	b=tPqUjkVgPwvM7pU9jSGHyBQzsBlVpiYIOva3COUV9lWxSShPS69ps5Jv1Wllm/UKupdt
	 f5BiNf/mnAeBF8qDjS8as8bFMt0R2RQoZH225nGsdXTU6cJg+/yZkWgD7UFAtPredHN6m
	 STS0TzNnfbbhHjp8d15XWsHaKUb8QqpizLJZySuJwdeCMBGPPUMDK+s5MqUYj9B2BN/js
	 cBJTJEdd/aHWR/PkBUjEj1jBUwYdGHiQG4GbMbetnLcpwUWtJONQJr0CwWrFxESpIUrBW
	 DTPizdIm0qXythCi/XWPJmfkFjHws4oVDY/dKmShQVri/4/qSGXHZ8aEorPuRBXP2/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360425;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=cW67Fjqkq75W1Zuj50VhM7tKod1G/E+slTulneGviPU=;
	b=j0LpLMXDsJXe4gWcecUdJh1CmLhthPN+VT8+qJf2eSaCQWyyU2Ab82Wl/ksCZ78IRzMQ
	 hlFNls+j0R2+qFMVJVQOMAKeeZ8hYKmpcv60eMYGzfRZgnIE9CrI/MaMHP4jDVsW9qGv0
	 DtJG823HBtQ5AIJPjm9m8Gsez3l5nNWM5KYcyLpQTbxUFdPxWjVflSAcI/h9rGhJmSDZ2
	 wwkJRuPoDQ//hcaawC3L/AT2mAvYU67W3ANiw3GSDEKZvgeZz2XVYIDTldvYwfzaDswf+
	 nwIws01k8XYLuGtkUg4ETiD+r9MNbBGfuC4tXga9BJ9scbtBU5o1ZgyZVCMd0sXYWdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzC5fvBy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C3060A263F
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 05:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzC5fvBy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3E711F00A0C;
	Fri,  4 Dec 2026 05:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796360424;
	bh=cW67Fjqkq75W1Zuj50VhM7tKod1G/E+slTulneGviPU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bzC5fvBy9ZaH2mfrXG4t1IF2HKFdsfpfH/mJz5ryD5E5uu9PiT48NUvCngO5CZlm5
	 6B4YdbKh+smLfNvd0ipG7OzZfuOaN4jywY0WS3PPE7K79Uw6n9oVzA0w8LXRDukmv0
	 8H06eSKhwQXUB7Vdq9rvvPRGzufnLTb0cuC0CMLIih751CxoW/qvYLCwEs+obGqHo5
	 AtXDu5e2yO5sg9R1YEhwpGnL+nbrfA5pwN5uvtaak3g5v50PSpHncXsZ8IpZ3aGXeO
	 odMJSAqrmQYHIF9isiTk2fZDEm3lIjsATXTQBZCbWGsfbRtFrtJRgIydUjMYhjQqyX
	 XYKkwhg7uV9jg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A483924A7A;
	Fri,  4 Dec 2026 05:00:24 +0000 (UTC)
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
Subject: Re: [PATCH net-next v6 0/1] net: phy: motorcomm: add YT8831 2.5G PHY
 basic support
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179636042314.834438.13696134129740435786.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 05:00:23 +0000
References: <20261130083253.3367566-1-frank.sae@motor-comm.com>
In-Reply-To: <20261130083253.3367566-1-frank.sae@motor-comm.com>
To: Frank.sae <Frank.Sae@motor-comm.com>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 kuba@kernel.org, pabeni@redhat.com, edumazet@kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, lingyu.zou@motor-comm.com,
 xiaoyong.li@motor-comm.com, jie.han@motor-comm.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 08:32:52 +0000 you wrote:
> Hi Andrew,
> 
> Thanks for your review.
> YT8831 uses C22 for auto-negotiation itself.
> The C45 MMD space is only used to configure 2.5G capability bits, not for Clause45 autoneg.
> Calling genphy_c45_config_aneg() was wrong and caused AN restart twice.
> This v6 fixes that issue, we keep __genphy_config_aneg() for C22 AN, and use explicit
> phy_write_mmd() to set 2.5G advertisement capability which is following `rtl822x_config_aneg`
> 
> [...]

Here is the summary with links:
  - [net-next,v6,1/1] net: phy: motorcomm: add YT8831 2.5G PHY basic support
    https://git.kernel.org/netdev/net-next/c/38150a87d4fc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


