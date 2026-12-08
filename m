Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796708664;
	b=CEquAknckXs4cZZ7NvyGYZXf17njbqsMopPX3xNFYdSiF34LiCiIwLeMIH0Zz+cyJoFC
	 FDMurwn0R9YxVS2T4BtabqSQdhAu+Tgmx0oMquyXX7AKdTgAo2UdSe0u9QRs+rsTAjM64
	 V5hpdqZIbSg4KUBtpXxsH7+PTJTdyQKGSf/693BBq+z8zViiU/fmpmeOK0/w5HLjgoOIU
	 ThPnZhqsroeGqz5d4nM/Xk6Btg9Cne0yNXfyejx6/STokdbojvjII66MZpnWKtCOia9/I
	 lIwBhf0zBOh2Gz35eRdEJo3wRvX9RV1fiNsCxnO0/GVGgXeTwawq906Svqs4JwkoDfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708664;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=xSNS1p0t8YPHjRp2CvVUxUHTrVqHDdR690VZKRtsznQ=;
	b=Y5al2/bvEUUFGM/jf9YWzKyagfnzwFfWZo1eFPk+MXA2uejupEKQDHgRAYM3gifTKUKZ
	 6zXvOs6kG2hzsctr6qaqKxOInycV6wt9L/S1LM3PRH4RcVSq8eEXcxB+vuN/MVNgRqqj4
	 2pjJ+mhw0AzvPerLRApsKILStMQ+HuU8L0qC/NUuKctoXUyGy/qz9vQnwNgG/1bvbAoRz
	 aTkJIHfmGr2RxmDQ9hpMPTdZvJUWfUywIaGBbCibY+R+SM5d6pDEnY9OHtVCaMdL+gOTe
	 0K0rfpxwnK1ad0qtLLnhSoBeo+WglDFrE41SolNNQ2MjM/0m+rOCyiVXYfKAUB23lew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=atZt6X53;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9903C606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 05:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9903C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=atZt6X53
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8485Wl3444429
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 21:44:18 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=xSNS1p0t8YPHjRp2CvVUxUHTrVqHDdR690VZK
	RtsznQ=; b=atZt6X53q2fbKEYbtpASuaP0dEGX3OUZVA14rZiaBkCr9ZYcv7cWD
	f12OjkyFO+bQGamUPdrqIWLfmMctvRcGpUgXwFrf86CeC0i9YxT+Ywp01jDj1+hD
	z171u30laN9K1NQ1crtM++/cLU9sDd3FKJs9v+5VojHyn0EQQbolg/LRefWY4IzP
	NVH12pMF1UrttqXOFtj0zIFVRRGsCwsjbB05dIsSW4Ias9CiibFyHJd1QhKG6052
	jVCmouSaEgP9Wf4Exwufn3wVyUKl4XCujACmj+u+JJG6cuEwe95jmr3EUHs/6em3
	PX6AEz9sHDuvfzQqT3+3LvgKtJa5ecx5A==
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jcjskxdwh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 21:44:17 -0800 (PST)
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6b6fb975053so479734a12.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 21:44:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796708656; cv=none;
        d=google.com; s=arc-20260327;
        b=X2MMaCK3vO//4uSGW+eOVHZY/yjN4Co5XwMERx0C0fOVHDzYYWu02VI7Am5L2801ip
         bXGYQFHm4DQ80vVrxXZs3OXGXRZdCkaFGkfeh2Q0uCLLptRdqNNRlWyJxw4QfFVnZqbR
         nf6KHiR5o4m09jtSgOTx4ku5IaMB0pNz7xHL6uAmrEorbBzzDDXYt0qllcQJrSU04OpR
         V7G+D5Dgfxl+ZhDIC1TA5hAUVV0RKExKWcn9tzIeL2pI13uLjkMK0RM+frnUn50VSZRe
         z5f6tfWxkUPG+3u4aScqzL0qZHJN8WHERkLuiPbSbPUzQaSzKhdhfZDOArAIaWbmW2/q
         EEkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=xSNS1p0t8YPHjRp2CvVUxUHTrVqHDdR690VZKRtsznQ=;
        fh=SpUdOAA1mHxM8YK2n4vW3ZaPirjGlDeOSOQnvRDRicQ=;
        b=R/JSfrPY84PAD7P150F1/i2sIxaXcGHxOSTclvjigdLF5KnISo1shocR+MnSLxAker
         7ZEsHKpQ6rlBqarjWkPW82ZaAM4GHFhlvnUJDf9zKvMeuERm++eScx2VB0jlJjuRFefy
         1btf6CJ4xFudXUqtFGGyvVJSkXGe57wBZYoOzmZjkqYHzokITXkeUEoVC7i189Hyusj3
         M8XUESIs2ZSmdOKI47Bo9xFE7X1Z2/2N89X3K2pLEz90WQssFfDJK+4RUkpTAsuyrWJQ
         xvEmW5KKi4Oyu/zHY8TkEJX4xVPfuPR/pEji6W/6t+x9heTJpJi2jQiCaah8T7S/rv12
         YbHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796708656; x=1797313456;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xSNS1p0t8YPHjRp2CvVUxUHTrVqHDdR690VZKRtsznQ=;
        b=YwjwGwjf6Cei9Jft/+W8EKGSXw5w78aC30XBGsf3PDiRJtc3lvmA7D4UgoMgZvYt77
         yt64kxr0/Ho1WdhNvOjsICKmwot3nxKLzaBzObyiJZitxkxiJVNiyc0SSLuv9QiMO9RP
         M4LZVFMIzwMu0Tb787+1Utv9J1+hBXPUFzmaUB8KSrgg7iqDOnu5WTq18e3sLyHYgBOx
         NsnfsNZpGB/dhjwAQtI30mEWkLCfT72qpVLUsCkI4vw3awUxp0ePbohdx8GsHeWGvIzh
         CsP2QpjWhXD3qiHMxlJ2RdOV9+TuqX6joC+46dy06dMJI6S/l5ozaCkI1gDMBAn3roj5
         yf+A==
X-Forwarded-Encrypted: i=1; AL+hErEs6O0LHL4Eg9GZR5B6aeUOcM1jRnlQJwDYPxbKNFbOn8PB083i00d8gJRttu9aoDuS+ssMdF0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPelAfuI/1WejXZq1w58TqNA/4x4KOXcxtvpfLBCTJsm/4a9l0
	4gV6Fr4vhPbF8kN2V1k98LgYO5Nlyf4p8iw1q5Et9K+S/croJ4aFYb1sLeWCp+35nmaxUjNyFYP
	2CmHVplIGfWWskK4Z921ugMdOnRMxDh+MdtT3Ab5jnVdLVo+d9NVm1RpQf57NyitQl/iNUGVc0c
	wIEXsylh6BHDBb2fitU6nU4jrUTZ43nUg=
X-Gm-Gg: AZFdTZf3xZPymf9sixJY6P1tXwUiOk5qj02RB6/zq/CywWnQR8Sq+UiAAipOkZjpsVz
	BP4Ujrb+GthFPS0PhfEEGx0zGke/srs7XBkuKBpKJUksVNH10CvhcUbJk12HpdgA2iR+baW/QDo
	hi2AnTANP0kPsmKxcb10mY2XhfeVNJpnMKujL8h/qsU43Ljj3tisvjhI9p
X-Received: by 2002:a05:6402:3645:b0:6b8:5823:1ccf with SMTP id 4fb4d7f45d1cf-6bcc213f1b1mr7961744a12.28.1796708656419;
        Mon, 07 Dec 2026 21:44:16 -0800 (PST)
X-Received: by 2002:a05:6402:3645:b0:6b8:5823:1ccf with SMTP id
 4fb4d7f45d1cf-6bcc213f1b1mr7961729a12.28.1796708656044; Mon, 07 Dec 2026
 21:44:16 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206112432.2391601-1-tahsin@meta.com> <dce8c962-396c-4ac8-aece-c27926dd6a54@linux.dev>
 <axcE7UxW/ZPPvqQ4@devvm20253.cco0.facebook.com>
In-Reply-To: <axcE7UxW/ZPPvqQ4@devvm20253.cco0.facebook.com>
From: Tahsin Erdogan <tahsin@meta.com>
Date: Mon, 7 Dec 2026 21:44:03 -0800
X-Gm-Features: Aa3M54reCeL-Q84ovGbwIXrx6GP_WWI-UZOu5gj0dib20OHsKWVwDoNmaHGq48E
Message-ID: <CAC06M+XbbTX7qOE_8yrUceY5fLuXZv3VtruKA8v+49c4oX1Jsw@mail.gmail.com>
Subject: Re: [PATCH net v2] tcp: fix scheduler starvation in tcp_sendmsg_locked()
To: Joe Damato <joe@dama.to>, Jiayuan Chen <jiayuan.chen@linux.dev>,
        Tahsin Erdogan <tahsin@meta.com>, netdev@vger.kernel.org,
        Eric Dumazet <edumazet@kernel.org>,
        Neal Cardwell <ncardwell@google.com>,
        Kuniyuki Iwashima <kuniyu@google.com>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
        Ray Zhang <sgzhang@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=HqPjiETS c=1 sm=1 tr=0 ts=6b179931 cx=c_pps
 a=CYpx6mtW7qE8U/l5VCnCPQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22
 a=TVm1I9kV9iBwHKuEtE4A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=22KAYETGZJnyhCxlFjxL:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX9rVT7/XAtN0F
 eIP1CUiG6z5e7ti7y/Z0EQEDcY3vn0I6wp5k3TQ6Z5q1eQBf54eOr1mRodEkEWW6JogxPENYniS
 t9cB9qL0LWBxVNArCctXvWXiLcNBRFo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX870ULCzFlFTy
 dJ57r//Qb6b+ri4wGci9Z7vxzt5eFg4y6ZN34AnnMNRaNBEvMzfLLZ8tDuxcX3arA0LbObqwsAP
 Dy/5VuxhF+UOOv/yWxT6CM3RcrIlU06n870+2Iwa88ZXiwy2x0P5/N9euO1jL3NZe6cCxQed0bV
 RPuKrZb12djyT8gD0MUFwymlxv21cd5zM+yJi1Te07XBCOH6eDkMX02r5DZ1/LBezO+y9y5Q5H2
 kcDKy0Z5v57qU7D66bl7ygU7RRPUz81YC9VjgYM5vLL5xAAsatdYlDOWfooX2beGiFCMtMAbZn9
 VDzVRzLXJV4U9XeSSNXp9adP3QKWFaUda/1x5ClCynjZ9G3XQWdhrBb+AQu3FDfj1haWpGF3BwF
 oBBogDkqK8CqT3Nr+opjqdGgIjVI0fFcjPzynxkEp5vpRdLVMEqPI3mI9wlhnmJ93COKP96Iu28
 OUmUCSJ7GRjSjRyK4ZA==
X-Proofpoint-GUID: 7NZkOTsz4yix8NVQ4NRGDM9vFPPhHdNc
X-Proofpoint-ORIG-GUID: 7NZkOTsz4yix8NVQ4NRGDM9vFPPhHdNc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

On Mon, Dec 7, 2026 at 11:11=E2=80=AFAM Joe Damato <joe@dama.to> wrote:
> On Mon, Dec 07, 2026 at 06:48:33PM +0800, Jiayuan Chen wrote:
> > It also adds back a cond_resched() for small backlogs, which is what
> > 16c610162d1f tried to avoid.

This is a valid concern. I reproduced the workload from 16c610162d1f as
closely as possible on v6.18.66 with PREEMPT_NONE. The baseline with
commit 16c610162d1f ("net: call cond_resched() less often in
__release_sock()") and the v6.18.y backport of c4e4056b2135 ("net: count
last skb of each sk_backlog pass in __release_sock()") was nearly clean,
while applying v2 brought back the retransmission, loss-probe, and DSACK
behavior that 16c610162d1f addressed.

I will not pursue v2 as submitted. Ideas for an alternative fix are welcome=
.

pw-bot: cr
