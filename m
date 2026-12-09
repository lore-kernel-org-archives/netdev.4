Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806806;
	b=5k26Hlcndw/4+LpiHlt9CEf7886dnj9adj8/VYupEreAPCsUuPUAkdojV8S0fykUGIeI
	 aL8F8fay2W4nqj4RSBpe0UAsUMRgOXY/sPcWp41K98BGd/gJKeSiOgFOQGN6DQ1hAouoF
	 3phNweR35hGKwWsEhbahroz2fZ14mYWtL3++7uhX404Yo9ktq8fE/H9mFTFz1tjEM0b69
	 T3CtIZmU08G+m/htAUFwdkUv5peHvQPRV2d7cDzgB8OnjfjTv+DDvlLm2PFbhnHRjmLzk
	 Izdhy/m7v6CWSNMRwRnbOeRqAea3ix+e0T5fZafY/b8yksew8NBW9t3XJosc7vMcssQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806806;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=4YoZBGwxUD5VNpMhRChUzRclihFm0Pa+cq87r2wtEc8=;
	b=VezsK3ykNPXJuDw7iLfTcFso5X4evHlNpgqXQjICs8Jj2zWkeJuPOph1JQM3mSXWyq5O
	 q7kMq4Uzo5badtVENE0784hsggg+CLbZMKsaG+K/qHFeKqXQ/QFjmNDczgyDiL3MlcIbS
	 L+pLLeS/i6dmQnJl9qBpOcVEGgqDD4fnaugaNPc1tttiffYuj7Cwx9pJN6n9sjoC3Pjzz
	 0dR245yzKJYkwXAL3HWXiMBro/j7sysfFGv7fOOyTru8TLRnLkhZPfuboO5jgTN9GQrLn
	 zUYPMBlMkdYhM/5pgwfKnjX+pnavZND4Ih8hrUfBKS8blT+06Yf0Z01S9nqXJm4V0Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCeJlrzJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C777606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCeJlrzJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E27F51F00A13;
	Wed,  9 Dec 2026 09:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806805;
	bh=4YoZBGwxUD5VNpMhRChUzRclihFm0Pa+cq87r2wtEc8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=TCeJlrzJW3ubvB7dO4i9/Dkci2lwA2JiU13ME49a5N9P77IJJBVR0DXvexKrQYMua
	 avuVtHh9VJ3p4wGalq3Nu4czJu9gvCaC8c4IsvvgQsjxrXFsYKszmNacEf7QaALylE
	 rGPfVQU1q8NYQYJ1LwgrfZi1rk4DfivxdUz1u2e9fo+1aMB85Q8+RdRtAnWVEin9hK
	 ceLZpu2D9jY1gaQeVSYgaanu9pU6pKq/7eUyIc+OiCxUjjy91Mb9ZetMcPDJ3/b8od
	 Fub2TddlDYqEwC42l5ky31EAiRcqDI0v6HH8gSvBpiqz4W781ZLV7XYF3dNwkI3/Vu
	 lsAUeyrSTIJRg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BBC3808236;
	Wed,  9 Dec 2026 09:00:05 +0000 (UTC)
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
Subject: Re: [PATCH net 0/3] ice, devlink: fixes needed for XLVF
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179680680464.1730333.1171661952182910735.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 09:00:04 +0000
References: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
In-Reply-To: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: netdev@vger.kernel.org, pabeni@redhat.com, willemb@google.com,
 donald.hunter@gmail.com, jiri@resnulli.us, intel-wired-lan@lists.osuosl.org,
 anthony.l.nguyen@intel.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, horms@kernel.org, andrew+netdev@lunn.ch, poros@redhat.com

Hello:

This series was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed,  2 Dec 2026 13:48:00 +0100 you wrote:
> These are fixes for problems that are already there upstream, found
> while working on the XLVF series for ice and iavf (more than 16 queue
> pairs for a VF) [1]. XLVF builds on top of them, so I'm sending them
> for net first.
> 
> Patch 1 fixes the queue count passed to the FW when ice moves VF queues
> between ports of a bond: only the queues with a valid TEID are filled
> in, but the command got the number of all of them. Reported by Sashiko
> on XLVF v7.
> 
> [...]

Here is the summary with links:
  - [net,1/3] ice: move only the valid VF queues on LAG reclaim and reset rebuild
    (no matching commit)
  - [net,2/3] ice: lock VF config while changing its MSI-X vector count
    https://git.kernel.org/netdev/net/c/3ce88c9ab2ca
  - [net,3/3] devlink: make room for many nested instances in a dev message
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


