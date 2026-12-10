Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880973;
	b=l4K5A5G8c2ijxsFjE9+Zk1LBY7m19drQZyVILYFcBZd4ZD3dDxAqOKBT7i1jdvuqm9y4
	 bFcikeKydAhcpYNaDOYg3GJJ6TiglD10GHw5mgeMf8NbS2nrIOZubxzKVJZ9IezbAMNgg
	 xzFqu4QJlu/XZ3EEOpeiMJzvjYaTOWvwWIFLXSzLarJhsP4wD49ARc6jH/kw/vuK9+RPc
	 qGlS/1znwsyXZgY4rspfhHb2ZM/WHl4OtSXOyspKhUj0dC0avXLN6sg0mx5LKGzYFIRYx
	 qX1gUGDyypM18lvANu5LrPqyIcjMZQzb09gWmxYOjvFb76DCKLJz9hX9G43Th/08PXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H8XsuJAreBgJJjSXH4a+Le3WauoF0Z0kAip1HEKeAlc=;
	b=JLFLAGfiRcMcBJRL3wyXMvYMDUWSDiG1c5XBwX2vEH6acZh3+4JJweDFg9YY4r1+CzwD
	 PIr5ljSgINpeeroH9PJg9mLLYVqFgDFDEPiFSDG4h0JTN18NOJhdbS7mxsNkeBSpbKrSw
	 pz1H3S2Om+b13D4Db2VE4t0QovVRh3fIWLyrFbQsgCm4agNJGmkj6W986cMFSuQ9llvAE
	 X1FOMO9porDjRZ5MECFJA/Iusc0grloGiKrvkpnInIJjdRS6yxSd1wohsN7srqT6lRgSJ
	 8Riv7IK4DdFIttExz+YSXmNFpOgrIW3kCWtSKv0J+uf0VjVJT+rviFCePtx2IgtJ8mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=V2HSiiPt;
	arc=none smtp.remote-ip=74.125.227.193
Received: from mail-pi2-f1.google.com (mail-pi2-f1.google.com [74.125.227.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D31F606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 05:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D31F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=V2HSiiPt
Received: by mail-pi2-f1.google.com with SMTP id 41be03b00d2f7-ce167b4f0c0so78376a12.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 21:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796880972; x=1797485772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H8XsuJAreBgJJjSXH4a+Le3WauoF0Z0kAip1HEKeAlc=;
        b=V2HSiiPtCuV1z6RxsIKMTz8ldNlguZklCh2LbfUYObYWszpZ8HY+c2EaUKVkruCsSM
         AR3oo4prXefb3HNIYeF5hjA5pvVn15M/06AgpS9apxs21FWM4+ZdMOK4aPyyIizkGN8H
         XLKlEUBiqfI0cIaqaXEIcvqkm+aEI83wS27CxewsRr2eKcfbkKectDlDg0eAJUju/isu
         kYRFCqCXkJg95eVlWJTGCiqlF6oyUGzE3G2YP2vu9+Bs/DX/yReShgQqQGP5d8509hNe
         lULRF/N8FTcld/VngcApgeLFNuWUdpc+sVz187+iFCPkABiJgB+W0IxYGmTasmL+LnAk
         Xaiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880972; x=1797485772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H8XsuJAreBgJJjSXH4a+Le3WauoF0Z0kAip1HEKeAlc=;
        b=bHJEMpWY7RQsaIEvlftO6YDFBi/ajiKj4UFDCQzh0ZwjSqf6IW2TGuOhgK7P/ChLc0
         yUyJsadBUZ27dN6NRarSRJZw48l75EAoC3RCOMspcvqK3sN0kPdgl38JtJc3aXx3MuEN
         VHNFZIEIkaVBWMywtDypdUY02OCadnNaBHIU9iWOuLN666kQyTUs0xOeEz7UUO8Hwqsi
         lVE9HLac4efzszrkhesNdhqNhNiK6HpT9LgpWOizhngrlPF9mkelil88NvY9wTa3PmWB
         sFn1YeEuFo0bcK+bHXxVdVQ0t4glssqYIT+U1HzQB7SL3y0tMO9zeyGwx4qrFc0g3WtH
         Xq5A==
X-Forwarded-Encrypted: i=1; AL+hErEaPLbw5mEpFtXaN6u5NtuUFvZjYdw6CE2jZ/JtGaKD3qBEwHajkKNdMlwEEU9AUYwQGhf9n9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFCmYu9FpuTu1W4AN9ry7xTV++s0+2/7PJGjsdAAE5ploLpWcd
	GgPe76T6QWVU4zvd8nE+t6foVfQ+QUg8yzlsb0aXtRR67AlR+TKNncUdq4CwuoylEA==
X-Gm-Gg: AZFdTZeM7q0cZNyeCsGoeU8X3CQqHGzZBef6SPz86ED9fpoDMZkDEZxMB8DhAzjflTz
	m2rq7mK+WJUCGluWlibpwAu+kxZX2155xGXNch3E/j8vs+LPyNztTLsA1+NppKkS0WWv7pSBUU5
	CQasdDVyPPZMGaj8vjXwtOCXUYubj0dUujMLzoEQEBemP7n+zLRL9I3bg/tHLv520dEUP/6c22C
	80w5I5UMUqvjPEuN+IW1MsBWycsMO09YVVYQOX+ke+tSQsjr2A+c+FgKkwuhoiaA2CS2T3I1fNd
	2n7pXKc2s8OyHUPj/nmqGYSpfJmPn2XQq0RYUQPSHPgsw8kt13qeKnzGO865N9F5nIWFlydq9nU
	aOq335bDlrN26st2/tHpBUxE4ZtKz9puouyAIVQQ0QDHwUQlqD/+KPhlVcKvjkkFFRpmzitG+l9
	Q17C0e8Nw8+K9W09nZIX2VVff9mgSEhx9b3xSmlkRyFNK5xBvgazc23yulKBhJLPgbMzT5OP5uZ
	LJapfAbJkg0M5G7EZhr6nNya1T4U2obyovyKvTOCGZwUSmGTskxcznSRl/YZN4pJWCbnlA1Yv4G
	Xj0qsTubHmE3xej8kwe93ql1XJe9EVmpmMkWC9DRMWAkYU2Ho7ZLkCPvXpbD51dHfEpGR2ddn9N
	flL4IlFs8y8SlTKbopIQ=
X-Received: by 2002:a05:6a00:464f:b0:8e2:a5ee:b3bf with SMTP id d2e1a72fcca58-8e4fe91b5f2mr5418509b3a.16.1796880972380;
        Wed, 09 Dec 2026 21:36:12 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e653220303sm1089174b3a.17.2026.12.09.21.36.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:36:11 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	richardcochran@gmail.com,
	zxyan0222@gmail.com,
	muhammad.nazim.amirul.nazle.asmade@altera.com,
	rohan.g.thomas@altera.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next 1/3] net: stmmac: xgmac: read the timestamp status register at the XGMAC address
Date: Thu, 10 Dec 2026 12:36:06 +0700
Message-ID: <20261210053606.855102-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179687388781.3148.3101980543966460487@kernel.org>
References: <344e52398945182d0c75c2a34859e51fdbb2e9df.1796744156.git.jjc@jclark.com> <179687388781.3148.3101980543966460487@kernel.org>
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

> [Severity: Low]
> This describes a user-visible bug, but there is no Fixes: tag here or in
> the other two patches of the series.

I left out Fixes tags because this seemed a bit much for stable:
external timestamps have never come close to working on XGMAC since it
started advertising them in 2023, and the changes needed are
substantial. But after looking at the rules again, I think it is better
to add Fixes tags and keep the series out of stable with
Cc: stable+noautosel. I'll do that in v2.

> [Severity: Medium]
> Can dwxgmac2_timestamp_status() race with the other users of the auxiliary
> snapshot FIFO?

The race with smtg_crosststamp() is an existing bug in that function,
fixed separately by:

https://lore.kernel.org/netdev/20261209121054.695949-1-jjc@jclark.com/

The race with stmmac_enable() is a bug in how it switches channels,
which affects the GMAC4 handler in the same way. Fixing it means
changing stmmac_enable() for both, so I think it is better done as a
separate patch.

James
