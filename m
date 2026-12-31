Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696353;
	b=AotpKypnD8ZJLsFQu/cKpNDN9c4IP8WHNfdrcDQzoWhS1JOhNqSXh9mVDN/sw5L8ORdV
	 pPR/JZjUXfoI2/U/dGon9JHAyS/HpeYomZoQi1utzcWo4zcfLKGoh36zh43TkvmsVmW9q
	 zVwZzSNgtboW8UxmjptABO+g5jCijrCT/HyQZ5MnNDRvFcPSrIc10BTxgQWl3YtjSTMdb
	 EIB1+PcFl442VUABBwZTka9Q2CTmYcgAVagoHMF2aRgkDr0PyBdtNyjCh3xfzzTZI2540
	 Ylk/qK8MkKts9gU9a8snikuVyV365uPk0XbwXM1Ym26TpGhlEyEfifNoGZz/QkjRYxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Eznnc/hN5C7gOhuEfoPS+SUiaPF12XcHa78beAFOMYc=;
	b=qQUmfX6zfa05X7oOXwpVvJc7hnAXUHBa1uxHTqQyKHmn9Voa0lAc1A5X4B8SUcmGsXeb
	 yAyq6LoesEifRV3XpcW/WZObM2L4sagPsodm9pCIeRjyToxDwoNcuEtL8QhRg3iQn2c7N
	 s1VwUND7FHc2wIVGhhwY3AIVUKhpLWgWnLM3F1Y9IQimQpKdeduMifU/sialS6JI2nq7k
	 Ge2+Al5UUK90UJg4nlJZA3hM8nXEXLaZGm8maBfF8n4YhUNTiT5jsOrsKqjxTe6caxGxv
	 9ztzJOBwz3pZ8aXR1NXYYn71bmoYMRoT9PrqZ6eeugVJFuhKNLDS2gfDoaSLMyukzMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yz45jmJQ;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70559606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 05:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70559606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yz45jmJQ
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f76bb5e893so67562595ad.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 21:52:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696353; x=1799301153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eznnc/hN5C7gOhuEfoPS+SUiaPF12XcHa78beAFOMYc=;
        b=Yz45jmJQhXAlWfQ73/WiN6mDzbHi42ON9Vgf16F6K9H3/rOmcdsTqioxRpNVaYpPZx
         0PMhzBnBJqjMvqN49+KkIEsaoYiEJKdKuISIQ94hhWCL9f/cN4GVs1+myWKUFxSAfOP4
         3HB3/PUKVqRINAlpUp4D2SUfF566DMenb175WH5sgYSaNCi5HkrBZu8WHj8Z1nit8KsE
         L91QaHd/L/RWXsiBueET3fL/va0fke4qcfEA5+6PJnA2mRdTNPRlAr6KjouATXHmu1wd
         Thvnf5bpwFcuL9Yw0lkvQoYS9+PMCvEsXB0EPQiaJUS/Qw9Q6kt2dZnxazqr2JY6OuQr
         q58A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696353; x=1799301153;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eznnc/hN5C7gOhuEfoPS+SUiaPF12XcHa78beAFOMYc=;
        b=GGuXaXe+jcKIftT2uA9bGgS1EJQX/+Rx2c4OQqjVCJvl5h5xez+eisadHZJWl5BIa9
         h7uiYx1yXsQ4Zz/N9gqS7UtFAxWQFydEJqp29c8MEiw1N28uSfc4b4YRCeVzsr9hm9KS
         vH2vCzG1bjdsORkT7w0hS5MXj+PXbO8saWn/z6NYJoXa537LtB4l7qR+lkwGbukeDYt3
         dY0ZZi57vy6rxtZI4DVpSkq9RDMPBH64fv++ks9J43j4cCMCzEtxDGCNllukwmIB1JJZ
         DYq9tF4KmsJjcfkfN1O3hJiwmMgB+H3fOOnNKtcA666kqZCyXmrbS65a+cCTpCqtbmJv
         o/tQ==
X-Forwarded-Encrypted: i=1; AL+hErFg2X69aQA0SQSAv13//jERZZuUV1AwjoOORMpu8tP0dW0vwhHgxdVWbDUna6wc3zgZtlT5QUQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtAFPMgIGfsvvQcol8YXUR1X/KiLlXrZlh4Ze78Q5XqobKvccv
	ZWUtCt9fiSrv1qYnTy2FNU8EHGpTh4GXudJFBrHbnCaIR0uB/zeBk3cG
X-Gm-Gg: AZFdTZeV3ArXji8VUhglntKSXiH7GSKIl0VHz0D7y/Ay89ufXopg4styNWHc8hHESBI
	2QmgSBmndc4UWxl7+xQZ4EZTdIxa0I2dIviM1KUxlGBSwtCLO92I7KqFuquCCpJsE6HUEz6uhYt
	0bD+Z2JBDoBwJ/gGlWesfdBdJv8AQ3NiNpJtBav/1IC4xS2flHD3AXI50aj1MESrd5q9qSwso91
	kVqHEYtwHo9xHbvw5UDuqwx1pbhCCvBkZ/Qu+ESqYZwrknSx97BQ+5MFDBRWaB8IEB0YfZNsvHY
	gOnxe8Dv55RA+zCFQsSjlyBH76YvkgRRTu0RYStQ0otE0Zknw+UQvw6tZ5M1AfmdG/Icbyi4lTy
	gr7N2W8wp+XpUI92eW/GxdZdM4EtKjrUfg/tcg77WN20Sq/gEkJX4Oi5T+c9up1XPxlKF4+WnCn
	0O6/qoNNbyPtRuDw0Us+KOibIYZnFPdBsJKIqqQvqJbuARZ4WlVV62IRyqnzTOsuEDMr/sw0x8Z
	KSmMz+oBIIy6j2Fzb5/BanfN5dNvpLJu46WP6QHjSe4Cs/96TbUncaL1B34NOD11Njgf8VfalYO
	RloVv/5r9w/zSTqEKwtxXcS7JXzDTHT0YkU=
X-Received: by 2002:a17:902:e844:b0:2f5:4c9b:703f with SMTP id d9443c01a7336-2f772325f3amr227178525ad.33.1798696352691;
        Wed, 30 Dec 2026 21:52:32 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7cd43009bsm124914035ad.9.2026.12.30.21.52.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:52:32 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Stefan Schmidt <stefan@datenfreihafen.org>,
	Alexander Aring <alex.aring@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Hui Peng <benquike@gmail.com>,
	linux-wpan@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH] ieee802154: cc2520: disable fifop_irqwork on probe failure
Date: Thu, 31 Dec 2026 13:52:25 +0800
Message-ID: <20261231055225.2177068-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179865332454.3287.16967898681207677773@kernel.org>
References: <20261230175145.1826928-1-0xbeac@gmail.com> <179865332454.3287.16967898681207677773@kernel.org>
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

Hi,

This issue was discovered with an experimental static analysis tool we
are developing and confirmed by manual code inspection of cc2520_probe()
and its err_hw_init rollback path.

As noted below the '---' line, the patch has not been tested on physical
TI CC2520 hardware; it was compile-tested with W=1 on x86_64 (0 errors,
0 warnings) and validated in an x86_64 QEMU guest with CONFIG_KASAN=y
using a mocked SPI/GPIO harness (reproduced the pre-fix slab-use-after-free
and verified 10/10 clean iterations post-fix). I will include the
discovery details in the commit message if a v2 is needed.

Regards,
Yuansheng
