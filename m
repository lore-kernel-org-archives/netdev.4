Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782410;
	b=qoUMmpzFO7aA9E2OEMV7+VYc1Jh6hXvgCn6a1x+F/qL+zTxRmV0aUXGxow0EWEc8g70z
	 7N1Qd5MVDDnMqdrSlO7UOAbgCQeCt1aL71cD9+rrqMWdA5jFHO5lYV6U7taRtcEqQIsGo
	 g+5/kNFaI75l5+2Cq5S7axKhqCEVOOMXD7Qk0PbQFSmBObpk3YD/oawtKJPX36htsgCZF
	 8NY5p6FXDo5bMbnySoRxEGM130qKXROZgh6zvHn2oDxYoV5joLCobo1N/EYaKHzlVZ+zL
	 ce6n3NVVViYygXfxIAQs5lXkxaJhHeaMpwifBPi/51tL7RR9dtki0432NnylSeaj3LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782410;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=rydmdhIcbVuCaBCSpaZ9fI/gZ9URli6I2C+ecmX4Y2s=;
	b=OJUAgVyMnS+sN3lp7rv89LZxUUViHWAinyZD9AoyMgjiqMwJWNkYsnxy8gh3yFZHz9dc
	 /d5SseDEFdAdK6Z+XIsFCBWIpPwMc7nmwTWH4q6MFjlI4gapoiyTFgbJfi1y0yKnMzNv4
	 hig0lyyXv9iSoGSNiBvEqzYHyxRdM3OBFFe2/kCD/e+MRjlB31aJ07HdGjz3r89y9wYnM
	 Da/+1JpDkyIuGbOrl6WIT+9KNJNkMpNIZjrQ5wDTtamOiSxHEd4AEUPoaBAn5UR5MtrzE
	 tgDQbfvPyqr8c+Cl3JZqSNS+Q5IwtG3Aek5jPxv8/a7jlK7jqUh+gr1YViADII8P1zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEmsdkz+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F13C606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 16:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEmsdkz+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CD2F1F000DD;
	Sun, 20 Dec 2026 16:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782409;
	bh=rydmdhIcbVuCaBCSpaZ9fI/gZ9URli6I2C+ecmX4Y2s=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=aEmsdkz+P3CmuvO9xc4EQBAJSnLmnr/OOmmD5kLw4/b88U9hLObDJ5LOT4iSLLisu
	 6DaMwzmpTVBRuPmxoOBRSk/xtgAfJGCS6DxYgr+YrFvV5gtsFsY2WclOp6iuq7/yOK
	 lR5bsqj6qclPVNumdkt3TRhHEoL7H8Kp4kDYhvzexnmBqDQ9jhooTxdpFgSqjAv1c/
	 +Z8OiBwDdnwSel0F7bsRPTyWm46jysHtcmUx7sOHiI1i5birbkI+zhFDxF2f3Js0ao
	 lHo8KiaAL6nUQs8zP8WNe69lIDMaWdyrd0bub9OJnKMbbr6VxDLLUzzFHyfsrVzqoM
	 BK1+WhPCJxptQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FCBE3AA9433;
	Sun, 20 Dec 2026 16:00:09 +0000 (UTC)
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
Subject: Re: [PATCH net-next v8] ipmr: do not drop GSO packets that fit the
 MTU
 after segmentation
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179778240802.2840643.7182488776021926357.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 16:00:08 +0000
References: 
 <705ffcbcce062ca2ec3bdcdd5f12d2ddcaeaf137.1797582746.git.julius@bairaktaris.de>
In-Reply-To: 
 <705ffcbcce062ca2ec3bdcdd5f12d2ddcaeaf137.1797582746.git.julius@bairaktaris.de>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, dsahern@kernel.org,
 idosch@nvidia.com, willemb@google.com, willemdebruijn.kernel@gmail.com,
 kuniyu@google.com, sdf.kernel@gmail.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 10:52:32 +0100 you wrote:
> ipmr_prepare_xmit() drops a packet with DF set when skb->len exceeds the
> route MTU, without checking whether it is a GSO packet. A UDP multicast
> stream received with fraglist GRO or UDP GRO forwarding enabled is
> aggregated into GSO packets, and every aggregate is dropped with
> FragFails, while ip_forward() lets the same packets pass by checking
> skb_gso_validate_network_len(). Do the same for multicast routing. ip6mr
> has no such check and leaves GSO packets to ip6_output().
> 
> [...]

Here is the summary with links:
  - [net-next,v8] ipmr: do not drop GSO packets that fit the MTU after segmentation
    https://git.kernel.org/netdev/net-next/c/29640f5f0947

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


