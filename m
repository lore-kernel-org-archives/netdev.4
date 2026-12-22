Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975612;
	b=5Yn1s+6B70rvpXs+YvsCVh36JNicQ+QmAFcHweU5GUlqW/iHd9BwXqLoKBuufKgDNtAH
	 tE0yW5TieL48xFGfAbLtAEDRiBCDbFvzLVfZ5SrizB9z/mWFF9wIcyKEzGoRB4Cdus57Q
	 4HORFm8jH3lP8rBuRbVbin7c/MeJeIXgcX8flYVT12SxsPn1B76C9cs+8H3tpGTj9CEkz
	 UCWTZGAzbjjikxlSYVTh8zNuVbdGIIGpPrDLLbpuenP/qn1+qSvET6wpwjUmV7nActuyf
	 7jYPvPzMuq5d4q43HQjTrvd0dE0h2geOKORAcsrztFq8vEJhtfW/VPDINiCnskti6IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975612;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=xPCXXoczTHx4FV/w0iZbwwUWzp0pW/L1pBgNGpjCAj0=;
	b=A40zWTkmf/B/5NDASt+2nxl70LDm5Ov4X28d7Xz5PFfL/Wyp7le56gzT+Zo3wMkPjmK/
	 Q3nNqS90Ksra934Xka/n1lnlLj5ZxV9cxZ5Qx6yMbQ71klHgzzOZRvyBKws7QMcH44mWz
	 hg5ak3vJDIpe9XSwtJVPzaTNJd0lvrEDBaeLxbqEq/o8D5wM661xZemeNCCgueQ80IRGq
	 h3fJQiD0KsOaDm8BMDPoi4rql6VQUaDhLNE9PGGsETBF3yJ1O773Obm1+KzoI+SU8uAWe
	 Q+Brv53X4B8k9al1kmWAS595dgioO8X+pq30nROij0gJ8oGpSByP6X2rIyyg36cPN3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxzlMA1Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B9E606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxzlMA1Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 047E61F000DB;
	Tue, 22 Dec 2026 21:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797975612;
	bh=xPCXXoczTHx4FV/w0iZbwwUWzp0pW/L1pBgNGpjCAj0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QxzlMA1QQ0q0qon01/wKYnBT1R9miKIGoLRMngDudWEl5uDUTB2Y6T0JPZ4FUWJuR
	 NqI/bQJz7Tz5/vB80qlsSr2VTcftewcipkw/HtKXs7d8xgHbW5a2Onq7690MQzHTnd
	 rJoGrfCxWbo/MWnFuj0abEzhruqr5x/DjtQz076Y4ibtEeRoR9k4MQZsFUsPO0VjZA
	 o3R1jz9AJPi9Wc+p2vOLkJaM619/WWvUmxaoMAjT4JZszhjavF9JkMtnd/DrcCGq0m
	 4wo07L8iuoDEWY6+AZ2DyGkM3exFB7k+N4bWkuRj0G1JdkAKE4J5rXSjUZy/dTo0tf
	 sydRgV3blceig==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D4B3808236;
	Tue, 22 Dec 2026 21:40:11 +0000 (UTC)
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
Subject: Re: [PATCH net] net: dsa: qca8k: do not keep a stale PVID as port
 default VID
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797561049.1300017.2831960985192737670.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 21:40:10 +0000
References: <20261213-kbug-l1965-v1-1-7fe3b3884257@gmail.com>
In-Reply-To: <20261213-kbug-l1965-v1-1-7fe3b3884257@gmail.com>
To: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Cc: ansuelsmth@gmail.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 f.fainelli@gmail.com, noodles@earth.li, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun, 13 Dec 2026 13:06:33 +0700 you wrote:
> From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
> 
> qca8k_port_vlan_add() programs the port default VID only when the VLAN
> has BRIDGE_VLAN_INFO_PVID, and nothing ever clears it. When the PVID
> VLAN of a port is added again without that flag, the port keeps it as
> default VID, so with VLAN filtering enabled untagged frames are still
> accepted into that VLAN.
> 
> [...]

Here is the summary with links:
  - [net] net: dsa: qca8k: do not keep a stale PVID as port default VID
    https://git.kernel.org/netdev/net/c/2397285c1fc7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


