Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309608;
	b=cVAmCzOCgy05TLzWu8GrDvJMYj4lS0ddL1OGmzs0F2i6cb75Sxs/BlB0JNc0s5b7MWDf
	 0PifnMyT8K4y/URsKAaivI7b6VcnoJ3sVJ1UshXGPxoIlZksv2HFM34bx30fX2sXZc9hj
	 PK/oQ5WoBubvzW4pJobkJDDxvCBYoDPR/VxfwJ/3Kcs9rpHwchODiiVra8yDfqYkL7Na8
	 DXCuriAtw36lKzAAJSdBxlcU+3a94LVnsJDOTX6hCd7KQqJLihn8Xzh0NcQg5yYPYnfRi
	 rTL5Y75GlfpOC0pOe6wlHrhp3iiX87XS9As1uHBBCdhqzxf51l7WQdd/quIrt0q4xUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309608;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=0RdavR+7gBuSLRemtJNDCG83FoH3bGRJCDSeUwxaHUY=;
	b=Jn7LD5ghiHQkUwpiFJm5DrCZSRdHA6i9izFnT4SAtbM33DDSG26dd7RxpXEMwo+p7CMC
	 g1lQrkEmk/8xyzGnECsTW5srdhqw0/prHjjv0IWinw4myQ3KEDgkGPKPHhz3cLdB1eN/f
	 wXl/5z0g0/3sNGaesDtuFeTj89scd47zh0TE3TEctpTX6EYFCMKeUaHjCQE49y2mu6iSc
	 ELs/TinZKSWWT1hjYJgH4e55zHYB7CEBi2XiYPRSi6fUsXRLvJ2Yc3ck+uLMtS1lmbxUh
	 xcCBvVcZ4bJsQZ5gMOqrQessEYjiwBnWvPvL/xsMBJosGocytccRovKQp1xwS9eQoQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6xu9S0N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1842606A337
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 04:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6xu9S0N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25C431F01564;
	Tue, 15 Dec 2026 04:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797309608;
	bh=0RdavR+7gBuSLRemtJNDCG83FoH3bGRJCDSeUwxaHUY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=k6xu9S0NbWfeDX5MBV9KwDxS1ccrmViuOTLY6DrTzqS5Wz4dCDJtDV55Wvcw+UHJW
	 Ox192oxBguP5xza3zgd1oi89R5b6OPOKUJIzKViZmW1bvH4pi6LS3FGz47qmtcoyrM
	 4PlXUV4Yu1X1VK4BaOCg8A6UH0upH3uHFo51NDempIzZMm9U/+WoLv6mmIzdDWDXvd
	 HuToa5bp9i8Hi5SaPLcSyL0d9903ZKYXuB6aeUq88KZbMWLcLVtVNtenuPxmiR/I6u
	 29ZHcP6XSxSY8rnYJVa/69r4rEcgbFVONkCcGk0ps9dsNN7pnVyz2d/ZJ3zChYWwxd
	 353FEvKDF2x4g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA593805CF3;
	Tue, 15 Dec 2026 04:40:08 +0000 (UTC)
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
Subject: Re: [PATCH net] tcp: roccet: reject bic_scale values that overflow
 cube_rtt_scale
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179730960664.3860734.5542908267216845540.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 04:40:06 +0000
References: <20261209023559.39919-1-xiaolinkui@126.com>
In-Reply-To: <20261209023559.39919-1-xiaolinkui@126.com>
To: Linkui Xiao <xiaolinkui@126.com>
Cc: edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com,
 netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, t.fuechsel@gmx.de,
 lukas.prause@ikt.uni-hannover.de, xiaolinkui@kylinos.cn

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  9 Dec 2026 10:35:59 +0800 you wrote:
> From: Linkui Xiao <xiaolinkui@kylinos.cn>
> 
> param_precompute() computes the scaling factor for a 100ms RTT as
> 
> 	cube_rtt_scale = (bic_scale * 10);
> 
> bic_scale is an int module parameter, so the multiplication is done in
> signed int arithmetic. For bic_scale > INT_MAX / 10 (214748364) the
> product overflows, which is undefined behaviour; in practice it wraps
> and cube_rtt_scale gets a bogus value. For example bic_scale=2000000000
> produces cube_rtt_scale=2820130816 instead of 20000000000, and
> bictcp_update() then computes the cubic curve from a wrong scale:
> 
> [...]

Here is the summary with links:
  - [net] tcp: roccet: reject bic_scale values that overflow cube_rtt_scale
    https://git.kernel.org/netdev/net/c/22a5b61129a3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


