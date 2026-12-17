Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500594;
	b=gZeVv833avi2acORlyQno3XtjEhSE2Il54roZE5vespLqtHhI9UgnKfsdlKAGTLZEuAs
	 YtdLPhLP7AzgdAfqSn9Xlh7xW3nxmGF52x00/PcYY1uIWmseo7lPXS/qHJmjugQp339zH
	 +RUycJgrv8Pv1wVWXdL5FTdXF0KBbbusVoXJsY7HGFG7Esi5b1BTpjA7zM6LYYiSFCVJC
	 72bSw4SMoRIK7Ue/xWkAnH2FCqRa0TA8gF2kqtGiu7QZ8TWpoS4y/5NVPSQED61O1Yczg
	 V2V1t0cnNdD+Xkbzw2jQgWGSj2ASmhy98iEyw14076jiNSolLuaQDn53fk26/n8TO0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500594;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=0Y4HQwI7Bl0i0Xx0f9Ipd5au/lgeeWHijhFb3JtzKStHp+s+gw/QychVNFLaoQRrP7hf
	 +rTSdK9pWdNFU3DoKimHAowj2N99+fQlaDJMIWTOceSV5M7dVPnh2dh580mgqR1M/rE+e
	 gnejnFqPoS+OxC51vAGnbOR4KrNrkEV/FCiEFU2kXDp4Vvqe74jdR4uvGjaWAiJJTlnRx
	 CPPLu4DVl9yvqWg6d0qDtnYKGnSywww0LAVPhHabyvSh/Rz4wy/Kww++8BJGhrNgrwFJg
	 TuamvehaukGinH9c7LN2o7apROCHxnXhmZFiI89SfRaJ3FZdMk4Q0JqV/3qQTR9bd6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQAdnQNm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A78606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQAdnQNm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED0151F00936;
	Thu, 17 Dec 2026 09:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500594;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hQAdnQNm7d4TM1H43UZ9RDBTvNHa/DiZY8uqwfArLdpSsX2fYubWapf/iuP5+osaO
	 hbXXKKbF4EeZs34NNO5TNzXCGG9RPuQj43y6azlig5owf0lCYczSRzlrUK+ubEresO
	 eMoenn2A23Sqxdg0u0Dt9IhAAMi5zW/4RWwV7F16vqxS0DGuVHqh7egolwK14pbTZS
	 oPRU4cVnTcAtPOK0wADYqPPmP1+xJXDiJ5POH2fsfrTMtJB+e4ow70Vil+P6DgY+gn
	 mlRhudwGkbz+WMiWaL3ciwqDedToWVBIG3bcpN5yjcMNvzFlgMWqPcfwddv7OtTk4N
	 mEl2eZI9Nut9g==
From: netdev-bot+sinfo@kernel.org
To: Minghui Zhang <zhangminghui01@kylinos.cn>
Cc: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>,
 Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>,
 Tim =?utf-8?q?F=C3=BCchsel?= <t.fuechsel@gmx.de>,
 Lukas Prause <lukas.prause@ikt.uni-hannover.de>
Subject: Re: [PATCH net] tcp: roccet: do not grow cwnd when entering RTT probe
Date: Thu, 17 Dec 2026 09:43:13 +0000
Message-ID: <179750059348.3303.11197821572807659898@kernel.org>
In-Reply-To: <20261217093819.667451-1-zhangminghui01@kylinos.cn>
References: <20261217093819.667451-1-zhangminghui01@kylinos.cn>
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
