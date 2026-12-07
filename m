Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656721;
	b=iXlm1wHFKMbtPQnQK9Y5CjfBg6Ahx77jz8n2lmKF3lIi4qSGIWCIpd9InRnPw3J9U+J/
	 qg/dgaZGccdCe6umVPTQGPUUmJAFz2bzrU8BUEm8pGuKyQ7/ixajTLpRV51np8zV9z0B3
	 4QUbskYDDQhZ2Rpc9maieTSMGTBp8hfQRwOHxXci+5sEH83eP6oIdv4WLzA8C99TeL5Hv
	 3F4Ppr4JJVrpBQNGogVGgQxXZQAjBvAjgiQNPhwdk+fwgUDrCf5aKi3lctFgwil0gOhTn
	 97rLGRgL60rvPMDIsIVvwHe0+idO3jp0xtFKVkrBhAUnwsIfC1W6Nij6ejTwd9CODHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656721;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=pAbZDpggkBnHceNQxn7p57ExTCdHyKrJGEMI3LMOcGkQ/mMkFukrkeNBjSpcH7f2yEe9
	 7VLfFYs0sYW3wH2u8wEFLJaOvNVQhjgc+2CzA/A63PbCkuZ00w4rp6uJe01Pobcfc/21F
	 zgP80+SXMZwRer5tdGTsb77+zSNnBsdkQ1KlOE9T+MV4GjsDsc73LN1INpMvmnrK/KCyW
	 /G3L2kK8SvA11j/6/YTRlqnfVp9NQ5gZ0ANjNrB7i7e9a3GzrCrgk8AUi7o5rP5AfmIbq
	 cvBO8+gOct9Nh48mltrUeq6n/eBfRF2XAL5PFInyjgTl24f8rKHiauymnxd1rWvMyzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFihpmD9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 364BA606A33F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 15:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFihpmD9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 722991F00936;
	Mon,  7 Dec 2026 15:18:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656721;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hFihpmD9wix5MNy5iO8IeFTBHTEgR6W568bgTJPEPr6p7LgCbaEYae56QMyNipZPB
	 4AxYcx3RCMtXsZ9pMLTsjvlVvP9P8a6Z++mJTD176Q0cgo4yRG4jYZTUrgmK2C+E6O
	 8MlO8g9KytdLkQSifHhtz3NxqE0rGmOkl6ROCsUp3/05/ka9v/+hrOqy4YAt/aQIWq
	 ggGc3xF9uEzx8qNHAeU7SIXHOHLMdzL/+jPAf14WMQwpmZMJjrY7gnEbQrtSc5OM5K
	 +N8sHScKiCHp9dfCFu0kp3pdeJKiYSJqPKJEs/7hkNaHmT2uYkU61ldye8ZgYKmiLe
	 OF0A1sNBrCONQ==
From: netdev-bot+sinfo@kernel.org
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
 Johannes Berg <johannes@sipsolutions.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 Sashiko AI <sashiko-bot@kernel.org>
Subject: 
 Re: [PATCH] net: wwan: wwan_hwsim: fix UAF on concurrent destroy writes
Date: Mon, 07 Dec 2026 15:18:39 +0000
Message-ID: <179665671995.3307.11341363581566020652@kernel.org>
In-Reply-To: <20261207-uaf-wwan-hwsim-v1-1-8ff820131a09@oss.qualcomm.com>
References: <20261207-uaf-wwan-hwsim-v1-1-8ff820131a09@oss.qualcomm.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
