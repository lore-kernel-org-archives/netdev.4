Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436689;
	b=b1231cS4xSdlZ4fp/se65K1/B90hnKdk/xZ+JhzzZkMotnr+3oLjB4sF3ijbQIonkt2j
	 05s5obxwgpMI4vrGXdC6ArYTcRnaTqkQsKqDl0XfLKONeDEp4a1Z325qD8x/NYVxP2C8s
	 R0OCPMUoPRjhuZaH0ABvrmbXD0NaVdtuoTKKIiwpC5jyIxk+cIeS4uR3LEmlSv86tQ+fB
	 mHgHD3lsJAJsfMdam5uKvGgWRi0I52ZFgi/a6Yk9GJTtaDANqmHFZ9D1l3RDMYTYtfvB+
	 jNobKt13RGzzh7aMJkfFqcUQHRzaC6ZSzGpmMxq8+Y5aLld3MgF5MvMz6ZUmY5PSo/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TWM84VZQHXSRpirfvYoTLsAu/gDKxAN1W1Lkz6n+sT4=;
	b=sZ3zAuqBu6Pg4Es7k/jQcB4nUXMTEraIsgzvoAl8jn3DyyynqX39ks4l37hfRMD0nG9x
	 /IIlaBPhGh354DnW1C083rUx5dL3y2hauidla4tMnmkmUXNsvj3A/R/kQzUcK7UjWxrqy
	 yFvjrVTjboefoOBtPLxVG5m2JMutfUoyZBhuFd+/EXKfFlFEpy6tmK8W/nLBqblIWB1kZ
	 08beg/2SgtJi7KzxJHdcr7dba8c/f8SzlPW/xxF6sTD47TZj2WX7d1XqJW5cMrG8onAIU
	 YtjDssTIm8k0WF7ITzvNi/l8gbHXX/8V8QMXPsglQbW2zlRxeXeX+x8zlSk8ePV/ExA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t7S/1hO2";
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E7F606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83E7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7S/1hO2
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so996001b3a.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436689; x=1798041489; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWM84VZQHXSRpirfvYoTLsAu/gDKxAN1W1Lkz6n+sT4=;
        b=t7S/1hO2vbCHSRcTbvaFHFh/MI8Y7PouflSWhffAS7K+8HKeCLLN4nXx0Gw45HrMs6
         WHunwbG63g878BRzDrT5RdoRo1D99dSjfj6AZnN2lH7iPL+rD5Qz2I4oCeHk0XTFXH93
         E7iM9UYAmrcZJCYusNGllS2EJ49ngSKU623rGPcLVQkBQ+VJi28wb753MRABW8KNOicU
         cYCFTUVEDfJVPDQNGfF4u/9EtIs9BI0iUlzDWqKYhxNjxmw3qs96LJILaOJOsjFzNZ3Z
         iow+YieQeC89M5sVMbnb/NNhEVXnNG2j2jDbZ5an0jUVqjNQPp0TPvmpZ8its232aqKI
         g6Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436689; x=1798041489;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TWM84VZQHXSRpirfvYoTLsAu/gDKxAN1W1Lkz6n+sT4=;
        b=EzF/KzWZFDC1ug44dJosJEsL/WS5wT9ew2/QpkzxrxdlOTqg4k+H4VopATSNMu5gUW
         YouvyKMvb6Txmmk9Ah9bgdiDieBTsLs2cOCKtJIrnYDAFA+XujVaUUAUNG0+txms1iTS
         QZJge6qf7yp00ZYydIimaoV9I29DSCVC49Yoytnh0qaj/L/D2q8S9vQ2lcgHnjSpsVUu
         JdHHUkhIROwKe4yVS2ekzqJ2SE47OKLAbO+kpmny3h88+OmOoIxNVexfunxtkb1uaFn2
         6gyqUWgNif3cjykXZ8n024J2jLpKS3ewHlBnafImaIR3jYxWIJoHL7qMNyu0twQWA/6U
         Ww/A==
X-Gm-Message-State: AB4q+uHtMjclbWkRsPcl4U7oOrpk2a3SdSwXWkzPJH1JXeV29+xJJqH2
	OeTEdnm/mbFaU5N4nEnlztceHL6d2XyBdQDZ+Lmz9GP75Xl0hv1E0V9oeiT4
X-Gm-Gg: AZFdTZcWEzNONDLqb+qZNw4g5DSAs4RIxkBefsDKO1RYaSGGucqDAEJ30EoC59edXoc
	3lzabLT+eiZaDx1BQBoVXWgc9Ek3/wDjIEI1g0vJPdbmzyh19ND/vKKTMsls6xg+mT/lxmn5ar0
	vxbVZq+FgLNm1+8BgkGpsHp3j2urkznsr9lJ505RKZv0kffayW293VrA1eYeHCthQapJeCaQs7H
	dw0aGdOFy2mVIeUw3ahN1ETqrJHxBWvIEXeVwmXd4m+5S1DVlyPMnMtv53k8K+5VVR8LvUv4oIi
	MEl8CzM2MRv/A16gB1j/lpocY7Xk0H6DdcnViI/hdHv/Zuj86edXJbYlC2o9C1tr55plxMwR8DC
	QrWr2ECcgcMQSr692nug13hqnQ6mW8iZfmj2SjZUQJu0EBclbPiT3C1U5dVRhgTQKk2f/0VwkhP
	K4cMg/4rrg6cetdK9wnYQAT5vxwkidjkfOXlBYeinNJbHxEHQYyt+bL4+ojpL7to603InmzTyHi
	RVWGbtZ7FUwib9vIHtIHMdmonVnDRJ7srHJbftAHZC2E8TqdMXw1RPIZdCROq91/5wvpwJoS8k2
	vHK8McdidLO2UBLm4GwBeJiwFnpIleaog8yPl6rTRNrkItsorQ50Rsa0VipteS3neg5xnNQDBwo
	gxNMoC/9cyeHw
X-Received: by 2002:a17:90b:1643:b0:3b9:4813:a6ef with SMTP id 98e67ed59e1d1-3b94c737355mr2345047a91.6.1797436688677;
        Wed, 16 Dec 2026 07:58:08 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aee8acdsm2841281a91.2.2026.12.16.07.58.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:58:07 -0800 (PST)
From: "Jonghyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	davem@davemloft.net,
	dsahern@kernel.org,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Subject: Re: [PATCH net v2] udp: restore the network header before the encap error handlers
Date: Thu, 17 Dec 2026 00:58:01 +0900
Message-ID: <20261216155801.2796693-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215132959.950952-1-malhyuk97@gmail.com>
References: <20261215132959.950952-1-malhyuk97@gmail.com>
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

From: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>

Both right, thanks.

The Fixes tag was wrong. a36e185e8c85 only ran the encap_err_lookup()
callbacks on the quoted headers, which is intended and had nothing
running in between. The dispatch between the reset and the restore came
from e7cc082455cb, which added __udp{4,6}_lib_err_encap_no_sk(), so v4
points there.

And __udp6_lib_err_encap() has the same ordering. The IPv6 error-queue
consumers are bounded by skb_tail_pointer(), so it is wrong cmsg data,
offender and ping match rather than an out-of-bounds write, but it is
the same mismatch, so v4 adds it as a second patch.

v4 to follow.

pw-bot: cr
