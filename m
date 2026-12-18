Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616209;
	b=utvUQETNcEfE9+t5KFCV/Jo6je+iKRov7odGI3HuYbT0Fb2i6STyP77PVHcXZUmjHMA3
	 y6pSoeSMOjmvUuq1hjvPmGVPI/26XMC0AA05WTZw6tKPypznd0Nt497kJ6w3mdbptXhJI
	 Dbo/phAZTfl+jSx37OVvrDuF7xTEzEBmNuozywvArzhv7o+eVmaKfDgTfair9cOArAh3Y
	 cyxpr8RPSMpLLA1S1TVmn4ZTGLcoi20t37aa32QCM41y9UWKmWoUEt+SCg0oO2IMW5u4k
	 NeaSfzcdJAlcxZuMiNXEOnsXIbo2o7P9ogf0fwmB4DZBWKvtPYJEPEyQ22fRG3tqaOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=MhWvybre5iY+o3P32pTH+VOCFx8DKhHGLsFhRuDf+z8=;
	b=OOtEYjKsS5wshSx1Kc2nQoEYChLP0i2x84Fl1JujFTfLnKTvm4PBf0oXj1fha05pvWp+
	 7o/OlBYjZELH7PpEo2Y5uCkLECP1IILJhW8WOQshK0k6iVD7GKPiHa9zTfYbijdHaemE5
	 icqTgC87Kh/ZVXww4cokQ0w207u8iAxyMpbZW6mxySIcc31k7BCNnx3t3i5NBoNucGkXL
	 RcrsNWP1gydvBfxrwxuQLjEjnpjm6Lx07XtOw1RrspKC8J68xQWiYP8cdyjM6dT1VAXS7
	 e6W1cJ57UNYw5SnszO3h+Li+vDKdxn0Iy3eihG9GOckJbC6/6iq0jDac1YctWr8HxJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dd4CWY1u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E818C606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 17:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dd4CWY1u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78D161F000DA;
	Fri, 18 Dec 2026 17:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616208;
	bh=MhWvybre5iY+o3P32pTH+VOCFx8DKhHGLsFhRuDf+z8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Dd4CWY1ufjIX3bctmHKHDywvcKUbSxdAiqTlTmG14MwOClu9ogQmJ8nWSSvpJN08f
	 qCVVKzpBvwqvpAxxlLF1uA/U+xxcVCk0KQpz/cUK7BpUmcZLmIW7vnzrGGd7CiecQk
	 rPsq1E8ZjUlQqb/47op/2IV8i82NtsdKh49i5oKywzFOXquxvoiU4ad2vfYEGQlgWR
	 /dt1BceF9GLhhQYtFd9fgAjboF2RwW8eRFLBzBiVbbMM2ZrwW48m6yEBsZAuG3H2s9
	 V+ORIek9eyn9/IY2ug8qfyqV6dtHBuegLuwmtzAC0o2gbtEWDGEoS/ezxwUBRjLo91
	 X0HFjAgntqTlQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FBA1392ECF3;
	Fri, 18 Dec 2026 17:50:08 +0000 (UTC)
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
Subject: Re: [PATCH] net: wwan: wwan_hwsim: fix UAF on concurrent destroy
 writes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179761620726.1839284.13095652813046111139.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 17:50:07 +0000
References: <20261207-uaf-wwan-hwsim-v1-1-8ff820131a09@oss.qualcomm.com>
In-Reply-To: <20261207-uaf-wwan-hwsim-v1-1-8ff820131a09@oss.qualcomm.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: ryazanov.s.a@gmail.com, johannes@sipsolutions.net, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, sashiko-bot@kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 07 Dec 2026 16:12:43 +0100 you wrote:
> Concurrent writes to the "destroy" debugfs file of a wwan_hwsim device
> (or of a port) can queue the deletion work twice. Once a worker starts
> executing wwan_hwsim_dev_del_work(), a second write can re-queue it
> until the debugfs file is removed.
> 
> The running work then calls wwan_hwsim_dev_del(), and unregisters the
> device, which frees it from the release callback. The re-queued work
> then runs and dereferences the freed device:
> 
> [...]

Here is the summary with links:
  - net: wwan: wwan_hwsim: fix UAF on concurrent destroy writes
    https://git.kernel.org/netdev/net-next/c/db491aea7cb9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


