Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734412;
	b=Fmh56nOqOF1FPcRBrr77RhcIbqYlS5gpzOkxndOGA1keC+9aYVTaHvVLPdBP3QRbolCn
	 nRTo3cAXDA2r2Ylcbnh+voC09SZ0veVUHk6z+JhHvLmkpv9BHCKjbaqXW+iiCEF3LvjlE
	 oeeJlPWKWcGHMqNqwi5YyDhaFVPBzd+vG42lOttcaOPvgrWkbTCfw0zcV/1gT6W9tvfV9
	 o2Nn2WWh+WI69ktT7K0+eh7Y0H1Z4DiOyn/D6fkb0ol58I+6aW2qIipEpPWu5ckgJJQzC
	 5Y1RdfZBjLOap1OS6p1XIWdOO2FEfPYU77egCKHSI76sTD8/pQQ1CrvEVwTPxWMHnJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734412;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=93p9j9fDBIfyFoi2RZ4emgkvJDNNKImlJIHoTkLhIaM=;
	b=lql31UDPaFgPoBFD/0sDk6WBYYhVV7zdq23oxHPX3rpldrtg8FnfQlZZ9Ijp6c2BtA4b
	 VHEBb9vEB+YVs3LBEv0xRh7rkQ47XgPA1orz1WSif7/2Pp+sinZRGwWuk2UCe5I4M3PCX
	 vegdSlwxrhTu8HTnrCNSSXdepwuAYkr4OdK98borV1PIv7g+lR1XNpTbF/EKe+w/vo/0c
	 VfhXONc/50wGkoASRjI5sywpF8sxFJhYKXuixDeFyGjMGsZJsdTXWiSgfq4tQEkbPZPgE
	 m8yT8x2y1CZP1HFD60hwNM3TFsj80hmW9Ey15Cs/xdPFuubf75wboP4gCY68/QDU9tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MLNRtxF/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB87A606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 02:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLNRtxF/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B53171F000DA;
	Sun, 20 Dec 2026 02:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734412;
	bh=93p9j9fDBIfyFoi2RZ4emgkvJDNNKImlJIHoTkLhIaM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MLNRtxF/dG5xsMzwxlHp+Zp1/NbizYKfoTp+LwoUw8zHJJiyyqndN2KaNfWiUGKoG
	 2WYRVTg+JC5XRwxWHe9THi7+or0UIVMt0QXI+g7wM6ylqFIyw3lzxrY2CitjjH5iIn
	 Z7qSCfMN2udCZ1EYV7CqLRgPZv8Olk/tAuKK1gDMoxB0hnpKIzTCpgKoBwspNV1s+0
	 AHxVnUN+4T7s5pTc4L6s6nV/fp8S0yyQuePu3XBjZAsg1w+c0/zYC0V9VCgtFDDdma
	 7qDGO4ymvjoGK6if7h4Z0ZxR9lQ3uhUHZGW9Iqbui49T/VeZLiPD7MDrYNoc8+js/b
	 eWNQBAm1z6TSw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB8E39D5FE6;
	Sun, 20 Dec 2026 02:40:12 +0000 (UTC)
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
Subject: Re: [PATCH net-next v4] net: reject datagram connect while corked
 frames
 are pending
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179773441132.2583897.7738246177433291595.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 02:40:11 +0000
References: <20261216135209.24416-1-dmnk@google.com>
In-Reply-To: <20261216135209.24416-1-dmnk@google.com>
To: Dominik Maier <dmnk@google.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, kuniyu@google.com, horms@kernel.org,
 netdev@vger.kernel.org, dmnk+artist@google.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 16 Dec 2026 14:52:09 +0100 you wrote:
> Connecting a datagram socket while a corked packet is queued overwrites
> the queued packet's routing state in place.
> 
> Datagram connect and IPv6 route updates share the socket's cork flow
> union for route lookups. On a dual-stack socket with a corked IPv4
> packet, connecting to an IPv6 peer (or refreshing an obsolete IPv6
> route) overwrites the flow union. Flushing the cork then transmits with
> aliased address bytes as the source address, and vice versa.
> 
> [...]

Here is the summary with links:
  - [net-next,v4] net: reject datagram connect while corked frames are pending
    https://git.kernel.org/netdev/net-next/c/fa90f58c1875

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


