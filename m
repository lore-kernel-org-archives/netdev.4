Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265204;
	b=Pr8N09okjeWRKrwQStoVyW2Y4XNt0urHq6nBzIcCHQze9W4zaa+vOfH7c8+82nuRccCq
	 uMLZN/+QogElGnCod1PqFwA9qK0w9oS03dDxQA6rjtIn2Vg0eiIpRQcTCVzrDE8vQSsSs
	 JDbodIlZEV5omtiOe3+F8jMYV+hpIfWLMhK5JP2GyZI3vTiJp1/i5os2E02xeJSEzQliF
	 tn+WW99exbMKb+uyHECg8s77/YTLDNC+qJ0i+3FHWVDrOVwhZ4kM7IRFtPxGRnfrqLu86
	 k4+pXQw1WBYpXSRILeREM26EdEfwYMLbGQHCQz7hgcbCJBUf6MMCk7BIOdSH3M4CaPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265204;
	h=DMARC-Filter:DKIM-Signature:Received:X-Originating-IP:Date:From:To:
	 Cc:Subject:X-Priority:X-Mailer:In-Reply-To:References:X-NTES-SC:
	 Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	 X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:X-Coremail-Antispam;
	bh=MTX1Ibs6+86eC+jPcFZQjBOfvxm0eG3BsB04vvjWy7Q=;
	b=KXZJ821VcTv7pYEuoTWdXmKpj9Wccw/m+I7h2Bv0woS+8NiTWLiYtFGFy7fucsOOdBNq
	 kddp8k+OK1TnuZRJVdop0eEU+yEYyHSVIO/yjY70Ffq+N0hsdaIgcv3/Ei5bfS4TZhIZ7
	 3JduujVx11n94wsCfUVQIboyBcSB2pHXuY5QHVTg5l/FJtd4cx8xd7VfxFUhdWiLdhiAm
	 MQ5rZ8o2aRUPuhFYZ7qgGcSF5TQ+UmJ4Nlo4tf/+mGN1w5mp+Q3bR+gfRmgA4NopRAFPi
	 a8UgI2UZZTQQxeO7aJW0cv2rr5cQFmN2SYRVrG/p4d8/JD6cgUJw6KO5lITgj0Db4hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R6JxgDHu;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AB2606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 02:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8AB2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R6JxgDHu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=MTX1Ibs6+86eC+jPcFZQjBOfvxm0eG3BsB04vvjWy7Q=; b=R
	6JxgDHuS0ehULxn4rXZDYwK73+w2Uq82Xg/UDqg50gGgKgEJtdCnsOr1Ofk7yPHt
	6trfqClqHLLkP3eG0Bd5xoIuFYPFl8g9DVbAE3K4AB/My9pj/UEN1zlpBQe9s0nr
	GeeLUMWdiXhIMsjSGANHLU8XCVW/4vaqo0KZpEtvfw=
Received: from fuwh1120$163.com ( [240e:604:311:b4ab:b272:dd3b:715f:f01b] )
 by ajax-webmail-wmsvr-40-139 (Coremail) ; Thu, 3 Dec 2026 10:32:12 +0800
 (CST)
Date: Thu, 3 Dec 2026 10:32:12 +0800 (CST)
From: fuwh1120  <fuwh1120@163.com>
To: "Maxime Chevallier" <maxime.chevallier@bootlin.com>
Cc: heiko@sntech.de, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
	david.wu@rock-chips.com, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH net] net: stmmac: rk: Fix clock reference leak on probe
 failure
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <51b51d0f-ecc2-4364-b071-99d61f4ece97@bootlin.com>
References: <20261201082932.3199297-1-fuwh1120@163.com>
 <51b51d0f-ecc2-4364-b071-99d61f4ece97@bootlin.com>
X-NTES-SC: AL_Qu2SBP6dukko5CKQY+kfmUwSj+s8WsO0vf4i245fO5B+jBHoyyYOQnpdJ1XQzsChMAyliTWLUCVXyMhfXLdoc4c1wXm3eta+emwBJ+DKaFDrsw==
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
Message-ID: <492a128b.24c1.1a239bec10a.Coremail.fuwh1120@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:iygvCgD3n_6s1BBr5v16AA--.1985W
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7Qw-3msQ1Ky5yAAA3y
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CkhpLAoKQXQgMjAyNi0xMi0wMyAwMjo1NjoyMiwgIk1heGltZSBDaGV2YWxsaWVyIiA8bWF4aW1l
LmNoZXZhbGxpZXJAYm9vdGxpbi5jb20+IHdyb3RlOgo+Cj5UaGlzIHNob3VsZCBnbyB0byBuZXQt
bmV4dCwgaXQncyBub3QgYSByZWdyZXNzaW9uIGFuZCBvbmx5IGhhcHBlbnMgaW4KPnRoZSBmYWls
dXJlIHBhdGgsIGxpa2VseSBub3QgZWFzeSB0byBoaXQgaW4gcmVhbCBsaWZlLgo+Cj5QbGVhc2Ug
cmVwb3N0LAo+CgpUaGFua3MgZm9yIHN1Z2dlc3Rpb24hIEkgd2lsbCByZXBvc3QgaXQu
