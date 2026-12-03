Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796334275;
	b=U9HNWltMP70/hz3DyhLL+iJ9WWItjSnNMOlB2W5aJk2VS6AXHDyhwQkl6StAPqiyRXwC
	 BZEUPHzHaj9nFwgevBUQREf7KwAhoGiCy6pNFEv/SerOYphQzqz5wVobgnqPPfy9FG2xW
	 fdLIPoY86AlHB8lm+2829F1ejfBojTc7Hco8WUbhROkE9h0L3rJSIHb/V3tsknSzZY3TH
	 GzK9MbD6/aSSPvKRSH7i2eYjCZl7LNfBCdGzZ/LYzkh8zdcsPIFyU/093jyrb4x0OV8Mz
	 BPPeLt8o3vGAzOOLuKzhZwt6jMtBJlRtqgB3VlmrcHuOdD6isXmkfuMTKS5uLoh7PEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=ziWskGks2TyHbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=;
	b=FaFCJIhQGuSqKQIJbWgVVfJILow8F4hS+GLJi4Fwxpbd8Pm3xXNE1ecQ8HoKhqi2kjD3
	 5y2eP6yfOTSVnifHu60852G0qa92KTDI94cAbAPrkZKHw5SOcqbViwb34/ybvmnQ9Bj01
	 MQ/In9adKDvUU1UevnsKow4YcOSysC9axfeyhqzqGppGv8mOU61WVxmx0x/d3QADh77Kn
	 JSa5w47D39SbGrmGwLqedqxhUM+wN6OuF1Vu0Z/JCTlmGsw90suT82JraDSe8/7B4na4s
	 F6LPs1qNGL06oC4yXDzPNWESgQcfwAPGHdOvEMeSAVpwBdf1JSMnx0RvZ8RWf98aCwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=i9lB9qIq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB30606A33C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 21:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FB30606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=i9lB9qIq
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3LB7Ju1270692
	for <netdev@vger.kernel.org>; Thu, 3 Dec 2026 13:44:34 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=ziWskGks2Ty
	HbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=; b=i9lB9qIqNS0DE3MQwT4P8FjhnMf
	ampBynH9tM/lbvt8Z5pvCmihCAHZZGvW8BiYROHd5MjyUFJxUpM8mkSTRVUt+3T1
	KTe7eaz4e73pMS4fJiKf6rwy2e6KcXk7MfRyqcAVQug0GvEfRv2QXhZdy4mV9Hzn
	ALQWJGOYCmBcGEZpyMOs0VvUGgT7y2w9UbwtgK8+63fkeu5x3En/uLmdQoSOHlb+
	e1qI0hLmW9vFLXy3AGh8IDQynhyBgwlKZVMMR5l8OcPNHmu94GFa6wkqi8+BLs7G
	0Ct/3pL6AxzLK6/zHM2cF7mFZEJpWLHy5E8ENudJjbHOrv2ZX+XUQN9NPfQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jbg4a09py-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 13:44:33 -0800 (PST)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso194791a91.2
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 13:44:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796334272; cv=none;
        d=google.com; s=arc-20260327;
        b=H8kQcUOFQky4OnTIlfEvMXFAvBkdW4HKqfJ8wqk9dAAifJ7avwqvhu334lwNG6UyEF
         uh0tYi1Ox9bQ7V/YDAx7kYQuazDBgVAi6SLE4ZJVuM+lqLFUtkUiF3FrCVmAggk20BoT
         +d3HBrXoryV5j4pCfrKtulnWOPdcBo8jnIf/BruIXdpmI5Wgciin3GLGa6X/5/Ge9Wr6
         fuV52LuQE5R2FU2OK7L+Og/APrJGvM7C14klsbTrgPP2yaMFbsgUlaQTZeNa9O48V0yN
         mvWGfbUYmAW7OKUpcv9GXLzd2A65qQyFj1VVK2kS0f0wtOWDt16j2QRqDxTgFrCKU96k
         jvIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=ziWskGks2TyHbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=;
        fh=0x/+WaaLas9d7uDB3MTp5wJuWIsnpwoXrRVouqVZ5MQ=;
        b=XXOFyRzO80PexvvYYt6OWrQ4+JMuJ9bGnH1eaef37x4QIIxQU0xW4YhWgfrkr4763y
         k3dxSs9gtzetVXnGCP7TO/HDzetM5goHfm7UMy8ynS3d3nvkWYzUqOz4faN3O8FGl24u
         dd0IyQ3b4TGQo5f9n4vOCw1tJWKElSqAMLmh6sesgrV7ovcVAligZS0T7ypy82BTcBDW
         O9S7p4tz8mEgCPgJy9r5MLu1cBj2BU3nRs9fgFRcYPIfx7ZQEfKI2q6ld4mmYJcRlgcn
         OP8nA1uZpeooqpE6KefzAa3mnbPkJYGYM7a5Fcc+KulZACleiMcs7EStChUMoaGvJcjL
         Wagg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334272; x=1796939072;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ziWskGks2TyHbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=;
        b=02lORs1t8UVTl0cf/ilpGiKrVu0QQJpq5Mm0IpV0IWWwygEYgaBIVCB1KQKSd/C29x
         C0CR6YTlRmBqM0haMWPWYfN7ZyQy3zIcJHBZZI/F8uy7qnlwKtcj4XrfMMTHKR7m0Wee
         ogsFvxqw3Z2GrWMOe/vd5T7hZzADCLAWe31jBTN5tXmvwhJEz3IhQO5723P5mhx/Sq6F
         FEfqAJQaoVsvs9PQyb6opdWzrkVwmRiH1LKSyS+Gd7OYYksYxCH7AKVq6A69V2h1t1Mf
         2q9r/dG6CTWdoy3iyBe5cub0g6BI3Bq31InJ9XGJylopckuxEUW9FlQC+NhNHm7C3xOb
         8xuA==
X-Gm-Message-State: APuU4Z9hGnM0TGnp6YjDRmeohOmXcN97G+KAU4d0nLawevvbBX7NTLIp
	3Mf1mE4qZHkGqgbfvhRS0PUTIbhzuyTIeCkv+VLGypvRMyYZQgUp2A00RDSbFKT0oDnWPKNiXPb
	8av3eF+HswtPN2DX96PTJyUwdzze7X8DOVgWJcGOsRAb9vOyz9w2mMFiYGAxu52CxrO5EsRzc6G
	AQCGFZXxGUVL+RBuhtIS4SEoplXK3qOE8=
X-Gm-Gg: AZFdTZdhF6j3leAHoaFDlEoa0ymh42BIKbWmvfdnDDsZkHiZDuiwss4+Dy2W8YdIRht
	DquYhteyEfEP1pouCHoCfC3gfoiwGGeC2l9yIKXZzzWSJsKfq4gjnORacF+rknL7+5hFixRone6
	N0p0Fjzk46yxUJ72vU5kCUIYWaWo18PQXS2P+opW6/uzauFr9MzKQWr4MTL0fcgv7AijOQyYtr/
	f/XIGKQLh5Mdm6d25NnDYpK1xhQjLGR
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b704:119c with SMTP id 98e67ed59e1d1-3b41c938935mr42426156a91.37.1796334272443;
        Thu, 03 Dec 2026 13:44:32 -0800 (PST)
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b704:119c with SMTP id
 98e67ed59e1d1-3b41c938935mr42426127a91.37.1796334271948; Thu, 03 Dec 2026
 13:44:31 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-6-toddfreed@meta.com>
 <875wxjipfb.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <875wxjipfb.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Thu, 3 Dec 2026 13:44:21 -0800
X-Gm-Features: Aa3M54q_7NYNZjhoK3Q3i5z86TUPqpjUSp6HJZPLIxvRxfXl-GrrdddLQt_JfUU
Message-ID: <CADh2yMw+9qsgjmhsZNdpHTgtGW6VVhVc6rWo-APtjrCoQXL2LA@mail.gmail.com>
Subject: Re: [PATCH net-next v3 05/12] net: add METADATA_PSP dst to carry a
 psp association on an skb
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni <pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org,
        =?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@redhat.com>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Matthieu Baerts <matttbe@kernel.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-GUID: bmPoOdC0Yy584z4GN2HSaPr5MwfY97DN
X-Authority-Analysis: v=2.4 cv=ZbWIpcVA c=1 sm=1 tr=0 ts=6b11e2c1 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=jCddH8ec0KUNCymVuxII:22
 a=90P11HVAEgPWT-inH5gA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NiBTYWx0ZWRfX9L3yVgEmwya5
 OdKXjCDeSmFH1Oggyy/S1kIq6cl2OL2+O66G2svwN/48QBmdiSYNUVVMmCQTfyXAaAXccut2fFW
 kmn6uNNo6sMjEAXYHjie/QCqsNzMtd9D6jWmdx6wTddjEZo07zF8zFJ57cx4Ni2QhAobgY8szPc
 XFt1WexBWSUkiqusPPk69ui+S46oue8bytnUNuRB8YNX2vvsfvgXP3FqKCOSe8QgmBelxU4e0IN
 4pyACf8rSeuMCnOzlWU84W2Myl6LCD8glsDtCDbcpQonGbnC/nu8IvygtVOr/SuiZ36nAKHWibJ
 d0THRGLL6ntwLQVXE36HlmZGM0FpwYp3yz+CfxozokdzlhZ5yogwJPWgErw2xC/P4B+00qcfEIM
 LAVsaW4hImYSqmAS8o8UguWOHMyS4geoXmf33kKQ5C2sNyWB5WLadhE8ddyDg4O6X2gxZ9k49Ye
 +1N3TjO2ffYyZXUcQKw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NiBTYWx0ZWRfX6sD1xWrYN1iD
 fFoyPc6G6tCa+pMY6HpfULR8rmi/pAM6BV71887i3YDGcXTFjr56jNHBmRg1aKDaQ12Mgep8Jz8
 8yTgtb+JCmFA6/pos/xdp1/YGQ+kCQo=
X-Proofpoint-ORIG-GUID: bmPoOdC0Yy584z4GN2HSaPr5MwfY97DN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01

> Performance thoughts. These two functions (__dev_queue_xmit and
> sk_validate_xmit_skb) are in the hotpath. The static key is globally for
> all netdevs. My worry is that packets that doesn't care about PSP has to
> touch more cachelines during ptr chasing. Cheaper, less instrusive
> (flag?) per-skb check possible? (Or proof that it doesn't matter! ;-))

Good idea. There is already a per-skb flag for this. Whenever a
METADATA_PSP dst is attached, skb->decrypted is also set. In v4
I will have the lookup test skb->decrypted before looking at the dst.
And skb->decrypted is in the same cacheline as mac_header, which
__dev_queue_xmit() always writes, so that check is cheap.

In sk_validate_xmit_skb(), only packets of a socket with its own device
offload (kTLS, PSP), or packets marked decrypted, look at their dst.

I measured this on x86_64 (AMD EPYC 9D64) with CX7. One thread
sending 64 byte non-PSP UDP packets, using perf stat on the
sending CPU. To turn the static key on, I created a psp encap action
which no filter uses, so it never runs. For the key off, I created a gact
action instead. Alternating between the two, avg instructions per
packet,

  without the series                  6768
  with v4  series, static key off     6765
  with v4  series, static key on      6771

I suppose we could add another bit, psp_decrypted, so that kTLS
does not need to look at the dst on these paths. What do you
think?

-Todd
