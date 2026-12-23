Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001342;
	b=ib/QStbQdEASNZ193RIXQxy7cfeWFrhYAVHir9NhL+P8W9yQR0dyOHKfKlymP7tiy6R+
	 WaAAPcTLDDfWgMQ8eQpLzf1/Ja788KJ63lIVsP7PBoTCxkmnALUE86WT5tDQGWraJPmZ8
	 Cm3HyEFspWAG+kw1qNTrB2bLw7enIhkiwCh0mzlHmCMF0ywJBh8zjdFkh1LzSr2wIU+AL
	 x/0pm1TPeFm0hTbWG/KrVx88PfD/kMx/xAGs9YEaawg9xce6/cef1OGht6wtEcFj4p8eN
	 TdcdJ2TgYVY2guko4BHWmQlfYD/CwbV6NpG6t2VhewC6Z/7ZOvL3el4Y6saZ0eEq7Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001342;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=yrIFsrqbN1BsFS8Uw1EuLYasp12bUwVmcqpM5PWF83sWnmcZ1iPgWqppTTcGdQ3D8p0k
	 mzCwpqjA5uRAhstTgM5wFUwc5cS4jbwoqowE8Qw+ExWyqi3r6K6IiE+e9tR2+7EqMXYIc
	 K0iC0ROUhGL6qAp2D2i3w/m/GDg39waul3LlWlwOQ3TXrJyQKvAnXKTNYf/UchCGUvUve
	 LoT6aecqig7yBvhJXC53hQKHEkDD9zQMf2cetm+JVhLmmv8TMEDfe1A/A24Gnky7USIaX
	 tFJERWrpl3rryh4wQvEGNpciZUlOpCeSFP5JP08ELEf9QNje2Sh2pkhtSAsb0zVJLNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPUclOaG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4A5606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 04:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPUclOaG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FBF51F000D9;
	Wed, 23 Dec 2026 04:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001341;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CPUclOaGr1o8TUzB/YqLxnCzMBS8RD8z9/sBp25ta/W1mm2y3+UKBclNtPbxZC7TQ
	 JS73ooqvijQu0v+oOJ7tVnwaPeojiAWtCiGxURkOsvQJmBlED3kv6vvOCYLZhJ5v5j
	 cs1wpaRTBxzEPmoTadHabQBCHmP7SxDlwzqPDQaQ7K/EzUsbcYjZohR5WgTgIQHQFk
	 5cfwA4rr9AWid5AL/dnwlQ5GNLmrm11jzYfsGTFb+cBZZZ86i0ZpPDkO5PzBURJizb
	 b1vSgo4S9+o35SZvW8QIsm673W1tEhrmV4dvJ4OJ3ZBfCfY+qFY33kfjjzlVGgJyO5
	 p4BZDhjC7fJHg==
From: netdev-bot+sinfo@kernel.org
To: Charlie Jenkins <charjenkins@tesla.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Sasha Levin <sashal@kernel.org>, Johan Alvarado <contact@c127.dev>,
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] net: stmmac: skip end-of-burst TX IC while the TX timer
 is pending
Date: Wed, 23 Dec 2026 04:49:00 +0000
Message-ID: <179800134056.3287.3766017603369644194@kernel.org>
In-Reply-To: <20261222-stmmac_burst-v1-1-c247e3500dd2@tesla.com>
References: <20261222-stmmac_burst-v1-1-c247e3500dd2@tesla.com>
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

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
