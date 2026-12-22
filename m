Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797982208;
	b=31/t2qYCn/Kd8I5vlbQGIoJGb8+TEnqkcbfJ5Z0sCibFOTvM5y4ojKIZeXvpS/2hAvbv
	 Z4/5w8T8JSRfISLJpNfZRs0yt8xqKahd6aErI1V5rWRCFLS3RqSiEtaeu8i5Q7me17360
	 WQr79v9T6NLiR2PhIdEOHJ74bj6mMxOB6w5dq0UJAYeQfZnrW9E/j1U18Hwt4+/qoFxOK
	 lLvwScf8h/E1oktiyh6GBbxr+FcyMJyXvijfELcq+tkOL205xGrnW7vY177uP66J3yEq/
	 b74kMZmblGp3Hf5llotlMGQaXL6QslI1DzXztAWmRZNkWmY6TONwgdfli36FDjsu/Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982208;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=dG1zXzy237GCE12iAdiTp362Xea/q2+uQZhejLQxOLg=;
	b=5Un+o0BFFDw+4z9o3nCNeOglwq+lsak2TZyY1KuEp2hEUJ38is7OsmtPHM35iqmhAlAR
	 CBh8n2H86lVJmarNZYQLZIgIxe8mytmEdlDV4Lq2mR21rSBRjCC2m4Hc9qMHcI5B1Kq9o
	 T4gDtWxlNQmMXhpsVhujn61B5UiT6UbeML9uWAGHCK38m9FmysWsgpsQBUjHufngNkRMd
	 6X50DGAklymCyaT6twFQEnzOV5IHIg+IQuuA21OHG0x1uYX0mblvivoV+ma5N8APyZqaA
	 nCP8QJzkxO74t5ckVQ4Ehwvm/NX6CwBO9r7TmR1XoEpRNaImb17urS5xL9yo01f0oCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFtYqtYW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25547606A681
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFtYqtYW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F27941F000DB;
	Tue, 22 Dec 2026 23:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797982208;
	bh=dG1zXzy237GCE12iAdiTp362Xea/q2+uQZhejLQxOLg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MFtYqtYWgshaL/ao1hv1eFCmzqsd+Wpj9NqxjOoOiO3feSv1vQFsA82xgX/gWHOzj
	 QH2EdxmAFXJfabwhHDebqveXBOA/NSKN+jIE/axmqi3qphwADF1TmUGswVOdL2v0UA
	 WE/xFrbPWF8UzIrKvtz/YuDU0SWzCpuXTUi8qunNckUEFY7OUYkR16u6sYo6bTMcVV
	 ScenEnm1wceAIiW8dTUgb2qiJhohF+IHnivpWA90KsWCrBv6TEyOtE/SGfCuRMlN2u
	 lISGJ0l4KQuIF7QrsU6ZmarxAj9zTafVXU3BjscMn/dn0G/nnJWjpVncfuLzBIWcxE
	 BMRU6DRBg4eFQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9CE03808236;
	Tue, 22 Dec 2026 23:30:07 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] octeontx2-af: Fix leaks on partial NIX health
 reporter setup
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798220649.1343351.13974252607983124484.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 23:30:06 +0000
References: <20261217123753.3582626-1-202635561@mail.sdu.edu.cn>
In-Reply-To: <20261217123753.3582626-1-202635561@mail.sdu.edu.cn>
To: Guanxin Li <202635561@mail.sdu.edu.cn>
Cc: netdev@vger.kernel.org, horms@kernel.org, sgoutham@marvell.com,
 rkannoth@marvell.com, gakula@marvell.com, sbhatta@marvell.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, george.cherian@marvell.com,
 jerinj@marvell.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 20:37:53 +0800 you wrote:
> The NIX teardown path returns early if the RAS reporter is NULL. If
> event context allocation or creation of an earlier reporter fails,
> this leaks the container, any allocated event context, and any
> reporters already created.
> 
> Only return early when the container is missing. Run IRQ teardown
> and drain work when the last reporter and the workqueue are valid.
> On earlier failures, let the existing per-reporter checks and frees
> unwind the resources acquired so far.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] octeontx2-af: Fix leaks on partial NIX health reporter setup
    https://git.kernel.org/netdev/net/c/56bccb540a7b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


