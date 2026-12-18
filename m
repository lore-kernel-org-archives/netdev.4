Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582006;
	b=R44/TC5qnIXZbvNc72TKGfSD9cu7WRXh9aTLJUfBYwi7qfI9TORhybFZLqf3vPde2zPo
	 GfQCjzzRTHuNDiFwQczUcJhY52N5IbbHbjmRgb3Rq163950vbfNLObub12FuA2xJhpSA+
	 iie4ya9FkdS0bJdpjetREuCpood3KEDoiT7CmKQ2K7UT97ISXpDEITjhsRFm1vAIHAqPl
	 D2vAqyYr+PdJf3jnQ/QIVY5tw+Ro5xtDtCc8ZsnQRrbHhy7ZRNL2a9cRzaCRgTEo6LEP0
	 +rYAUJ+x3t6VGHJdYSxUMp5bptuWRu7aHzg7ydwJ9yzEcrvN/ht47MyhbXqkq6sdWAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=NoOlxw6VefN61fD675Ne2XTT2zp5rtokMS2lvbnGKpM=;
	b=KN3HpnBy93t+xPcxR3R9RqripVkEn+/tBV7tuzXs0JrvZNZJD0OkuaZBwmn2NV6WhjGt
	 J1qsvxdzhxSvioHfi2en8sYFLicwooizhSPsk6nuFo+ZWxU7kP6fTbkh5XmrJT0y2EFt0
	 /KFFLM2JB0j8+7qiU3Qo/CyyTfuG3oPf9EiA+jmdbfEU3ybXGucdQgT0u4FniNksd1GWc
	 10VEOi5tQ+xou8Via1U0Si4/fKqMVwQT6LufUE+MTh0WDcTagdYK0BVUlYuBiSxva6L5t
	 yQdxPnVZw8xqi4mNMUukeMzfElRC1zCuHcdDxbQQA3qlXoj2yRPIs4yjfqM8LV9MGEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RgI0Nt+1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A805606A69B;
	Fri, 18 Dec 2026 08:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RgI0Nt+1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D25141F000DA;
	Fri, 18 Dec 2026 08:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582005;
	bh=NoOlxw6VefN61fD675Ne2XTT2zp5rtokMS2lvbnGKpM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=RgI0Nt+1Tnojf9ZUrpnU4VxrFpBzesVua8KZIoULFIBbfeD/hJIbigdkDSd+x3oIm
	 brsoCs2yiRMg+J+Z+qjaRKmqtMRBqDdPU4jnD/LP83GDYvLX2v7oGw3KkVSKoU9Wl7
	 OaDdjnrA+pGpwK4GcX7tzwL2drd42f15LdefOFpGX4wd/ZVv/T0EEOJHDdw75ZSpdF
	 Qa4HbV4pp66P+UlR5pgYCVL8XGRvD6dydobSTqMzSXjJQq0cUeJNd784V86KVpEP9Q
	 GgoSuIT83w2v1NE+4qqws2ay+utlbz9idFo21ricQ3Ky40/WgFBj/3WUlFHcPrVHj8
	 Odu9rUmRIQbnA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AF196380823D;
	Fri, 18 Dec 2026 08:20:05 +0000 (UTC)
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
Subject: Re: [PATCH ipsec] xfrm: iptfs: pin the IP-TFS timers to the CPU that
 starts them
From: patchwork-bot+ipsec@kernel.org
Message-Id: 
 <179758200426.993820.5714300207560207153.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 08:20:04 +0000
References: <20261211144834.224703-1-da@citrus-it.co.uk>
In-Reply-To: <20261211144834.224703-1-da@citrus-it.co.uk>
To: Duncan Austin <da@citrus-it.co.uk>
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, chopps@labn.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 ipsec@lists.linux.dev

Hello:

This patch was applied to klassert/ipsec.git (master)
by Steffen Klassert <steffen.klassert@secunet.com>:

On Fri, 11 Dec 2026 14:48:34 +0000 you wrote:
> IP-TFS sends its queued output from iptfs_delay_timer(). The timer is
> started with HRTIMER_MODE_REL_SOFT, so with timer migration on
> (kernel.timer_migration = 1, the default) it can expire on another CPU
> than the one that started it. The aggregated outer packets of one SA
> are then encrypted and transmitted from several CPUs, through different
> transmit queues, and can arrive out of order. The receiver's reorder
> window absorbs some of that; what falls outside it is dropped.
> 
> [...]

Here is the summary with links:
  - xfrm: iptfs: pin the IP-TFS timers to the CPU that starts them
    https://git.kernel.org/klassert/ipsec/c/481815c2a56c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


