Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796316489;
	b=0aGE1m1EVbUSeL0Syh2ECacdCMuqglFdH7Ln5xmvqbKAJndqc8J5eGOqss1hZ0XAt3Xq
	 Dnlj35V0r0dNRXQTbTsPQDCAhdWgvjIWvIu/yDHOrZaVHifUmqPGR7Xtfhgd2KtR6hMbZ
	 uq8LATMWcC42/zoo37k26RWM7cB++zp+ckWdA2EIQ3MK22asuas2dlRA/brygvRUJFSOb
	 Q2h14A9uhC+lSvZPzEyXlnhQnzYayr5wnpgyrWcvr5xnUowQkmAj/e9oVngergM9GZG1r
	 7j1++Bd820lXd1OWY+HM89csPqQtFnCSnLNJwTch3yWpNsWZS+Tv1o6fYABzK0M2kSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316489;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version;
	bh=yaljqoKBttI49ViugsF1pN38iFc/Du1ZmZFzVgdPv7c=;
	b=wlKQGnkBbfz0d4CV22CWA0i8679h8NfUFtIgIv55N7+y/QhYhmLp5UvgobfpLOC/6Lr5
	 BPHGYeC2PynrWBdSgwFhYwc7Id1/zLFl1SGQD0GwZxURZJpFbDUQF6FDsq+mcyKax9MiK
	 lXstjZOuCXE+TXLGR53m1eN/lfGsl67WQWkBd8QLqAsgibP8XHcC9esPWBjXBbizEDRdX
	 UsyQACKkoMMZtrDFVUJX8XGrocb/rsyq57/qIUlKiMugbkrOAo1zWC++AD5RJcDSvoegY
	 VlXFczNKcKZNCACLo1pF5D/TVP616Gbb0JNhjNY51Tt6saaus52/q7NCLtpXE2ThNGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ZbY46Piu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05367606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 16:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05367606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ZbY46Piu
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FoZNr1456976
	for <netdev@vger.kernel.org>; Thu, 3 Dec 2026 08:48:08 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=yaljqoKBttI49ViugsF1pN38iFc/Du1ZmZFzV
	gdPv7c=; b=ZbY46PiuZH4h/uKiprWKdrCzmCm/x/7RHog6Bmuz1PxcobCJ9v7vy
	DlicCbWt4aUyAiGR0UempRb9wFK6ZSyRRf6jnr6PkaAO70xoWDKOb9a4Shv1bYGL
	Ebipip4OfatbtkrUjGLYposn5IqBzpNyHlcneTvAkv/+kX/7kQE89MCCh3BG5Jfu
	JV8bsiLZLUglRqoBoR0C3C84xO+m7reUNGlrIWW/QYU8TvP1RscuT80qR2JXtL5c
	sMMUt4ZWrPnA6h0pmSARibkdTLU5wU7WlrmUufOaOEKRlGFyA8dTLCjAjl6OvCUa
	FGBb3YxqcU+7wT8kciUcbKj1jqe+c8bCw==
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jba9f8y6c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 08:48:08 -0800 (PST)
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71be386bb53so539054eaf.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 08:48:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796316487; cv=none;
        d=google.com; s=arc-20260327;
        b=JBEWGZWugqmlNan0XK4Kmc0eVRjZgxh1H05KoTPMPabzz/RPJ7BnwCkiJKI9MQopki
         gaF0N48b5d3mHYDbAfloEArJnFgnVWapIxovx3yDrIXa5uwZns+H6hCIz3/qmn07d7PV
         ti82v81+EN41nOq8JXpzimPqadJZh4PdiGPmhZOfZdBlnlbsZvcMaEGV3PTyTHZpzAcc
         EUs6KHVQLxvD5blqSxyrSBBiZiTecomFG7ykbtXwBHHUGdNgO44RwuG4FQ0uD/uv/xXK
         yT1ypLz2f8PY21MEj2Uk75SXQe5cMtvq4JYIPMyQtekf9KWQhdJVdPMYEJtq+qQ5Wzsp
         LP0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=yaljqoKBttI49ViugsF1pN38iFc/Du1ZmZFzVgdPv7c=;
        fh=qgGoCYJykxhlbOcF5d4J8DISpiRC4x+0DIvrmn1sskM=;
        b=AsojiR5Be8qBNRUPCqELClhemLFQN0dTFPvwKgsDPtmJVbAcEZR14SRP22cNwckSai
         XgnNDVo+++LDiS0uvvX1IjyNP23bUkJGTqmTsW1rZBKo0JoAcdZKmER8GW4CDiPhR7tY
         6EE1UZBLnZArHozCHbwLfgwc7CPeQEXmXPp2dRBzgCwf/zpt5T+tPPJaqtxww0KzBWxQ
         VUr7rXeSHapLOlie6Rm2ipM4BGAhDU4HnSMmw/uhvXlzGEfs6cu8/89Nuhf8XqttP223
         KiiyEA+jidgyRaQt0aJtBnJFK54hgJYmo7bS/hsm+uHaC71e4E0Vmzjn8UxVOUKU6jRy
         sMKw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316487; x=1796921287;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yaljqoKBttI49ViugsF1pN38iFc/Du1ZmZFzVgdPv7c=;
        b=ddBNCcsGNxAkol+chtcqC+ELaa82tIaNb6QDbYQ/sCZM9469pyhJLRaJmP/uozHVE3
         fkJRlbHIsvOdoji5ZuekesfJ9Kz+kh5HdUJ8uvXOaAVe64lXjNjF+HxfzsYJNzRsoEr2
         pKrJTYqsH5k2NBT3OBCuD3J4v1gYge2IBGSYPoLWOATJaMD1eScojpiJTgLKBgclyQcO
         2Rl1trZjEb3oPJFLKpHRrixzqyCXt1I4cb+Bc0edmJiKkHijASu265kBlx+Gk+Ti61Hd
         UGp3rr5KbqYELTj1bq2MFhHE4srL2H51FtJdIDirMXZhyWqYjva2nTu4xmKMZk34k28P
         KyTg==
X-Forwarded-Encrypted: i=1; AL+hErHIgUJiijDHrfRWWNuyLMQd2BgwBEe6PKrkFr8aBj23F0DKMgIKC9Y1qi1KLzscy2Vgi/maw1g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fEiU4PCIIyPAy5jqJjb6IBYYQ1rmBPU35eJ3QTu5kPT9Bu4/k
	/FP55oloWY61kWBp1c1J0WWKaYw6+nxOjY3CVIrlGvErpPIVsxsnRGK/InwC+IN85sO2YAaEObV
	ecVg0ZIbdz977zNO6gLZZTeIo1+hFRKckMe7lS8trYtu0P66k0hlF8dfsTs55ObVraA6Y+MB1Ua
	0lSxd2rm+5l0t4EYRpoyKyAcNm4kRQoHA=
X-Gm-Gg: AZFdTZe1snMqk+KK/LG8jgm8HaPoPplIxLdCpRtMZDSlPxU/0OfrZ8TIvfiypkvc9dw
	ksL6u54uqLosm1ISQpc05dYrtOdtkkBsPxddENJUbhsY8CkFY6EyNk8kX8s05uL/R+XNtTDj/Ux
	O9uzc/mE0DbB8VYnsNO9E8HzU1z/Jhj3VrsWhipizGB6QHaewGipiqO5+pnkBemFn6aqrLCvBh
X-Received: by 2002:a05:6820:1387:b0:71b:1d8c:af83 with SMTP id 006d021491bc7-71b39038c51mr36098354eaf.0.1796316487205;
        Thu, 03 Dec 2026 08:48:07 -0800 (PST)
X-Received: by 2002:a05:6820:1387:b0:71b:1d8c:af83 with SMTP id
 006d021491bc7-71b39038c51mr36098314eaf.0.1796316486693; Thu, 03 Dec 2026
 08:48:06 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127055334.3156389-1-bjorn@kernel.org>
In-Reply-To: <20261127055334.3156389-1-bjorn@kernel.org>
From: Alexander Duyck <alexanderduyck@meta.com>
Date: Thu, 3 Dec 2026 08:47:55 -0800
X-Gm-Features: Aa3M54r00S04LvSv5jFYoes6LQ3PnHC7hCLVGt0TJulQwmwaB2OIt3grQGHC6jA
Message-ID: <CAOqJK25whvfAP-UGjcJwsMkcaVmq_e0sdo=8YLuRU=T7+WWzDg@mail.gmail.com>
Subject: Re: [PATCH net-next] eth: fbnic: Support XDP redirect
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: Alexander Duyck <alexanderduyck@fb.com>, Jakub Kicinski <kuba@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org,
        bpf@vger.kernel.org, kernel-team@meta.com,
        Stanislav Fomichev <sdf@fomichev.me>, Simon Horman <horms@kernel.org>,
        Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>,
        Bobby Eshleman <bobbyeshleman@meta.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        "Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>,
        Mohsin Bashir <hmohsin@meta.com>, Breno Leitao <leitao@debian.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=X7jHu2Te c=1 sm=1 tr=0 ts=6b119d48 cx=c_pps
 a=V4L7fE8DliODT/OoDI2WOg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=U_y8lYiYyhHBU5rMqhb2:22
 a=VwQbUJbxAAAA:8 a=FOH2dFAWAAAA:8 a=CgKyVmI9Y0IEHBGPSOIA:9 a=QEXdDO2ut3YA:10
 a=WZGXeFmKUf7gPmL3hEjn:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfXwz9krCrrvROq
 xDYw0o0E0nnBcDj76dQ+SwtD5ms7IEZ/0VTPcj6SUAhytrisXNoApezqy+oXi0A3xhS6xdfj6W1
 IVMH8LQvMIYqwrq6XlESaRkZugu8FdeKP3DUYC7uKC4gclh6vxkWFkHd8BBCVTa1qaFC3tMmkKY
 UzKvTbztl4nGRZO+XnT2d6qMYK1+gkZaEhVAU/aIFDDQTfxzTb+HXTjqs+ADCdmqOq+xV3ad1wB
 sRwTP//1p1LymX+BlHZg/66nFdKn5Tu207rhfBcbmt7THN1HhTZM0NMzfn39vK+CHGEOFrLgSVW
 7lt482jyN9fTGJvzmnKLk5gTx3HdzDFpL8HognWpAQ7V7YGfRrqL3v7IN2L/2CWvGip9WCg9fn0
 FqpFpWbWsTEveDpodmH9w6h0heNDqpKgtGrRwWaUiovUrvzpUK1raod4c9MWB47QSTBA91KZ3PM
 g2StbHyAr2Kfz+adR9g==
X-Proofpoint-ORIG-GUID: xt0LDAgrdL-fpRkE_TEosHobJXLGvf4Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfX85tPoCUK7st2
 LOKlowRnlDoK12znh4e9JWjdwAQOhrN44xW5TJPVxvO7rxL4mOB3BgpcmHhSAWF+DTo6/GFR2Dq
 5A+P1pib4gju/Wx3othLr6OtBGNIgnU=
X-Proofpoint-GUID: xt0LDAgrdL-fpRkE_TEosHobJXLGvf4Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01

On Thu, Nov 26, 2026 at 9:53=E2=80=AFPM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel=
.org> wrote:

...

> diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.h b/drivers/net/e=
thernet/meta/fbnic/fbnic_txrx.h
> index 6ee3cce3d942..7bc0c25ac50b 100644
> --- a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.h
> +++ b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.h
> @@ -173,6 +173,7 @@ struct fbnic_napi_vector {
>         u16 v_idx;
>         u8 txt_count;
>         u8 rxt_count;
> +       bool xdp_flush;         /* An XDP redirect awaits xdp_do_flush() =
*/

Please make this a u8 rather than a bool. The other members of this
struct are fixed width, and coding-style.rst asks that structures laid
out for size avoid bool.

The rest looks good to me. The xdp_buff already holds the page_pool
references for the header and each frag, so a successful redirect
hands them to the target, and a failed one is dropped through the
fbnic_put_pkt_buff function as XDP_DROP is. The flush at the end of
the fbnic_clean_rcq function runs on every pass, so nothing stays
queued past the poll.

With the u8 change:
Reviewed-by: Alexander Duyck <alexanderduyck@fb.com>
