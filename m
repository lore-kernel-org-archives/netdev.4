Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818845;
	b=INZ7Zp8hPkWHOUcrfDv9MK8usQCEvKANqZRI8yr3SOZ1K54xzz3pjcBL7afOjo1UjSsG
	 fqXgb0veDsH5MDUPmuiRCGOmoejMg7O4E5yrlUchQ4LV8wjXj4YemlShg6HMOUwFlCNM7
	 RFDFEvaFEd6Fg9kZkyDupp70RhZHgX6PGH5tecEaZlvg6SxJnJKlPNQidBhv8HI6ZJwTR
	 oZmg8MyGBsmsc49cIa5DbBhVrXpn8/TgTbpVyzmPiW9KuIbCF0zU2hyQee9fzdW742AKZ
	 qbHIhgtTkm79ef2pds0yrLrljGr8WWgigNP22KUQ4votRrnH77NYoUM/njMckaDFFxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IC3aoKpe51BbvEaCUYp/D20kCwc1lJ3xieyBDVGeFoM=;
	b=X20QrlJBkPyJildY9VNfx9CQ9x2ni/ybm97qbwzkRJSeKoQw+PkTtVzmvKVw8QmYMGuH
	 8oLE+tNV7lz/A7ep3QC6ABPg3N/t3o9NB4WILAR0vglNpQ3r9GBNJLRZPZkdA+a78Iyj4
	 6MDCvccuz1+7gXQUtzwKKjesFwCi4UW/n45nPQzi4j5f1RLexu2uQzdaLXKqMyz+aZr2q
	 qvduZMOEQw8SpGmoLDya+IJZ0dxUVZLKhqh+Z1Ggep01tvMzCmf1VqLxGIVVmsm7NCEYF
	 UV4MjyYzNSA+/1/dPzfETgxaqIwq3AtcxsyOQgqBZia+CmRqkb7vAv0cEOAio/DkBJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CicxX1Fj;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F6B606A339
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F6B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CicxX1Fj
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f066a193bbso7142005ad.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 04:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796818844; x=1797423644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IC3aoKpe51BbvEaCUYp/D20kCwc1lJ3xieyBDVGeFoM=;
        b=CicxX1Fjw4VBiK4qvMonA80xO3MoSCdD1rI8Io6gc5YrGE/4BkMqQrsxWI7KW9lMt9
         D3jtntDhKNc1lKRn0C6UU8CWznvv+F02M0cKhP6mS/QjKSwS0u/4B3rWJ8N99crCLg4Z
         VaTTxX2pgjo7kAxjB49uJt8WXX4NZUuzbroihhQmSL23GoUENe3kpUAPixViuLAmsqrI
         ULiyN3DvYiCScsUhf9Cof/DInVtfNJ2TiUkSSWGJwSjZc27ErBy7rB6Rzi6KMkmpPXuS
         OPzIiYhiy+1fBTZlLnrXEwfFDbjtXjaDCt0gH4TdZH5odtmoucvBYkQ6UPpuyD5t9Kid
         T++g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818844; x=1797423644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IC3aoKpe51BbvEaCUYp/D20kCwc1lJ3xieyBDVGeFoM=;
        b=A5C+hpNDW9cQO+aHU2tSVwO7EbOH2OsyYca+gohBQlHbsNkTOMMz1WFKq/4JxuZh3L
         WHQLL2FDkDeWY+rw7VgMdIInx318/5ggaVcVEi1VdYcg7GCWcAwqg/1IXVWV/qlYuH0b
         uDrg+OaOvvP0Vr/J93zOVL03fHN5eDibtn1Xq9VuxHceHSwcBGELGwFtj6yVEcyAyowS
         2uGG3x1V2ragt2hJ2kAbbbHW2rqVYm3hgrxiHp6801qyvYqBNem3UIz1RkKx2sOi/E3t
         +CDx1XpSyyNPWWSgVXJnIyjXcarjX+6vnIxkCXR2gwWeax6ukz4Kn8yE6I5hra/SOZTw
         pkHw==
X-Forwarded-Encrypted: i=1; AL+hErEtUqlOXUZQ5RbplFb/QM+5Ie/0VIe9ZP3KyrS06/Y6hAGLPt7MYCpGdEXsLIKs60QkMY3x7Ko=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQjR9WqqsXBkMS4boBS+wtmh665jwxPcmdMhRddZA9lNJPg5y4
	jyTs/SUkF09teKYPqyciCS2fIJV4iXhvkYyXiXxt6yncHP8jgMVezX45b7TX53XkLA==
X-Gm-Gg: AZFdTZdmisdVgbtz/Sfthn1DuvrMALuCRVt5UZQQ3ctwmes7S5Ip8MTVTq1GuxB+iOI
	FcC1xXK6rWdcCieNdRnOL1J9ghDwiKmC8pGyE8PHMPfSw0iexW/wMzYUao3q7P0jdFxDVCgVJlI
	jbAVumF0sKuztZYrAaKltvk5rd4U7hCYd4b88atxddJgKPczS28iJaLYUcGXv9kWZlY2c/yeYeC
	O/z34wvw6T2QKQzgJPchGoWzFXYw60m0iO3qEpbueO28xyv8xOcw/SXmrud+LILmSOGqbo7ehdy
	yDD9zHq0msIlbenCUl6xM5PQsmBoTxRAXImNE0iiH820f7/Y6nLh+7btzTN4Bn+VNWFtu9qUyOl
	wycRbQglQOq18SFNPdrH01w58QgkS8wpfXsy9dkMRPQksuw7x7/P5SNqlxIBDAjBbxh+GuRCuJO
	vmW2GmP1Y7+LFhsrRmCL4FHTlRXPrGYR4eWbbR61E4solcg814DeeVTsGbf8r5OrnpgSDdM/NA8
	n7v54PYTWmndAyD6n9vxF+lIKEzmVCvpcmgOJdY3DWD3Us42F0s+Z+bf94obtbbkQSycA3p6ZtP
	UJ8ZwMw6kkzqeFPpMWFdccy39k+a1LNI1863YImQ0vZv7r6xSzI5f0Sr1lM1T+P4dcFP7TuiTiP
	/Vc7rsbXmEJw7aJSzctU=
X-Received: by 2002:a17:902:ce10:b0:2f0:41c7:9a3c with SMTP id d9443c01a7336-2f42c34a734mr28670345ad.8.1796818844149;
        Wed, 09 Dec 2026 04:20:44 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm15273035ad.60.2026.12.09.04.20.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:20:43 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sinfo@kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Zxyan Zhu <zxyan0222@gmail.com>,
	Rohan G Thomas <rohan.g.thomas@altera.com>,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next] net: stmmac: dwmac-socfpga: complete cross-timestamp on ATSNS
Date: Wed,  9 Dec 2026 19:20:36 +0700
Message-ID: <20261209122036.697431-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179681840417.3307.17961277355622656919@kernel.org>
References: <20261209121054.695949-1-jjc@jclark.com> <179681840417.3307.17961277355622656919@kernel.org>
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

> - How the issue was discovered, e.g. hit in production, hit during
>   development, syzbot report, manual code inspection, LLM or static
>   analysis tool scan.

Zxyan Zhu and I found it independently. I found it during a local
Sashiko review of our XGMAC external timestamp series:
https://lore.kernel.org/netdev/cover.1796744156.git.jjc@jclark.com/
