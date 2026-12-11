Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008407;
	b=E1li2bHPZL0HaWdU9AE6TBiboAgI+3pqxl5DE/kbwnIERriVqtxmMZhte7mdpReWKQvS
	 YHqk42gUEpo0OoDORGfKMNB64h0pJHuREbFQQiWZe/YH5V7ReGddNaxy2D4KLUTQR7u4k
	 IQk/enuQ3Bb7bALvErkuFisRIaCcn4WclNcv3xaILRseV09aDPyW2IJcHZ9STmT+VFOc7
	 tgCD4j7obrP3o3V23r2vokRup7X9TgHT+5LQq8IboUHjvihGSuTdr/FUomKhtMl4RzzPH
	 9lJXhONiezHrr4VrRS3/PXCw6KXfBWS5CBThYtueL8vIVlNOHp1AhpDyZsvycT/j8Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=pz3DMKdJAPGNIMt20+RLl/DLZRA54fWHhMsuVU8BdgU=;
	b=D+T2eRhlmgxKrL1U0/Y+ftgxspq3I+JomLRhhO96qDWCN8cAcg3S/OHDVGqvIh3z004M
	 iKggTCsJTQHf01pj13kS+LFhFPK8zS1SA/7cx4BYe0o7c+89rYpFaABgD4KYoptBZEfr1
	 Ro1u/v0LrYWt6l51lmaOsmgU3Lcn/qd/cLeNmiWrosKXZ5cWWWj1/VDRikJpj10TEzE38
	 rC7QVryu/11p3yZgHtUsZny1zyNmoeDyUaMwiiqDp9OBNcA8+jsX10eD8H0A+Mmy0REZg
	 1Cfc2+0ut7HsUY6U8BoZhx0uz13cZ9I6XYTFZw2G7daS5bnPgtg/Q7rjUDpCxJ6OoGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZX+ww4e4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEFC606A327
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZX+ww4e4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA4EB1F01562;
	Fri, 11 Dec 2026 17:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008406;
	bh=pz3DMKdJAPGNIMt20+RLl/DLZRA54fWHhMsuVU8BdgU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZX+ww4e4Xfk0P/AbpakleWjYp9TyHTo3bQ5NuK24IXTq4rDbKuvgNLHsQDKjoaxpH
	 3FXb3Biyo6O9JQxq/WnzrwgVZoeIZ/rR2SdAjoe9HWD+B0zsDO5P5Wo861mRVfNs2q
	 +gOhdz/7eBBdjbi0QfVzphMxl2X3B3nZGUEHQalZAzzAJXUG7wVe8M/Z8dDyZgowLV
	 PKPsyQo1i4gxUBrNDv/A1WskzkrjxFmCCz7tzMrp+IDmjuzs5gN1bVMz92M2Vde+ti
	 9UWy2hHqd9+DcJ6p8+JbCu45F8VDpdQZLDeDHLkYpE0ddBtNO6+/UngsbM3h6g88iW
	 lJeg4uXBq6o6w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AE4391B06D;
	Fri, 11 Dec 2026 17:00:06 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/2] macvlan,
 macsec: fix double free of conntrack extensions by clones
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179700840539.813869.3787247674649564501.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 17:00:05 +0000
References: <20261204152345.9806-1-juanagusnicco@gmail.com>
In-Reply-To: <20261204152345.9806-1-juanagusnicco@gmail.com>
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Cc: sd@queasysnail.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, kyuwon.cho@skku.edu, cratiu@nvidia.com,
 haseebulhaq55@gmail.com, michael-dev@fami-braun.de,
 hannes@stressinduktion.org, mstarovo@pm.me, irusskikh@marvell.com

Hello:

This series was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Fri,  4 Dec 2026 10:23:43 -0500 you wrote:
> macvlan in source mode and macsec both have a double free of a
> conntrack extension area. Each hands its own device a clone of a
> received frame that keeps the original's conntrack entry, which is
> still unconfirmed if tc act_ct attached it at the lower device's
> ingress, or if the lower device is a bridge and conntrack ran on the
> bridge for a frame to the host. When the clone and the original reach
> nftables on different CPUs, both reallocate that entry's extension area
> and the old area is freed twice.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/2] macvlan: drop the conntrack entry of source-mode clones to fix a double free
    https://git.kernel.org/netdev/net/c/3b06e1686f15
  - [net,v2,2/2] macsec: drop the conntrack entry of delivered clones to fix a double free
    https://git.kernel.org/netdev/net/c/81da8512a8c6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


