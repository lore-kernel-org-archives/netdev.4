Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579811;
	b=aSVmdYj8QuekmJVTJ4FKUdx5atF1sce160OS+kf6GVbXBBLwuk7IZSnPMfxDTR9Z5f60
	 0e8YuzWJom0SHb9UtAuVYJTjXqA4FWSDlSwn8XVo7MVbMx60+UbCL7IhLo7nFJaXGjDGM
	 u80Ck1OFg2pwdRUNJq6YVfb9jLXgouAnAC7QPRCElmdj0RIJQobdfJxwQw3QOC1aP782l
	 3YyTI5Eh1pRdCZZ4LbG4xCC3jHuuNOQuI/PgX7jq+XwAK2ptk0pphq2Kbob+8HQLqOtkc
	 USNhqii7/XA/rqArOCWffZ0GpxCpb3wuDcS0LSZ2ZLhBaN+mdTxkZaHVPOmbz6QducA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579811;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=SsHn3WMa0ReGgc2036YYBr9pHa6WJmihyopXqH34D50=;
	b=VwY7X5m9eduuuDZJXEauoA7LVFp/XTdI/mkZfkkBvpkI7DXdXyZ5XfWx/CbMYvvccnlK
	 sp8JVKTmMbf81qWuM4t6VS/aW32JbHRfTcKoy1cq/I24zkf8n4rnzt396Glxy6brqB0uW
	 3acsphMjXHAgofMZPh9rLk/+0UoklaHjjnOAVhV5KV4oCMQeV7Ub2nZDK9zGgPcF9CE1a
	 Wm4QY+2vd6cP6pzwEIXBCZza8JC0064L4mBZLXiJkppez/YZ/DEkE/l9TRV3tG6VkFNnk
	 XTHxUCdjLmK8aKQaKuf3qsLjO2eqnZj6uYPlcYCc8H1IX8+QzCu9dRW+89H+uM3ezrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MSP/WYRE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265E3606A6A4
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 21:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSP/WYRE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEBBA1F000D9;
	Tue, 29 Dec 2026 21:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798579810;
	bh=SsHn3WMa0ReGgc2036YYBr9pHa6WJmihyopXqH34D50=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MSP/WYREMCQoeShdkPVWXXgMy6sf6sB1p4OhfwqDSatQcQsZs8A5RMIOlOQ3UZR4I
	 c4ywCv40vNb+XdmkXcV1eLRm3DMRBNGKxtDdHjhVMDAVLurdbkibU4Z+byCFBapCA9
	 6ALW5JXzlhqaMKaRv79i+4wW3OhPVE1rMhH25v1WQPeUUcJmZDumyHlJ4VQcIk1o1o
	 GdiGJDrlmn6U9JFw+ELXXK8D9kiOeudkDvGuyk2IOApH5PQdoQrQAN9a1keEeUngIz
	 1QaFXE02z4DVWaQpfSXhnpA5jVf4yrWrigx98t/d1cLn28cjox9t0UfBuCxMgRSfCa
	 Z4Q7O7cLN+LMw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6C4A380820F;
	Tue, 29 Dec 2026 21:30:10 +0000 (UTC)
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
Subject: Re: [PATCH] ila: copy skbs before input locator translation
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179857980929.3068366.12827387298853683334.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 21:30:09 +0000
References: <20261218150455.250657-1-foresthhys@163.com>
In-Reply-To: <20261218150455.250657-1-foresthhys@163.com>
To: Forest Huang <foresthhys@163.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, tim.bird@sony.com,
 michael.bommarito@gmail.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 18 Dec 2026 23:04:55 +0800 you wrote:
> ila: copy skbs before input locator translation
> 
> ILA input translation changes the IPv6 destination locator and may
> also adjust transport checksum or identifier fields.  A receive
> skb may already have a queued AF_PACKET clone sharing those bytes,
> so translation can change the captured on-wire destination.
> 
> [...]

Here is the summary with links:
  - ila: copy skbs before input locator translation
    https://git.kernel.org/netdev/net/c/563ac32611f0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


