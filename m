Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899573;
	b=G/7xiNTGatVr2YvvqRIIeL454lP3AXOttLtigEBwffsr22A88UcWCZ7yt6KaU3DzkQAU
	 noIjIMp5Ldy7i75ffvznv1YQ5vQ79hF4SJ1Yw9KLvc2Y5bONzJ9pE/sa/KONiHLLwvGjg
	 +RG6vCH1wTonFPY140Bhp9K4Ur1oEdjTuoxgF8kdBfxWDolHALPN4fJakZu14X+2l8Pde
	 UTqiePbEI10b8BDXrxNlpOdy7SARt2OXZygHwXIAKTxf3PkZGbxHoazicNBOVweZmKqby
	 cIrgmzvLFiamO79FRXeahmddtkSjgRITx7m6JgspYhyJQvQgBVcKXveM09Jz0q/dZ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899573;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=fqStRfpW/8JVuiWPP1aVaknvGOCAPt55YRjjs5973/9Qgbv16OLqV39zHNaMOnrj3okM
	 anHYycRg2xMG9EaG7DhnRd24X+fiuS8Rus7spS3l7fuuz8q5Ka/wWH6gDEoXv73Oyqots
	 tRVKVJK194CDzeotDUES7V1s4Y5Z9IGyEntPx4Y4ETlFBxEOwGgam7ad2cB7YG94xNZDn
	 F9TTnPbGqyfd14XmwJqyP2qrLCpHix14E4CDAcYMW0jZ7h554EysmuNvluc7xr9ZE1Wav
	 SgPK6lE9GPdotxAZviBn+b/1ex4XcE/hJYoEG+cqH+c+WK2LL05Y6SV9+CViXD3mswA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpznklQV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A0E0606A31F;
	Sat,  2 Jan 2027 14:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpznklQV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74B761F000CA;
	Sat,  2 Jan 2027 14:19:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798899573;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dpznklQVD9h2wrQe61O1DS70v8l/Ln4Tce+XsRkkiUd1iv5sRiK9RCOKTUCcIseis
	 HTxjLbwYy6QLqhH0OUGVeEhU0MNZcJwssfIn5parxcftcKPikHkSDyYRtHEpEX11/k
	 MOvp4Yzm/n51eSfIUZ2SZwE7v5ftc0iGzOE/SqEu2LYWvIsn9lC/1VUZt++C5xVhwE
	 9dbmzPtkZJKMhVAmFyueab+w5DWs+f/YonXVwinQUQAuiBwcPHRtfiyjy1p6OUzJFZ
	 FZW0D2pa42uln5N3IAnSuP7OVpkBEkZ/ks9pSErEKrFGdUxOjOINQqocE/7X5qtob6
	 xQ8QbnTrc7VPA==
From: netdev-bot+sinfo@kernel.org
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Masahide NAKAMURA <nakam@linux-ipv6.org>,
 Shinta Sugimoto <shinta.sugimoto@ericsson.com>,
 YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev
Subject: Re: [PATCH ipsec] xfrm: reject migration of ipcomp fallback tunnels
Date: Sat, 02 Jan 2027 14:19:32 +0000
Message-ID: <179889957203.3287.18092279171570758742@kernel.org>
In-Reply-To: <20270102141302.325923-1-dennylin0707@gmail.com>
References: <20270102141302.325923-1-dennylin0707@gmail.com>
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
