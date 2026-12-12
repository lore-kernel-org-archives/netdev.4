Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091689;
	b=BPLvRv/n59sH1VVXOrKKGOsxQly3YOl5R9h3TVc/5Zzuueyblo11LmKv98jwsgBoE6K9
	 0Gy2sJ7CXmMyff8aV4zV8u5LPu7xDpFEGbS/lpjRSQ2jLYWQ+GpmeHctyM4mzBquiaIt7
	 vp+bzSztFP84Mg//OqDGHJkWhcH4K7ieW/1cm8jQAqXm4f1RVIWSbjyLplqPp7XLSBJR6
	 k/isgHIqrI1pwTjdKBWHe+s8CHL9Qz+zHcHFxJ/Kbu2p1iSfcaTFa67sskirC9A3yyWBy
	 t0dwPmF4qUVkbsw/yPDkhkSBrrsue+uslVdmQ3Ykqxm2lbXYzYPCAUzOvHtM/r/9CcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091689;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=riRzlqlGVfiCR38jV69+q7XGwRKu9BQRjnzJ0YDj4SG1DZVX0YSsEKOSWe+swSw9L866
	 f7fdoCB3AvL+FDuQBhXRztYphVOsJwV8E6IU/ZjMt+YIyKr+zlslwj1Kzv0gnJ5O/2SIp
	 9RQl7zUkV7T6HcwMIam/Jy3cixZzd1vPi/g+he4Urbf8L3eFG6PyfB56xvowWU3eh7yDb
	 F4eCDFvn2fk4/XU/GlbNEP8p+0gS8VwEAmQiuY9JhwXN8rkEz7R7pf3pkcEpXyigPiZkq
	 8p+nZZttww1UcUDjhFyPLnHji3XExaEvj1x0dQcEjH/eLk9R+hMuIoGN1Ri6qh9o8wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOH4KVr1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43139606A325
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 16:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOH4KVr1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 948DE1F01562;
	Sat, 12 Dec 2026 16:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797091689;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eOH4KVr1lzmlLAMX/p9FOBDY0sIT09+cTeZosTT4zTUt0fQOi9Xy52SYb30idD+rO
	 jr8gZjJM6UBIHZc9+HJ9O7bxMtvAsMmAToiE55XJcaH/C8REYOywasYI3+1P7RKTYe
	 EP6X28GkwD1rH3zBwY/E98/9Ws+G+sacMEMsO7tFz2mvryO5zGTtNaU33hT1IrpkPD
	 sKWHwkzT4vcrrwwO6PnOA8yh8zLKkj+phNvL1ByBQvc8kCrbwKWxWnZVvaGiM/8GBo
	 sBWZV7WJUvEuQAP2Po89QO9Wm/t1orEhFzlNHLEDtr+TgYAAnXnSaNdVzRR5sxM+de
	 7/x2OjDGOniXw==
From: netdev-bot+sinfo@kernel.org
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, netdev@vger.kernel.org
Subject: Re: [PATCH net v3] net: phylink: make PCS phylink instance access RCU
 protected
Date: Sat, 12 Dec 2026 16:08:08 +0000
Message-ID: <179709168811.3307.4361811651391927135@kernel.org>
In-Reply-To: <20261212160139.1338441-1-ansuelsmth@gmail.com>
References: <20261212160139.1338441-1-ansuelsmth@gmail.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
