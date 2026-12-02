Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796238987;
	b=iuRi6xILv/G2/4+ouYjaKM+lYg0yDizOBZXCQZ31SZFIEIB6yMxzRCec0q90Nr3OUhZl
	 KscTQMgYSt/DN4KKlwkuhmNmkVtT4R/FUuW4gPH/tcNvHku4k9XAvUpOTlwSFKJv9UnbD
	 RStfi343JRjmtBBtOTZKKEWlrsWe91KxWJeky2NVyyAT68/amBkrgYP7Q+wNku77ePnyc
	 jGTx96+afON+2nXfkYdC8vBD8zGb5cBZRNrWjsebH6/SBtF4QWQVR6IiLgP9vEEvg7ja9
	 6squSfi+VkxMh/a2w7EXSkoyVOBlggQeFNnQXgWy/mYid8P3gzAnrV/8q9T5+OkMNPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=iFM3oeIY4P1tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=;
	b=CR08SPddf7Sz7IMzfHlYMkwHFWcvAGEpjUPdLsBx+PVx2NJXRd9PgAfCduYuCXT+0HeG
	 C5rr3Fm9cx8Rr5ZHG6uDnYzcWpv/mzEs/VnlNrf+SmkdLX8szuqPhk5azLR1HEm2GcL1J
	 t+85sYVJsaRpc49qIuZV+t4z8WT7DziHuoAAP6z0eyvEiwa5xWv+gz68TEaB13OwmKBcB
	 KMAORFKxRTVeUwLFJxIaz+PKbHN/zmCzPRbOK5/xdGMhZX/ENqE+ANGJQEOvtBNsu1xQr
	 wzIZq8XG2bH+14+O/XfO2613C7XbhVSZ6z4dTfFGh4cmGh1e/bAy8T/FXehkn8hzShw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FvtYGbaX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 153CA606A32F
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 19:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 153CA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FvtYGbaX
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Itkup2012496
	for <netdev@vger.kernel.org>; Wed, 2 Dec 2026 11:16:26 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=iFM3oeIY4P1
	tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=; b=FvtYGbaXM7JPfTMCPI988OmpPh/
	6U5BbR01w52gNwzrR4jtpfJchvpLxt2ILasOOp6D4inBl6HD71RQf+sgMVDr/Xtr
	PXwCTG0IwfyokPO77HkD1POQNJ49kruRQm+496/sB6RJNf3tYbINwL1vNKNR4I50
	oMkxPGA33lgnwYHBRByBPT8zZ+AutSkOpmBSncfUY7pbZnwNN53de4omjdaxd7xO
	SLnmEl+YWc7kTzETtSbwazNjgIVGTBF14ASITSlsPrGdBdTlQYGqTTf1DfO3mCNA
	M5xZBZgHdc2cpVlaCK1g1FZpn+/4yeFsj8clTFijO1/2stU5hRKRT5lNHlQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja1cgtk8r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 11:16:26 -0800 (PST)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cde6bb2c56dso7222893a12.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 11:16:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796238985; cv=none;
        d=google.com; s=arc-20260327;
        b=k/v2VeSWka36Qm6iQNYf/o83RvzfszIEtB5bLOaPPn0IrBBbvKLqTCx4iRWadzrRJK
         mFtd4LwpTFBrdPF2z5Jat3wI7NybZVTJ0O1JKtvD8I7k2S2mnaGa1qSBp5LqWU3t7+oE
         mFq2J3pRiuJnKvWPbPozBjv7UfLdUTh5aIy5X/iAtZIP/+ILCszAIoWhxidVQE7LkAF8
         j9d6dSYxjpRbWeiychW7qiHdLLds+IfApgf/+yezyC3EBVx3DpPsdUgcB7me7e+F2+8a
         vgszyJWV3J3oVJ8mjBzkcLl+0kqFr9bdIyC9pTCtNF8D7uEArPjNm5lv72Tb18MyJKt8
         fSeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=iFM3oeIY4P1tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=;
        fh=0x/+WaaLas9d7uDB3MTp5wJuWIsnpwoXrRVouqVZ5MQ=;
        b=c/+JtvAxA4u6maF6Ym4O5sdc4/Yw4m9XA5nz1CvJ+69SoyjjwfOzwUV142RP5YSjEA
         8sqdiQwmH0kifStcjyC3Ioe6lk1N8QG5p82gPv9oId5Ow11bQM3bOzZKIWjVP1m3D180
         vOeQqjhfsgrbJK53pOJINpner+ig/kok9j6Ui1cxWchgviVhHZYEBqIiSdo44wwitNHU
         vrqOyt9OU+xLyFrcnW5Vahf9OxCmVS/I6hFWBUGIUW55LB1t8EqFG5FbqEA/0jlWqQW7
         1UbOtISY9aC3Jd5ge53XhjdsURFfPGWJ+M3XHsZmltUrqlHTjINKTGhNssPzOn6GCtje
         Dulg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238985; x=1796843785;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iFM3oeIY4P1tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=;
        b=0EGIobFsq/S2Jh5ZmL0ey7BQQIWUYz10pWpXMSwmNXq0bYgwr7Imfs/ZQmfCSRtvwp
         EAS0Y68gNhCQDWa97FKKUuljK0kON5A+S6AHaCQKKtyGaRwpAxUOqDDk22Syzrj40f4G
         gISuVzgk61dYRW4z3whK2N4fM6qz9WWdRNaiR9MSus4OOLUTpZAW1PA7AgR28BlOIHYK
         WcXYOn0EoaRMQoO6z8zdLf4r9wHxxHV8x6UeA9011lUYF9gh9jqEfjfemB1jfj9YnjXn
         0FLkLoRBH2TfVMBlO642EawbEdmhSeo6czs3SzGglkdc0cG78BUEE5P0GgaQkYZNKqp9
         0wWA==
X-Gm-Message-State: APuU4Z9GP+dgHPoAhljdUXq1aT25D5cX3kbvGnXOvGeinfJUy5hQbElU
	pgf7LNsXXTVmSFATDfx2XeHSrcNXa9jl0Xh3YYOw+fjAiQ2t7CK5fnJSnvJvD2wk9oYE+Zosnsa
	6oyzojxY9PgyzO0prKyQPcBN77KHYweC/+q23YMuWWAyRZZ5jjdbuGXaT92ZGhJ6JGrSyYk86W7
	aZc8MInBloyqJNr5fgDIlDKB4uBf1bPCg=
X-Gm-Gg: AZFdTZeCIPZ7VUxISCXi/fhpodqJ6EfVa/svgV45wuZrkg+W9g3DD7bYYgxBpIxbyWz
	zEz/eV2Zk9DFLoH9QlB3ojzTRRb+WSGBRUCxEV5rycpp1zUP54XrNbWkPbWPNA1NYoyE4PJ5DBB
	BBXPCMz02MWed0xedJeEXdCt3dMNMObKAkoppH0llIbSM93Rn/Kuwjj2Fxv+LOY6KbX52B4+m12
	SesUCbW21ekugHl4bmqL7ACSSxjE6RZ
X-Received: by 2002:a05:6a20:ce49:b0:3f9:9897:4ac with SMTP id adf61e73a8af0-4014d964b2amr39415932637.60.1796238985002;
        Wed, 02 Dec 2026 11:16:25 -0800 (PST)
X-Received: by 2002:a05:6a20:ce49:b0:3f9:9897:4ac with SMTP id
 adf61e73a8af0-4014d964b2amr39415881637.60.1796238984466; Wed, 02 Dec 2026
 11:16:24 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-5-toddfreed@meta.com>
 <87cxrriqcl.fsf@all.your.base.are.belong.to.us> <CADh2yMw_kqHtu_WFWFjT8LZr8_cNa2vC_qHGtbNMyYQfnAfS9A@mail.gmail.com>
 <87qzg0olzj.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87qzg0olzj.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Wed, 2 Dec 2026 11:16:12 -0800
X-Gm-Features: Aa3M54r5u5UHk9a2X0-zwb039Bq18dboqISzthpaiIHkijEuM1DiLMAUoNkLwIg
Message-ID: <CADh2yMzHgbR5SoOKs+xJ2kgw_9MB5aFhJnhWrF+idaEK+LY0Wg@mail.gmail.com>
Subject: Re: [PATCH net-next v3 04/12] psp: add support for socket-less psp associations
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
X-Authority-Analysis: v=2.4 cv=BtkIUoX5 c=1 sm=1 tr=0 ts=6b106e8a cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=k5Gl4aezDf-GuBWZa-sA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NiBTYWx0ZWRfX61jSGLtoqc7O
 KLc0vE1EG0ef3z9JdlxQHUOJc5wdpj0I6YyXKp0eQvml+W2d3Ie8URKGSv73lpBc0VuoGgIPzjL
 DmjBobZnm2flrNhX7Gde416FJkNOhwc=
X-Proofpoint-GUID: 0V4OBuVMRrmFORM_9w5dqOyCN9oKO5s9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NiBTYWx0ZWRfX/x8agXBzr8+L
 uSzzEPkU8tANZ2k4uho3XdOgd2JWSUjEo2BHuqOa31XhhBxT0yk0jXdHtrE6CMKSocVPLeprakR
 9Gdk8x3kf65OM77zq/lbMw8Zhe1nNujEAqEDFUhq4kqopyvFiSPLk0dxVyYZhYTV+lv6x6mrYUJ
 2GwJziEV2RrgQ57j5dr/R0LL9hbIUyJhdmzqiKTT1JtbPpLcfhYicHBU7E2m5m0mm3hjzhN2unv
 8vIk5wAfFnhk3a+SzVbIcerQroNaoDj7TsLECGoJrDHfC1d7ugHXTrKY7b+IwBJBcaicjlWNUad
 BAON+w4R5+31RyC9FCk/xV2cC4vjSFBffUXJSv4Eo6psOEEAJO5mB1zFLRc7rvMqKQF1kbfImFp
 MUs7fc9gTqzRD5y87qjn3qWvDeu9QE4duujhubZvrLEswZ4bqlVxe38r6X7SZWA9+5merYghByj
 mlrLRO4yc29TdL1AxRA==
X-Proofpoint-ORIG-GUID: 0V4OBuVMRrmFORM_9w5dqOyCN9oKO5s9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01

> I was thinking of the generation as part of the rule's lifetime. Could
> flower remember the generation returned by rx-spi-alloc and still
> program just the SPI match on the PSP device?
>
> The rule would stay valid through the first rotation. On the second
> rotation, could the PSP core and the driver make sure the old rule is
> inactive in hardware before the device can hand out that SPI again? That
> would keep the generation check out of the packet path and avoid the
> window where userspace is reacting to a rotation but the stale rule can
> already match a new owner's packets.
>
> Is there a hardware or ordering constraint that makes that difficult?

We had some previous discussion on this topic in v1,

https://lore.kernel.org/netdev/CADh2yMx8MPjcH7Bpj72rNNd_tT=6uSC5Ow9JyGjTMjFgs499Pw@mail.gmail.com

Originally I had rx-spi-alloc allocate an rx assoc object, similar to
tx assoc. In that model, the rx assoc would contain psp spi, version,
device, and generation. A psp decap rule would make reference to
an rx assoc object, from which it would source those fields, instead
of flower matches. And that would allow the kernel to take action
on key rotation events and deactivate or delete rules which had
become stale.

I do think that's doable. Daniel suggested to keep that complexity
out of the kernel and make it the job of userspace to delete rules
before two rotations take place. That has some merit, too. At the
end of the day userspace is controlling the key rotation cadence.

Either approach is going to work for me.

-Todd
