Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742123;
	b=aOrpnFcMuOxDWO3WjeZFIOa0G51dQ7PQ0hMgRijPz8rHF1rFnPboRQg48wvUcVW+JU4X
	 xki/n5VWACkMc3ePFBzHywELjGK5mzfiLWyOp6PzheLpIn8KbdfF2+lpKAVWx76tb6Wqt
	 XRyH6n9skJnU8lNXXtOJfxLgkvbvsqtojwDe+WHiBA4L/I5xJApUzJju7sqjXPF3R1npq
	 pmftXy1JtkkLBtomOjB6QMZBBxjh63ZYYbVhOJxpQXBXZO3cncu1+YFx+yH1lmlvRP54/
	 PzkCbhDMXobxx70oDxsCI5JmY9gdIM4L8ZLPrtb201UifBh6Bm9uoThRLqVYPIFfbdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742123;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=tla5fPKMwtwXMN/VMgXYVNy3Apa+vCvM1qJA4VoxK6KQ6/xUue7ZpMtHXypLJ3qJEqqx
	 lK2Eq/BEbDxr1s5Q9id1nU8DHFYaGV1qm4nkIqSfNE5yjUx4xoAfR1lDOmqXoFM8LkXRr
	 PC2XLY9dC15rdhsBwlHi0rcDI2yLPkAE4VwzJKCfksAePhWlAetgIsNLG7G2VhUIiU2Hv
	 pqnNth6gJ/6D+IrzH/ZBFRnNymfJlDAXYTqVBmocpw9QiEvgnuHMW9y7p6cLfQjPv1G7B
	 JDX/0aJi3rPEHzBzhfBS6B5JW/yVK0lfaz9ZJ6OIclq8Hn5ADGDmIP+yuTyoNIFb9cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhMJP4sl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E21606A687
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhMJP4sl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 515AB1F00A04;
	Tue,  8 Dec 2026 15:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742122;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BhMJP4slNYRGaGQVet6xG7zsfweImokP0Fmc4rfVXvNBCGmaRqO1A5PLFIkdJKwFb
	 hTazT79+ThTVWXBIKT18DqFCQGROE8Eh0bcp/v7shQwMQ+3IzoW6iwEV/Oo+znYwTg
	 nSet3Cn8HKjJT26hQqIaG6qnik9gu3Il0uq4jSclOndCUEDyxfSGaLl0ots7+yiGMx
	 52J2eKM7og+blvKTyev3sLXZEn7ZNkPw9oUKBJaEMioRo28/CFzXdV7mE46s6Jz8Im
	 mBUjUOtPUXeMmwMxSqbT+7fjRN4rQXLFjNtuewv+ovnX6RDaES5C1UGxK406/n9EnN
	 ho1aXj+vH05bA==
From: netdev-bot+sinfo@kernel.org
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org,
 Christian Marangi <ansuelsmth@gmail.com>,
 Arun Iyengar <aiyengar1990@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>
Subject: Re: [PATCH net] net: stmmac: update dev->mtu before reopening
 interface on MTU change
Date: Tue, 08 Dec 2026 15:02:01 +0000
Message-ID: <179674212184.3307.15019107237852753577@kernel.org>
In-Reply-To: <20261208145747.2358314-1-wens@kernel.org>
References: <20261208145747.2358314-1-wens@kernel.org>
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
