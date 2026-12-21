Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857039;
	b=MLc5cRSsIZ2tuBhXtLiHmyWnu0LjsulFXzI/TnAJRFgPejVIjcSjDu1NSXHK2QXXmgiy
	 IMSk98voVCoZdy+f28Xm9q2J+KWZJeAnA7TNCYcp37i/8TvU8UAAYtv9OWPGrUyKB/PMe
	 qbStNBWx6w8faRHiRxLN84orYJDZnpcxWN2E13eu3GedvgZtrfv7EQzTyWpo9/MpbDejl
	 EWgeBInp4Gn3rHDSPrT2dRefcXCvEoITzybCJB9LHibf/WHWnjjymUmcRICgw2uujp7k+
	 xXXNnBWcnMmw+kwoeB2V+fATOXq+PI6eEX7drqySLMRK9Efmv6gwBn49zZFc/0h2eJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857039;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=knMyQ2IP/bz5ctPu7+JGUCRdgEZV6ZWYQNySP0wcNW54sqW85puVIxQIE2rgYNzkdZpg
	 8Ba7dFiymNE4f1oCm0gMMZANrMMQSeSOvxoxW0F2c6gHxGgcIcskrIXtjB4rbelndGuq2
	 ht9npN48j9p/iIv4nBgOksDhfXlq8SKzkvYOm9qKpUds4C9EeSMyeDwktilFnUvPKIqe3
	 HnBIdUeh70xY4aLmdK9AkAoQqnZ14MVczWvbTkuUszETxhyNQ7wfTyB3vqD4BnFRBPzlo
	 6mFMRygDoG9fBKfrf0RV8LKLaR9zqV4aW9wh1m4L8iW3eL3OZMU/zGK/s/fTAIU+nKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0hQKwOy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D056606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0hQKwOy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F8251F000D9;
	Mon, 21 Dec 2026 12:43:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797857039;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c0hQKwOy7Zy5jCfM40Jq5b9UYEHVDNipC6N3u+/K4Y+pIKnra/JwELbdl8745ga+d
	 9976tmPk2RtBIglelwcZzN4KOTci1Dw4Q9tDnVHvWgsLZMRUpVNOKJpc+1CoV6d10n
	 uawZFQcYGzKjoRKreyLSuvU1WyXTSTo1fgcGxHaA4f544ypto94me1ERElBMQCgfU7
	 xEb8Bcp2411zzdF8p0zUeFOA/7o9tT0mjTRwfLQBPbCgtSAKu0fN4qP/1xFVTXK/rS
	 poGm5lL61dLL7mhZp9/7UiLM+YYy92RPMCTEU7EhttZbUPRUtIKipKV5DAd2BhcC+3
	 fZ9UIuS8EYR1A==
From: netdev-bot+sinfo@kernel.org
To: Abinash Ray <a-ray2@ti.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Roger Quadros <rogerq@kernel.org>, netdev@vger.kernel.org, s-vadapalli@ti.com,
 srk@ti.com, danishanwar@ti.com
Subject: Re: [PATCH net] net: ethernet: ti: am65-cpsw: fix double free in RX
 channel cleanup
Date: Mon, 21 Dec 2026 12:43:57 +0000
Message-ID: <179785703792.382735.13920294564113880418@kernel.org>
In-Reply-To: <20261221123929.2656673-1-a-ray2@ti.com>
References: <20261221123929.2656673-1-a-ray2@ti.com>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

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
