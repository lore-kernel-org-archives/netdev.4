Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798911150;
	b=OBsTUX2i17WPTjoMnZZE2D3Jv8vSkHUPRyx8NEl1RK/W6bsjHWxTeThdQvZmXLFSsTB6
	 G2E1iqnl+94yv/nPa1XtnZ68nHPPbHEKBOJZmzZFhsDuzhEiN7EhX4XpB1CuvdUS1PfAc
	 s09wifqPHJD4YBBmIn91P413A4lyzsYhD1iJJCvS81JCo/tGF9/EHd6fuHh8E39ZAs+XW
	 yhn9bZ3qFCspt7Mua7mp5d8OqiAGbfUUfQbPwIKtgyMWef6lwKpqWluL3fPFc7JTMBC+K
	 VB2MI5yaMwk3S+CuLaMHY2Fv6+bnnsvWSxEcjqoTmfKsg0B7CASQ7Vrf3/PQK0KWExQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798911150;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6rumdHB4y/zuwNhGBB0t2FU/pjzovI5VFTu4gMqU3dg=;
	b=E64vKSHXv6J2QltAy6rrYFeIKMZ1BKFSSliouZ4fa/vr/LCNw2g7loiIVJ3iT1BTACDY
	 0AlVGRuUOaw7SMJ/to/xDH+nPwV8cAGPFvQWy1Q3gU7M5JpjwFDGDcBdh+kUkZ94Lmxe9
	 y2vpxL1mBgUhvKxLsnuz/0Dc4Qx+mPHs3SyDDPNMgF8p+XIazQMsjrDY4k6FuMEQJu9H2
	 sgdgSeN7q7gmmOJlUqC1zFU79sQjuhSM6f5oWFpfyGz4hw5b4Y+lok3p4asA21gOZtooC
	 5O8jbvkvDXBk2313uduHHRX5plGy2QBae9siD2q/60M0f7gAegRvaJigif+bvFLIYJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3iVsR6p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E52606A688
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 17:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3iVsR6p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43C471F000D4;
	Sat,  2 Jan 2027 17:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798911150;
	bh=6rumdHB4y/zuwNhGBB0t2FU/pjzovI5VFTu4gMqU3dg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=R3iVsR6pFJqAKNnc7nzYRKEhKfmE4tBk256BM5zMYnpJPEUI3GqyV79veelaB82Jr
	 I8CghVLWCAG8l1vFgWI4KUBGjN6JW0/mw4ciBXxDUYponu+AXHh8FZfTZcx/H4vY5l
	 sq0GML7toHEbc6JPnMQsg4P0v0Gxz107YuIpzs4y01VYt1FEgWQ+BkIVoc3ce1oarT
	 lG0xsL30kqS6rqmW1ubIDd5pXX9sPJ6CBhblm3OdruXzXQd3crCt5Da3HGX93uXAja
	 +kznwmd1XWG/fQvdoBL4zCqdwKzX2OR/TiwEXsJZA/Dy+OOkVWKkIeqkXvDCnJofys
	 lFIHzSI7J6DgA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CEB4391AFC3;
	Sat,  2 Jan 2027 17:32:30 +0000 (UTC)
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
Subject: Re: [PATCH iproute2] man: bridge: fix incorrect monitor argument in
 synopsis
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179891114877.821009.16218254781714879231.git-patchwork-notify@kernel.org>
Date: Sat, 02 Jan 2027 17:32:28 +0000
References: <20261231181403.251155-1-owenschillaci0324@gmail.com>
In-Reply-To: <20261231181403.251155-1-owenschillaci0324@gmail.com>
To: Owen Schillaci <owenschillaci0324@gmail.com>
Cc: netdev@vger.kernel.org, stephen@networkplumber.org, idosch@nvidia.com,
 razor@blackwall.org

Hello:

This patch was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Thu, 31 Dec 2026 12:14:03 -0600 you wrote:
> The bridge monitor synopsis has neigh as a supported argument,
> but the command parser accepts fdb instead.
> The detailed description correctly documents fdb.
> 
> Replace neigh with fdb in the synopsis to make it match the implementation.
> 
> Signed-off-by: Owen Schillaci <owenschillaci0324@gmail.com>
> 
> [...]

Here is the summary with links:
  - [iproute2] man: bridge: fix incorrect monitor argument in synopsis
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=f793d7c5194b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


