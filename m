Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795959619;
	b=XTTf6YvRkIMpP0XtkJkPzLiT8QRdKx/Ak2dNp2cu/Wku0tnQeomvmBV6kg+2OKHXrQHi
	 4aQi+y3876W8Vu2R4Q3sobBOgttr/NnPfYz6MUyw24gU6miLtMwfvtge2/U+3uRdnkOPO
	 PizttXVBgWxbAFugbHpPMGtRIs0t1tATyPZdtDcfyVX9JgIfDbUL27NP+kAPgpX/Qbx3A
	 HiyGZCYyr2GiTWjULCuEJw1rDt6I05AydT0sWO3OeaGNmviPqe/A/dC7DZRC33I5uknZ9
	 35RFT2BKtGwl1mWsKAxkknpDclUaWt2nkfxsFUnyDzwIX0wAxqLj0QARSxBdJ1+NLLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=SRj9BOqAYCnF9kXcUZnA7Bhyn3OpCEdB26PQEftZvVM=;
	b=T/QMRNB4LZAG84LixY1l0z2D33An31qcy4u9roILupSzR0GvO7hrDbAs4FYm+CXUdZyg
	 T/G9ZlW4zGsQxONrF3wyAp1qUV1n4VbI2ayCD5PZYp4eYTu4ZKsPh0gzEo6scEo2Rbetq
	 u7b+HMCHqdUW+YPo+CG1+uiquIobzFZ8ZRtO/HYB/pSBU+1JBH48RLG4uW50Gm8cEKdiW
	 t7n5eK40hir3xeNDnDsOGLIoGPCGUk8vMihc0aUMXmCYEUyTt7vORth6frvJRFtFodv+B
	 E41mY0GdBIf8/KGAGgQt6snoQGANZToYgykO0CYX7XSX/RR9O/0f5CxfrzxnNFtq98g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irRxOVhB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964C6606A325
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 13:40:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 964C6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irRxOVhB
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4fb5d96b3so144480897b3.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 05:40:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795959618; cv=none;
        d=google.com; s=arc-20260327;
        b=PCIwZJ6UeRA895Ibv8QnYrV+qf5w1GZrcxrTuIXaKRmbyQ9I2rMwiaAqHyxZGWU6kP
         tbMJxWEl3sm8tVEOSKKGluKVmKG3VL9vGm7kCMyb1GhCc4UotdfWjt9DZzHr6LDd+/qU
         bVrP4GxobgeJHRThDWCzI5KlXELF9JTaaJs4Iugq+i/kMwXJq8VwNdpjBD/iyUoN8/NP
         RrpwgtUwnLCqpkmRfNujIIQRXd5ki4JAackzq3/HGHbungLGIPFHTnhg8a4TP12+84SQ
         wONepm63ld1b1Z2T39eNZW4WFavm9DlgCN2dt2m+TP2wIN6wUozCbh5Tbfyd/5in0htf
         ruuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=SRj9BOqAYCnF9kXcUZnA7Bhyn3OpCEdB26PQEftZvVM=;
        fh=au/QxI4U3sxlrRYmA/JndtfRv9U/F/u3vkXKPPx1y9s=;
        b=iAV1vpzgoG76akt7CXPISDSTk3+WBtxyaQdh6PrTufcD6lI/Gs8UoGmVErqEPUnxQ4
         ZWuG3W/rzCrgozhaHoh6cF3i91WubzAjoyW4orDd5RPmVFo2OiMYOREj94K/DZ7qz2kr
         I1XJNfBVGFG8OV4mC1fcpFx71ih0a2MhWI7IlQgkz8GOfivE/iMPkxSmzeEjuliWoFf9
         YedlOu1nS5ZoaRWbPOyvB/4j5znE2tx6GnzHIWEBsHrIGrTpsbeFLfdktr+DOaw365Si
         85WtOQ4X0BPT2ogjXEamR6AWpbMX1B/gT/ol6pptCxpkjLl368UtzCuitgci0lK/IwPZ
         Q/vA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795959618; x=1796564418; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SRj9BOqAYCnF9kXcUZnA7Bhyn3OpCEdB26PQEftZvVM=;
        b=irRxOVhBnrvO1AXI9oxFXOdSCjq+bSwc41TPeqeN4Cb4Umd84QBImdRGy59YyAAPmR
         940b7viDvk4EUrQex8RUVTHyHiu5ubqRFJsGuSHXvEoTgkltMiz9ZYXGHDsxydxqAR4f
         NkxThQLX4HcIhZfKgACf1ySPg9wXiB+HzcUXOWPksPs334FnQn+D5aJR0KoOIiBaoqVJ
         JpvFsg0L0MmRxSl6rjPC2fyjrPibVPd/0hbnEBD9bCBRYZ5G9BDRGyJ0n6Mo/3jNUf/B
         YkiT0dhTWcQgnfMpfxLHOWABpnYu/ORiReTtz04zVsObR5RH3ZMG+a209VZl2io8oAin
         lJbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795959618; x=1796564418;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SRj9BOqAYCnF9kXcUZnA7Bhyn3OpCEdB26PQEftZvVM=;
        b=MBHj30LGO+MpHUroOfSBIA0ClchZAvLwF3GyHay9lXSvkVf6CWWY43CdDV+cgBP8Ja
         x1ATiNLUD5hDSt82uK6+AS0L62E7buN4EdO/D8l91LYv8LVI5s+K0Zhli+YfZiBBoHLQ
         NmFauSxPIpLj8rdF5ofEpRWWB0ciXKVVjfg8W2wj9PVOQ0UGr+GvbCA0/98JtqMgoDks
         tgluG86Dm/QmcmXlgFUmCT/W3H13RKv1BQeO46I+SWtjjT8SSxZxfQUCEIifwaS/Kl26
         Ke2ZB3+E4CUalJ1nOpdSzkqfZsToaZ5G4IrliWPEYy8psYl3s6Aa6igVfQLZeWruOppe
         25DQ==
X-Gm-Message-State: APuU4Z+jWxaJm2ElQSv0hMkO52v3pkuSFrVoM7/aFyFZUkBuuyo/V4VR
	2+kDCm3jvaP41+s8oXOe/x85+K9GI6isvOCrgAoO2+MwjQHkG1IMtKrfJwJzvdzh6vKmeBXKy8T
	zBL5UGtrNkj4W6Obierwi6J91WnJ5JA==
X-Gm-Gg: AZFdTZee1okEGoAY4Z25Xb89iUDltfOjwD7iiZtXsfGkr9HeIENjaMD7Cb/M+iDpeee
	+iWZlhEP3xJXPsZ6dfr3bXJ26vwGZrnibVehAJ/dGXS2xdLD6t65su6d6KIUT0eVXLA4ZreOxAo
	w32s8PHtQmTM11SoIU3hwUaWCLG6gt6aVqAB/noR0GS3HVMlHp6fcWBHxmx8OSC9pIEx9qCfAVr
	TUoVvZiOqC/a9NUgStlTDdizpx3OlyRYipBkQwj9CL5oimR2ph3PE0kDluevPwRM8kXn0Miq8HC
	GJjYZRxMiKX1ZAoWdVsTecrCm6377khxv4InIy2aY/haS54w0jmCVn5Brks6SvWP1JNNN0zqaEk
	9EVMnzkNuysuSE4Qj76defjocy64JeVSv6A==
X-Received: by 2002:a05:690c:c4f9:b0:8b5:4dbe:283b with SMTP id
 00721157ae682-8b54dbe2b44mr80401027b3.4.1795959618515; Sun, 29 Nov 2026
 05:40:18 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125022643.1169045-1-montrealtango@gmail.com> <179592208502.3146.8715233436463560934@kernel.org>
In-Reply-To: <179592208502.3146.8715233436463560934@kernel.org>
From: Vlad Banea <montrealtango@gmail.com>
Date: Sun, 29 Nov 2026 08:40:07 -0500
X-Gm-Features: Aa3M54oj6t_QqDfdOgiT_mmuxJieuXFnZR6Cef2BNvS_A1z-lBOtSVSmu2Dgsk4
Message-ID: <CAODTFJSonuueXOhoX6F84TgmeGeZVTB9Mu-ULvEND91X742pNQ@mail.gmail.com>
Subject: Re: [PATCH net] r8169: recheck the TX descriptor after a vector-map interrupt
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, hkallweit1@gmail.com, javen_xu@realsil.com.cn, 
	nic_swsd@realtek.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> - [Medium] The patch may leave the same race open on the RX side.

RX was checked separately with a TCP request/response test that leaves
gaps between requests, so a frame stranded at the end of a burst would
only be picked up by the sender's loss probe: no stranded descriptors in
20000 receive bursts. v2 says so in the commit message.

> - [Low] The flush read added to rtl_tx() is `RTL_R8(tp,
>   IMR_CLEAR_VEC_MAP_REG)`, an 8-bit read of register 0x0d00.

v1 read IMR_CLEAR_VEC_MAP_REG because that is the read Realtek's own
driver does in the same place, and I kept it as is. Any register read
works here, though: with the burst test that showed 19 TX timeouts in
31 bursts without the fix, reading ISR_VEC_MAP_REG and rtl_pci_commit()
(ChipCmd) both gave none. rtl_pci_commit() is documented for committing
a preceding write, not read. So v2 reads ISR_VEC_MAP_REG, the vector-map
counterpart of the IntrStatus read in the legacy handler.

> - [High] This problem wasn't introduced by this patch, but it sits in the
>   loop the patch modifies.

Agreed that it is independent of this fix. I can send a separate patch
adding the read barrier if that is wanted.

pw-bot: cr
