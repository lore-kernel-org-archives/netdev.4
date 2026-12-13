Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136815;
	b=QOo3vvhAmDrcbc0df4aghPD36GC5JUCxzLTizg4BULeKZUfr6sdfx6Z9UROv0Px74Ej8
	 zz6pUo5Vwe+REeoYkthdgqatUCfoxMLxmeSgOU02tU3ncNKK6rvBr+MPUqh8wAFGsHxzB
	 Cl8UZTVFCFJTTTt+x4SaCBqw0pecaoxAmKeNSQdgq1rrQAou/LTMkQqSzLcsurLdAJJTV
	 jheErsRn19smdKyHY353DhWgDU3/DKMe4Ixa/dLlP6nB8mHnxFD5H+owr8y8Q6x2F5yBK
	 lEpw8WwVeAB5XKUn3wpYqE9BZhZEkVHwRqLTTZBE7wHpWC6LN0uVPnpNN2swsUVo5Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136815;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=tSCZ2TPiJonbSba84Y6sM8Mugkr2q7uJr8JDqikw/+k=;
	b=4JXKGjXejfk12V1Uvzuzz8lXbZiQBoTAotzj/2ZfdR6xAB6KDquJOqybKx66Y7sumgov
	 XM8a50ibTln6I5c5xyxpYvRGZJDk2LHNQGS8Jzj7ntP3f/A67JmAAyyebmWqK2KpxA5hf
	 dvtety9xkNOheQIIaSOnSGm/Z8kl1NA+2JKpX2BoMYMvVUJKROS6QUtiWmu/53tGcwZCY
	 iCnzOysmkKF7/7cSO3/8rjZEdYQAZGWEC5Skz/Jd8Quc8IdCWQwXlYvo1CYccn9Dav3lc
	 lwM3oy0k6Prqf/WY3NyO2+wqoDOu1+TsDX6t8A1lbhaappOcKTelTQWPalspIpwWX9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mO2PB+aZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0142E606A68C
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 04:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mO2PB+aZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A40711F01563;
	Sun, 13 Dec 2026 04:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136814;
	bh=tSCZ2TPiJonbSba84Y6sM8Mugkr2q7uJr8JDqikw/+k=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mO2PB+aZxoo50jaKnkGKIpOvCek6gkQ7fvUF1pEoacbYooRNXxvzfq3I7b8vUb+k8
	 +huzaRp7aO6ivjvLcInD5cp42O1bE6KxE5ASxnxxLZ1vRfbqmBfy722a3Kf1yxIaBU
	 VXCtSOKOaF2/Up55V6kCwaU4LB4IrLRDG4nqDptlEU59ukWdbm22C0vJmCs3ENz8tk
	 B4YKgtIMMEoh5i4cCUlA1pW5dBZIk7ZbcUM9FyK/cvvX/4Az5FSApmoOYyJqrIONod
	 4wjkgtXqrrLHvPYfPGKt4BIbbIUacd5GWRDjPUJIu0ASMju/5tyxYNgNqNSQ9n6Wf0
	 Vi/5gWvUn5Nyg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C303808236;
	Sun, 13 Dec 2026 04:40:14 +0000 (UTC)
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
Subject: Re: [PATCH net-next] tcp: make tcp_timewait_state_process() drop
 monitor
 friendly
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179713681314.1630761.10672530704466574217.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 04:40:13 +0000
References: <20261208105508.315881-1-jiayuan.chen@linux.dev>
In-Reply-To: <20261208105508.315881-1-jiayuan.chen@linux.dev>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: netdev@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com,
 kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  8 Dec 2026 18:55:07 +0800 you wrote:
> We see unexpected drops on a normal 4-way close:
> 
>   # bpftrace -e 'tracepoint:skb:kfree_skb {
>         printf("%s reason=%d\n", ksym(args->location), args->reason); }'
>   tcp_v4_rcv reason=2
> 
> 2 is SKB_DROP_REASON_NOT_SPECIFIED.
> 
> [...]

Here is the summary with links:
  - [net-next] tcp: make tcp_timewait_state_process() drop monitor friendly
    https://git.kernel.org/netdev/net-next/c/d8c69e0fd4e6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


