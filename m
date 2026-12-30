Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646754;
	b=YMjFWJDfHlZuy+KGnjlprBEqJiGMYug0FKPaaavdwEBuUgy9yisKupuieI8hVYqvwf7q
	 rtjc4NROvCzBi7/eTKlTkoZf0biExoykieBhxSAjEAjGvsDzehvHkR1blrHWUG9k+wOkp
	 Cx0+WYMdhlq4scMzRUw9DyUcQim2EVnD6exRtW4Knv+OdbL4goA8dDtPsGojAPTEJ4nCX
	 zPFQBq07YN0/A5bECU8elQcLFZ3StHOFy5JKmAOpBtWha3sLnFXhDtVGtvBHpYspnCCNE
	 sik9vURP9GkS76OZtJFWb67yi42lFJW+Ku1Kl7lpQGFFQo2QKQqYEUDIB8BZnClZLSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646754;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HajWmugJYxXJDU/7+VorbUGDmLwo3hUbYQGYSc4WfF4=;
	b=BVRj+ElHlcgtpBgsLPJZmN1lJu974DIDUlG1CixGQfRNd/QObgnnR0RAaRxmnrrlporg
	 42p+gFVPFKVSMhAHSF6bUGhw9fVLg0Ut5SU1igRorSy42ee1Q/youASvqpQ+WJCj6rsHm
	 7zCBxOQ8OwbOEdjrFZbi3wwvfs/14Bk78HJRn/cAWWl9Dgc2JsvBPQ1a3t41PkdCnhcyx
	 CyRg7VDtg4dgVGz7NHehEeQiyETuImYSH199rgudvZRaZ+MF/VbkpRIkcxnlbvebSz2TO
	 MvxEDH+ydAU6UeOq4KOZ1VHElAnPOO55j8pbvwvsn2XAGGyOktWAyVHGkEebCpjXEeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJ9evftM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA653606A683
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 16:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJ9evftM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ED601F000DA;
	Wed, 30 Dec 2026 16:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798646754;
	bh=HajWmugJYxXJDU/7+VorbUGDmLwo3hUbYQGYSc4WfF4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SJ9evftMw34VWJ8SeE65CEKfmlbsDs1RRvD+nsyhNE3eOOf+rP4BQ9UZqklakbgbK
	 HIVntgsIM08b71n34xIbs1WYgowWOaXWFZUCLEC5svBZofPtfFS6THe8FQi3vb3phQ
	 GJjrxaKy5PAEFUTby/sfil9awjhI4tTeCTG5TmxRJNLGb7TPvE9fDD4TccOWvadk+W
	 /fnIyA45aWVE2jliN1Z0NU2KiPm6PUAXO5PzNb1cgPUqVaDlYldWWtdPUQJchfp2H9
	 ViAKiKShaohI5UZP8MFgNWLQTho7jLz+F56XM6HO8cJ9P/qFUpC3TI6F4zs+8OAT0B
	 oF2QBGDb5eKiQ==
Date: Wed, 30 Dec 2026 08:05:53 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Anandu Padinhare <Anandu.Padinhare@electrifex.com>,
 "maxime.chevallier@bootlin.com" <maxime.chevallier@bootlin.com>, Lorenzo
 Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
 <davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
 "pabeni@redhat.com" <pabeni@redhat.com>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>, Nazim Amirul
 <muhammad.nazim.amirul.nazle.asmade@altera.com>, Rohan G Thomas
 <rohan.g.thomas@altera.com>, Jakub Raczynski <j.raczynski@samsung.com>,
 "mcoquelin.stm32@gmail.com" <mcoquelin.stm32@gmail.com>,
 "alexandre.torgue@foss.st.com" <alexandre.torgue@foss.st.com>
Subject: Re: [PATCH net] net: stmmac: reset the flow action before parsing
 it
Message-ID: <20261230080553.2ef90cb0@kernel.org>
In-Reply-To: <MA0PR01MB9217AA53B80DEE7EFAA09B3DFD27A@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References: <MA0PR01MB9217AA53B80DEE7EFAA09B3DFD27A@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 10:52:54 +0000 Anandu Padinhare wrote:
> tc_parse_flow_actions() only sets STMMAC_FLOW_ACTION_DROP in
> entry->action and never clears it. Since commit 5536d7c84363 ("net:
> stmmac: fix l3l4 filter rejecting unsupported offload requests"),
> tc_add_flow() returns early when tc_add_basic_flow() rejects a drop
> rule, e.g. ICMP or IPv6, leaving the parsed DROP on the free entry. The
> next L3/L4 rule in that entry then gets the inverse match bits, even
> with "action pass". Without skip_sw the rejection is not reported.
> 
> Reset entry->action before parsing the actions.
> 
> Found by an AI code review agent. Reproduced without instrumentation
> on an ADSP-SC598 EZ-KIT (snps,dwmac-5.20), with eth0 up, hw-tc-offload
> on and an ingress qdisc:
> 
>   tc filter add dev eth0 ingress protocol ip flower skip_sw \
>           ip_proto icmp action drop              # rejected
>   tc filter add dev eth0 ingress protocol ip flower skip_sw \
>           ip_proto udp dst_port 5001 action pass
> 
> devmem then shows GMAC_L3L4_CTRL(0) = 0x00310000 (L4DPIM0 set, as for a
> drop rule), and 0x00110000 with this patch. "ethtool -t" passes as before.
> Kernel selftests were not run.

My LLM-based understanding of what this driver does seems to agree with
the Sashiko comment. This driver is not implementing "action pass"
correctly. I mean, the LLM-inferred behavior is that "pass" means
"drop everything but what we allowed". This does not match TC semantics
and is therefore incorrect. We should just return EOPNOTSUPP like
Sashiko suggests and perhaps revisit the pass support in net-next 
if necessary?

Anandu says "found by AI review agent" so I assume the feature likely
has no users as implemented.

Maxime, Lorenzon, WDYT?
