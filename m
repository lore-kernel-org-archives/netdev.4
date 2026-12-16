Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797414056;
	b=HJHfnA7ZXHPhzGU0SpZPtXV45tz46JFRT2/sspb+iBJK5wABE0AbRyYaLN5rTBfvi779
	 3B6DbbU31i0cDOjTtqgEswUL3iGBWOefD+lQY1ynNCyGrMu3ixB8k9g53wOjVIvnDZPD9
	 rB1raj6bwOE+hGUdhcO5yxIha2d0kew/Z1b/ejpHsizOhwB90rwd2q9syHt6acZM6rboP
	 8tXJ8nLEfcM7Qb81KGn2NprTRejgvteOlTS6yKt6rknL9CDt4kG+RB5AbRu0wtscnevUG
	 cawfpTvUXk5gC3SSn3MWub35RxCq0+H0H7FI68fByovFuwjjVy7Xt3PbIstkiginjxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=XvhGyZysGfPr8OAFCThRe9Kca5wxcCBM5ykYOfHfoww=;
	b=aOmRdJxNbZvFydzyxIpsuqZJ8Wxmi64o3++8SpZKxAesZ8SaytyVRlFQlhogn6/heebf
	 54yqaguvJ3erqeoPPiMFkNBa+5wRs9UmefHEPSf51/BuwLeoSHyL1Tge3atA4yyKED+Su
	 VCLkp9LNN5pNWYiiORSqG6Kc5nWf5QRpzuHwdGS0hOX+NDQRkuL4XAH5hvhI3bosd/ZHO
	 ITzTvaXS5HoC1tsezTQcwX8sfwryxBHW0HjwsKztWLLxtS2tngOQXM1VyO6vsds9lybb0
	 eTcW5344TivyYh4c6q/IyIs/5W500N/Q031Jkcxw2i7YEL9Okk1yq7NNJMdZMznjWxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oWRJ5mOr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C01606A322
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0C01606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oWRJ5mOr
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f048bc09d7so41805ad.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 01:40:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797414055; cv=none;
        d=google.com; s=arc-20260327;
        b=WHvd9VEJQS42xw7m5K2E9WTiIkRmujmCKtyCNQAAuX0Sy4ykBbbaPXlArc3T5mM3ym
         SwgLzsto6NWNu0eVN3nmR47rkYI51J4ITij0eUq+Uu3vgiHYcBzQwqNyq/BGf/reYzu8
         gFB1GqiF22WmXbFKMl/blStc11X8LcEUR2ExicS4dEGAKCrLS+pDEiqIr7LQXN4i1j48
         WFgOdpA/ipRRKwlGD+/Xzf+gDRftQmhqtwnNzn83ymdn6auLbRw60oT1lfpChaW/d2C/
         9nchHGAeAal+5/TWsVA71GBat1kTalK+cP3BoJ+4AaRVZbwtCYXIp5te6fv48Q/SH0hU
         PN4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XvhGyZysGfPr8OAFCThRe9Kca5wxcCBM5ykYOfHfoww=;
        fh=yQ+RaFL6gpmA1ea81nJbqMsStqt7MNpEZIYCbqFz0jA=;
        b=Tvvt6aSRMCHFcWsO5iV6YD/r36he2eRDDyDloel/t5mnMqKeJMgcJ9TRJHAvT+1eY8
         6CAucTcLyZ64mwlYNFcqHJpthVS42mI1qZzaqJc6m94NlZaGGfFrWhtV0MTksQJOIame
         hn5LYWTE74bdkCjcxicrjiMo2XVTZ+JqjNLQ+liOjOTxI+vRqw/pyMmKaleGvub8RJ+8
         8d+MqaoR3tmWAXfoEc12kwaCJ8mAD2EOg1yueo31iQ5+dS7HPr/zj+aAxwVmbBKpHYBo
         j+G/uTGFY6WwLL0e68fKbVWrfnxdx8uR67Aru4C0abDbyjWJ7fX9E1AQg3ZJOghGd0UQ
         WNRQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797414055; x=1798018855; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XvhGyZysGfPr8OAFCThRe9Kca5wxcCBM5ykYOfHfoww=;
        b=oWRJ5mOrMydC7AEtvy0mLKx5tr6enqwgiclvAV17O0bAQ3hcAnWRXvbE127Lf7XlpS
         fIU6g3w2PhjG6PkBtdc0/L6k8j7NiH6fw7nAUx8W+sDcPV5sXxzdSH684GpbLAjUbQgN
         oSIcycAewGz/KQPRjud5aE8igDvsj91+NwjLRmQVthNNLx2MIHcZTuRVQPb/4Holku7n
         V7HEOtafZlds6hwWtVxVSB4+W613p1sBXl4j11/RMd3TB9IgTTdfmM5tsNJFzH52UE/4
         3TkzAqAcWS4S5uH7xJWhfJcpfp8sXTYWAqks34eFKR8Jv16TV9f2jydSz5bvAcEsGV/J
         +xYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414055; x=1798018855;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XvhGyZysGfPr8OAFCThRe9Kca5wxcCBM5ykYOfHfoww=;
        b=AqF9ln2TqsT785QFv5CLqxjsc5z4oon4fPIjyDH4ROGA7OnttAPX28nMEKqwLxXai5
         aZ25fwffq0jVbHiasSL/sgykvgRjEntDCxTBdnXVi+P28+9ifGyMto4CJQTPBdsw9CwG
         ylBrkzrop6pbKWXOrrWLa03MxlMv5Qk/kWrNy669WW1qgxNBjiYoLZ0Cpahn8i17R9qa
         ZJnFTZHlK3eFjTr4ekrvZXBE7fxzIjzF1ld6SNgHpTl+gqh28Hr534kzwAhNDlbNCqMg
         giV5dsmL4keuiqypEpgEGWYukLwwmC2v1IFhSka/yuzwyhutn84FplhqKQtN+Wg8jvwh
         WMXg==
X-Forwarded-Encrypted: i=1; AL+hErGXqqMo9e3C1NNF1VbqvXTnxwCEJdL3WrEYVXJEwnKtWV9l5Mmpu4epOJ3cyRgz2PElDC1Rd1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPBODyiVQ415115533bSDDtDXUfJila+XUpkb2L+Ct2UBEsSWK
	hWapbUo5xbpozRTcw4bIm9NormIxfHcNWCBsk+6uFQbrd3hJgrPEzrSPzVJXGMA4hWJBQCA2YiG
	mEmDRXU1Yg29kbFP2Nh7P+69+imLwDqZwrPgJd2+w
X-Gm-Gg: AZFdTZdkTTfyJa3zWjp3eOqaDDOfLp5pYfv3tcLi9Ceau/wHrpG2ha7rEhg0BJMyFgT
	GjmlkOcHMvqu+5RBicoyRHlcefQ+66yEf8AtRae5qp5lk6rX1G1MnFu0GDD2Jl0zV1fMrV01VDl
	V1re1zrVfhv/ZkLOSU2usb65j9cpZkmHFRpXSQ79WGKk0IFHr8P5k5hL1UzzoixTPSTM32N6BNd
	cmFgssmvOZQlscCVVL6pWpW2LoiyZAPN4UoQVK3x+N6oHkg7GloV6TPCjhruofbJVmjdrl/lV7f
	JZfZQ68jghRAnVNLqt5+/V3XGkP4xOa4TUzyISefwAVcpYX970gioaPtRzUTyb9grskc6I4Tsmu
	gYzTRr8C7HrAhELP+Fz2BHKt/f2ia93SKgh6ezehfnULt94tqEPPMN7P7lqTfQIqZqtg0s9HM1l
	OZxM5f/GwwjFaLsNPg
X-Received: by 2002:a17:903:3c66:b0:2f1:b89c:159f with SMTP id
 d9443c01a7336-2f5207c69a2mr2101775ad.36.1797414054483; Wed, 16 Dec 2026
 01:40:54 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com> <20261117145522.1910636-9-stani@google.com>
 <DMXSBWB0425F.1NVVQK5JZ4IIW@gmail.com>
In-Reply-To: <DMXSBWB0425F.1NVVQK5JZ4IIW@gmail.com>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:40:42 -0500
X-Gm-Features: Aa3M54qY6-cektZw0Qbigs2wwjTeg9GXM2YNv39IWrWePd2hUxFbJ2HOtUjM0XM
Message-ID: <CAMGmCKfngRCoE8bYyNWtUH51NSO_Q1nr6X6DFbWVj72XaefpzA@mail.gmail.com>
Subject: Re: [PATCH iwl-next 08/15] idpf: psp: add support for psp rx key allocation
To: Daniel Zahka <daniel.zahka@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Sridhar Samudrala <sridhar.samudrala@intel.com>, 
	Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue Nov 17, 2026 at 3:57 PM EST, Daniel Zahka wrote:
>> + if (!(spi & PSP_SPI_KEY_ID)) {
>> + net_warn_ratelimited("%s: invalid SPI %#x\n", __func__, spi);
>> + err = -EIO;
>
> nit: seems a bit defensive not to trust the fw to provide a valid SPI.
> No issues with keeping it around though.

Agreed, I'll drop it in v2.

Stan
