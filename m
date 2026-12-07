Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617808;
	b=n4ZqLS5UVArH0zf7iBR7kd3Wo4Zi3F93sE2X0CEllmF9VMky8Wdb909LKl8tTu0haCCK
	 cprWyR8p5gISRj3/zQpeVfkR+alaFC8f07pql8CYOhtRq+LjBAtJyE5DEg6MOKqKDVb+v
	 qXhpsS75+UImT5+Wj2nE/eMI3FXQd8d/KNZU2c0xQz2TeS3ujbd6qlFfYjPE/PjYzjy5O
	 6/TFKw73iXUbibKQ4/0wdm38MP2pI4M6uxERtcqXbQJLGxCWjtYI45BscPtdxXvKYrDsX
	 /KameQPX8/2orf+XgPQhvQ+ozWxcrz1YKUBMdMImotPH/EDnf2OCWff1kIaZzaBnuTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617808;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=fGIJtYP0o8r4D2I9h9VIuTHbYwhXvMeFuIsT3HqUft8=;
	b=lGZ0/6p9xObTWP5IgWea7j9VT+xA/Nh9ejCQSW6mJqczT+INzXReWODkenVAqkZn6vbm
	 ggPlCIMBsQgCeZmY9kyuR3xjJMrj/fIrHZdYTTiAZXemmrrS49VivA37/iqTAy2rAiN3P
	 a9cb2QR83zBXXP7pl33fiT8izeFE6cV7Xi40JLNCozpAfMcSn7rrcIHzYA94wFtZ+UT9c
	 1ZzAETm3wqldcXrj2T3SjxlZxnnx5CVbhBzN9Gqzk4nOQ8SNljkrVy1/1dQSGjdT2Gj7M
	 FfaKsIj2pM6isfCKvSltHkO7zNPYviWflhb+pVLjpEeJAoicEXWbNvLXsbLoBVkMjTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X20dQ95f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461C9606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 04:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X20dQ95f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD3B01F00936;
	Mon,  7 Dec 2026 04:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617807;
	bh=fGIJtYP0o8r4D2I9h9VIuTHbYwhXvMeFuIsT3HqUft8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=X20dQ95fWzv8m9EiHNa3XPWdaBuwy0yh5Y2yZUD0H5jU9GxImwgkA6kAw644M+w2e
	 DyLvvgMYL2pBam5zJp0iwmv6m4Gl8l9pNM1qtPu8YA455hMehnPzs582fnW60SxyBo
	 rhQ/RwtLMNN1vJHrvxfcqkeMtxwpmkL+tdVIkXlPsMoKkdAjgStHpqoBbHg//pEKcp
	 kVzW8uP899hZx1xS6QX3JuXdtgjj+ETi9u16aRHRpjqD7baBv7KFCvM3kxYPAMZj5a
	 I9xOByfg6/VN9xFKWg0VjDIsBXldrisuF68QR3kqXsrQtppYFHbQtkLWe/ODcd32/c
	 XwOnuRpk+YYrA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3D5F3808236;
	Mon,  7 Dec 2026 04:30:07 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/3] gre: fix the headers that ipgre_header() and
 ip6gre_header() build
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179661780665.3387864.3117105867231255743.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 04:30:06 +0000
References: <cover.1795755931.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1795755931.git.kyuwoncho18@gmail.com>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com,
 lucien.xin@gmail.com, willemb@google.com, horms@kernel.org, xeb@mail.ru,
 netdev@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 14:56:14 +0900 you wrote:
> ipgre_header() and ip6gre_header() build the outer IP header and the
> GRE header for AF_PACKET SOCK_DGRAM sends on a GRE device with
> header_ops (remote any). Neither clears the optional GRE fields, so a
> packet socket bound to the device reads the key and the sequence number
> from uninitialized memory (patches 1 and 2, from Ido's review of v1).
> ip6gre_header() also returns 40 bytes too little, so the payload lands
> on the outer IPv6 header (patch 3, which is v1).
> 
> [...]

Here is the summary with links:
  - [net,v2,1/3] ip_gre: clear the optional GRE fields in ipgre_header()
    https://git.kernel.org/netdev/net/c/480e4c7108fb
  - [net,v2,2/3] ip6_gre: clear the optional GRE fields in ip6gre_header()
    https://git.kernel.org/netdev/net/c/aac2d3a2eb42
  - [net,v2,3/3] ip6_gre: return the full header length from ip6gre_header()
    https://git.kernel.org/netdev/net/c/52c4864252b0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


