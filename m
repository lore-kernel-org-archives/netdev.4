Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112326;
	b=OWKWTZjzO8v6Xb8nt2cMw34cWYjzFl8pzQz7xuR1JGEonBofkvYQR5AXL56Dt9h74I6f
	 Qrx6nqloSmDuvPF2GpFp+/65u/sXoSLbO5vbAtMk1KrZYUGoD4sBrRtGrsGtaO73Uql8M
	 aQRpgW5mH/HFuwi1xnoZIEigowWkVFY9YuwU8dn77k+UXNwJSPP3qm1MUTyCmJyxdC/E0
	 zY0CF2hGF9k3BGz5I4ZDT/iPYpaR/R9YprExi1zoxfQdYGRrcDh3r2fzVZT7Z04+thajX
	 DwluEeXLQZNzB/wChzxzybjNNwKss/aDf6GMDPSR/DgKijxhUBaaJlqwxJcN+4HhpBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=kn1ML3oqpnIjumZAeHbp0Q1qhb7sKW8W8puhQWVAu8rLCa8SmQceOroDaHSVNmF359bo
	 M0JpQjuEt50ap0ZexQpJyof7kifxvRoipJgl3B2hQ9F0HuTW/nCr2RJ6Bx0qtl3MurVSB
	 sZ4LCKhzYl23ahCKOFZNWcwlKfp1DYs3AgkF5udWb6ckRziYSY2smMQjbOi44qoNFRt8O
	 tMIigznoy58oCda0/NHInMVLoZg6aUQdRW8Cawb9qdrAlWpw7wMVyEWff2gYEmXnJ4mKZ
	 T8qV6ME2Uq3jTDfGRRFhztfjQohKiRVXC+BgI2QPNy6GOhyC8+eWGqb2f5m/E53OxpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SwblnnaA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC568606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 11:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SwblnnaA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A5141F000D9;
	Thu, 24 Dec 2026 11:38:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112325;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SwblnnaAELM85pNsH/RWc0QlyaPtw5g8DLsqaq02tWJccu2KV5Us95N/CsDqh1NAK
	 Wo1yf0HDNirltGoy8Lo4hx9w3O+tPLGnLoUjg3Jrb00QT/OANnKcjy57dGZqJvzmCT
	 Ce2fCpr2e/su0O48g5heiBhloygFkeU/diGHf83LTkIRMlZKgiAGtox9oydOWh861Y
	 rh4b3zDXiiO2DiXf1Btj0M8GmrSjcsfhZYpYETs7W0KZ8Lif5wjqCw9h0ePFSCS+JG
	 BsZd14ygxwZn5VfOeLsaSdma+lGLH1W2tiAPEX9+V/hmNIBDdKIyif/08ju5nqok1a
	 DXHA/IFhf1aEA==
From: netdev-bot+sinfo@kernel.org
To: Zong Cao <zong.carry@gmail.com>
Cc: Aaron Conole <aconole@ovn.org>, Eelco Chaudron <echaudron@ovn.org>,
 Ilya Maximets <i.maximets@ovn.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, dev@openvswitch.org
Subject: Re: [PATCH net] openvswitch: check key->eth.type in execute_dec_ttl()
Date: Thu, 24 Dec 2026 11:38:44 +0000
Message-ID: <179811232470.3287.200296060334842322@kernel.org>
In-Reply-To: <20261224113636.647440-1-zong.carry@gmail.com>
References: <20261224113636.647440-1-zong.carry@gmail.com>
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
