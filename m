Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000839;
	b=USFySJ5Pgkp3ZlE8ZakO4x+NrmJgRmKHfh+wuHmav9sKtzvCpWrUa1+3NdCBnWMz6Gdj
	 54LPX6t248UvgtnQhN1aL8Dr0pSW3GMEEq0UEKxWx+HvyvSbeSkFAfoQJYpcPgP/cNwuV
	 r5rFHm5lX/lotq504n1u+N0qGMUVqrqNpZ4np5geeKu9NvMoEssaiumWFOBjJVKr4gr2f
	 DBaUVxZUaUgKc0R3j1CPt/VApjhX5RqCNx4/4eqM+EE28DUtiECu7A7439eH7v0wyiM6/
	 UbqEWug18/5lRCTwf3leFisvos7ev0eSsDhveP5kAKAmnZXvA5v0npGFmsEoo7vbQkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000839;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ZJYLFMyye8UWTLI8FsK8i9QJjd9KGWrzHqs4TXbRf2s=;
	b=Fg7PHjECxRXxT8Mlby7aFnCJ2nWT27cltGqgjjrEYUNUzF0Qi0xv+Ic29h2C+jGkAkC7
	 wmp9wpaEqB74ch37s87NPBW8+rLUfUSPDyqw7PU3r1t+B+HLE+EtVBpHPjFyCVvNeYhvL
	 R+LsdoRvRHqnlrILveX+1VDWWVCZDD03lklV8jcogxOTkpL6X54RssUvPV3wRDhhKsPkL
	 xB1w1OPfTEG2nne+blppH4GuQuKHrsIKehgY/rI1XW5WO5T8pcVC3KVYVxAguF1srx78L
	 2eGrK6uSE3dA402alCvCLvFW/qXVoamK7agwh/FqgT6nIzIYxA3H6Uv+RuaYVmH0BoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iGLT83yR;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D46606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 01:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49D46606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iGLT83yR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=ZJYLFMyye8UWTLI8FsK8i9QJjd9KGWrzHqs4TXbRf2s=;
	b=iGLT83yR9qk9KJi0QySoy8MXNc5QIkEzf4Z3gGLIsR9lm1AH6mvy1/w67wbU5W
	o8FuOxnC8MTLofwc6lOJN4bxyswSg+grq2th5C0PPHnJauZO2t3d7+3SzfkIa9CR
	AcdBVdSwcfXPiEJqQmFIR8Sdmq0/OfQHMrFBUIIyRQpKo=
Received: from ck.. (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wC3_zkfzAxrX3eGLQ--.64881S2;
	Mon, 30 Nov 2026 09:06:40 +0800 (CST)
From: chengke <mjkchengke@163.com>
To: netdev-bot+sashiko@kernel.org
Cc: Frank.Sae@motor-comm.com,
	netdev@vger.kernel.org,
	andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	mjkchengke@163.com
Subject: Re: [PATCH v2 1/2] net: phy: motorcomm: return -ETIMEDOUT on BMCR reset timeout
Date: Mon, 30 Nov 2026 09:06:39 +0800
Message-ID: <20261130011500.1847020-3-mjkchengke@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179594504867.3146.1604168863152635818@kernel.org>
References: <20261125091638.1847020-1-mjkchengke@163.com> <179594504867.3146.1604168863152635818@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wC3_zkfzAxrX3eGLQ--.64881S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfU0WlkUUUUU
X-CM-SenderInfo: ppmnux5hqjyvi6rwjhhfrp/xtbC9gAZZ2sMzCAyywAA36

Hi,

Thanks for the review. Legitimate: the commits were authored as "ck"
while the Signed-off-by says "chengke". v3 will use
"chengke <mjkchengke@163.com>" consistently in both the author field
and the Signed-off-by of the whole series.

Thanks,
chengke

