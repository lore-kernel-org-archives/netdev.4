Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869818;
	b=WAjSCMkE0CBWO5woxMWtdIfV8oPMmMtEiKNk0RiWHVzrdSn/NxmRE88WTw1oRFVH0jSq
	 Be1tV4hIqN6ZCIZhIMjJ9Pb5UaxbxppYYsz9cBUGu+4V01shljYeM43qUmZT4EwWiwp+5
	 0s6P1W9SH69c3KG6X0HOg0fUwvuCFj6WEMZuaZMxrI18oTt8M6PGrXhBGz4V69X1ofgfc
	 fondmu+ZVl8dvqaet6RVk/fFufMCE+rObg+FRus+UAwtq856jKdPJ5i+McHdgP0mimFbu
	 pEI6EYgQlAsTteOM1Rd87btTNNYBURoXNdMm2/jJ1Edn2sQBls7x56AmMXUf/251Ejg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869818;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Odt8Iw7ZdshFjmWuEEqMr0DcLgTTKmrCCzaa3PEpvgc=;
	b=SIkj7Ztjpsw7pga6asq253zYzCI3LKzpRTZgOOXR1l65Mq9O/NA7vgtlv4OKrZagNzpv
	 kgSHObHw49qz7Kf3i9g+r1hbl3h/ZjMxGJ5TP6C+esHeCk4Sihl4TcQuDKUcMElo5h7Bw
	 o/0t8gMeLRyRbCrWVuWo6JEqlczerYUfd8s0qMWvOkVg3Rv1BzcIp2QzWEy09+pRbEi4D
	 syIxHTR899/wMAzEmnKREl6dyjbnf5w6+ChnAdWvQUpi4GinVvvSREHdwr+eySqHK9bsq
	 vVsn5qCHyLv89SxHdpXrTW+GWDApFAJu0UlkbBwmYhCvgAzbZzFnSa2khKzRPYxAc2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WGpovmWM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3DC606A33E;
	Thu, 10 Dec 2026 02:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WGpovmWM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 266F81F0092B;
	Thu, 10 Dec 2026 02:30:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869818;
	bh=Odt8Iw7ZdshFjmWuEEqMr0DcLgTTKmrCCzaa3PEpvgc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=WGpovmWMRQQ8+g2Tc1dRZbA7/sZnEA88eHzIDYEZ+p1gD74e8rtw07dll2V81ip7l
	 UBlRmVRNKh2tFEm9rTVSukpvy8WD1Kua+01iG0KY2nkRsZMX7LrTxsRl+53//mp8lA
	 UhXjakPgU+j7BY7XD5vYkdD6Hgi3SOylisMdhYWCNuvBcA/z6nDQjNmt3SGyWEr88W
	 R9aem/TnVLci0u/JBjzhD6FXM/ANn73Wz0ntjjtVUdSVW3qKrykuXpJ+Q/2JIjrjtJ
	 ZqYuEaoqz5n/hDw3mn3QDX7srbUYxDyV9FBd+azyY/iehMrr1EkfG+R6I5Wz6kKx9w
	 Rttoa3od9ptwg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9E3380AA5D;
	Thu, 10 Dec 2026 02:30:18 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/3] dpll: zl3073x: add device reset via
 devlink
 reload
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686981664.2773679.531659935377962900.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:30:16 +0000
References: <20261205083900.595822-1-ivecera@redhat.com>
In-Reply-To: <20261205083900.595822-1-ivecera@redhat.com>
To: Ivan Vecera <ivecera@redhat.com>
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, min.li@microchip.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, linux-doc@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat,  5 Dec 2026 09:38:57 +0100 you wrote:
> The ZL3073x chips can reboot the firmware and reload the whole
> configuration from flash. This series exposes this full device reset
> through the devlink 'fw_activate' reload action. As the reset affects
> the whole chip, devlink is used rather than the per-DPLL netlink
> interface.
> 
> Patch 1 factors the HW register sequence used by
> zl3073x_flash_mode_leave() to reset the device CPU into a reusable
> helper. Patch 2 makes the driver track whether its cached device state
> is valid, so that the state is fetched again after a reset. Patch 3
> adds the 'fw_activate' reload action and documents the supported
> reload actions.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/3] dpll: zl3073x: factor device CPU reset into a helper
    https://git.kernel.org/netdev/net-next/c/4e468eac76b1
  - [net-next,v2,2/3] dpll: zl3073x: track whether the cached device state is valid
    https://git.kernel.org/netdev/net-next/c/15bc837a2028
  - [net-next,v2,3/3] dpll: zl3073x: add device reset via devlink reload
    https://git.kernel.org/netdev/net-next/c/36192e4200dc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


