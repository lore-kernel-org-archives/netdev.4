Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008408;
	b=4OUF6L2RnpmotK4Jw6pXiWAgWtkmuMMTY3//FvrtpEhEEgtYHDe9kQOjgbtBP238Ii7H
	 hz29MYgQu907zfpIXTPMs/Kxes7sYta6cCAJOWsj/UXTIxYZuTpKOES9MvmuGOUZsvt1I
	 yUQJR0QF8EOChZRuGXrwIG8MeHNHZeWW++D6SejpBDMWK9GBa6H9NPA/KS6sXa/pmq7TI
	 r/ead1qy8Ts4agjcXVKOACy2EjNoEhuG0yjXvBzOlsyngzkbIM87HnjfnsvX+rOiwd0gD
	 rpPUb1wAEEKX21hL5p3rAw0+h98HKpGWh5amrmx9ntlI3ig5fPBswQ5hRiLHJ6dgWvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=4R/DVDwtVY+zKZFYxH0lbJgNNdHINAzMs7ABPGGchn0=;
	b=vpXls2GIA/WDwRIr8TfZtVkYP6tNe1JvN/dz5+DXt2M4FDMEapu/+D1QLnz1JIYM1Kdq
	 i8OuMppIIi6EIgTl9XpCpMZutAORT4SLLCiwwuwPWTNt1j1i5FMyGantH0/L17Euru+rh
	 WURo6LDPK8Z8UcsPpaYb6Sd0EZNJBnA2h1Xjk6rm0KSBCnJkIxf3AZ/oMSEML0y281x4G
	 Y0neiga9cBpK6SDzb2KZMVob4PT9CunJl2VNxoq/TQTOW4oHVGZd1f//qG+xrj435z3Ox
	 Ow5GWoB33ScKiOhlEnrYsubvYa80QH8kUT9h3vQlaahBgqKMbBpfjjhXtxJTiJh4f6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzHIFqcj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB76606A334
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzHIFqcj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 277871F01564;
	Fri, 11 Dec 2026 17:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008408;
	bh=4R/DVDwtVY+zKZFYxH0lbJgNNdHINAzMs7ABPGGchn0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=TzHIFqcjVBCLJOwMqnTkCAE5qiQbKs6LUM+bkYyhD9GCqQb+ba6yci0lMyHU82Jws
	 oPL11dRAb1HCRu99hnLUlPIggOQUmai5CATlXv1GD4Hn/wbhjq1p+t3Sf9fsevhqQV
	 FdL4EVAdjarOMN5FxlTxbQeCAa2m/t+d6TOqxNiXheuRJUhRir/e3FvyM94pWwIUFE
	 TEFLp9iHg3HECY2thfyd+vw1GZmmTnm9KEREBYxqpgeC5OUy9wKEZ01OwPomMSwqUn
	 5c+EAHcdaKjT5t2YykPYmWmZ1X5gK8BVZcv3Ih6cAyLhXl2zlqar1NlY97UvI47h0c
	 kTesiecVb1oDg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C8FD391B06D;
	Fri, 11 Dec 2026 17:00:08 +0000 (UTC)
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
Subject: Re: [PATCH net v2] macvlan: reset conntrack on broadcast delivery
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179700840665.813869.13668890108701176239.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 17:00:06 +0000
References: <179650126445.3819839.1650251654907234826@skku.edu>
In-Reply-To: <179650126445.3819839.1650251654907234826@skku.edu>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: kuba@kernel.org, pabeni@redhat.com, edumazet@kernel.org,
 davem@davemloft.net, andrew+netdev@lunn.ch, pablo@netfilter.org,
 fw@strlen.de, jiri@resnulli.us, marcelo.leitner@gmail.com,
 yossiku@mellanox.com, paulb@mellanox.com, juanagusnicco@gmail.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sun,  6 Dec 2026 13:46:07 +0900 you wrote:
> macvlan_broadcast_one() forwards received broadcast and multicast
> traffic to macvlan devices. Receive-side flooding passes a mode mask,
> so bridge-mode receive clones take the same non-local path as private,
> VEPA, and passthru clones. Only bridge-mode transmit flooding takes the
> local __dev_forward_skb() path, which scrubs the skb.
> 
> The source-MAC receive path can also hand the original skb to
> macvlan_broadcast_one(). In every non-local case, an unconfirmed
> conntrack entry attached by tc act_ct can remain shared with another
> delivery. Concurrent netfilter processing may then reallocate or free
> conntrack extensions while another skb accesses them.
> 
> [...]

Here is the summary with links:
  - [net,v2] macvlan: reset conntrack on broadcast delivery
    https://git.kernel.org/netdev/net/c/035e85510185

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


