Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631813;
	b=mv6XFdwgBM3RCrGONTRcadmsRUgZzPvsfkOBzjLKF24LuXHSZnHpFpC2xdA6ljzodx2i
	 0gi9uegRqbKwU09x1+mZ5z9hAgO8uMkwR2s8Fp6UPyu3MEqcHVsxRtAz0OzD/adGm7Pyt
	 vPdTNA9QB7RUE/63EcspONK1+k9fX7BRlHZRvNXZC1GMh5SArDqPKYRDvVNU+KjGhqkqY
	 FvLybZ+3Y4XUiKaJTKcs6JmdvLOtHMgdSCvut4oHJhSd2HQV0A+j/8Ot3hgreKe0O8r4J
	 YtQVDxjUk/U6GIvK8OGiN43uzhf4suB3Zoe52IU334295rW2nvBnJ/NW32Fil9UjWRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631813;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=R2r0DGSyPYlhYHAumrLKZo2FoTuJwMB6uPvTHOOLiF4=;
	b=z6zXuST3tLYPwoeKbgGbCltQhd1x8dKIJfclgl7Rz2cVt7nsSkzPntSqtFVJfedL6Y6g
	 Rp5x1IQX7riP9SvfWgKyyTd2ExDGRgVuWyoKyl5ReIATJMRYOkB2QjfsmEtLppTxjSQSp
	 hu03GjN/jvcxHRjXIzcx/SeKZ0mNTdLgTWUMXdnE8m+2wwwEQtb3rkJl3JjUd5BmdOmb/
	 lT0OAVfmyrsbJ/D/ewwg/WVGNuioCwXvdsQbhkWzXpJSXbaPUbgHVT+AFIXUy37fVAeIU
	 g3O35xqwp36JiI3hu8RrjAeV2E1IRzc684+7T7jpHAHOKX+EFKdok87fElFDHkXLXuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g77Oijo0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3BE606A33B
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 22:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g77Oijo0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B76B31F000DC;
	Fri, 18 Dec 2026 22:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797631812;
	bh=R2r0DGSyPYlhYHAumrLKZo2FoTuJwMB6uPvTHOOLiF4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=g77Oijo0O+Ev07P9Oh88CvMkIY7U6tJYKHzjW9ALz8tV8W+1GO/HGFQre9/6Rfai8
	 jlUDJYzh4VdSwY0edpCANrHqwVbZFZhUAiFISw9Ld0JcvA9JZsvfu49J/G/MjCCbDd
	 dqa4XyNiniz9rcERXyl3vVEMYykDv3v7IMJblRz1ahqjwYf+82Q4Kc3D3d7w6PBJix
	 Q1VRpSshgrMC5LK87Gjtad2gVec2qoukCThdDIeaVm6FcJZOX13yoJFHXfArbbHGJ6
	 MoTw/ziYfXx5Z6tB+c0h/5+QoTUS84vlUg2jTqV8FrVemaKtKgYa72c9XUWMlB87nk
	 U5HFv1x2rSV2A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACAFC392ED5A;
	Fri, 18 Dec 2026 22:10:12 +0000 (UTC)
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
Subject: Re: [PATCH net-next] MAINTAINERS: Add dcbnl.h to NETWORKING [GENERAL]
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763181125.1981821.14693496699237499882.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 22:10:11 +0000
References: <20261214-dcbnl-maint-v1-1-e70c2cf241af@kernel.org>
In-Reply-To: <20261214-dcbnl-maint-v1-1-e70c2cf241af@kernel.org>
To: Simon Horman <horms@kernel.org>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 14 Dec 2026 14:39:53 +0000 you wrote:
> This is part of an ongoing effort to assign a section in MAINTAINERS to
> header files related to Networking. In this case dcbnl.h
> 
> Signed-off-by: Simon Horman <horms@kernel.org>
> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)

Here is the summary with links:
  - [net-next] MAINTAINERS: Add dcbnl.h to NETWORKING [GENERAL]
    https://git.kernel.org/netdev/net/c/ff2ed59dee5a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


