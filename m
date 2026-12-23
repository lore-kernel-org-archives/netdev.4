Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063950;
	b=ZwHv9AWlXQKBYk+ySHn+A4SSiO0bO5g2G47oD+bB0rjNyOn3at2XAOJUNB0NT2IGvBKK
	 6xXj41uQuwV5tTysIz9tdGcfFFTmMjaxSAJ8E/7vFtXA2ZOxfteA1vSAaLh7Dn8FWrQ8R
	 aXsHlHYDQwvquVb3vp1tW6xkz3WHOeZ32WG7mt9ADIKaYjE0pEUyyoqJQ43BTWdiKXPSP
	 h489WS9qY/3GWXy0oT8l2mNsQd64G8gQ7cSpu3+/z8kKGUmEiVUJnA/HwYMilyYe2uqGV
	 27Hd6dkLD0/r5GKP+rS608W0k0SPDGfOAKTbs4gfkF/SI9W6O5e7zf1+pvQ35fRI9Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063950;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:Received:
	 From:To:Cc:Subject:MIME-Version:X-Mailer:Date:Message-Id:
	 Content-Transfer-Encoding:Content-Type;
	bh=0HvxUuc8i8e1ExILPQb4wxbwFwJrkRLFoyOSeCikWxs=;
	b=DLgg5YvcDyZGvwzi4gFC+qwa6CWdiaErZO30eccBLoMTT7gIoZMo58NN2G78OmxLGwiI
	 SOpLAi95f5esddt4deLrjKJ5vRYaeEuzdmDnh7KhKQVmupNBcne4HTJKjuGmIlT2QNcxZ
	 UmGWwtivtM6Z7r/OEyd0N2GetMPK3a3XzAOQzLZF6Dm7vX/cJg6n3jJV5sRt6lqVb6aJU
	 0Q7YKdNDzbQzRonaovCfCm9Q9d/Mc2fVxcoag7N27yjFPzehLa8rvgJD3gOenwr0f1UYS
	 mzKS6PGdbr3ohzUBoPm2QRT7d4vVxRvcZTQFMnKXx3KMvJM8foSFFPCYLbS0NBDkpRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=0upti.me;
	spf=pass smtp.mailfrom=0upti.me;
	dkim=pass header.d=0upti.me header.i=@0upti.me header.a=rsa-sha256 header.s=mail header.b=Mc6hW2hi;
	arc=none smtp.remote-ip=93.77.172.69
Received: from forward105e.mail.yandex.net (forward105e.mail.yandex.net [93.77.172.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0798C606A31A;
	Wed, 23 Dec 2026 22:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0798C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=0upti.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0upti.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0upti.me header.i=@0upti.me header.a=rsa-sha256 header.s=mail header.b=Mc6hW2hi
Received: from mail-nwsmtp-mxback-production-main-13 (mail-nwsmtp-mxback-production-main-13.yp-c.yandex.net)
	by forward105e.mail.yandex.net (postfix) with ESMTPS id 9E6B2C00F2;
	Thu, 24 Dec 2026 01:12:18 +0300 (MSK)
Received: from mail.yandex.ru
	by mail-nwsmtp-mxback-production-main-13 with HTTPS id JBp08G0MDKo0-pvURHnhH;
	Thu, 24 Dec 2026 01:12:17 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0upti.me; s=mail;
	t=1798063937; bh=0HvxUuc8i8e1ExILPQb4wxbwFwJrkRLFoyOSeCikWxs=;
	h=Message-Id:Date:Subject:To:From:Cc;
	b=Mc6hW2hiXERSNJsoxr24ovUpPH764EsTAxPoAQMmCM4f9Mz/Q+m5rZFxiLk7e6qT7
	 /o0ZVlr33pWqPM7P3cBQ1PWoT9lPmmrPRsr2vOEmzv6Hw4CjKpZmBITFRgpepyBWB2
	 SA1kt+8Fj/ODD9KoViXE+lkcHMgmajJaJmzU4F5I=
Authentication-Results: mail-nwsmtp-mxback-production-main-13; dkim=pass header.i=@0upti.me
Received: by mail-sendbernar-production-main-37 with HTTPS id 87d7a1c8191af9172616e7aa7bb4a6f9;
	Thu, 24 Dec 2026 01:12:17 +0300
From: Ilya K <me@0upti.me>
To: Ben Greear <greearb@candelatech.com>
Cc: linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [bug] Triple whammy of mt7996e bugs on 7.2+
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: Yamail
Date: Thu, 24 Dec 2026 01:12:17 +0300
Message-Id: <174821798063532@mail.yandex.ru>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain

OK so it's been a while and here's some new results:

Good news: 7.4 + latest firmware from MTK + patches from mt76-next actually recovers from a firmware hang properly.
Bad news: it still hangs occasionally, and WED is causing weird memory corruption because things keep doing DMA to places they're not supposed to, but I think the ongoing mtk_eth_soc cleanups should address that eventually.
Weird news: I have yet to get enough data to be confident in this, but *somehow* it *seems* to not lock up when compiled with CONFIG_NL80211_TESTMODE=y, which also explains why it has always worked consistently with the -ct tree, because that does not build without it, so I always had it enabled.

Current tree I'm testing is here: https://github.com/K900/linux/commits/bpi-r4-74/

No idea what to do about the CONFIG_NL80211_TESTMODE thing except stare at the code real hard and see if it's actually doing anything different, and then try to replicate that? Open to ideas.

Thanks for sticking with me, if anyone still is,
Ilya
