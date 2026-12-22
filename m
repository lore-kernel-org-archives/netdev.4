Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941692;
	b=Z1JlWh+HovR37WPs/kZRYzS2FlD8riXfd+J8Bp3lZI+meTo8iF9AMG79hcMl/455f++8
	 k4tEtSpm9DliYHALTLazNLMpahZRiM5tT1Gz4aWvjLYYpY6Eg1mau3u/K5zdLtuyJf1Rz
	 TA3stjWw1QR+2EKa38vmguR2AYtyoMgfJYOmuPfPxpWAq4GqqaZljBBHjFR2xQVL6pWfm
	 x0/U3GPnsE0DyNzyuljWLHcjGaVUFCDOVizcjV4oc3lfLbVsXApuvZ6T3Ixvjpmhvv6Bs
	 N8n2QZ+gQJxa3in587yCcbBwJ9bMfQKtSTJctn4pZ0XrTRYg+mCF2HXVkz4oGf7kpmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941692;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=ANvUcqcWBeZupkX9/bvifS4JmoJjrTNtVWrawmgwjQo=;
	b=PUoY0fZ6sCcBcas6dhQc91RjTk2iZiyqApi93INl4c1j9adxMbwCySYsMoS2aWEao479
	 NBoO29Mlf9E1zFbQH0Ay/jFwunJbYLmtMjhd1RolGK1/JDsSGnQXo/G7ot6Wh/nex4iaO
	 mRbgavyPA8nTxpqe3Y5HKy8jEbTCiuFU2IUv8q/bV+1McaeZqE7L/s5uW0wj1OfniTh9O
	 UV5YTjHNI58OV5MNlQZg/iCIkf/zjiYoLrmt63lfxZdqbKecRgBuXxQFMyHHAFDnadD8v
	 SX16lE3A7VjPxeo6swNaWg5v43VEOXvNIJrQzKA1rQqRYPgY4SXgxne4VqbClQg5rEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ugreen.com;
	spf=pass smtp.mailfrom=ugreen.com;
	dkim=pass header.d=ugreen.com header.i=@ugreen.com header.a=rsa-sha256 header.s=pkvm2402 header.b=pv8ilRJR;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D765F606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D765F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ugreen.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ugreen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ugreen.com header.i=@ugreen.com header.a=rsa-sha256 header.s=pkvm2402 header.b=pv8ilRJR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ugreen.com;
	s=pkvm2402; t=1797941677;
	bh=ANvUcqcWBeZupkX9/bvifS4JmoJjrTNtVWrawmgwjQo=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=pv8ilRJRJKw5QNonmmnApbtgYYzCYsPc7lS/kClolggc2aJA7ShnhGwNLCLs1TkPG
	 IfNpNjZ9qs8iIedo4vGLIPwNQF+BvysLYiaxj/Xpf0D0mYbq0zKbxnlFgXqBJPvzi2
	 /lmncBrAAzqcC6TqGtZIIeyFL4svMCMgYk14+csE=
X-QQ-mid: zesmtpsz2t1797941665t7ab5877a
X-QQ-Originating-IP: UaO89Yg4G1+m9jfzy7pOT+F7QIpUnTFHfQ67+mlHgvE=
Received: from localhost.localdomain ( [183.16.144.171])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 22 Dec 2026 20:14:18 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 15161440480119892238
EX-QQ-RecipientCnt: 12
From: "swing.chen" <swing.chen@ugreen.com>
To: Richard DeFrese <richard.defrese@proton.me>
Cc: Hanson Wang <hanson.wang@ugreen.com>,
	netdev@vger.kernel.org,
	Heiner Kallweit <hkallweit1@gmail.com>,
	nic_swsd@realtek.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Vlad Banea <montrealtango@gmail.com>,
	netdev-bot+sashiko@kernel.org
Subject: Re: [PATCH net v2] r8169: order TX completion reads after observing cur_tx
Date: Tue, 22 Dec 2026 20:14:12 +0800
Message-Id: <20261222121412.1038373-1-swing.chen@ugreen.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217201841.807855-1-richard.defrese@proton.me>
References: <20261215054141.1102872-1-swing.chen@ugreen.com> <179749697004.3147.7533372420061426373@kernel.org> <20261217201841.807855-1-richard.defrese@proton.me>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:ugreen.com:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: N7zE+17nr98Tnj8GI7jSxHGwSURNVsXd+SE6DyAQkh71qqevFKtkwkpa
	eR1JBLzQ46bPx9j0idsukZowQnknu6SbFWLa7gqoSaHwkKJeiIyFPuZVgDZPoT7CHlED8Jp
	SkRy2dAxYwK0DBsYutwfTewMGsqiKpwOLF1M4fxuunci9VAqXN80pFEIPYhDB/tCLGmNiNE
	3/whVJz18Bk2zuohfUsLhYr/eQQCa+PmvDwvvN084zjiVBvedYmEDFmxOjbnl28PPg9pCNh
	XnqqW9HOi5qYfSSKfPA4F/W39fzOsZFFjRnMSAmZ1j/H6NSyngBbC0XO2EEOg13y4dXBspq
	StvOmp/r0hEO/IcenWpzIxcycXYFXV/u1upeEbxL9Lx4/In9jnVQWKkc1/a6v6zzSKV6D6n
	6AWrs9f/h32Cyp0AEQwYqc0bCe6OMgVroK99qnIbm/ip4iayfFrB4YTaxrFwMgMLCPw5E0Y
	j5QvUwK6xYQmTnIc+On5090GIzqZmLnwXcM/zf40uqZ1Se1FH3PDZf9j8t1DkG5lgvL5r+2
	1eD/SmjcC042HgNpOYFV1XbR/8lgAVgFFYyh99A4Fljy4+7p9f5St8BIPcp6dNz9AXsgW3T
	fOnkxi6i7VIc8nnBsOGHVEwGy1j4XAMcLvWLJRv2KjTfVqWzz26tb+Udwp7yGEV7JbO63y6
	bDOLcXZp7cr8OCMiN0Vzj5cIZKEEspbLV8DEKcQ2CEtLZPB/MtzHAR3k4PkpC6TpAjOWT6g
	WxP2qjjdLfpOc28A0R/VMhbXhocsdphRg0qUnoHG9BoIVZ24GEmNPxL60UYDe0knd+z21oB
	i9+I85mLBxoyoqkDaqT86MrID5iLTkYRyWeK0H5yhu9hEd8ZRKRlq2w3LR0ahCXrwtA5+pa
	E3E8+WiT8j7JvSqJbBHOrHqeCERupBCwEiO7QsaDlGFQCHXGFg3PE3CIJwj1X7HvAvqxHGv
	/lDE9yIKggfZTvTo2553sezkPfiV2xeKSoP0lEHcnWS7VOmzhuTddesqhDmBhJoNIblszw0
	pR084NGl6yKORkqz91VY/AcfPu/XLwRFrwtldytNFmp/5SBfwomBnvlRns26TtXd3xB4mGY
	Q==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

Hi Richard,

On Thu, Dec 17, 2026 at 08:19:39PM +0000, Richard DeFrese wrote:
> My 0 of 200 result says nothing about this direction; the reason is
> below.

Thanks for clarifying the difference between 6.1.y and net, and for
confirming your Tested-by.

I agree that the acquire on cur_tx does not order the slot cleanup
before publication of dirty_tx. On net, the queue wake barrier comes
after the dirty_tx store. The reverse handoff is a separate question,
and the 6.1.y results do not establish whether it needs a fix on net.
I'll keep v3 focused on the observed cur_tx race and follow up on
dirty_tx separately, unless the maintainers prefer a two-patch series.

I'll also update the commit message to explain that premature reclaim
can unmap a buffer while the device may still be using it. The tests
showed stale descriptor reads, not that the device was still reading
the buffer at the time of unmap.

> That is Swing's call. Hanson's report raised the missing barrier
> that v2 adds; if the tags stay, the body could say that the
> BUG he reported is not confirmed fixed.

I'll keep Hanson's credit and describe the dql_completed() BUG in the
commit message, making clear that the acquire load alone has not been
confirmed to fix it. Thanks for pointing out the alternative explanation
for the 60-byte discrepancy. We'll check our vendor tree and the logs
from the affected units separately.

Thanks,
Swing

pw-bot: cr
