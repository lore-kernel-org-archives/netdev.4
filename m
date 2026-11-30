Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010611;
	b=YI0nEFS5vke374qTZhdNvIN50EXhmXt9alsogDv1gQTN/fxD7rhwPVWvPOkaskh8Va+Y
	 ImyIepE7TdAAZQ9HMUjF/6DAN1Onmrj8y4cCVG7F7AjZX4mMQz7a62cQz9MFyYe10uIWd
	 4ZbxucHDZYyVugMzWGeeYT5XzlnhmngM29jiJHZBWkbcy5SdKaBaJ4Q5yKXxBTJCtSbcX
	 at0S3LSQqhoywrfeTK93nLkNB8ONvHI/cLz2R7eiIA/RrkVwqa47gGlSS8z4ahH+DzSfF
	 hcEdZp5T3F0w/vSw0JEsf93fwDZSfseT8+D36/yGcTpuJbVs+Htslp4xUgFmjl5QkQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010611;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=u+USCVaazTwul8D8KRkJHnqaDU8YXNI7VwQ75aHQkrM=;
	b=u+EZDSv38jyGj4zia6MjyqB9cnbhb5X5PTA+BYiBqbWc7YPCLq+cdTJDwagv/PI3vQ8G
	 4aQodyBk8k2Tolp3gy6KwrbIod3HUW7AewWmmZGYkQWiBCcY65J31p9Jf9ki3earkRmxl
	 42ua94FGLpVHGjKREsc9A8CXBNLp4fD5E1ql5Mnz2PBzf48gx28e5sKQSRfTaFvm3JXAK
	 cXWytiZgCHWtxc1aZpcLXykwsAvUe+orDyhwehxL6P6oktqA23fICXsAYPlR3Wm12Mk7F
	 x7SP9+ulayYsa441DkCN3lbSB/E2902/ayWW899QX06B5MoGJBCgo2r7xYiAR02KNDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRu2bAVQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F88606A331
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRu2bAVQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B64B31F00897;
	Mon, 30 Nov 2026 03:50:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010610;
	bh=u+USCVaazTwul8D8KRkJHnqaDU8YXNI7VwQ75aHQkrM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=CRu2bAVQWCSuCiDz5d/t8qHkeAgRxesdP/drH9G1brDVLRQ23vyEZzr8DcecbZVx4
	 xH2V0e6LAHrOiZdat0xT008AUA80I+CWXhC84/TV15Zz2qVNYjJFnD0tMMiazU3KeU
	 BusLRFQ8xtK7Yd3OVpzshgfOGw5OE0/IZ2vG/zg0If3qiModYD+0kp7sKdto8TRTSF
	 DTFzPBThP8OIOrb/jw8gzloa3rmALAH6fYJ924TfvqJvZ2nSsL+F5aD5ReoU50Xy8w
	 O3zmia19ZxGHp7bqDB2VR4muBrF5om3tX6af8JSrM3CtWOr28CV+LMosOXREk+WQpJ
	 0MlrYXu9HO7xg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE6ED392EA7F;
	Mon, 30 Nov 2026 03:50:10 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] eth: intel: fix unintentional symmetric RSS
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179601060924.3033121.2185756446890771597.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 03:50:09 +0000
References: <20261123205600.1794292-1-kuba@kernel.org>
In-Reply-To: <20261123205600.1794292-1-kuba@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@google.com,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
 ahmed.zaki@intel.com, jacob.e.keller@intel.com,
 intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 23 Nov 2026 12:55:58 -0800 you wrote:
> Fix Intel drivers not handling RXH_XFRM_NO_CHANGE.
> 
> I had an urge to "fix this in the core" and hide RXH_XFRM_NO_CHANGE
> from the drivers, by fetching the current config instead.
> But "NO_CHANGE" values are already part of the driver facing API
> (hfunc has ETH_RSS_HASH_NO_CHANGE). Besides we can't _completely_
> hide RXH_XFRM_NO_CHANGE from the drivers, since we want the drivers
> to be able to populate the defaults for new RSS contexts.
> We need a "user didn't say" value there.
> 
> [...]

Here is the summary with links:
  - [net,1/2] ice: don't unintentionally switch to symmetric RSS hash
    https://git.kernel.org/netdev/net/c/c559bc39238a
  - [net,2/2] iavf: don't unintentionally switch to symmetric RSS hash
    https://git.kernel.org/netdev/net/c/16ba42d2265d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


