Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780955;
	b=Wqunmr+jZaxknfVRQRSTSpS+E/e6Amn3KvOneuw5VKHUBFK+bUhDMXCyYVL0TX9i26NL
	 EbcOBRhhTFiTTbqISVwfnJArYPlMimbDRqpVzjDA7IAG3QBfTaLgjBygzHuz0JM6dUszY
	 PbDNXQ7gN8z4O/8cUbJVrOIBB0O2H57ZDlDa6gTsmjwgHw8eGBKsfqCVwMu0eyDob/sEo
	 JDT3Eq98fYzYmGmV4Ql8zGKX8tqZsBOz9Gw4b0uCTyxI2XZskEXWrDawRbU/mC4WsFv3f
	 qdG6Rl8D+pjp3wO8ZNnwaoYU8TQLfoJ9nWMXzdT01b+DnyjQQgSM2K78qJPAj03rAHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780955;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:X-Priority:
	 X-Mailer:In-Reply-To:References:X-NTES-SC:Content-Transfer-Encoding:
	 Content-Type:MIME-Version:Message-ID:X-Coremail-Locale:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=NmbQnOqmUkC/Td4dkbLaD1wEz+hQEKNzXCwHZdS5Eh0=;
	b=bl9iSBtoYasunifwLwTpYO36g+B95IxB6yo6BO5wH5Q/Egk9v7cV7sCheMEcEQ1L4L/z
	 zRt8t3HDmF1hj8GdDMfVTRaIzcgY5yOoIoHy/gKAKFHHYBcdeZzUE9cUBSBnpN1gIuAsL
	 uH+Hl8Mt/jr9gGd14QOs/TmMUpPN25k0HXMcX6YCq2k4wberGtoajhRlYnoOJvGe2Vp0x
	 JWxoTe0YRhUCewmi5iGCZl3KWZh4uRP+YAUKx826CFLFxjXtSNgaL6tPc9mWLWBFdPf4N
	 hYTA8ac7RxkDbSAGhp17tMZ/3gP63DS51fbDFTxp56Ix8FjzmRV4zb5p3tTBESi8osQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qZ4Opxy5;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88156606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 01:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88156606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qZ4Opxy5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=NmbQnOqmUkC/Td4dkbLaD1wEz+hQEKNzXCwHZdS5Eh0=; b=q
	Z4Opxy557Dwkdr96Mr+JcdOMx/+G0NfGUDbH0DZcAysC0zvxNW062KJPf3GUtbMH
	KU7FII2C9Uvj7Dv5v+FhK1XmPGfvvHKWEcC4zBDZtxe1bhLpUd+Jz/mj47ocTkmq
	wqFlXAQO7QBdiqgrs6LhgiOwd/DXVafFX9/w9sB6vY=
Date: Wed, 9 Dec 2026 09:48:06 +0800 (CST)
From: fuwh1120  <fuwh1120@163.com>
To: "Maxime Chevallier" <maxime.chevallier@bootlin.com>
Cc: heiko@sntech.de, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
	david.wu@rock-chips.com, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH net-next v2] net: stmmac: rk: Fix clock reference leak
 on probe failure
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <93e351e3-5a91-4725-bfa8-1bd0920964e6@bootlin.com>
References: <20261203024525.586218-1-fuwh1120@163.com>
 <93e351e3-5a91-4725-bfa8-1bd0920964e6@bootlin.com>
X-NTES-SC: AL_Qu2SBPuTv0Aj4CSaZ+kfmUwSj+s8WsO0vf4i245fO5B+jDzp+Q4CR25vF2f41PifAQqulSmzfSNz8sN1UolFRrkuWewEhJr8op6ATryieBN42Q==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <38f52a66.159e.1a2587c899e.Coremail.fuwh1120@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:cygvCgD3t8NWsxhrA_Z+AA--.1664W
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7hbigmsYs1awAgAA38
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CkhpIE1heGltZSwKCkF0IDIwMjYtMTItMDkgMDE6MTI6MDEsICJNYXhpbWUgQ2hldmFsbGllciIg
PG1heGltZS5jaGV2YWxsaWVyQGJvb3RsaW4uY29tPiB3cm90ZToKPgo+U2FzaGlrbyBub3RlZCB0
aGVyZSBhcmUgb3RoZXIgbGVha3MgbGlrZSB0aGF0LCBsZXQncyBkZWFsIHdpdGggdGhvc2Ugc2Vw
YXJhdGVseS4KPgoKVGhhbmtzISBJIHdpbGwgbWFrZSBhIHBhdGNoIGZvciB0aGF0LiAKCkJlc3Qg
UmVnYXJkcywKV2FuaHVp
