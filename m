Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796428643;
	b=ysRVaWc4nVA4w+2842qzmmeym9uaQdo7IV+t+Fi9JWs+P+M/JyTUds57esWRzOXtgOk7
	 ezEimo1SerP1o2mTMIrfHmkayIuIs9lyvfd0fFCutDWHR6emHzjPYsw3jiTjLQatBepA/
	 RHZLSiX9qpxYGj8ltm9HvL9N+WNMfKdKrTs5aH/BF2w85lL+t8ZQQXUHWCg8nAPBiqgTs
	 bvD3zrRqiPN9FLtCOADxGCdoaqL7gKTLbbuQcXwB32vukDUeHjM0FeEZDgR65/IqX90i/
	 DS7AgaAbm160D1mm7lDFqwRyam7dNKgMOqyhXi1aAUkIICh+keRIftf4FN+EuXaFOkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428643;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=gALkrtJFxzGQb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=;
	b=L795KIVfe7AnRbCY9A+EB4z57hENwZS+Lv74IKO/00dMWRItJ3HL3MczYlOeyeWw0toQ
	 DzBXh0ZtEeVaeS4v/exJT8XtzlB9+/yy+HgTOJmVXsjSd/3wS0L0qiYX+MkUAR76sYx7R
	 SuFgsflzapujnRIrhtZW/RUJZ1WdIO8l+EJ+g5O1hVjzF5Lt4F2pjb51pAgWv5F49iUQ+
	 EmHEC1NrtoXQ4o9yNs2Uc8SfwLKrqL3/aHEp/ns8JxFUf4SjnG78X/G3zwmTOnBfJkIwD
	 Fs0sqc9EF+/rUDfzePsE1OSh3HOSJb+qBRevq19Y9bTTMmwTFdPRaeqbnWAUNy3BzTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="O9P6Us/A";
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E818606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 23:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E818606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=O9P6Us/A
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4NAe6A2801206
	for <netdev@vger.kernel.org>; Fri, 4 Dec 2026 15:57:22 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=gALkrtJFxzG
	Qb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=; b=O9P6Us/ANz997HIi7KY4fGT9sAK
	sZnwYBU7bA/+84fnQ1UkHgg96Nc24p+ojFhnQi+7WGYS1fqhXefDDvy6jOmQ35QO
	UkuciEaiQRvbm8B4QoNMDyMEUun7DsqfQJox+DxWpwzmuCs8H2A+Xzecp6y2vLKZ
	oNIXsrg/MbgcDgrA+tA0iiXru+5Of/mHX6fn9Z9tAaFloXTN5l8eNTJ0/ZIIEJjz
	qbCJY+ouRRezJyUU6ttdIR+35TFH1r7f3z5ZSp0SH0JXwc6fCxwuWkkovqFBiMvk
	45bxEXEexrGNA8maoYRLmFKqUDDPucfWWF1vArOnMLXeYf+2CEIupXY8/fg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jc3tn1ph1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 15:57:21 -0800 (PST)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2edd25534afso13913555ad.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 15:57:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796428641; cv=none;
        d=google.com; s=arc-20260327;
        b=YM7JVTkdEMzj/bC0xfrYyjBRM1xNeS0RPLwDtOpl9PM+AJXq2YG2ysm1oh7PAaL7li
         UToOi0/TVZ3Z0gXnXE57zgXgDGyfmd1f1Lq9lLjJZm/xaxdDC3JLjrpvucKMdZaafnMU
         sgm42Kf1h6DlB2Th7LKsPuyd4yiKyahZO2tXVTfYjlnBrW2qYT4KMoPv43C2nB/9sebH
         7zvFgG4OVJWvjolJ1jMW4I5Y2frrZWoYgIQQWHRjRktEVY397h2WbTQXz+t4QLZxifip
         yYvohxsTzjIHvutgGmjSy6q5XCDulJsxJCO3bHbJqZCMRbfEhfLLY4RDJ2dmLdI6imNy
         5Niw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=gALkrtJFxzGQb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=;
        fh=UzovU/wFisaT/Sz5rBB1GGUDNwM701o1l6V6jTKmjGc=;
        b=ksbhSGkF5GZqk7paEez4KiiRHczIBzBtzD9Xoun529Y700tY6h29LHzGDwjJrs3zAt
         ZhXCQxPhlFCEvdRyPiDP1iINB1fR/lOXSaPPk1lWrJ8lmCGVgU6z14SxChmUED8qAbuw
         dIk4IrQIXFgwEKtpEBC85TBd+iGnZynOaxhd6uwpq8QDsykP9vjnKx3zsIDw0QAu01kG
         oiZ+W5MX0rExmwa9+tDy3Q/dO3nehDmVoXOEytqwWKK3NSaVeTjM69M4trCP45eRVGCH
         VA8px1N1gJrTbdfrXAqJ4gQpejT6287k3xmlA4xQ2zdqQ68L9HpdwHW5ezEJNMyiuNsn
         2wyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428641; x=1797033441;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gALkrtJFxzGQb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=;
        b=mO2D4ObvusiWjP/wyeJY+1z9Iw5LBF56utPm6fUE9j+MMrrY8IUAEDi4SZVBoY84Iy
         94VHrrgsfQVfKuulRzwgCUGEpw+IVfcYoGbEPN2oNv9IgBLK0oNfXv+OyC/N6LF9WP2x
         gbDMdPJVBpDq/W/Zd1JhwyU2G3bKI5r5U7VI4iI7dwVHXoPdfx6hLWriXhak9nysiV6P
         yjHEvGnbp5YGrEGgAnpoj68oGIZ5SUexEGasiAVY+Mc8JXtqHmfwZolPPg+pOBiyrCYG
         cAY3DvwEbsifc9EJHAhkG0T3ylT6sdNSrx+tsWlshWVy7dGcIGmirOLywt4j1BGTTRau
         4jsg==
X-Gm-Message-State: AB4q+uFk7S5MwFkgIF6SyP3NCd4psOS3CGs5P9s+Hrw3jfRiXRXDSCBc
	rlR2ug+5L8ul1Mjbfomv2oa3JXbPnam/Jm1bfJXjt94tspxXD2S5FjyI2XyvBecb/3D751QRJWf
	Y6A9Ntppnr8k4AGd0YkBbk5evrhr+zHdzkca2/OaZ9WBGXA/M6gN33ZElMD2n+1CjaqFAy/g0Bg
	YqwBb9uJwJyxCk9jI2MwNDQtdg0Jxigyk=
X-Gm-Gg: AZFdTZfjr+GlOLfJ3Nm0pZJtBj0xFJdMQ/FQNSXwOsKfLSr+1djw0e94ewgRoOOVqxE
	/849/npJbSPOCZjYzkXjabzFkSgrE7C39fdJE708z4GQ48ezgDmEoSN0bBeE8ldFWlB1uLe2ALO
	bFpMN8wtZlxAcZlzg1Nf/VgIj4cInVhueusSO8fhvrDwy7MdAqp7oC+IHkmRiu+kLqwMi3LhtKx
	DFr9m58YuWKGsAtqZ9HHjL5IO3sUHmR7oCAk5bJ+3bMAWq7FgU=
X-Received: by 2002:a17:902:d4c4:b0:2f1:3886:3926 with SMTP id d9443c01a7336-2f1ba15d5f2mr32966675ad.29.1796428641214;
        Fri, 04 Dec 2026 15:57:21 -0800 (PST)
X-Received: by 2002:a17:902:d4c4:b0:2f1:3886:3926 with SMTP id
 d9443c01a7336-2f1ba15d5f2mr32966205ad.29.1796428640708; Fri, 04 Dec 2026
 15:57:20 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-7-toddfreed@meta.com> <179591022206.3135.561641643662591036@kernel.org>
In-Reply-To: <179591022206.3135.561641643662591036@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Fri, 4 Dec 2026 15:57:09 -0800
X-Gm-Features: Aa3M54qiVYTZikpMJoJKvkNPBb3H0gcT6x2kmBeK4tmqizstnLtmIQTABq1gxtU
Message-ID: <CADh2yMwV1JVRH9iHsVf5_QZeU48BP9D5H4PbHfArm9vwDHcOWw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 06/12] net/sched: add act_psp for psp
 transport mode
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, andrew+netdev@lunn.ch,
        bjorn@kernel.org, borisp@nvidia.com, cratiu@nvidia.com,
        daniel.zahka@gmail.com, donald.hunter@gmail.com, dtatulea@nvidia.com,
        edumazet@kernel.org, kuba@kernel.org, jhs@mojatatu.com,
        jiri@resnulli.us, leon@kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, mbloch@nvidia.com, pabeni@redhat.com,
        pctammela@mojatatu.com, saeedm@nvidia.com, horms@kernel.org,
        tariqt@nvidia.com, weiwan@google.com, willemdebruijn.kernel@gmail.com,
        kuniyu@google.com, bpf@vger.kernel.org, ast@fiberby.net,
        qingfang.deng@linux.dev, toke@redhat.com, shuah@kernel.org,
        corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
        matttbe@kernel.org, dsahern@kernel.org, j.koeppeler@tu-berlin.de,
        hangbin.liu@linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA5NSBTYWx0ZWRfXxgKzqqeAbzYk
 KJs3F2bo8E8VCYeW+XyhBpELoah6uyznkA6RSPnXe+2FXVr41DcHYP/IRz0knezwtUBye8bJyKd
 TCkaJVuFIyMd8oHeBRTsNlrw8w/xeNiNk0ogbcXZsNurCIMpP22hkfjwBXoGCj4q138H+nFeGWk
 jtLC+dcjSVOn/iRlf/tzrv5+XKhN71TZHT/tmo7hRxHZqI2SvpVTmiCrSwgsfB79xDiQAIkz4D7
 DUuA/ww74UofpLaZ9OLmQ3trQMXaQ8N7K1Eb0sh58drNRQtlk9h6z4tnRz7BJ38hW9Q9jotEGQ3
 Nu/R3bLAPQObdgBmOcjmToDLV6FqxmYCFW1dbB2bUdVdV0JZ5Wyl0BaHXhYlGm4ZRaTVBB9jpIO
 IjytDHqn+NStuuPTaSaEv1V2gt+CD/BVxoAHTCjoYK4t859+Xzw/PwAdBNOduLXI06zJ7W9++Hn
 4K3KnZao8P50d10ihVg==
X-Proofpoint-ORIG-GUID: MJShsyjJGF9jsEBpFlDfJG0Gv2IrFqg0
X-Proofpoint-GUID: MJShsyjJGF9jsEBpFlDfJG0Gv2IrFqg0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA5NSBTYWx0ZWRfX/NnzAn447/9/
 NVcHNiQNB4Nqbi2jwDuLF/DcQWfiiAO8JyemLt8YQU4d0GtbHiHMjQFGgmmjexpOZcYz0Qg9ohx
 6xUeUTrQmt7Zwzl4jPV9B4VXhCUMAow=
X-Authority-Analysis: v=2.4 cv=cfpHPXDM c=1 sm=1 tr=0 ts=6b135361 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22
 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8 a=ikUNC29xATLVvbRHIlsA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01

> [Severity: Medium]
> Can the METADATA_PSP dst and skb->decrypted come apart after
> tcf_psp_act() has paired them here?
>
> The backstop in this comment only works if both stay together, but the
> fragmentation paths copy only one of them.
>
> Suppose act_ct defragmented the packet earlier, so
> tc_skb_cb(skb)->mru is set. A later mirred redirect then goes through
> tcf_dev_queue_xmit() -> sch_frag_xmit_hook() -> sch_fragment().
> ip_do_fragment() and ip6_fragment() build the fragments with
> ip_copy_metadata() / ip6_copy_metadata(). Those copy the dst and the
> skb extensions, but not skb->decrypted.
>
> This action can also reach the same state a second way.
> ip_copy_metadata() copies SKB_EXT_PSP without decrypted too, so a
> fragmented Rx PSP packet can arrive with SKB_EXT_PSP and
> decrypted == 0:

Neither path can be reached once the PSP fixes in net are applied.
"net: don't fragment decrypted skbs" makes ip_do_fragment() and
ip6_fragment() fail with -EMSGSIZE for an skb with skb->decrypted set,
before any fragment is built:

See

https://lore.kernel.org/netdev/20261124010601.3995693-4-toddfreed@meta.com

-Todd
