Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969805;
	b=cs6C+9JYEaTW+HjQirH2YeryYP68cL3nNJEKKA21oLYYkwzRiG/1XW9MqUNe4qy6zUiX
	 CjTqk9zIR37PGOenA60z+Ee12pH/WBlf1ACqPl47EYdz4l2IoZ2FgcUqwCKlN7l2yzb6G
	 MmRq72orr/a0TSaIOtoGhmc08SosWgNbDteIIR9QVWQbjCko8hqPc9Vbep9SD2gbThsEB
	 suTHdsNpJQgkmEOqG7XuNQUr31n0OXwiChblM0knIOH0h8tj+1Y1hf4e3IAqPMuEmCguW
	 3miwmtVmUOZfaFo60ovNPxTAUHstNyeXsuld2UIlcsIk3AiljkvRLhObe+DbVep54bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969805;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=4WgAM58XkDiRoxVfCYiu20QjvzsRfUwQOOLgEUMU4LM=;
	b=LTyrA8aeyV+ILMtVzGbVdqRb+NjctkLHqADbz7ACuWIpBdH37TQB0cHeEyZAWGAfgZeU
	 PlT9wbuZ/ylHhfzV7Vb6m3N2syX4CsQXTX6aXVNncmT5S7sAZCpsSG+tBTUGb103rPxpP
	 vxqljv2h+e4L3DiGkkPINkvANG/OBvYvE+tlIqieGdX0uzVuULmRCiBIWh8LnsFJeZcfQ
	 bU6DAEN6Nh9JIftzYJLGaSwS/ucmOXdlBux/Lno3jFFAuB+V/szexd8R9e7c2H+21wUgX
	 P/bfl4DCjGRl8MSg4Ejih+/Uwn9/H0541wUtAkQerzGtLJXFqFrP1LMip5qdAaNGK6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDxHSFut;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B789606A330
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 16:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDxHSFut
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DCBA1F000C1;
	Sun, 29 Nov 2026 16:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795969805;
	bh=4WgAM58XkDiRoxVfCYiu20QjvzsRfUwQOOLgEUMU4LM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=nDxHSFut/e03I8qdOUrUl29dBdUgUZiRNqa3k1cpVzMC31s99REElX4SVH/+hIo1Q
	 X19XWnF+fIcVIaQsLDba1+yvYEqaKpd5Yh5p2JyUYFSxIVhTXnr4CBEbZSmD1cxm87
	 hZLyDGWIqj9LdArlarsapE5NO6AGxJpp0bD4lYCWwH7xYaFhNrSKWqcQdzu4yOzRV2
	 yHWj+p4B5mtGVPoAZHbKj/KSj8+kval1meByjtllRizWhginhYuHmLhBPiJf4HyieN
	 StNbUj+NdJoZp1iqjs6exjPaYPPnkVVYgoy6HiX1vo5XDxuMoiloSWju09oaxJM4F2
	 LRSixDvoY//GQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3478D392B1FD;
	Sun, 29 Nov 2026 16:30:05 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net: bcmgenet: reject undersized RX
 classification rule buffers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179596980401.2352772.3120039474031960358.git-patchwork-notify@kernel.org>
Date: Sun, 29 Nov 2026 16:30:04 +0000
References: <20261122091748.18292-1-ralerrdirsardx@gmail.com>
In-Reply-To: <20261122091748.18292-1-ralerrdirsardx@gmail.com>
To: Artemii Mashanov <ralerrdirsardx@gmail.com>
Cc: netdev@vger.kernel.org, opendmb@gmail.com, florian.fainelli@broadcom.com,
 nb@tipi-net.de, bcm-kernel-feedback-list@broadcom.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 22 Nov 2026 11:22:22 +0300 you wrote:
> The rule list can grow between ETHTOOL_GRXCLSRLCNT and
> ETHTOOL_GRXCLSRLALL. If the supplied array is too small,
> bcmgenet_get_rxnfc() currently reports success with only the rule
> locations that fit.
> 
> Return -EMSGSIZE when another location cannot fit so callers can
> detect an incomplete dump. On success, continue reporting the number
> of locations copied.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: bcmgenet: reject undersized RX classification rule buffers
    https://git.kernel.org/netdev/net-next/c/20f01aee2184

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


