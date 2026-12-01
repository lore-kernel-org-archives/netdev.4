Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796146391;
	b=ddE7HK6kFxMPCXZccDp0I4yzIIePKIldIwWxrfULUn0QdSZ3Wnn76d/I7+Y8OR1InPmQ
	 rlE8S5YVs8IuqEF8VxWwgX4gm7aVMDAcioTHEwDj7EnWQxIIRXTMg8ptJeCvpCJ5C0pHc
	 QwaaoUOnt52rXF7BWGIW9LBo0zi5lpFmALnMpL2u4N2jz+bGNWUsmfLKYs+vuRX1HM+bE
	 UXbrFYXy5eai0FHiD1yqaOvoUzADt4cWHL8sR913DnGtifSe46ZC3jGIQUTTjEo/AUbQa
	 5LfeLESkvy1cW88V5igeAl/vv6F6Eo02rtM/tQ54FvGRk047m0OaA4qILO+1EUHafNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146391;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=YfDl0USvTEn8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=;
	b=TSd08LCTaBW190br52eHcxhGGSjP2HWozV8nIRhcxm+pH8B1CktZVUI8JNyu+8kZBQVc
	 z1u6tdG2fb7EUtAi9Tp6opudPagE/UXovgHw72kN7uTTf4sKZjDOHzGeIFAJWwz41DitL
	 qOV7yZ6NdVpmtIfrKwhHmivTvep1AVPsOgnQsQvaj6oz/t7K5bzFytgVITY+V2PMfT9DS
	 2TAOieMtl3Gl54197KfIwetYmjh+EFJxK83o/F6IDziYrvx7M0r+WzhWbdYHFRVUsM3xf
	 jrK4j51Y/iBVZ5JlGGeRsxyWlVztCsQAeTwOMMSbI+uCI2A+bj/Nc78MxsQ6U1ugFlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Hc5RqoEI;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7782A606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 17:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7782A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Hc5RqoEI
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F760S2843304
	for <netdev@vger.kernel.org>; Tue, 1 Dec 2026 09:33:10 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=YfDl0USvTEn
	8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=; b=Hc5RqoEIQAwFyIT+eF9/ZpNHKn7
	ETzYFZA2Rdx5WppG3HZCtj65c2H+k3f27h1HpV6R3jwEfsc2Ucbcyg82Q0gZxzzz
	k07ald8e20YthuOlSQ/z+UEKn1u5vrFP/QOS3wy6EUIh1gfXGREEVbp4CVy1RDPF
	YieCTR7DlTvQc4fAp2YZy6Kgg1CYpMSgrmsmfW2XlxAmOs/j0FUZ6hTowYZ/KLQe
	c/fHDSlV2CJQbEPGNusdmafHVCfi8xQwFsHTsNTtR8M3oyw+ea310oWaFyexk5nX
	t9CU0wt+jv7T3vEi67zFRPpjZJs+i9yPoz/aTK2aNNvYiFPH1ywNKOEs5Dw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7u52u18u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 09:33:09 -0800 (PST)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a08903566dso8608450b3a.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 09:33:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796146389; cv=none;
        d=google.com; s=arc-20260327;
        b=srQcEbgWmtUJ37fzxUHfN9qbSleX7mrqC1b3bpKcWEfpstwrDUSlMTy+7CtjY82bOW
         xY/XS2pJAvZpRsDNH3qzjRshFtiYs8ZxAShsggXg55B7kEytwMDiTHNVv/ucAqvgIQEB
         niHDkFoIcM40z1y6FYtygHMN53/E+yt/j7M34kFRX8hJJe96L5lfFCi1nIJ453LBmkRg
         wapFrWYfz0x4dxXJ/UyC8qCgkhhvqptVlfDtrF2UBTPuEDKJ0x3Fa1n5H7WBd69Xy+K7
         Yi0H7eeWdi5gHYMTelEzkY07knhR5M+eGYxN9rq8lZ59zKJcqpsiBvCLQ/F0E12sCzZh
         BfGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=YfDl0USvTEn8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=;
        fh=0x/+WaaLas9d7uDB3MTp5wJuWIsnpwoXrRVouqVZ5MQ=;
        b=kcBteWVU+7pVD/cv7ng+IOCpiBhGBa+ry9gXrwjDxxHRQ+qsx4E9npwJGfaqiuorlg
         8iWG4QFkTt2OGWrQwGaKTRRn21k/tYEhALeTVJgpkmrPA42/UbmcOgFiGJsk7zZyRR46
         zUdLxrYeteHkIcPsx+28fDFtynLYfMHj2d+TocLLZGYsj1bUgAILTtljUMVs8r4PcAUJ
         2ISZtW8zEu8Wq5DCqJj8WGMac07xXJ/UGrSgR+zjTpXnQOBRPgyRQUe3l7it3xCux3cy
         0F7nxv4RTKY1Bm+AOxa6L2n5kGTLJs/akCVmOibgtN3SjTA21C/vG0SP4ezAyNeY4Htm
         eL2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146389; x=1796751189;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YfDl0USvTEn8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=;
        b=fPzSb8cimvQWEgIYiWufLOUTySBK3FV7hwtIU8aST7t/8XCdIj61hoUSJg9H2M+IUh
         TtWuB3eeTpvUE3dcjckMV8Ll6OMLvagSB7Pvp/c5Lg/+5wJqTe2YjPmemhZDrxHOX1Sv
         SCJKQ19eifyC7cqN38wBh9FrgDApVpV0VrmSPcGTl2UXmoehZwPjHMMWFw9GTZOD+7Hi
         9DxpdZatB6Y5wWYIDiQSyCb9Pi1Ue/E3mZcNi1j+bjMiiUmLFeZfShaEedZk04BJQfAA
         X5QreF6DR0ZRhbq5Mzspnb6ogFDknA5utNZF/2Rnma+DW0tGjLOfeARap/AAwXqNfogt
         sReA==
X-Gm-Message-State: APuU4Z8qsemFn1UFdumXAftCUZftUbA10KXgetUwXuvLBoY5b24M0SBI
	W7bu5bPr7yrfew7LsvsLTxYZSeIXEgFrsy9m77/Rp+iVBml5mC3BqmPMpZscpfjev9mbh9J1tA5
	NOHpy4AnU9tdGCsW0Fw97qL4bfyK6dH0RN+GG2/9MHv6QYyvu7uTphMVESpKN5pKT+8gbiasTj4
	D+ep0vXN4zGwa0oyQYczQbv2xQhb6XDto=
X-Gm-Gg: AZFdTZdIxLzTr3a7VzV6Zr5a3MvFcA+DWMmW3bwQgeeczHMc/+5o/Fgq4oDH/RPqgHl
	XdCdm7uTgfd/eigrJ8c+29slS3T/Q1bMsXy5Nt4ubsxcDI3eEIoh4f7oR+78AJw1skPvI29pipy
	sRUX4hN8IZSkwSacFK4bChhSA7mpMWHjcLo6Pa5QnjxU+2IGDJLdVK8NgHnKHigpl0QfLi+Ty0D
	438uykoENPv35cfpLqtcG4zvE3MEwjl
X-Received: by 2002:a05:6a00:3c92:b0:8a0:44b3:1063 with SMTP id d2e1a72fcca58-8c87c57b67dmr25887537b3a.12.1796146388974;
        Tue, 01 Dec 2026 09:33:08 -0800 (PST)
X-Received: by 2002:a05:6a00:3c92:b0:8a0:44b3:1063 with SMTP id
 d2e1a72fcca58-8c87c57b67dmr25887502b3a.12.1796146388466; Tue, 01 Dec 2026
 09:33:08 -0800 (PST)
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
 <87cxrriqcl.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87cxrriqcl.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Tue, 1 Dec 2026 09:32:57 -0800
X-Gm-Features: Aa3M54rBP9hqCqQsHgjWwXkusk_Z7mbHHNEFCyADr_EXF3VOXDGT9U5HDvfiQMg
Message-ID: <CADh2yMw_kqHtu_WFWFjT8LZr8_cNa2vC_qHGtbNMyYQfnAfS9A@mail.gmail.com>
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
X-Proofpoint-GUID: lk64qnnb2bPDp1vj-uxdOwrtSiTDOXP5
X-Proofpoint-ORIG-GUID: lk64qnnb2bPDp1vj-uxdOwrtSiTDOXP5
X-Authority-Analysis: v=2.4 cv=eMmGH3p1 c=1 sm=1 tr=0 ts=6b0f04d5 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=8elwO82fXORLTBIkMd32:22
 a=vlGnPyIAbr8upAzxxF0A:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfXylMRfytlitU7
 ijCEgItAhUfXYLgYAUb0eKi0uPbCCsL09Z4rijF7SZl5ZZvjF2EgzaZ5hATTbpV1Jpw74voesm4
 zgoYjYNh+ZdNUitAEM8AfRJ2zcybbPs3eL+fqfIqRd5hVhklMXdw/1/rEtMJpG6eDvknbuY+uIu
 3fQd3zti+GpNphuoYAj53HfQi/3gXjXZXhZtWpWi2kwyhDLS2ysLmluJZY+jK50FxC6HW9NLMpZ
 xQfx2T3tx9K/1VP825N94kpDAfFuf+g/ZhAPF40PURtZbFHNTckeGjKDQ9BocfukkKvb8x1OH1l
 747kuf3WkpXvXO1iCoEaKqLD9tD7LFyJhHApq286Cy6x1pJCJ3zXM4oIiK2KEFJtfB5UCFRMYEC
 qQMG5NB2NgojjcLl4dQ82a2Qlzi3mt9bOTdirmgo4H2RHHQlvyMJAWg/sbefhEYobrxsvXNSISB
 +Q5y+X2vSFlsx1ADV6g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX0wcfFpcV2ZCP
 rr4R0X0bThHzKrS6J6kdWntyLkotGh4sjQLpMlqG7zYAK8iAvBkXB1G7oP7jrtJhungzYqSKisL
 wgOX9BP/RaHoha8cNLz3bS5tez/Iod8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01

> > The kernel doesn't enforce key rotation for socket-less Rx the way it
> > does for socket associations. A tc filter which matches a SPI of one
> > generation will also match that SPI if subsequently re-used in another
> > generation. It is up to userspace to deal with this eventuality by
> > removing such rules in time. Userspace may subscribe to rotation
> > notifications for this purpose.
>
> Could you talk about the rationale here? rx-spi-alloc returns the key
> rotations, why not make the generation part of the flower match?

Thanks for taking a look. The reason for doing it this way, is to enable
hardware offload. The device can check the psp spi, psp version
(packet fields), and psp device (it won't be seeing the packet otherwise).

The rotations counter is stored on the psp device object (psd->stats).
The device would not be able to perform a check against that.

-Todd
