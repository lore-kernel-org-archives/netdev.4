Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032342;
	b=IDwAwY78bSrnfJCIahi/naBFzoHMD6xHJXm9QerfNiO6tqY3jssG1E/SpBIUoexGDYuf
	 6XW/6L8czA1FxYsuR1tHEOYUtZISdWd2cz7+gPY3KBJ/Vv/lYnbReQT0cNF0MHCAUewEB
	 5ysB84o2Xu36TTvQ1+6lT621vl5Fy2RXn5+ewEFb/SyAVlFIGZJX1Ayj834U/xjkDUise
	 atexxVKAPgqcCYmteQObTebQ0omAgE1+VzxFJ0OffFPsWvRW0tYTZ/I8y1XIVGkM1MWSS
	 xNvyfRD8XS3+Ryrig3894pzBmBaMD+bHeUVDHHq77XVsblzPkkA8A0GB60AyJJLrHkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032342;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=w2unxkhBvtiZVBeyCeIRorQyfe39t910sSCJOiCwES1+81gtDSTg1IYKRmSS9SP75uo+
	 +6QZWCxlKGLcEo46jwmnwn602kXB5qkcgjES9DAcawWvFE+KFa/LqWx/NMo/gY6Vp3dn2
	 iAh1v80uKts4iRVnpjMtZNXh4GBbG5S0SYeaXxzz8vtfjMZ7koJlF0rnKS9a4VW2AvxAj
	 R2NqoAb3GtVfBjD6IY/IRFYdNAh3WQ+iTWivcXKL2XbYo803lnhACcXhKEWcX+K3X1kcl
	 DCGASeZ7cSbjtade/xO2w0rVHI3VQ9uT+vLOTceDSnAUjPJvVVmQFBgQ6wuw3EVOHAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmw3aQgD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1042C606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 13:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmw3aQgD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BF551F000DB;
	Wed, 23 Dec 2026 13:25:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798032341;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bmw3aQgDoNfzF7VcHKZXBddx1lX2V651DiZq8DhiK5Cqwdpgdb2uOYT7J2ALkJyB9
	 Oj0MOyKOFgmzAVgq0+o2LAU2QAxEB7UZcEDBQsruj6/vwB35eMXscxSCVOPQiyAkal
	 9ggmlngpjNaDbiqv7UKotzEta6/Dk09VHN80bBAM7nQfUQV0oYcXQKHpAh+P48BcR/
	 DTogDWiLNZAL2Ax5tJDH2721iG37t2Rh9Mw1W6ZYC/jw7F+7tr4MnDCwWDAzM50kCJ
	 BZK70WV1VNSdtv624ZrzFmHxlhK030t9stHiGrvohu1JqUnp9laPfryNBF5lpQC679
	 o1xAzKSz7RgTw==
From: netdev-bot+sinfo@kernel.org
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Peilin He <he.peilin@zte.com.cn>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: stmmac: restore xmac RX checksum depth limit for
 DWXLGMAC
Date: Wed, 23 Dec 2026 13:25:40 +0000
Message-ID: <179803234069.3287.10655544732108432756@kernel.org>
In-Reply-To: <20261223-stmmac-fix-vlan-coe-dwxlgmac-v1-1-f02b13b92346@oss.qualcomm.com>
References: <20261223-stmmac-fix-vlan-coe-dwxlgmac-v1-1-f02b13b92346@oss.qualcomm.com>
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
