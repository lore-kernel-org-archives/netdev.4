Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797523575;
	b=OqQSQdU2h32ggyyMDtrtRrcTuRMHXcllbYfJ0JFxq49KBLUD0zUcQqwnI5hpC86Hbq42
	 YA1QnshNPMzmK+GkjKfwMagiAmmb20b8HB+3Dv/oIQ7C8N1ays5Btlz1iLcrM+vhjAtsL
	 5Ak0Y79Xsq2K/sELZCBheFfyEww1hfNBjANowIsSyOcZyKAzFgnFxH+Hhap8c2bZ4t3Z7
	 f46orpnVWadsT8UwIg6sctcwRDcU23g7wWraDq5Z3m0C8MQQS66SB0fBd3GnIvV6u6VLE
	 3kIVWZlaKnmTUDPNFLYPydkHg/LNFmX+q7xAtDnQxU/H7ag6lOkDbzBiDuCkKMmEaDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=o9JeFytlGEW8wsVeTjqhl8MjznAyLz5icinlxkWw5Ek=;
	b=yzP2Ic0lfJD8ezXSFS/GsXOzerxT2aDeay8dHpx3MycgNhyaF92Sw/k24Q4THmypNEJo
	 RwKEB0flEQHyLcp+svwAma+B4MyeysCiXPonhGFY+D0tc8T5CMxUpcIeR+S+AtQFNs05Y
	 90PECBTFBRS2haZdTDfFp8dQVR7Unz9yGNjh4XclHiDYir38O6tG11YpdhPaXMEZUlqOQ
	 n48X/X7rmeN6+rlqxg76K3NlJl8qkfZUPMHr/81cfVKE67UXk/A2mYWy7qvLxqekVKeSY
	 DtlwAsFeW7RC+0urdp5iI1V2vNwN2yaHU/hxU5d87zs5YQctC7HlNIoT+zcToRSKsZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="XXn/Ext4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BFD5606C247
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 16:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BFD5606C247
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XXn/Ext4
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-50a5ee7e950so478577fac.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:06:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797523574; cv=none;
        d=google.com; s=arc-20260327;
        b=EM4Gb8WITexzRnzh4biWqCSYzPYFXZtaNZcmNj5WfwhMcjgVLiF/vaam81q5FQjbVN
         jGx13HVjtzEirc3lvu9MxeLl0oIIdnBGQoiOpD57U+iPvSQEOdXw1+xTKpLIXo8spdnG
         I/GTEpwtHmCCXVegYeoIF8BUZWoHoAh8i+RRwADI5w4UYbaGnx4XR3AWRmse/a0wsQ3s
         wjZ1+qjx1IaCVwVUQzuVT4mloGPiZyls1kmBsla7yvw5DwchvJVIFrXtqJp42P0IEnws
         L3ZueWlozbSEj/pYAuLFddmi+/urH6ZCLIvgjSAelPFv24huabeiMAHqVCW7HUhuBUwr
         vr6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=o9JeFytlGEW8wsVeTjqhl8MjznAyLz5icinlxkWw5Ek=;
        fh=lBcU1ERXzdPQV6v8cDB/XrWDFHtPItcxmmBlki1G5Y8=;
        b=s7JKdaRg95Do2io44Cb9rpHnS0nO35rMILfZ2qXpIP5MmdzoRUBwqWoYytL8QcDc6u
         UPAgq/HMMcTFaSHQQRfdqSV7gcyfLUZ1yc69hT13xpz3gI+TlrPOHsDaxEwDfkkF9ZNq
         F67CdiibwHowPuT5VwyQMlqTVIGtsVVcXJ2tl1hsN1zCClrkEZK//SljH3jRqq/Wrx1w
         dT7kaYOtn8IAWwbvNHEheQKcWxpv6iKD0/g72mUYo5tOT6ixshU8ijdUxpBZfj69uXF3
         ZNAX0DN2KhnVtANt4SEy/GCSsSwRBto2CV8YRaT6odVjjBxr3t3kCoSyhXGQ4Gy+HcYP
         usog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523574; x=1798128374; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o9JeFytlGEW8wsVeTjqhl8MjznAyLz5icinlxkWw5Ek=;
        b=XXn/Ext4XzpupLQa9T9c+5QfFjCWOIGcHPmizT63s7u3KQw610qnwferS5je1zDb+H
         RdR02OfVGYvEiTLmZXQHjHokUkjDRwHGkn7c+b0n2fsF/1pSB1WbDhJZhb601LzpTMir
         w5uqm5067tXqXAQzPtk7s0bSGxU3psrhA9d59uAZE2mrDvC0LMbTI9x7UrTFROSpJJWh
         2zYsf+KlA5cipZpZK59I+OivG7OvI4No0HdPQlBTMQfltE/W2h2psOlC+FqGLn3SKavu
         16l7Afe/EtfMfZcF5+HQLlHXnX6e1QXh0zhtCWrRwa7b/OvOFLW6UoVaDv46tjCp8nwb
         fEXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523574; x=1798128374;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=o9JeFytlGEW8wsVeTjqhl8MjznAyLz5icinlxkWw5Ek=;
        b=BKqTpIhtcDf+aSXQsCEuC2WIWRLN0SDXKYNDztJrZMCcqFrbiIV3rQD5IFwbbbJNJ8
         dLvbp+LDdfZGXsyGt6GFQC+ivGr6Yb5g2Sfh9iys1nshQZH4FGoTg628kODSl5K3ZLBc
         C4exkfH0H5g0bW/uxdqVrwe0crIGj9NymYarIJXchXc5X6hnIsWAScr+J+hBNPqGGgNU
         zK8PjfE7wwhtFP7FQdrct7HMSL+tPtYTzx4DW0aKdavu/hVleEAKjrKt/Eg5vBKOmozv
         2M+mtqbM9khApVmijVsU0upcyqfWMkpOFvpfrnsYHurWgVAaRgWMLwmK6J7ysq0jQdAC
         Ey4A==
X-Forwarded-Encrypted: i=1; AL+hErEccHvgBAuxhjvlSJUMfnzxVKEp5ZzJ0GUmzD7XVjUjBEyNO1yfZqjmXqsUw9c3K92dHTKj2n8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHU7Lc+Qm9AnV/jPsC9P/3c69+ZoftYTnmQDNnKAUdX1UDin2p5
	N7YSvI271eN90t3FN2B0aRWy1Y9FNk9nPck9bm12D6cGst4GM/bnntDMxzQ6WnVfJBN8sjL6j+W
	NC1FoEwBo10ssUZbryRODkskyLK+8Vfy1r06IBeXd
X-Gm-Gg: AZFdTZfvjc0DhOV+SdaOhuYbKhF1kwWEvicm3AO9XMd3+eeX2iQJWtfY8P20AnHxiTh
	QCRa8sKvBybrJUk7AC4snP3VF2HI/LizvWHEnGUtra0q2gXpEejaMGdQ/281FamlwzScH1tYEuM
	n/MLOWBRzPaCzQO64clkbtUhHOy9PFuVQYiUiD6DMrefZ271skcaqlEbvS/LKqalL1DQ2Oj96d6
	qtCRYdAyWT8K1pUbd5CY6Hg2QzzKRGhpYSNpycSErNCCXuYGwv8vxNtiDCFvdclGCxRVFfapPAK
	akbZiz8/Kn1RvwkHPoxBNHs2YsSIax7NDJ1p1jU2yxrRJhLP68LXwcD/tGhM+89539+8Mt45EGu
	y2T2cjSX9HYY2p7GkRdslvxYX8U04qYr0nsBv6Iie546JLCTXBqClJXW62wvl4mlVn1iVn5Ry8D
	cMj9UXaYSZwFxrqt9D2CJd+GxNrv/58+eJu5M5qbyMyk9UH0GvleMF
X-Received: by 2002:a05:6870:b0a:b0:4a6:dc31:5301 with SMTP id
 586e51a60fabf-50c8db4552bmr1668138fac.15.1797523573541; Thu, 17 Dec 2026
 08:06:13 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214234204.3449583-1-jmoroni@google.com> <20261217142100.GZ32164@unreal>
In-Reply-To: <20261217142100.GZ32164@unreal>
From: Jacob Moroni <jmoroni@google.com>
Date: Thu, 17 Dec 2026 11:06:02 -0500
X-Gm-Features: Aa3M54ol_wZqqKytJYL1m0r55JKvPPsHnh0GTNj5qpqP685jGjN6I9_4BJhIA7k
Message-ID: <CAHYDg1QgmBzVJbaCE7TENoNAMASJTVG8YKwoDc4OnnEbBa6FKQ@mail.gmail.com>
Subject: Re: [PATCH iwl-net v3 0/3] idpf, RDMA/irdma: Wait for device reset
 before releasing memory
To: Leon Romanovsky <leon@kernel.org>
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	jgg@ziepe.ca, tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, 
	jay.bhat@intel.com, joshua.a.hay@intel.com, madhu.chittim@intel.com, 
	brianvv@google.com
Content-Type: text/plain; charset="UTF-8"

> Please don't target RDMA patches or series at mailing lists outside the RDMA
> lists. CC them or add them to the To line instead.
>
> Thanks

Okay, will do, thanks. I was curious how to handle this since the irdma
patches depend on the idpf patch. The idpf patch could go in by itself
and would still be an improvement, but the new events it sends would
have no consumer until the irdma patches land.

One complication: the idpf patch depends on idpf fixes that are not in
the rdma tree yet, so the series does not apply there today.

Just to confirm: should I keep it as one series targeted at linux-rdma
with iwl on Cc? Or should I split it, send the idpf patch to iwl-net,
and send the irdma patches to linux-rdma once the idpf patch lands
there?

Thanks,
Jake
