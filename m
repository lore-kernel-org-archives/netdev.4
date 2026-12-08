Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752209;
	b=EbSazmw3gB5N9f2I4HNWfe7htFPi3MziHd674a9PB+pVNP8X0Lh2Il4SJPAhrQi1VvuI
	 1i098DwbLZgPkonjHDoj90/WCTZ2hbyhxYyw4+bDv9kGa3b2Cp8mTcKqPTxeKz6W/BCAe
	 5O5T/6e/RKAGAn4nF+n8cyn5pmp+fOGy+gAf5zTkXObdtEEA/7rAVX3U+CxcPfK3T4uxF
	 hy63QzvgEcHZ6K0izbKhDTopWkSDXgLlrOw2LsJhvO80SxZnwO4sRoUJmN+pSfkdoRmy3
	 QehJ7Bv4MVmF41y2yBnDCo4O/C7KlGkZFQeTcQNENh5ifzrvCISW9PWN/BcSJkhIbXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=MLJQ4wfwNHy+S9bJ+PssAh+fKp9DOotnDDn4wkj1sJ0=;
	b=pilRl4yodEyUH1WjgR/Yd6F1o6frVRkUihxGBJG0zW7BWG7T1y36KlU8M9oyiGrQNgKR
	 8AfbkXkYWS2KMQ7nltVOfBsWP0MqO/ypUgJ7q87HfqXW/zNnvqklLh49PYGfNhoiUBaAQ
	 kJOOBV5HDClsdlwj3vD9+3aaMzKHBvFN1ioEdcBeE/PCnLUgTghWEi3sNoWMDth4IidAQ
	 0G+/UpERN3R0190MOglIgdQBzJxNtKRfzVk3HEVolGPk77FsDLJIIWwgjcfpS+1ww70nW
	 LXRdf/sTWWjFvlEbpyvzt7nRhnTJe+ackmFhuYc2lcrPRURAQtEMwSGP1bTgahVcLoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nwQp/Ijy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC11606A333
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 17:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwQp/Ijy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F96B1F00936;
	Tue,  8 Dec 2026 17:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752208;
	bh=MLJQ4wfwNHy+S9bJ+PssAh+fKp9DOotnDDn4wkj1sJ0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=nwQp/Ijyc2v/chpmw9kVeC6CsCwCsSbi1Tn19HELlmJULNP4NEXaPOj40BHd9mkNd
	 fTCaEeUBcL9ENgveFnmd5w8XhCijfoJYSRwuEgIeFiOkXyUVFjdYYJDl13oiqSkMe6
	 qv1AcGMgd+WRx7RxzPoAntZSWeLC7dqJKoE72pco6ZUM66vkUClQGuFwcNFaWZyhrM
	 KTJ5Hq9GvZAsbTcN0X6ipzWKuhhXykBxStjqnC24hTiB13cXjRbsn8ueLP8iG7R2Kl
	 seA43IVYGORkbl9jvbFHCfnq02tEtSI6s7X0cAzUAbwLB9/UIGgz0WqAB2gM6UCXiC
	 nPeuY6w/DpoGA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C663808236;
	Tue,  8 Dec 2026 17:50:08 +0000 (UTC)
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
Subject: Re: [PATCH iproute2 0/2] tc: fix two memory errors in class show -g
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179675220714.1352373.7956768206268565720.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 17:50:07 +0000
References: <20261207051503.1679950-1-dave.seddon.ca@gmail.com>
In-Reply-To: <20261207051503.1679950-1-dave.seddon.ca@gmail.com>
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, stephen@networkplumber.org, dsahern@kernel.org,
 jhs@mojatatu.com, willemb@google.com

Hello:

This series was applied to iproute2/iproute2.git (main)
by Stephen Hemminger <stephen@networkplumber.org>:

On Sun,  6 Dec 2026 21:15:01 -0800 you wrote:
> Two one-line fixes for graph_cls_show(): a use-after-free, and a double
> free in batch mode.
> 
> Dave Seddon (2):
>   tc: fix use-after-free in class show -g
>   tc: fix double free in class show -g in batch mode
> 
> [...]

Here is the summary with links:
  - [iproute2,1/2] tc: fix use-after-free in class show -g
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=7a8b650408e8
  - [iproute2,2/2] tc: fix double free in class show -g in batch mode
    https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=a6af1156c9ae

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


