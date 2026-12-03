Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297406;
	b=t1roNJni5eOppcXjFZEgYYseEPWIOrs7O+WpCoo8xKxDJ1LYMDIDw7ci6QqhK9esksm4
	 hfMvzLPN+/BdAY0S8nWWBBLkJj3U30CqTYzP/3VtQbSoQ/tfCK1kS1P6iGsGVncBzAzVr
	 zfno7P7lL4LRIIL5jhKnXeCV/furS3J9NsbMBEGQncjlLjiX8rgSmSObe9+2QAy56KBp1
	 hEhV7/dzn7icyb9x6M1VGPAOBKte9jwOugi4iHn+Rgxn5bKySu4VbhiKSisge3XEAJfRD
	 1uEmEwEtOlirXKKtJuni+Sx+QiaWHOb5J8fOe1DNjStsoq3pfH7/48Q390AxwxXEocw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=2VN3VfcCqEs2FCpF7KAUyI2BSkIH02wGzLZsxN2moPk=;
	b=LLd3YgksQgWDKikpD+y+ynQH4xY0jOO2TW1O2oN9+A9HcXbtmFaowTq92kNqXjMqV/mA
	 LiOvoxy8EV2s/Hrp2TrdYySz51/T0ltkwroSjrs/rDNzYBvdRRTqJFKX8LZb8EviBQnNO
	 9BuBosmKz/1/L3ANjCKXWJjumqEwm+HKRy7ghORA6swAAdimKa+O47wz0zeXazQfEojUA
	 cjUxHnKq+eY/qWmCrxlMKHuTQauZM3GP3JKE/ybNmFqGVHi+Byy1GT+W9ADT+mhaidCzv
	 7hP6rWSnEa5GKLFLJ1tivyAfE1QGuGjFAjD1iS1TJ1dwEHnUtd4vNCBhqqpJg3ZjGlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lpWjw/HP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864C4606A693
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 11:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpWjw/HP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 414571F000C1;
	Thu,  3 Dec 2026 11:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796297406;
	bh=2VN3VfcCqEs2FCpF7KAUyI2BSkIH02wGzLZsxN2moPk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lpWjw/HPl9+l/1AD44DGKi2mslgTnE14V54l0JcewS7agPHUBlAZIEvmMH4d7tTjJ
	 JLoSOzFonUHNWQtwicqo4ZzWexzdPhU5P5QwB61vtWCRvTnHWhVBqvTWuknxq2lwuK
	 d4LDW/NQkMUgWgpFn2EgFr0Utk99VwFA53r4OS9MenWg7gewFAMxFAtNQauLjSkJij
	 ukTjVCqcurmj1686PIinYE8QEDr4TbI6G8dGch2m+riWUcSD4oG0xsLkK8eIZAm3X5
	 IMGg2OUTUQ4yJX1MCHjcorP6GjBV/H54RGMw8olBoOEAe9Cw3VkrFpnea1FiWP/BEt
	 DwAKVzPqs3PWg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3484538068C0;
	Thu,  3 Dec 2026 11:30:06 +0000 (UTC)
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
Subject: Re: [PATCH net] net/sched: act_csum: reject over-long packets before
 adding the offset
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179629740500.2548291.10616450113560060327.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 11:30:05 +0000
References: <20261125071432.53293-1-juny24602@gmail.com>
In-Reply-To: <20261125071432.53293-1-juny24602@gmail.com>
To: Jun Yang <juny24602@gmail.com>
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 hadi@cyberus.ca, baronchon@n7mm.org, netdev@vger.kernel.org,
 junvyyang@tencent.com, corvus@tencent.com, stable@kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed, 25 Nov 2026 15:14:29 +0800 you wrote:
> From: Jun Yang <junvyyang@tencent.com>
> 
> tcf_csum_skb_nextlayer() validates the claimed packet length @ipl by
> calling pskb_may_pull(skb, ipl + ntkoff), where @ntkoff is the offset of
> the network header from skb->data and @ipl is taken from the packet
> itself.
> 
> [...]

Here is the summary with links:
  - [net] net/sched: act_csum: reject over-long packets before adding the offset
    https://git.kernel.org/netdev/net/c/f544de87c3ee

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


