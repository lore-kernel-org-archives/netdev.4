Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981614;
	b=CmL/Zb1GX8Yq5v4wcLYJomMyfegnZ/gcmOIWKtpHynYxsbkoahbnXg76yw/6n8w0SB3p
	 XJO3PV1pCc65HEe9EN0OJie0qe7OELB4S519U6D2waYCEGLGbxEbEDRCgwtUk2X+fB4zZ
	 6JoZbf4zP0n7RB8BUYb16/IJdxkHRR0TzxEdriOxUG1ZDD4EolSptCjV1+7LQmeM5NTSU
	 sH/5DDHCZ8JLd+83+qFOpnOW4JbzlcF1g1Qf3Mb4Jwz5d4MriZ2gW2JJQs6/9ZVkh5GJy
	 v9HYnsREED+Wifh6h0yMlDIKs+lip3vTPhhtiTUDf8ncheIluVo/zQQzPAnfHKCUmRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981614;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=akoJVc59kmGYDkGxBQFkhFdCpuuVfbe02jkxcXLXIlA=;
	b=tmxiwPhaL8ZxMSdOjrhhKDr55o8YI7u6yMgfj6+LE1ahmMeg/AfYxesi/1aW4NjDomCO
	 xOdeWH8igCdGR9B2eV0JcRjbhmdU+nZ83IK++7WO4XSmdDk3s0+tY2smrIZNgapAEWk/Q
	 l+8++XlzhbVYF9Z4opERmyCfwu27qv22K/37EBXFMGDvoB1e6b/9gjj5oas/ncqVK7Pn8
	 FS9CuZcCmRPDY/za59gpP8fQh51YYlIPh5njaI+PJmsYK/tFGgw487EIxi0Qsoe8pYjBF
	 IEnbRVhX/EAcG3mZurCuiKnAMYcpuJDbm+qsuCfXq7u0btR6VX4wDrqotb5ulh0NK4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HckjRY5r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD72C606A33B
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HckjRY5r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 793B71F000DA;
	Tue, 22 Dec 2026 23:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797981614;
	bh=akoJVc59kmGYDkGxBQFkhFdCpuuVfbe02jkxcXLXIlA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HckjRY5rRI+8jLw0m5Z/zDk2/AeXWNi3Z9GvL6ej5yKaub95XmoX596gwFa2wh9+s
	 PBHvASt5V5WO43ir/3JrAQMZK9Qj8krdHQn2sk4RypdfF4NPvW0Pk5Pc+tBL7jWQpj
	 sRNmNUQxAXEKdmqQ3cQgTQYPW5NTh5klJtsIp2uucxdBpU0f5YDinbbEIdseI74vBS
	 Y3rwBlIWUllM2RwUF6gYeBWPCSVlM+NMq881t5JNrDQ5didGhDRXeHcQwnvo35DDSH
	 X0Aw+tPSnwqPNCCHhY7d0dnPwduAH9QeqQD3sFUOUwYOiP5XjCTxz3sOJJWbqEDy89
	 R6NFynSw/WKfA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FC043808236;
	Tue, 22 Dec 2026 23:20:14 +0000 (UTC)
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
Subject: Re: [PATCH net v2] ipv6: cap RTA_DST and RTA_SRC copy size in
 rtm_to_fib6_config()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798161299.1339459.5986348103209870223.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 23:20:12 +0000
References: <20261218191836.4000637-1-weir@nebusec.ai>
In-Reply-To: <20261218191836.4000637-1-weir@nebusec.ai>
To: Ren Wei <weir@nebusec.ai>
Cc: netdev@vger.kernel.org, pabeni@redhat.com, dsahern@kernel.org,
 idosch@nvidia.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 willemb@google.com, horms@kernel.org, vega@nebusec.ai, x24n8t@gmail.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 19 Dec 2026 03:18:36 +0800 you wrote:
> From: Zixuan Wang <x24n8t@gmail.com>
> 
> rtm_to_fib6_config() computes plen as (rtm->rtm_dst_len + 7) >> 3 and
> (rtm->rtm_src_len + 7) >> 3 before prefix lengths are validated.
> Because rtm_ipv6_policy does not cap RTA_DST or RTA_SRC, a prefix
> length > 128 causes nla_memcpy() into the 16-byte struct in6_addr
> fields (cfg->fc_dst and cfg->fc_src) to copy up to 32 bytes,
> triggering a stack out-of-bounds write into adjacent fields of struct
> fib6_config (including from fc_src into fc_prefsrc regardless of
> CONFIG_IPV6_SUBTREES).
> 
> [...]

Here is the summary with links:
  - [net,v2] ipv6: cap RTA_DST and RTA_SRC copy size in rtm_to_fib6_config()
    https://git.kernel.org/netdev/net/c/1652daa01848

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


