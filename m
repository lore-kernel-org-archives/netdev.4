Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501605;
	b=CztQoNwYeefQ6+Ei6mNyxFbF4eTw3+5z464U48YZe8g08PPr3ffKYXyAC7wsh8Qgj8Iv
	 rIDlG9GlepMwVyXHfCB+d4pOAxxpQHDGCKqrfWqtuInUpXO5AQyECXsJUw07+w1JFF1xL
	 6Rgh2lESj4YVmLhkeS0GzmDNk1XsUzbbMp38u0+LxyjiT4aeYTmUe2G78ccpGgMguU7d2
	 IYvztIpYLYdLgH0Ve8CJkE+nUa4jld1fNEz8sif2k4J/+Qdjr/COyS4XHxQImCG/OISs7
	 SunCaHpvWXoqo1fH4SkHEmwokYZ3HM0VHP6kXPm0pcxlIokR1sYCMY3j4FOel6Es6rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501605;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=YgdarWXpRz8ocrNbFhKwp2bUZAiH5rcinNpyiNrfEls=;
	b=Su6tG0B5cb2Zxfktx3sdXCqrAF1KkPjN0X9RBGq4ffdsFfpdioR2EQ4SGLc4n9FVqMp5
	 ngniungnUiJs/fbYyZmtrIxBg904ygbn4cQcFKCRxtAEjOI+Njip1uoLJ5tBaimpuqCv7
	 xnJxdQvBekBJ9+iDcAOQ1C+X7hj/eWq0XyW1QS3eqVTGKPh8i1xjy+EIKSDisEZreTvgT
	 NsrP2CU3C7X0QV6WxajFW49x+jQNeJ8avtiiYaMO/FV/+oIM79mN9TUsqbAibPFS8HkcC
	 BCjU/P5ly8puXKvQ+M/jwPog6GHCrabMgHf2ndsLtmTgx5TfZMkOlcwhI9T183i2vIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAXAhwHH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8358606A32C;
	Thu, 17 Dec 2026 10:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAXAhwHH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B3E91F00936;
	Thu, 17 Dec 2026 10:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501605;
	bh=YgdarWXpRz8ocrNbFhKwp2bUZAiH5rcinNpyiNrfEls=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=oAXAhwHHIdcRk/07vJUTs7kAvQmceRy4JZ+53DfwVq13voMMFsOCwXKrF2bEo/Nlv
	 4d8Pwr+IyA3NRoa3Cth0T+tHFZsTnSs2NAJixW3lNZDaDgcpCeW14VeRb7RkfFhTMU
	 VfPbCZdiilWqvJ0GGnjeXCJzpoQgd4oSiXiYlx/lVEmElweBhLvQ9c4VN3Nsw0snKy
	 I3nENvdam4SwXYuI6Z1OrZjI8mDnvf1QNDD7rcS1p6rVkXs0XivC1ICukSA0wsiaqm
	 3VqOA3VhlrHxK7tf41UhYtRw4VEaCVClcPVwO380as0qe2otXQe6mlh2z/0cIVfQRX
	 S/dGVlUJLg1ig==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3F7E53809A90;
	Thu, 17 Dec 2026 10:00:05 +0000 (UTC)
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
Subject: Re: [PATCH net v4] net: qrtr: smd: hold packets that arrive before
 probe
 has finished
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179750160414.2280342.11445093538040534963.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 10:00:04 +0000
References: <20261210112606.345505-1-gabin278@gmail.com>
In-Reply-To: <20261210112606.345505-1-gabin278@gmail.com>
To: Andrey Derkach <gabin278@gmail.com>
Cc: mani@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 andersson@kernel.org, kvalo@kernel.org, marcel@holtmann.org,
 muralikrishna2444b@gmail.com, netdev@vger.kernel.org,
 linux-arm-msm@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Thu, 10 Dec 2026 13:26:06 +0200 you wrote:
> The rpmsg core opens the channel before it calls qcom_smd_qrtr_probe(),
> and probe sets the driver data only after qrtr_endpoint_register(). A
> packet that arrives in between finds no driver data, and the callback
> returns -EAGAIN. SMD delivers such a packet again later, but GLINK
> ignores the return value, so the packet is lost. GLINK can also drop
> such a packet even earlier; that is fixed in a separate GLINK patch.
> 
> [...]

Here is the summary with links:
  - [net,v4] net: qrtr: smd: hold packets that arrive before probe has finished
    https://git.kernel.org/netdev/net-next/c/1e81a249b53c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


