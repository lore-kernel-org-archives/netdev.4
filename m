Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796319751;
	b=Ek/Wx9v9LCXoPCwH67e1X3niJtdY2aKZ8tzbfjGDpvPZMHjW+pMpXmvYCUlskCIRNgSH
	 DU9Rks0AMkZK2pLgwdf/fSbVMM+s/89DNOQvugEAGbJoSz5yZrjYDA8zI/EOnZ8Fitofq
	 waK30NNnlj57Kv+8Vf84ivurp8I2l64G2cbdHGW4RD0rACEOpyQ0z4BUeDO6PDwdwtEoE
	 a1A8bX7JFAxmEMkNhhcHczgbIUTMk6KMKWbUOGr2pZZMmwHr9nDqkOvXETGA/zabwDwPO
	 +npc7drcfgNL2+kExtvn5Yyo49uJnXBcaq62OlCtgpgsJCtFrlwK9ZbrI+jbAl9dLyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=/JYjsgtB8L8sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=;
	b=hN51cmiFOFjrEZNPFGGvHcO3A75/gSGqZ4eANlj6APkTM1M0Uf6fZCLN4nyLISYeofM5
	 gX4jr9m1VrOyIeJuO/2VkJ0kJAB7TRbM0N3JW0d/ZiULSke6Ajb2K0tDu/HKv0clFxx02
	 Tq5dJPSRRGDRRRRJDXNsyCW7p4TNigN7Oipgqza3dRIaN9EmPTzKkT+Xk4tp3YLPMesVN
	 w/+zWOcYkajnarNaCTHp8xkgbHD0oypT1kDhydlGCgZZCGNRtKAFhJFcvAyl1/SkJmo+C
	 snw/AIYcv+uz2gzSPqaQ9YpotWroBwUasdEHBFV1fROIRjmsyLbzZ5uMNhGxIRVDBRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=OSYttEht;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35AB606A339
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 17:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B35AB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=OSYttEht
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FovKf1458427
	for <netdev@vger.kernel.org>; Thu, 3 Dec 2026 09:42:30 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=/JYjsgtB8L8
	sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=; b=OSYttEhtPBu+0mORXboLe/VwYbN
	DXE6yw7xO8D9/ddb70i1grk7tH6mzYfiQ3jWN/kehVOJgY4QsXwsrwi+KFLmZAoJ
	TPINRS/uwO6ilgmp8AzTkMXCZv2rGzWzhTtvbVhoDCOJB7HWEY74ZcmVZXYNYZak
	FW30EKI8fEEWtqu85JCF2TJNv/7r1/ynC3+KFD6fc8DkFjBxEQ9eh/xBzQrbvpZN
	Og/Qph0xSmXkK48lkI+9U4cIQimyijOz681rDG5FzRUpKF+eGeFYfg8lpg30aT19
	aRunnNga3Lb75+4EmYVziv0vxsIhIchAzOsf2l5EHqZfoh1zxvCiQomN65g==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jba9f9dfk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 09:42:29 -0800 (PST)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0f5721453so1164365ad.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 09:42:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796319749; cv=none;
        d=google.com; s=arc-20260327;
        b=CzI+iVbWov8Epn8sIsrS2DxjN3aSfI3KAljD66GC4/ChtO+dCyldYfG87EHTLN3n41
         oOMu9cepxi3eTFi+dEvoIVmnKiCO51x5lynfXyWxEWzv6M0HN/difErFgGSgK9xC0VjU
         RdHuCt+oKO9WD1K2NBb64iLXd6emMnjJvhI5w1rLgRv9v1t89BmXBNjuLw91+3GFb7qh
         YVe9pyzfmjSC2Noql6VCtkLrBMEEKT9ktK2AfTxxGF0pzrLVt0SLi8ma2Y4NK3HRljwg
         Kt8hGam5ZqqTCXxygEz2GShd/1mnwuwEmQPtCzd1dvfd2wPLU3I5ugT7lhL7DVYBkTXN
         BCTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=/JYjsgtB8L8sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=;
        fh=0x/+WaaLas9d7uDB3MTp5wJuWIsnpwoXrRVouqVZ5MQ=;
        b=a310d0uUz8WAgnW2dIgw+j5v3JzmvY4lRRDFIeb1By0/Dkts8C+3tHzMbjqFVCBSyc
         jq4V+Lz0TvBgdJQmqGO9O+o8BZx2Ylxmqm7Z+I43E9ouozMf1IqChR39UN0Dqf52l6UH
         UTqjrvq3ar3ti9XeMhegqLKT7n/KhlS26P7k2HKgJAMJhoWaTtF6Vb779ll+IE/K1eBE
         ayw6EQ2evz1d5lnMC4rGBT3QAMt9NvTnluyTDysydi1ldaHMCiFVpKDG22KaxjaGdolZ
         N2R+aDyQ+sXqIdbC4w/B1t54Pv/rMOfRnPJjzPyUr/6giNQGno5V4jfBllICwgVBlOfy
         Z04Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319749; x=1796924549;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/JYjsgtB8L8sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=;
        b=Ua9j7U+PJj8oY4NKqy2WIeSg3IgolBnFn5QSXRiSuTIbSvAExSSuUYOknNP6fckASS
         YdOkHz01JUGXlXuoX4S9FVqKExM7iLCWq1QnM49YVPYDd1ZfkSQlZ3dUHweCYWOZxeg4
         7nBPRhNU0S4DSmP7/vpGwDNeEmam4obMBnIz13myYf4JSqnS3KyfXHNhcuI0I8JER7Z0
         q8JadDxSDQdeBn4t/jm/hAVACBzjg9Wym+m4HZfBXOHcTAM/Fc8G8weZV/1osoUG4C89
         09ebOmX9+M4reGL7D9WiUzIPUTsAU1jBVgjw2Q6IOutfy7oJgD8EhnKYce7zwBYZ8zDz
         gRVA==
X-Gm-Message-State: APuU4Z+mukczMyLhM6Xwl8xeYguAwrr7hp+uROV3TGz/jKXONjJWLiyU
	8cStqO1S+AFj6XykvzEhroDVf8aQq1pBJ4I8XyHIYKoBebBmEL2/oBiLopsOM5LU0ffh5c3RSFT
	1LQXmMRxoT+pnferZ1+3hYTjzN/tsn9HupSczoETHFYginVspqpYZ/wgoqL6JyodJLLQC7UkIp+
	mF0vxXpLwxEBThqlJyDcXg2UYhJAwdJjA=
X-Gm-Gg: AZFdTZdLkKOTp09aSUfwsUZTOEGHn62ILOInikz/xcyLJrHmpUw53mWdfzND/v6eJX5
	pE/kfGgghzuLQ1en0pIZdKabMoOuua6ydvarx9PqqOEy3TZCKoXQTOzGtKfHt9pG7zwtdhkj3cE
	sGiPEnw+RfAfcOBK/J6aXOtmHSpYg3UNcE4NzPyAXGmFdb4XEilefC8bLmhH7B8j9NCDo7hMcqU
	Jh7rs50TViV6kd5ZZr2tODRkkStl/85
X-Received: by 2002:a17:902:dacb:b0:2f0:25ea:8fca with SMTP id d9443c01a7336-2f03f11e6f1mr512741555ad.26.1796319749194;
        Thu, 03 Dec 2026 09:42:29 -0800 (PST)
X-Received: by 2002:a17:902:dacb:b0:2f0:25ea:8fca with SMTP id
 d9443c01a7336-2f03f11e6f1mr512741315ad.26.1796319748735; Thu, 03 Dec 2026
 09:42:28 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-3-toddfreed@meta.com>
 <87h5h3irxp.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87h5h3irxp.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Thu, 3 Dec 2026 09:42:17 -0800
X-Gm-Features: Aa3M54q_g--J6H480WA3seYmeKulgHGLCW-V3VFuVVljCdWpjJ3roA5df2MOPsk
Message-ID: <CADh2yMxyiawg8M_2UhB7fgvEvtDZVkeRth8BfvTVO3EybyKbZQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 02/12] psp: take the psp nexthdr from the
 packet on encap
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
X-Authority-Analysis: v=2.4 cv=X7jHu2Te c=1 sm=1 tr=0 ts=6b11aa05 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=U_y8lYiYyhHBU5rMqhb2:22
 a=auHeJtuZcnMSZ5U2OT8A:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3MCBTYWx0ZWRfX0t6CT3mKMhGw
 CP9fHCvz0tcOZwuBhyAhSV9W0NP/0MdX45ifGd7XaR/C2mQecLpQFGrtn/UfPssBpGYQrQnfyaV
 8SsQPAhWJZ35U8U00hZzZCaytBzQnuxDxqX+cruUqcRPMSMyBu+NBf2q2+/tUnd4zLK2Ko0Yaa6
 qZZdEX/67zkyeDRI1JurK9GABfTKNY/OlLfE55PULpDY8cQW2FJdPqxe5BIj6okISyh8o4Zn7wq
 1FEq1bIKrQvsgk/7UBi5W1S83/R0OqGF83bLyJmCmEoEgfIRCt70ZLV97v03kPNMoXpU/YAaovK
 SNav8N12tiVayXd9wiaDSue5I+qmAfoMTjGwwwE8YaP9di88DO6lKJwMyGbPklrtmSr9YYsLLYE
 2vGGPEqLjc4cClDbRuMilTYWr6aoTjL7cYJfD5ouuNZ4uTFEi0z+lraG8wrXc1Shmn+U4GqwTRa
 p0TBd3Wb1uq4Hg1fxRw==
X-Proofpoint-ORIG-GUID: NFrAJaRdFh8KBeMjd3uEYclaNBLOdVUP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3MCBTYWx0ZWRfX08K7mYmrE+4q
 RL9Lrl4aSeXTJsViiLlXrMTl/bReIoG+IaeWTTBXCp5EDK33DtPa/XgLfv1tRl1WnGFAF0WRZfN
 2fT5R76F5SRlFiiMvgs82vnQV+A9OLI=
X-Proofpoint-GUID: NFrAJaRdFh8KBeMjd3uEYclaNBLOdVUP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01

> > +     if ((skb_is_gso(skb) || skb->ip_summed == CHECKSUM_PARTIAL) &&
> > +         mlx5e_psp_is_offload(skb, netdev)) {
> > +             if (skb_is_gso(skb) &&
> > +                 !(skb_shinfo(skb)->gso_type &
> > +                   (SKB_GSO_TCPV4 | SKB_GSO_TCPV6)))
> > +                     features &= ~NETIF_F_GSO_MASK;
> > +             if (skb->ip_summed == CHECKSUM_PARTIAL &&
> > +                 !mlx5e_psp_l4_csum_ok(skb))
> > +                     features &= ~NETIF_F_CSUM_MASK;
> > +     }
>
> Hmm, that's a large check in the hotpath -- maybe it's cheap? So the
> cost for small UDP packets with Tx checksumming enabled and no PSP don't
> blow up.

It's cheap. For a packet without PSP, the block reads skb->ip_summed and
skb->decrypted without looking at the dst or the socket. Both are in
the same cacheline as skb->mac_header, and __dev_queue_xmit() calls
skb_reset_mac_header() at its start, which writes mac_header.

skb_is_gso() reads gso_size which was just used in
__netif_skb_features().

I measured this on CX7 with 64-byte UDP with Tx checksumming
(CHECKSUM_PARTIAL) and no PSP, with and without this series. No
measurable difference in PPS.

-Todd
