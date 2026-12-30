Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637112;
	b=zWYQF5m3bXSdHnj8YSFrAhs6hNPAlyvJNmodeXqozmfupBGnEN2k249/kuP8k5PbfPSX
	 /9nmuS0+e6RvjmDxNhId9ZWTZSsEFjIvBUwK2E5LLE/aZYQg9QCXC/QnZgdoyXcszFF1c
	 kMtvRZg5M7rxXQ5+BASCYjqZe3OZ6hWE+2fzGxqSidoTzc5ZsjXq10dTxDduHwk9vuHBL
	 66L84Vvun5rCLqlE+bfzcwIcj/1JWFmMRoq8FAml0XU22Gufn3L+9zfnqa6Ef1Jkqmz3S
	 zSZ6PnbZE78NjshwumQh5J/00dBbBExhg4TgQ3BZtinqrWzB8PaW+KfW6+wAMbmhQ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637112;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=2qwu3zQP36WcJPjBkMLvAA+SB/HF6MCX+EXQWGgCGQ6n9OFULdeE/YR08dr2qk7FeiCp
	 Ogepmd/C2I5nrSlL/cGq1LG5Bqm7jgS4azPmF0kNRyAuWzXbuFjsxpn4bCT6rs2oolxfN
	 4HWydZCXGr2caFKDRz67mlkIiC2ffFSuINsBuH1MqjIKfC9/JGDasTSAwcWxCBBrbIcwv
	 sNYcYi+RnLmk7Fjk1qPssDjDwEAI40w0dqw3NY6K/O+P3Rwb0qNnkGxiaxEUue1pAfpth
	 tDVUXuMEnQvmSdCg3cLchv2cbwiXrEUqww4kBG2jpIpAak9ZHbVOYwIIqsYR3PAgg+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzTki56e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526AA606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzTki56e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47B661F000D9;
	Wed, 30 Dec 2026 13:25:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798637111;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AzTki56ey+0oZXm/YIXn274a7G1iZDNI3aS2I1+dH8b0wAWO9/4GmkHiiWtkuzJV5
	 cwls2R9tNSt0Wrx4KYUdXmul32QryGOMqSPrybYNcXpQCAVwTXyNTjfSXIpIe/Rjco
	 ErH3U0w5aDnu9O34fn4MLPzpfn+PySF/+cBOR54w9VR3K9znbquicfMGK/4BFd9AoG
	 WJ3vBZaLbFnjHLZDGYkuPn8+ye/uG8Lh6Bh+18oeu0sf/pc2AQ+r/7O6D5i7u2g2XY
	 7dvbTRKjr40s0ZudmfM0o/WMhdQq1OxY0+oT0jr98g5bVPephpvvEH0eDjV3+BD1QY
	 glt9z3/t6DP0w==
From: netdev-bot+sinfo@kernel.org
To: Andrew Gaylard <ag@ffroot.co.za>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, Wells Lu <wellslutw@gmail.com>,
 Daniel Machon <daniel.machon@microchip.com>,
 Willem de Bruijn <willemb@google.com>, Qin Jian <qinjian@cqplus1.com>,
 Qin Jian <qinjian@sunmedia.com.cn>
Subject: Re: [PATCH net 0/4] net: sunplus: fix leaks and NULL dereferences in
 probe and remove
Date: Wed, 30 Dec 2026 13:25:10 +0000
Message-ID: <179863711081.3287.4611571988647691365@kernel.org>
In-Reply-To: <20261230131828.532340-1-ag@ffroot.co.za>
References: <20261230131828.532340-1-ag@ffroot.co.za>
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

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
