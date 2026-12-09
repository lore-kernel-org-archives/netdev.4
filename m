Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810002;
	b=X9ANAo3wscxl4ji9t9n34GYTsYAKv8qPiC9f2TZ9FFuPwr5hG4aMOnxUqg+g9L6OC5sr
	 SGdy4ubbAxkeA+cZUH17MOZSLp2a+8utvrr5e+r38stXh4dfq8cCwTZyKeLCpimStndld
	 ZjZOvp6ZcQ1MB0GzHxHWMbDdK5Xbvhe4U6cJ6w+VNAxGQSjQbssmI1gmCtAgOWTlXnV5A
	 +ubIs6hcZ0ZZwUy4zl4o5xLs5Z8z6sLCtuwFw9mxb1qexBRNnTTEtDUxZVYlSE+2MVS2R
	 JyF6JGEYL2GfGo9N31WSpiad8zCVLzV3BhH4ngB/uCEs4e7w3dcXW9RZ1bmfKL2if4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=bLtiKEJXBJYse1kkseWmd4S0tBQKDct32eCHEDMOF+8=;
	b=opPKY/KD/v79isZ4WwL0GuT/LARlbsXUpyVgrjfxhu4bwFwnuoKWNOQ1dfV/M83oQ6mX
	 6My4DwA2MwWNVksrVOrlu2uruv0as/GLogXaZOf65SjMMA2H8TAvZ86aYney8C1wsSwP3
	 RHFaW9hJmNW3oSfn0WonHtZwtWLi+LuPs2sSfPAq+fUY6pSDZnNyGUZQBxMW6DIEZ6zW7
	 EbPjycfidecTMZnjepT0u2/yXAx51hSxedWC88jXKw2/4GOcaP26qlabbxPALY/GxnNLB
	 SxIjJDA1YCnqyafpussmLhwuzbOVK/cD712hJ5azARR4/D4aa9L8z11FipXwAXKKl7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mPxTV8de;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A07606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07A07606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mPxTV8de
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso261027a12.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 01:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810001; x=1797414801; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bLtiKEJXBJYse1kkseWmd4S0tBQKDct32eCHEDMOF+8=;
        b=mPxTV8deat4JnMyRq8s0yO9R6JJTON1RcoLfm5diYmXNu0H+W5GK4TX/ZJMnp4DfO3
         j4ZlJlI/gQlj/VwT0JViFJANWtASxly2kPyIPB+crAV7phUSJrVnWI/Yc9d5XyY4FbJq
         vKb0BXxA6hNLqU6ne1GREweyxGaTRM7ExC7Bbnv7RiPi7weKFHiwzIMB4rEJrydH5f2p
         h0K/+C3e0/HsTsAFSeA0rd8XG6U1u8mhxoTVFv2HY7ejG+2ykbXzco2lfF/qxgjk94eY
         UXCZ6Lsf43lkBGtm6CjdAQTIyaqsZqu1EBnTaomKCil1WeyO7XWoX8n3xij6O40uge+x
         CRxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810001; x=1797414801;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bLtiKEJXBJYse1kkseWmd4S0tBQKDct32eCHEDMOF+8=;
        b=DRXyQHApt9qX/03j0P1I+SYlfl0P3LiqrvXb6plDeS38RyGaujf6YygwOcCUtqKS1h
         alBtRq4lbLULJWdgT0oKJ2ldh6LjXGdn/bafzEP4xjxO41A3gTrL2EGnw+F4sSEp1T9i
         YoLkgC70LxgEH/AZ9ImX7O5YiDumsVLesl7C80tzPJGA5h3ZRXFPB2MOyX5gkexacWL3
         ti26FKsg27h1HW33QFTaEpuNsW1MlPCMFVu9ZLhIre60LQu+IlJgWiN+jjUHtUdzzkB/
         2mUsrMt0fUrr0SgFLC3H/7wc3aGT+/llKAYwOsKxqX+v+FrCURIHtNy++UfCS6Q/v5Ap
         I2Hw==
X-Forwarded-Encrypted: i=1; AL+hErHqCxkw4N41dMm0nfcSQtmzikO5u28m5x3YkuC8l09sbCa75fAP6P77ncLdAKcz3f7RRYxL80Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/DoumS20IdKh9IKJEnL3am5phmiIRDHYmGpNeukXKN6ckulHR
	9aKGnKgp3gbnC1R8ttRISBnlskwhZ4X4UstohWW3cUbXgkv+1IIfZR+N
X-Gm-Gg: AZFdTZfzl1TtQBCax7wSefIGj/DLx8Cc2e3kumXWN/6yYFnTVpfUSrJfBiVWVyBpB/a
	JKShWgWFf6xlkkGOenXA32mTh0eBCj2lmyz2cT6spooGyGcFXn04CtCJOp4B7aAG/3CjYNBvWwj
	1ePLbhi8I2LwArDd83m/A76E/PCyBapA30mLs4CBfe9MNd0rYn+P1B5O0y1NZyVSYX9zKg7kTLs
	o4rUrL+Z67e7hA9ecyhn0tZfznpfQsTqHwh11UZVq5SyAMhkJelNW6sIHOj8j5ll7vJcv13LWbY
	SZfFFEZa0I66he+PfXEUL0N63pST9RkGvjReNEdf5sXZCyA14sCFq5jVXzd9A8ZRNuA2B5oxm7k
	DuqNo4lCfEeHLG5RtDpkbMpC49RAGaqRr6hGireZ9TEBaCcEMBXSABMT6tIXC7WjmOlpL65W0S5
	Vld5YNrPZfXw7ZyJZjPX+Qx2iv4LDR/oEr/kvZySPmrWgwrN0lsxPKaE6uEa/EdC5ha5nbSx0XS
	YHn7YoN/9JZWjPrkyFLwoJZycr/tm0s9+nAaTgKu3mhxplJ3bJ2V7OFy7gHMxi70gt3TGkerH92
	Gi09zeT8nvvKtBKODayxyd6NDwGNEQzMi+OzPCh9fNM5LZ/zclA1PR4=
X-Received: by 2002:a17:90b:3cce:b0:3b1:6cab:f68b with SMTP id 98e67ed59e1d1-3b86f30a6afmr2556233a91.11.1796810001323;
        Wed, 09 Dec 2026 01:53:21 -0800 (PST)
Received: from [127.0.0.1] ([219.152.236.32])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8844cbd5dsm1415679a91.5.2026.12.09.01.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:53:20 -0800 (PST)
From: zhuorao yang <alex000young@gmail.com>
To: willemb@google.com
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
Subject: Re: [PATCH net] net: ipv4: reject invalid fragment ranges
Date: Wed, 09 Dec 2026 09:49:39 +0000
Message-ID: <efe6862fb3f04c7a834c4ca2a01da852@kernelpatch.local>
In-Reply-To:
 <CA+FuTSdt9szaVMYi9zz308HGZunToRZdb5g1YP2qLUGUw_kosg@mail.gmail.com>
References: <20261201031146.56825-1-alex000young@gmail.com>
 <179632168593.3146.17576515938905468722@kernel.org>
 <CA+FuTSdt9szaVMYi9zz308HGZunToRZdb5g1YP2qLUGUw_kosg@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Willem,

Agreed. A short skb has to be rejected at the source rather than relying only=
 on the shared interval check.

The updated patch validates both the payload-derived range in nf_ct_frag6_que=
ue() and the actual skb length remaining after pskb_pull(). With this, the ze=
ro-length fragment from your example is rejected before it can overwrite fq->=
nhoffset or reach reassembly.

I will post the change as a new v2 thread with the source checks and a change=
log describing this case.

Thanks,
zhuorao
