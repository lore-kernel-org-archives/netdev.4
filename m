Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681147;
	b=N5r0CYvecfXyiRs/syDfxRfYpQEXzU/uamqootud3EfhWcJFXYHd6oJbTjEcO/v6B/CJ
	 j81iJPKbzpcHDZhkfm231mUjTsiNiTwreJpsJahtGc2t8wVIFUPr7wzoTGNBpRn9v1yfb
	 VABbYBHpcDNXNCK4LlEir7lLN94btxETFXNfCRzC2LO1jN1EcAhNztVjTp7jW83EW0PH1
	 9KHW6brJRf/ZevEE82RTTejbQ17M1NprNEVLhma2JjyK70LaxM2RzQ9gQnNEvyOtWsbez
	 pOphb6Z5/snRn6sUjlwla9sV0EWR/KawrAy+Rtug9jtVHAqMbNgWRWrmEO9v22E5+aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=5L9CVMNWhkcW6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=;
	b=wlSe4HGP6fhuACGFhbBumAqSXCpqqyc8K0wwKDKzhUilxQtftWSRBmWoFu9P8RCrMSij
	 ngcGfJO09LAYekqMzke5BCYu7KGaZiseI2dLP2OFGUKF/xAMRbl6jzJyyy90bBgiDHPic
	 oK/Zw4HG/yAazbJkRCYLkJ3biFJWod6GJX9vOvmjKutRM4ELGm9Gk0F27VjJRzp/jixF8
	 o22+1N4BE9r4tnfn/teSirHTTHWn6uOgzZaIHKZmU8Fd0kVWj4te8I6fCC37RXXu+bea0
	 eJ7sXWSieB4fwhxdwtA9JgfDuRPBNhuWgIqKTS+4FTJWlBC1yd8U9lDCeZlaeqBx69w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ebCOLfhH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B973C606A682
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 22:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B973C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ebCOLfhH
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVlFV4076951
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 14:05:45 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=5L9CVMNWhkc
	W6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=; b=ebCOLfhHCm87IV1THy3eXIlTzzB
	kYFcgafNhp0QI3kLt7fbQt59vHf5X37e8K73b8i6DMgey31KGedO/KsqP9LAqxh1
	FMBNfxEg+1/rLHA+iA7xxu+/pOtYAay6koVwccIK5GYPqzrRKiO/iBHa3qputY10
	eVA+XO/GX7Nfcc4WfHAhuppcO3TVne1RI1K8amHCbNlc3dfdl+6yci5yYFpV3s+J
	m3sMApFf9cSDIg62JB3K2tGKtjvvN9WcLgwP9j1xBqecFMSoFCt+RR/BfqUGSBWf
	kHqiD81bDW5ZP4ux5X6y7kxxIYR7GUabIppT6/1CagTEBlplYXAB+ZU1R6A==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jd44nhr0g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 14:05:45 -0800 (PST)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so218447b3a.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 14:05:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796681145; cv=none;
        d=google.com; s=arc-20260327;
        b=nAZR5DWX+LSmNjJRZ9faW+GGyK1ZSLiOS+Ul7a0iUhxYi+J58p2oNEYTReGY83Z1pu
         pHuui3b9tDAxMhZuSHzTEAjGorCKE1cswdHSr+capEAc4mstnG18P0jqHwxM/lOs0Fl4
         bQl43lhp1Jjw6ytwLGFy2yQHngprs1rYBh8YqePiJUyReGxUtapyoGsL2sSZEN/HtBvK
         YIKT1xfwm4z8uYntpOvM0mMKpUuDydTLVNv41+FkhGCPYJfuKwwuEV+CSR3MYPaLoxrT
         Ryi5VTKuw7Uaq9yVhnF5q9m1rHlLJBA9imdfP+yVduuHPjeWQpE4IuQZBXCZVkw61YN+
         5mXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=5L9CVMNWhkcW6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=;
        fh=0x/+WaaLas9d7uDB3MTp5wJuWIsnpwoXrRVouqVZ5MQ=;
        b=o+BvCTlDrTpVY31keoo75fXphRef/S3lK7yBgJBmGZlZnl+C4Dqyaxc6zY7W66WBbR
         Ozzx+99sg2RSjCgOghnWM7ij7ZWJ4Mr3JIqs8W7jMzOZM+5SHdpoFUUNUHiblEIz+prS
         SaF267ktpi0zXMg9jf8xTZpdynD2s634p+CWEjnhiIZ0g8ZyBD+Iyop6Jn731YG+ZrpS
         HZ4GqQnxGRL3Cdym7N8V0AvwIde9LzaA4ksPIC9U517PXALLC6Pt9KDJFDj8/9eDDPIi
         /S5jtnJBlIIIHwe2rVHlMkB/lQWRxbLe0MX66XWee9X1FE+JK03YJ7VlAIpOeBYDeV9H
         7Aeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681145; x=1797285945;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5L9CVMNWhkcW6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=;
        b=vAI+FFeNYGJxFt4pSwluKDrj86Fn3/AGUzlFVJ6pksuYeZp6W3CONVMevFVbm96pEq
         c8cKGVxqHzhyODFqMYwL0rOmGuzCI6gFTBz4HmmtWWP0LqtQi10uAfP21uE8QJdlU4X9
         OYlCKbnTqK94tT/R9AEYZFt0RGvXZw44Vsv0XNLtSckHHlRVGTEZ8LR/aHgPtTrKGU1S
         xH9o07/jWotzq6PjFhCCxyQAMjywBWMJUj9TLl+nLc7a6byIYc6DM5QuP37i1P1oBKtL
         axH0O6DL1Yc75qZihlZB6sb2yAFMEvtYn1BYTityVD3cn2Hss/3BypURQIHszC4FAQ3z
         ftkA==
X-Gm-Message-State: APuU4Z+sVgtNO4cwsKRwub839iYW7poPgu1Ca/k3LFUbB7mEbiFvfIsH
	DaJh2bN6foie36BpCHR75o+0grnOBvYHfP3NnsZCflPWo+gLVLcJXw3F5ttIZaQ/3a87bs5mRmU
	HKfFoDAAW8ydMsVw2RROPYeFI9jMz7WyO3/F1XSF6S0u292AH74O1zVO/N/AMCoTu/wuYn175HP
	TO2EONMS1hP1k/93qK2kq4BVRib973g1g=
X-Gm-Gg: AZFdTZfV7xP+dMe4L5bmjBkuAsFNHxYimcARaU4ZGusAKV1EX535c2N4Y7kSG0U/H0e
	lWvTJzhxkDTLCapBdks6DmNABmQTGpb6qDeCS8ODUCNcqzNrHvpoi7fkytrmKcr2FWDuRSViwLA
	5lDaH3eNKdddn2En/GXocJvbFYVavZira/ymBryLb0PN1PBQ19DpbLQDbmGoeiclREdCe7B7v6f
	V4z9EsRlf+2Aghksp5E5bn2qy7XBbZ1ZvozuqwyStxImxfcwDM=
X-Received: by 2002:a05:6a00:4008:b0:8e3:d69:e297 with SMTP id d2e1a72fcca58-8e39c2839a8mr458875b3a.21.1796681144600;
        Mon, 07 Dec 2026 14:05:44 -0800 (PST)
X-Received: by 2002:a05:6a00:4008:b0:8e3:d69:e297 with SMTP id
 d2e1a72fcca58-8e39c2839a8mr458858b3a.21.1796681144172; Mon, 07 Dec 2026
 14:05:44 -0800 (PST)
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
 <875wxjipfb.fsf@all.your.base.are.belong.to.us> <CADh2yMw+9qsgjmhsZNdpHTgtGW6VVhVc6rWo-APtjrCoQXL2LA@mail.gmail.com>
In-Reply-To: <CADh2yMw+9qsgjmhsZNdpHTgtGW6VVhVc6rWo-APtjrCoQXL2LA@mail.gmail.com>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:05:32 -0800
X-Gm-Features: Aa3M54qjNSBjwYrDrToexW7uTg1Ql2cdfpmk-p3gxFdK-tkj5iECmeOMTxb7P78
Message-ID: <CADh2yMw6tQq2F8etkCkA=N7zk-mq3tNf3=U1=unpKMtrC9WmXw@mail.gmail.com>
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
X-Proofpoint-GUID: IYrfqg5H-l-MUaRZPRK3woHcWQHRgoHD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX7Vi5oBMaKJhY
 A7adLC46lGkIgTPdL91k86DL81oucrHOdLchMgSDjrzsVFVvz3dSXJNxTOb/zkgOVLFwZrt5EO4
 JQPvc3lyEtKKVrlJwoc8sWv2RkI5WaeQC86JWEFv8T7suQDpPg3fjsh/KnBk4iCbFuJwI0NYgk4
 o8MizyjdH5zByptD3H4x+f0dOYS4LArWT5XH4Eoupq0zVCGbWM3cZeEhfzS3ZIeG2ypgiEc59LO
 iERWCUkzy9z8OGgcw8b3K5imlQ6V4fXpNulfHpdDg7CiCRi0RyuGW6mONh6ixKdB1yHKAp8vV0O
 0fzIrvF2puVosKDXrLYwAzipwtp1ljlwB68e5VWY1M47kj1IitCAUdgLSG/6NOepSHSaNnLE6z1
 nPzD0AnLJs7np5qO2pNRQWlCmWBOVdJSBuUre51RtZO7Advwn4lEaKxYyRnsLewKpuIopogdCfr
 GOuy4Osntr+n2q255ZA==
X-Proofpoint-ORIG-GUID: IYrfqg5H-l-MUaRZPRK3woHcWQHRgoHD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX4bsxgkIYx3TH
 aJSnGx3k4Dap81iYeJ1uyJfkryyf8Ei7tWoKGyGBuoWyBDHQfhExMan0vp9B98vyA9gAdWpTjLm
 4Mi42EpigqACxXa0tI/y0Kr2Fxyoypc=
X-Authority-Analysis: v=2.4 cv=WJzqzXsR c=1 sm=1 tr=0 ts=6b172db9 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22
 a=Yz_4nxPbKrU9WxbhdRwA:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

> I suppose we could add another bit, psp_decrypted, so that kTLS
> does not need to look at the dst on these paths. What do you
> think?

I decided to go ahead with this. In addition to keeping the psp metadata-dst
check out of the ktls path, it also simplifies the "once marked decrypted, make
sure the packet goes via tx on the psp device's netdev" checks.

The bit is skb->psp_md

-Todd
