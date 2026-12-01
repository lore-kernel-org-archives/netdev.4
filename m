Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134805;
	b=3mrbn7YVWIYCL+XWyS3yc6k9qVAym2ysRGD0b57YkYRr3PTdPg/AYzFJ79LSq/f1Rycu
	 g4iqqYFK+C6NyEVI2AZk81u25aGd09/XOeM70rkXQM0DbZvdo8YD/W4kxR8XGWnUwe3Fi
	 288ic+9HuIjbtbGQUz07LjYSVR2X2GtcCYNOIo23lwhr3u/c87rdxidivNUiliN9Glmat
	 VrRem/7Vy5N5z9vHSR7tXl4ry7sv7/gFZhp2xM3Wf6Zy2ca1+y1IeNzkO8GOoKAXnlamz
	 dy2CNt49LARw0RPPZRRUCJt/XLvGh1cZa3p4243zB/vJdCsnvcYxNWavWakU9nTUsRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134805;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ni3YIU3xd9eAwssLtDzNa9dOhgrQwYI/OsgUdmiTzrg=;
	b=kFyglZx96YRBAWHKP6F99uQP9EgriadRuCv17R12vbfMvupn5Yw0w0IS17xxEwMijLQA
	 iIr6h05zAdvMJBp5/XZIqWnP9YgCDjHnQNtI1SA1ucB/r6mskjObg7fumqLE7JB9QY0CS
	 dHFU2LoTEkIBL84ojePPs8Zf40XqT67Ee/lasUoXNEzckw+s8zhR0JQPR3X7YfOL7WKff
	 SiI/PyrYTINtTzGT1v/WAnOUpOz7whk5ScxF77q78Ts4Kh4U4tyBecSZoe9es07X1vcrl
	 ElEsFhvVh1iranvVcmiAJ8KOw6a0d5Xg0U9wT/XUCeuar9ZRRXMRkUL+n7NJgalEpHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cT+6auEz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5CD606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 14:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cT+6auEz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F1B01F00925;
	Tue,  1 Dec 2026 14:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134805;
	bh=ni3YIU3xd9eAwssLtDzNa9dOhgrQwYI/OsgUdmiTzrg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cT+6auEzJTt7udSmnrLmNpivJAjU8diWqQgouWiud+GuPB/KPX9l/EpHfOfUm00n2
	 GFnKPNbbCMjPQ56hTjjarp3svZ2Z2WvGQgcd6kh28XgRyyc03nhhmbBbDJxw9TACum
	 eYP6NmeUqq5gnVMjyAmJDja7WO/nVTp0Bo/eM6l/CfOaGdwe5eUtujqyAy6GOIzAJf
	 LqlxkRGgTDZVzkrlrMwtVMSMknDerNexU979mQuVIJqtEThxu+M1uGpJRwd2ibHnMS
	 Q0pRVnhZLnipe8k1Yi56gkTBhTMdhdgc9FIlA9A/QnH/lHXNZQaC1VCSrOPqjdGKCl
	 fSFqBxLm3SLNA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 346C6380821E;
	Tue,  1 Dec 2026 14:20:05 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/2] net: hinic: Don't fail probe when firmware
 lacks
 rx-vlan-filter
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179613480400.306881.3496318216814937084.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 14:20:04 +0000
References: <20261124030946.1229396-1-ruanjinjie@huawei.com>
In-Reply-To: <20261124030946.1229396-1-ruanjinjie@huawei.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: cai.huoqing@linux.dev, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue, 24 Nov 2026 11:09:44 +0800 you wrote:
> Fix two hinic bugs, don't fail probe when firmware lacks rx-vlan-filter,
> and zero-initialise the VLAN filter request.
> 
> Changes in v2:
> - Zero-initialise the VLAN filter request.
> - Fix sashiko issues.
> - v1: https://lore.kernel.org/all/20261116021858.273519-1-ruanjinjie@huawei.com/
> 
> [...]

Here is the summary with links:
  - [net,v2,1/2] net: hinic: Don't fail probe when firmware lacks rx-vlan-filter
    https://git.kernel.org/netdev/net/c/c712df600d05
  - [net,v2,2/2] net: hinic: Zero-initialise the VLAN filter request
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


