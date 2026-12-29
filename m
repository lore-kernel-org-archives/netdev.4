Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509467;
	b=uoExkXWcXRG3C9h8+DDiNmJ0PFiTsPA4PRClsmyYW6ViC1XSJLYE58WQL9RTgkVL0CC+
	 WiqX7gLueF1eT+Plrq2bF90CbFbc25Gwz29NDkiGDGRcpRTvpDR+qCtjCdxWdqUAkvIjJ
	 iWyOC2Qspei4bLbqecbtTm3TtfRfL9HWkGeFqaCVvgwKlAF54eahvPpA+GiSDvaub7ruu
	 I/lRye8HWSeIWUDT5Tvw/Au8w6/ZotVTMNwwQF1wa3QLGMKm9ZFYWx6vAkZCvrEnp6cT0
	 MymXNGNdQ6lkO85pX4nPRpi6/7Dokf7p+sgd6aZWW8OuwDNtmdxKNRpbIxmEOlV3kbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509467;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=eSMc6qdnte979CCMQj3udryuIM9GERZax1VIHJse6kM=;
	b=CzQozDLfdF6CChAj6k0bPmoAAxTK/Oohn29l5z9tAYlLaEk2OEjcezOlM7JJppJ9FU3e
	 ukiOQIKAMXnblpW3cUtOkncb0v9ALlqCsMvHSwG64orVz2+XHQU91+jYyr4JdqE79AIrP
	 eJThr8Br6NEFrIpm+AuitT0M10cg33YIyMeL8zwGuMtwTvOAB8HlWfuNN42mDJaF94PGy
	 yBriN83KaOQAN/8oh1CIP0m+ELRagy9c0gxI0uEuIV71PKExIzwDKrd83pOPtdi6vt969
	 kfneE9VptOTgygB2LeYgJRtxOSsB0l1ejW+zdd6WKGnZFIlm8ehIUdVqQlHAIo+9V7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b="cLRj/XvM";
	arc=none smtp.remote-ip=136.175.108.164
Received: from mail-108-mta164.mxroute.com (mail-108-mta164.mxroute.com [136.175.108.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4B3606A692
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF4B3606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=cLRj/XvM
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta164.mxroute.com (ZoneMTA) with ESMTPSA id 1a2bf84571f000b42b.01e
 for <netdev@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 01:57:31 +0000
X-Zone-Loop: d4196b1935cd3e8f6410ee81333c61791379db5ef165
Received: by filter007.mxroute.com (Postfix) id 4jyxD36vwhzWZYy;
	Tue, 29 Dec 2026 01:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=eSMc6qdnte979CCMQj3udryuIM9GERZax1VIHJse6kM=; b=cLRj/X
	vMR/cw4EZGeidaQW8KpNB+qOG0wLMFiqFTf3B6tSN99O7mgipDyBCNYqahkj2rcWkJv/rLxuY2Ycc
	ua8pYzDQbz2mfxNi1WV7ylNdSrQuRtCv9otfJUvPZ+wP2TO0wCvSCKTS5mk/BLD55x7hAMIVm1WUM
	7ArOUy6h057WDECqqG+pfFUl1piS0YthpaFst93+4HvPhIQNmVAbI/J43xzTD3XWJltoaGIKRPvAT
	aQ5gVc5m8J9f3aLl5EXcSZyAflrDvu0tYHaUE0OcXG0buEZwj+tASkVPZQMBDq7Q3EyCzcy44dwOT
	p8/2gTI/ue0b6KHJSA8jT2TFdv2g==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xiMSo-0000000BuQZ-0OG8;
	Tue, 29 Dec 2026 02:57:22 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: Jakub Kicinski <kuba@kernel.org>
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
	Toshiaki Makita <toshiaki.makita1@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 0/4] veth: turn off the peer's checksum offload while XDP is attached
Date: Tue, 29 Dec 2026 02:57:07 +0100
Message-ID: <20261229015708.367427-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228172340.5f6d3440@kernel.org>
References: <20261228224107.3297441-1-valentin@devling.xyz> <20261228172340.5f6d3440@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: valentin@devling.xyz

On Mon, 28 Dec 2026 17:23:40 -0800 Jakub Kicinski wrote:
> As a rule of thumb please do not submit more patches at once (+1)
> than you have gotten accepted upstream.

Got it, sorry.

I'll hold off on posting anything new until this series and the SCTP one are done.

Valentin
