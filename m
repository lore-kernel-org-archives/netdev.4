Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298211;
	b=QT0fpOyMd0mmzVwcnyOcxrHTxyCW0JT7A1f4rFMH7nk/Qh2uv2a8BpVG7yej92ur1dKV
	 PmhAELbm0kke31ws8nE6RBDaSEqL8i8Pci89GcGdxSbzyzMvrPVxmXYKgs4JGvmxjnqPV
	 ZWBkySqL3Vm4rjWjcmQc1tcENkdN75d6uqdtNktHDPN/2YPSYw+EJYWy2d/31u2NK3Z/x
	 tfezo7ew1UDHTXQRfKKyXgryACZw7wDKtvAG1FyEguE1Jsh605IX2ARdf+k29XLRclBGD
	 5i5FIBAxbKB56wYZn/BK4l0AQkSppahy8k060Jt1tSJDMlLVIMBk76AnEKDgLvNH63g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298211;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=vSR0yoJp3YGKp4CmIrb/8pd6GMGGVPHeFnfvpYc9ADs=;
	b=dFt0Q8zeN7wh9mL2CFsu/EucvKinFAs0Ftpa2Pg3ZLIqmMLmsXhrXzRQY+DCzazBncQJ
	 mKBxUpwj7a8SWZh1O6ZoVeLkHXkGDDAMJEkk3mQ+oL7exlexg599W3Gz0Ts7zaWNNUAki
	 VtAAQQX5Lr8QjkycMNcELcgo/W/cib8aVTuhQaWbc6gio0MAJJ1mrccTf33ze9W+LsTvk
	 +iqWL4K3M4EbNiu+dDmYk/HxrmIsNffaFlu0g75z2BXn3/kze3d4SdDilfvMd96MXO/Ya
	 1c7u5J/MQx/kEcviayymKmaRLIYQgu+oJwFshZihDCfansFLPQUQKVSTArCZb3TQV6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdpD0GJu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C20F606A326
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 01:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdpD0GJu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC4741F00936;
	Tue, 15 Dec 2026 01:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797298210;
	bh=vSR0yoJp3YGKp4CmIrb/8pd6GMGGVPHeFnfvpYc9ADs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UdpD0GJuSbrGmdEAoV/oVIBEbZDSgNhieGn3zl8rh96UK+Eh9r09zr37rsGW11J5d
	 6XT5p5TwWpiv2NuO5gRwtyooEAR2pRA0Fsi9+RxH/jgZn0hv4GQgdaWiZID8t2La2E
	 J3Q+yHZe7S8GGdwAsVU11X5hlxQMTqu35otPRXNfjR4WEoWqmtZ8tTmM3AAUN8d6aM
	 K+P3UqOMbU5NGHoF3Qz4gF10d85IoPfd1IZZaAR+MvAiXSEYi31f8E98TKVdL86n4j
	 p0048MdXhPwfssbmE89vjMIF6h5rMCuZXWjWQRrRuLYeXukZCrVygiYsqHyl+VMEJz
	 0P3YX+yTRurDQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C3E3805DAD;
	Tue, 15 Dec 2026 01:30:10 +0000 (UTC)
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
Subject: Re: [PATCH net] ipv6: ioam6: skip inline insertion when the payload
 would
 not fit
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179729820949.3783616.3768408408373954559.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 01:30:09 +0000
References: <20261209020744.3733546-1-sashal@kernel.org>
In-Reply-To: <20261209020744.3733546-1-sashal@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: justin.iurman@gmail.com, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, alice.kernel@fastmail.im

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  8 Dec 2026 21:07:43 -0500 you wrote:
> Since commit 741d069aa488 ("net/ipv6: Drop HBH for BIG TCP on TX side")
> and commit 81be30c1f5f2 ("net/ipv6: Drop HBH for BIG TCP on RX side"),
> BIG TCP packets no longer start with a Hop-by-Hop header. ioam6_output()
> used to skip them in inline mode because of that header. Now it inserts
> the IOAM option into them, and ioam6_do_inline() stores
> skb->len - sizeof(struct ipv6hdr) in the 16-bit payload_len, which wraps
> for anything over 64K.
> 
> [...]

Here is the summary with links:
  - [net] ipv6: ioam6: skip inline insertion when the payload would not fit
    https://git.kernel.org/netdev/net/c/d473c03dba77

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


