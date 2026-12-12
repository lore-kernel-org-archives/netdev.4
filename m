Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797056359;
	b=uzIv8vHgCUZ+cIcBH0J8BHxXDIfOlljUiMtus+OLMUTNq/Nrrb8Bt4RsLlBJVaJ+K249
	 bJ/kWw2fJA3gLw9pGn668GJpX8j5lgbOSztNiVovdU91DKnnOFzl6jwdUI2G6rlqIF2dX
	 2RNkxF2tCUVMhxBUtsa4cRW2C+w9Q8HXFL6N/HVykatZLZINxtfopIRGkl+bBFAGLjDO5
	 CWcp6Ux+InUULoJUlxKpjGlbZlebwlr5SHzkE1A2DFLOP8KLbrsDtxKlYPmDIWjBjuC0W
	 pXoMaN8jifssoPTJm+jDi7ySZDUf/ASjIw8DjMJAIFkojRKPeKHI2ETiFJ56TzR25zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797056359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=5jOqUtNZIATDIPJwea9FmCTuJQtz+xlGhL/IGYEstzs=;
	b=DkSokUspioWFQAqXYfk+LsIbO97p+Ob7Egkf2Ms4IHoWcGlclfefk78TTMQ/lhft+DpY
	 5AtcN75wnod9kx3xC2MH2XE8CKQE22HW/0DUcFI3ctA7zo7V3P4KjyTylfAwm4m05NdE8
	 BijSFwErkCF1+QghoWCBpm/tJk6FuSLvV30sK9AH5wvN8QEIZqQ5btf08HLCIwsr+IGKm
	 C1r7Oq+XysIuK+vcgXerFX4p7oWKNvh06iIczUAZwe0Pjbs4eAlun6FcnbL+91O5pH6Ak
	 g4d4pjouO1s7+eYV7sNv80qSTjSrvrB+DgBI1T13sG/vguz9P+3QalUM4R1lY3IBFUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0KyaneZF;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98C0606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 06:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C98C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0KyaneZF
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so1760542a91.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 22:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797056358; x=1797661158; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5jOqUtNZIATDIPJwea9FmCTuJQtz+xlGhL/IGYEstzs=;
        b=0KyaneZFKV0INdWmAsnTYvqi0QEvoEKKe2/EVBrfcBhWjXZYA0hnUWJNVpN+5pFCvI
         qGq4KH9uwVkWboN38kAJOZt86w0SFZo3gvsrCPfyw0jGfUXghR9IeGJ8qhywZ6Pq84fH
         cRmYMyZwy+MFZYswDDN9Fa9BlUjHaVWbDxYdEphjrtmxqRpV4yvMNJXZP2dBa3RCw2gh
         OzduVwgKtFqq6pr/XA0ORYdJ1+MGLF80iAInYHo0Wgc3yvE2i27ng7srWq5M11lDsguN
         4J4uQbsqmMscRO/Bluw6k9WKZtOyB8j2wrdjdzMs8dBNSCbHQhSxiJRUBnq7QSAaNKZ8
         yEBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797056358; x=1797661158;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5jOqUtNZIATDIPJwea9FmCTuJQtz+xlGhL/IGYEstzs=;
        b=dEow33HqEp7rLQZgxDw/yUnkL76ooxGLB/gIMzBP3I6Zz1G00f1C0di8RKFdnfoHyL
         h/9LBAqjf/A1TfcdyI1inNthQ1Wp59jmG+EbffRAWR0N3JHmHZXoMoPTojUAFnNI0RLz
         yszd62tzvY9XQxigC9nQUofYuqyCT/pqefw83exwTMlxZkT+LVnrIW0Y9f6RXcMxHP65
         IMyeCspmRjig+tIAyrfM6hd7NNrejvkJzbdAV80Muj+IZ0FACYtYzLZxhhsCkAE0JHJ3
         HJyMVwVUWykqBf2iAp6s+M2Oq1Y37b+rboPA9Xk+P4rtASELYHoQrhJM9tfNBrS+I76a
         KQwg==
X-Forwarded-Encrypted: i=1; AL+hErGi+gPFjKQa9+wn96pmm7fyrytZwET5QNQNDV7oTHpBuqB3E+vRKSOC7Gy4MQlLZ/YvzaBHt+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlyFhvRk0oRDqJsPuwKzdzaippJaMTC8OxMyNmkuwH+chyPzJA
	y13ubzk/5K2MqNimCq6PNXLWUUq8pdit5V7slVrmazrX94JfgNhgPYWN
X-Gm-Gg: AZFdTZdbwAynGKd4J/mK8lr1GPWqsCIyRQmEawHun53UvAKAo1toLmxNvaVWhB12iKd
	B6dGJ6++eQEyzl4mqJ6AKPgMMnkjLMFJEH9YRTC3Hq+UHXWIex6zCjA6GUPzsb1IqBA2WHDIBX1
	vswgI7QeNOV073f+FnNSxX1K31ZljRojIV3v/vN5vjvevKBVX5K3IVrQ1OWd2K1fsHaVqL/GE9B
	FA6qZ/oXVCWUvE1ozgICS2Ez1XzIX86KCaT69nUctuJxvMOES6Xt7eWfVjFVTqFME7KM9n6FMfX
	NHZNpGMG+ac4Ctup1KhncQisAhWJeiylQTFSjSNOBYZVnNQiSpoSKY3zgfwcLzpVwH3N/kFJIbB
	hStldP8Ysm/jyK3iKpOaC4A6vQqqjqsTPr7WV4F4JbuTa1tYgKFx10RJEYJGXY4z5LivR4mfIU4
	aFHAEWQoBsY5hfMFzbP7+adnN73lzEqqVyMmQ8y8Cjq9WcdU8ngaUw80t52VZwjtRmSiTvh5n+q
	P61LfWMG6MAEnlLkPMCOWQyBhJPfcPUCFvHfb/7zgqBxJat0D+oc24OLy/RKbFXhI7qCGB2CAt7
	+fz0mLmy+T7nqg4kuWykCKKg1vBHHTA0fS5CVBh3cgnYpdg0KTrP5Ypo+f13HzE+pNdClJvAMBU
	P/4nb0ynq3sUfmnA0U9rAWKrqu5CcS1fU36V9X1WnUb7T1Q==
X-Received: by 2002:a17:90b:2d0c:b0:3b7:e593:e076 with SMTP id 98e67ed59e1d1-3b8dd739aa5mr608656a91.9.1797056358109;
        Fri, 11 Dec 2026 22:19:18 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05aa10sm6727860a91.10.2026.12.11.22.19.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:19:17 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: sashiko-bot@kernel.org, Wei Fang <wei.fang@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li <frank.li@nxp.com>, Frank Li <Frank.Li@kernel.org>, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Sat, 12 Dec 2026 14:19:10 +0800
Message-ID: <179705635064.412186.6531354615323492317@gmail.com>
In-Reply-To: <sashiko-outbox-262634@kernel.org>
References: <20261210060936.3482778-1-shunsheng1218@gmail.com> <20261210060936.3482778-3-shunsheng1218@gmail.com> <sashiko-outbox-262634@kernel.org>
Content-Type: text/plain; charset="us-ascii"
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

Thanks for the review.  Adding Wei Fang and netdev since the automated
review was only copied to imx@lists.linux.dev.

All three points look valid in v3 and warrant a v4 revision:

1. [High] fec_drv_remove() with active PEROUT:
   fec_ptp_stop() runs before unregister_netdev(), does not disarm PEROUT,
   and clears fep->ptp_clock, causing fec_ptp_clock_off() in the subsequent
   fec_enet_close() to skip disarming FEC_TCSR.  Conflating fep->ptp_clock
   with hardware/clock accessibility was a mistake in v3.  I plan to
   decouple hardware disarming from fec_enet_clk_enable() (calling
   fec_ptp_clock_off() only where clk_ipg is active, not in fec_probe()'s
   failed_clk_ipg unwind) and ensure PEROUT is also disarmed during
   fec_ptp_stop() without relying on unmerged teardown changes (I checked
   Shengzhuo Wei's September series on Patchwork #14799962/#14799963,
   which is still in changes-requested, and want to keep the broader
   PHC/IRQ teardown reordering separate).

2. [Medium] WoL suspend ordering:
   In fec_suspend(), fec_enet_stop_mode(fep, true) runs before
   fec_enet_clk_enable(ndev, false), so doing FEC_TCSR MMIO inside
   fec_enet_clk_enable() touches registers after IPG_STOP is asserted.
   Wei, could you confirm whether calling fec_ptp_clock_off() after
   fec_stop() and before fec_enet_stop_mode(fep, true) is safe on i.MX
   SoCs when FEC_ECR_SLEEP is set (noting fec_stop() already touches
   FEC_ATIME/FEC_TCSR after fec_ctrl_reset()), or whether PPS restore
   should also be skipped during WoL suspend?

3. [Medium] FEC_TCSR cross-clock-domain sync:
   A single writel(FEC_T_TF_MASK) + readl() may not guarantee TF/TIE/TMODE
   have cleared across the IPG/1588 clock domains.  Wei, is a bounded
   read_poll_timeout_atomic() loop (re-writing FEC_T_TF_MASK until
   TF|TIE|TMODE|TDRE read back 0) the right approach here, and what
   timeout bound and failure handling would you recommend for i.MX6/7/8
   if polling ever times out?

I will also address the stable dependency metadata raised on v2 (marking
patch 1/3 for stable and documenting the dependency above "---" in patch
2/3) in v4 once these details are confirmed.

Thanks,
Yaohan

pw-bot: cr
