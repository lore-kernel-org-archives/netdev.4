Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010640;
	b=xFVOWUEvhbtAZ08UqJgUqpo8VWItwjO1xOprvUTcNrxqOYOi5Wc8EhXkSZhPYeQ6r4mV
	 g6Sr18EECO3z8J/1eFhLj1WFn/webGt2vT86PmsrZeO2CfdYy/bz5byEvcdP2FDy3Fj6t
	 3l0ovReCGPxJRF8T/UX+hfw+X9k1NdKTDA825YIv8/d40F7BohAaWaqrwyRdpatMykWMX
	 mGoZXV6JdOsGOU9X/EYS0+bjzrH+8RfjGNGKNTb4Uqf3R5cQbpyMytQ7ERyU/LxkrX+rc
	 xIOXPNcKc9M8ErS1whQ3v8NgSF33Kp+bO3eNEV+cROpOCD8rVc2V4R0y9oJVc/abBvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010640;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Ln6wEP3HwIqg+UZNdCgwR+CgHcDSJVUBoxZ21xgReSY=;
	b=3D2qLebrjThszUu/SLC/gBf27jIztZfOEYlxJi16frd68aeOAREXQFBccOGiUY6J8XCF
	 Px0mSh5iGhUXWw+J1dnPy7oXyQp5H0aI13q/lf3HZwB1pyKnKs56VSLfHHSrAEOJj7PJr
	 XhkM7fxtqEjE80yMlK49GVlHDy6rGIs+yT2JVhdWRrdNsHUaKZyQbi6r9IJIWLzr4/pjq
	 aPxWjUWPIW6Mgb3/nsPLdm6YYgvzfrX+cbbkvQ73eSmO5Ha60CaD/5tXMn1/Zq1UJb5TD
	 6/l/XN8Fh+V0/WNq/SSFehlVzGoVH/wVLNXrXYPK1YutilUY0T6qu50oKHs2SMyczBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oL0S12Qw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7DB606A69D
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oL0S12Qw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9E661F00930;
	Mon, 30 Nov 2026 03:50:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010639;
	bh=Ln6wEP3HwIqg+UZNdCgwR+CgHcDSJVUBoxZ21xgReSY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=oL0S12QwkvPsyV/zIvSL0PQcRRYtNbVD3vKvk/tuNDtYQknBZ2Od4pmXcgLn1ZrSe
	 lZBVE+0gz7YD+bGIiusEOTeAb5z+gJpu+SuesKN0AuYe9H36y8p8ayZqcCeHYjgJ2J
	 AeNjbwZCl+W2zP8EpSDDCEboVny9QZpCd2iI1igjSfkrW+uc+phkbm3dBVG0R7zDu0
	 PngZTP/1k4DQM2SEAp4MiDRC0JGN4DNCEqKtKut5x9bOBDqcneLh40YqVzZlz51Yph
	 HqWoWWZNZ/pfeQOTVJ0Hr3NTwSJWk9OydL/xBydf0ZcoVeI9TuF8jZuvcUwEp8ccuJ
	 vrpLnF8iWKO7A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE737392EA7F;
	Mon, 30 Nov 2026 03:50:39 +0000 (UTC)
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
Subject: Re: [PATCH net-next] ipv6: Do not keep loopback addresses when MTU is
 below minimum
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179601063824.3033121.5877541594072346317.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 03:50:38 +0000
References: <20261125111709.126901-1-idosch@nvidia.com>
In-Reply-To: <20261125111709.126901-1-idosch@nvidia.com>
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, edumazet@kernel.org, dsahern@kernel.org, horms@kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 13:17:09 +0200 you wrote:
> When the MTU of a device drops below the minimum IPv6 MTU (1280),
> addrconf_ifdown() is called to stop IPv6 on the device. For all devices
> other than loopback, the IPv6 configuration is destroyed together with
> all the addresses. For the loopback device, the configuration is
> retained and so are permanent addresses if keep_addr_on_down is set, but
> their host routes are deleted.
> 
> [...]

Here is the summary with links:
  - [net-next] ipv6: Do not keep loopback addresses when MTU is below minimum
    https://git.kernel.org/netdev/net-next/c/3ad439ed7011

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


