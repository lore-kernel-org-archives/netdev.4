Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236209;
	b=Ff9dXgyGjgRtHr54KXjhfInz4p6QPYQrfUMY21GwOdp3ljP72VUoFcJm+3E88alcQ7Mz
	 1kc2VFwiyX4mNqH8GRglOS+o0Xx5ERLe3wEKk+dpZs9bsLRjGSkSaPPspnXUeiJeafaak
	 eQTl22bFoJzQtmnlJybbQeLpBQFnuwfzN6baurikpxazQxLPA0dZW8OL8qFIsqb/qwSOP
	 vOe4QvOwP/XhlZZsx9j2abYGrWHZw5kpU48ca0RoeF7CQVlghxOM1+h1yvWLLOVi8reHc
	 Xrj8H0dXVeR/YkXRAqbJaTrojSLeC2TYeXO7BsC9yPqun7180lm1Oe1ipeNmbO/ZWFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=GMQzdwE1v373nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=;
	b=uPysgQAb17RDA/APVwZruatESLGg9uSe2X5cXwfRG8l2/qoe5thkcpl16kfHO0O/gmMD
	 Eoz2QQjTZ7kpt2v/pKbjJ0Pv0rlj3gcQBHA0UYH4vMDpZWEZIRY9W7QXFeqKW/lntW8zv
	 nuaR9WRHOLXpViyH47Us/lBQTkiiCpNVP1JOdq66TZ8lX8iHEIimfZHBhF/Pn0zjg/Hwx
	 txg4zia0GRQ2cQ1mRdinFJZksoMa5McMkVV6+QW1ctXRRLTrMO9bx7vOJ8/VcODJMB2DD
	 igkVKxShvPfWFxn6ussSfsa1U3jbKKMe8vTao/s+hehS5TrdNAyEceXiQohaXnD3BpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FmziJgxN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B454C606A69A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 18:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B454C606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FmziJgxN
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I6H8P3827032
	for <netdev@vger.kernel.org>; Wed, 2 Dec 2026 10:30:08 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=GMQzdwE1v37
	3nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=; b=FmziJgxNLdiqtTWRfr8wQxHhHUL
	gMX1N/AYm+J9DEUXVZo584pj4bQ69g8dAhs3yYIDXEzey5DgrzwWiLRk8LAIojOK
	Shp8DOhvMccvOW7g50PolwhcSDdNYI2awG0RIVNeC27fvI+8+RpwUAUBRGghYV3H
	2iSuIRYRjC5YyQf0+Y6gGhrU12wQO9Ih9RDWw2QygtHXOQiMc3s56VWi8eXjwCpS
	VfGTnuCiFFnSSiIvqiJbtvkHbt5yahfTEXNK7psY3tJdTAPJIo7gvNSYKyyNgq1E
	75nOjexaNeJRqpxffdD4SZiT5kT762/azMILArhoxsYlS+7aIIvRCxDiuNA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja2qw8sw2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 10:30:07 -0800 (PST)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b3fc6a0083so11511321a91.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 10:30:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796236207; cv=none;
        d=google.com; s=arc-20260327;
        b=hhbGB8ihGLLpLximlwgPZLlqPERHO+e94lvpPxM4OeHnVjUajIWqISQOBKFl4kAi7J
         cXy6wgoBc//iX//I5aLZa6D6w2kvenSUvK1ULrkvNixn9C0u6djzHOs8JOAhLeIW87AG
         ASWb05dU/S2TxQZ4Csqhapv9kqHlj62z3nG7XNEq+J+A6UMEXiouyfdfgcbwx+R/+An9
         6khMQA1EGYiQ60J8kvBtOiGx09ZLBDiwV6VQ7xPZ8Gyj+cVCtmwgcjKxvpKDjdm/EVfs
         xhRSwlecpoDd1MUkVevtTROazySRMveGJdXuG2+S/sDkSZJE6nnhdJ9FbSS/kIv8V8nc
         D82Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=GMQzdwE1v373nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=;
        fh=UzovU/wFisaT/Sz5rBB1GGUDNwM701o1l6V6jTKmjGc=;
        b=X0dYpWXFgVluiGyOxh2kIH258ZTg7YWLBmXPrB3se59l2Y9kbpsR+/KY/FghPY3nv3
         P2S9tr05m/VYZCizbORDg8OIQYyiHle0wXryQD5pM4A8kxVu6QxHNzz1AcP7lHHQgJ0O
         EjSBenMBlmF7vZ0ZlmQ5ULfSKTbfDReFAXx4+XX4cGMXs04nBpmWMhHhQTuAmaBqx8qk
         mQRsE6peHNQrP0/jGFP6cN5ty92JGGovMMd1ADkenpiGGgV+GwAb8ZmXLLNfFhWyxoF/
         dA/i09JVvxF5K22yVZW12ydIw4lGZY9J/duuE8InhSExIKruRmwSxAX1qXO5bxrDbhxg
         DaWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236207; x=1796841007;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GMQzdwE1v373nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=;
        b=lMdge0TAoLn1nDf6qsCTQkEvSa0YZ7p9v6486SdnoAVDui5AkNYj1avPByZiUM9tcX
         9uTQEdUFtbPtuwQOd2nPLL0gIwr1hfd31tMniY9hzuWRP0nHzxQS3CVxEAC+3CTZv26A
         JAyoVO8kweAh2iE7vcvOxvxcAtdnYbkKvAIoZMHrKIc3+Ze6xcoViOkJG//E6kJGpuk2
         L281ddl/G8T/Egrroqh2TCnq8UXOKnui4JBpGI5rPnMml37RFXgPFYGp0c9sdiNSCCcc
         oAPbeLDxd202yY7wVBedhlYCMHXh4EEh3TgZhhdfQtFkvLObbhfHr3zkQO4u61UoDPDs
         fxXg==
X-Gm-Message-State: APuU4Z/zf7hHtBtQBb1IynpHAl0js9nV1NaE/GwhMC45D8l95hPqHTZA
	h72LS2wVR+mrxprUY770rf0J64Ggbu6o81+YvxooUXKLmyOVWNjq94F9H4qJGA7iinIh355svjo
	8wT3yW5/EQX5qM8LC47K7Uu5biN+oFr/fgi4C65QV7rUopTeTSdP4SBimXK72JBymYYsFJ0SZxq
	WDiJDz4sWKdsFr3l6pso/5d0TqvL0l6xE=
X-Gm-Gg: AZFdTZd7/QJF+nVnSspm7tHaiNQMOE10bD7ZyWAWH7G9TmGsARxDVSshkwmWSaPbUpe
	mcWN1Utu1r77hmxp3NrOGOQ9z83BnOzJAwlBQDlTkd5syhl6q6mhFeY5exEcmNwS+SbfMnKA9lr
	TqERAUtcqnB4xzufz7u3YOQNj/t9tIxoKSHhYbyILUEhiBgivkgJrrtePAaUZK0wa8fISGUQqCw
	ee4ApnBjIoS6y4CyeFKzvLkj/ozk3PU
X-Received: by 2002:a17:90b:388d:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b41cb235d6mr39866674a91.56.1796236207137;
        Wed, 02 Dec 2026 10:30:07 -0800 (PST)
X-Received: by 2002:a17:90b:388d:b0:3ac:fe93:a731 with SMTP id
 98e67ed59e1d1-3b41cb235d6mr39866637a91.56.1796236206648; Wed, 02 Dec 2026
 10:30:06 -0800 (PST)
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
Date: Wed, 2 Dec 2026 10:29:54 -0800
X-Gm-Features: Aa3M54oQw4HAXTIy3XzUz6kf4Q3Nx2R7H2uEDtdK8BAaFUz-Jf9zQxH8aY2jX_o
Message-ID: <CADh2yMyEQuGuWDm4rdgciu5jmdhg7YC59Q-yrQqEyuJKVwAd8A@mail.gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX0c6sh1SzYxvQ
 n8UrZkbOHXagujmyBEoeTfE9vPptT38i7TTWzXSf12iRyCTTgaYp6LZc+7ygBBVgHflGFXn2xCK
 IOZqYrU6eSh9ky2+XEOfmaZu5ggzUh3huRX/hYnl+LxXtFnVM57UU3gsu1eeRdJzsCiKPWvf1sS
 KxSio+ykKt0BaaFqKK2IDsblc7zdrUI6apyFVTH9Ah1NWvrovouX4UikD/8xY590k3Az73WikXV
 1knvvkiE/rfzEqfYY2rxjANEqSJ/4clBTHNnIaC+1tgdtQOuDw0l458SGukblfDrE6HAJ6+6We0
 +FwnmIAxYZotCotAKJcxkWisynIpIa7DDVu6iL/oP0jAXzGRoQgeqfLMhC5GelKq7j5V9QcCa9D
 XMJQDPoHe6Fp0m7uSSUmU7NLYjdgNdaCMG2cHO5Jklf2W3bMV8H5ErEs5/AN8BcoAi5ltF4luBd
 fkXBhdHn8OpXE0lRGXA==
X-Proofpoint-ORIG-GUID: RHMdnIJl-rODCfY93rUTqF3Eh74uBcrP
X-Authority-Analysis: v=2.4 cv=dK8zC+Zb c=1 sm=1 tr=0 ts=6b1063af cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22
 a=VwQbUJbxAAAA:8 a=RUGQRKH_EixZywuEZssA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: RHMdnIJl-rODCfY93rUTqF3Eh74uBcrP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX8Bdfn1G3i4pL
 frWru3jPyU1tDtuSsdlVG9UKlwh25LMiHz0/7Iv8RJmdP1+cYEEg7rhe6Me6yk3MMwzeUPeyFZq
 hlHk+iP7s/YNwlNhthsz+UkbP8b2mWY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01

> [Severity: Medium]
> Can a later action in the same rule move this skb to ingress with
> skb->decrypted still set?
>
> The skb then reaches TCP with decrypted set. On a kTLS socket using
> TLS_HW RX offload:
> ...
> Would the record then count as already decrypted and authenticated by
> the NIC, so software decryption and tag verification are skipped? If so,
> plaintext chosen by whoever controls the tc rule would be accepted as
> genuine TLS record data. That plaintext could be a frame built with
> AF_PACKET or rewritten with pedit.
> ...
> A later patch in the series, Documentation/networking/psp.rst, says such
> a packet is "delivered locally with skb->decrypted still set" and calls
> this unsupported. The kernel still doesn't prevent it, and the document
> doesn't cover the kTLS impact. The code is still the same at the end of
> the series.
>
> Reaching this needs all of the following:
>
>   - CAP_NET_ADMIN in the netns.
>   - A PSP association that the netns can access.
>   - PSP hardware.
>   - A kTLS HW RX socket in the same netns.

tl;dr - before this series, if an skb that originated from the network
had skb->decrypted set, then it definitely had been decrypted by the
device.

The new psp encap action sets skb->decrypted on egress, but the skb could
later be redirected to ingress.

Thus, you could now have an skb from the network which traverses
ingress -> egress -> ingress, and is delivered locally with
skb->decrypted set, but which had not, in fact, been decrypted by the
device. I reproduced this with CX7.

Note the previous discussion about egress-to-ingress redirect, here

 * https://lore.kernel.org/netdev/20261118182729.21bcf5f5@kernel.org

In this case, the concern is not about preventing cleartext leaks onto
the network (it can't cause that), but about preventing local delivery
of unauthenticated data.

I am going to address this by adding a new patch which drops packets
redirected from egress to ingress, by mirred or bpf, when a METADATA_PSP
dst is present.

-Todd

pw-bot: cr
