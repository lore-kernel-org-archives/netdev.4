Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891400;
	b=13w1PXWVJJoFOIk3lP8bSS/BUhDbma06uKfoNgrIDv5/DA+vYhzrbex+mxf7ItELH5Mi
	 XS08TYfe0O037n2VFPYXsMyGFJJq5vu0Os+QlWIxRqNI5DvsH2U6zoUfezkLLj8qE32Sh
	 QD9+5sVCiARAoQ7kdSFuGIByDb0rWLFk0ALqTa/x1F9KfCtM/i3wAxIouAY6lVT1NLnqa
	 yvJBFKiaP2G2fy2WcugI9KzUb6EN4lQrxeAZ/khXy5Ih6fdlFv9NMZlLEvWHb/xmqfrae
	 4OZk8ls/eSKtcE90z2bZpWGbk1mIm5A8zr5AQYb4BVTjRPT4rV+k7GxDHvwuDp7oFag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891400;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QOAfshud2siv8oMXnKNk2DPMV7/nelA90Hp0sa2xIHQ=;
	b=i3rYpYh++cbW47wEQqu1D3HQoGKx3gSyx3Qhhlcz5rUfuzdA7POfiXFmmr9p0VbYAV/j
	 lcQDScj79jXI0LMJNkazwaal/xx5ZPQwEqPwE4GeMzp/D9jEqXcuEaAuBHTS+Siqd3oRI
	 2N69wY/pGBJ+AhBci2BGsHrF6ble8m2WWXZasybsdO0VqasdMpYxEvBMPkFabjoEzdJsN
	 QVZgjMAaDSgYSRbeWJIWndiBhyHSM6jaEIaxihr/8vD0ECu8gQdHuBFmTGksMwK69xh6y
	 xwwhGD9NNOh1iSrbwwRzIgwjfk5R/tZF3u/Dk1eb6aMNXWXUlIRuWPFglpbQ/uHroew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=v1KQeUul;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87BC3606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87BC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=v1KQeUul
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=v1KQeUuloHWdwh4GF9kDbz5vGcL3jHlDn+aGvqZoRfbrC1oi39BxMm3pTXPSM0fM4l0dzHvGbT1xk
	 W7wq7xwruQRMl09k3/N1hQEyzj2KhTf43y9GZoqpV/+jLPOiDis6uF0juezSor8iG8JqFHrdog5oHa
	 kyzBR9TuGLYDVn40=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b1a62fc564-7a9a0;
	Thu, 10 Dec 2026 16:29:48 +0800 (CST)
X-RM-TRANSID:2ee86b1a62fc564-7a9a0
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.112.32.189])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b1a62fb951-7d038;
	Thu, 10 Dec 2026 16:29:48 +0800 (CST)
X-RM-TRANSID:2ee66b1a62fb951-7d038
From: guohongyu <guohongyu@cmss.chinamobile.com>
To: xuanzhuo@linux.alibaba.com
Cc: netdev@vger.kernel.org,
	guwen@linux.alibaba.com,
	lulie@linux.alibaba.com,
	13057616121@163.com
Subject: Re: [PATCH v2] eea: do not credit TX completions without a matching descriptor
Date: Thu, 10 Dec 2026 16:22:23 +0800
Message-ID: <20261210082223.11584-1-guohongyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <1796884904.186545-2-xuanzhuo@linux.alibaba.com>
References: <20261204062855.344139-1-guohongyu@cmss.chinamobile.com> <20261207030832.363137-1-guohongyu@cmss.chinamobile.com> <1796884904.186545-2-xuanzhuo@linux.alibaba.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Xuan,

For the completions this patch skips, no: after the fix,
num_free only grows when a real completion frees real
descriptors. A descriptor and a meta are taken and returned
together, and eea_tx_check_free_num() stops the queue before
the MAX_SKB_FRAGS + 2 reservation is spent, so the meta
allocation cannot fail on those paths.

I kept the allocation check for the completions the skip does
not cover: a replayed completion whose id a newer packet has
already taken. The CQE has no generation number, so
eea_clean_tx() cannot tell that replay from the new packet's
own completion, and it frees the metas of a packet the device
is still transmitting. I have no proof that this leads to an
allocation failure — the internal counts stay balanced — but
the bookkeeping is no longer tracking what the device is
doing. The check makes such an error a -ENOMEM drop with the
mapping unmapped, instead of the NULL dereference in
__eea_tx_desc_fill(). The RX path checks ctx->meta->in_use
against the same kind of device error.

I can drop the check from the patch if you prefer the TX path
without it.

Best regards,
Hongyu Guo


