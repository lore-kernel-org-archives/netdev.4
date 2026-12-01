Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094023;
	b=1ena1tmEMnquRXc/vf/KGe5VvyJq+buBP8dghnQ2BWQgUnwzWFszZXTAOISip6cwupSB
	 i7Wakt9uHiUJhUMtttWJnani16JmH9Obv+IFADTom4Qz6UmuEWjx/xDQ317xSqIkVbrEU
	 mqpQyqOgpxPRkhwdoKjTILZ6u3RWAmDHh26RSrO5BKQEYCbxxm8iRzq9RFBafAD+elsz1
	 sd2gqPwxOIDVJ1WoIZP8H7cWbS1qTjTdVTZaHvwweAhn5onk1FI/ZbunD/BcMKeKePXMn
	 9pdm4We1AgqWCmiaAtz9TtmNr9XW5EReUxY821hysA74yM5CCD9fze1cgJMV/UjYK3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094023;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=aMBSsDq8dnqjvBQSTTFjNCI58DONEuJHavZ8AY6nX7s=;
	b=EdbZqbpnGETcCYOhkuEQSuz5N8L49p0eJqDN5tLUTrvmsYXKa7yzMwIznhs/Y5jBSLYz
	 EVztIkKMhSO0YGf3+GBcP9WSi7QM9zyODJneCzrRuRVcUG/N06v2+uRORDE3R/sCb3r7Z
	 bwuR8uiR8QF3MQ251dMTTmg1IObUDfDrLtqLFwb2De2FlH1f6LpcFqsFLZukE9S9Cdjuo
	 egkEJSwwbW+Aj170mDgnzDyYgHsKRSezINkC5w+73jRUtQGkUWOKvvmt3QcEplPqH8ojf
	 1DIhH6ZyuFqVwPUebtCj10rsby/g1oG7GLU58X3A9DFXK35K6wNQ8dS2/UVdFXNFdIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ma8ys9SZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6A6606A68A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 03:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ma8ys9SZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D2C71F00923;
	Tue,  1 Dec 2026 03:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094023;
	bh=aMBSsDq8dnqjvBQSTTFjNCI58DONEuJHavZ8AY6nX7s=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ma8ys9SZIJ7k0FtAZTekxjZoM2Yuq4XHJN6hEfY4kFlS1UNtygH78sx3UWnJka3GN
	 VdbFypFqlHRhibGpSQmuSfXDD2lrpTfFClGsC9ch6YN2XT8r3c7BWoL4qjmUcVUePm
	 swvYfVHizbJKVl9tvsQYUnUwvhmNWPudhiNmGtDxo0Uvi5Kq0jz1azKa8VxdseIJlj
	 rd89s9WyDxaMU8tM2dGJu6Z7xkkRQCyhUuCg41bi99p5IBWDz0YLZnvg0a8HhFr4gG
	 1sYhCHj4T/ZMzxi+DdGlpAK8a7ClvRrVcRRi2mOD9LoHdZoDClbD7kKrobXrestL09
	 ouVOgv/AEUeIA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3478D38068C0;
	Tue,  1 Dec 2026 03:00:23 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: dsa: qca8k: select two-byte headers during
 setup
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179609402174.4152033.16041427865618651968.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 03:00:21 +0000
References: 
 <20261124-b4-qca8k-two-byte-header-init-v1-1-c644025b69fa@gmail.com>
In-Reply-To: 
 <20261124-b4-qca8k-two-byte-header-init-v1-1-c644025b69fa@gmail.com>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: ansuelsmth@gmail.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 04:43:29 +0300 you wrote:
> From: Fil Dunsky <filipp.dunsky@gmail.com>
> 
> The QCA tagger handles two-byte switch headers, but setup only programs
> per-port header enable modes. The global HEADER_CTRL length selector can
> remain in four-byte mode when firmware configured it and no reset GPIO
> is supplied. Software tagger selection then disagrees with the switch.
> 
> [...]

Here is the summary with links:
  - [net-next] net: dsa: qca8k: select two-byte headers during setup
    https://git.kernel.org/netdev/net-next/c/5f85cc591e85

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


