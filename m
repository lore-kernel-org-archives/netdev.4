Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796240112;
	b=h4mZbrG/DtBe9gU/7ZL7ALPUn+8/RA5vvdeC/GY8Ixf6DCartH8sIz9vQOj+4JWcW1M7
	 s0Wouvo72iHVAhifsufaVKC1qjTWBIXsgCyqw/nvFC55z4RYgO+5jIWX+l8VOF+ZRHEmm
	 MSGxNHlXRqOvuoX6ZUEbK5qp8NJMGWVdkR1AbPr1HzOGbpYnme4dN5SdC+cMWvst4lK51
	 eUcCU6fsSsTk5LAvrR79UVrRESQ+c1ATjww6kG+kKolMhuB/DAfOrE0eWye5TOkK6POYN
	 3pP9Okaw+kDDHJM7YS25md40F3DbVdS+nrV5H1TAF50tCIbsIe1StFwBS43XAx3yUHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240112;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=Iz/LSf0foF/yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=;
	b=4LOpGmfiNAWxdKNbu8MFzpzl/KWmvVQAayYAwB+BMw5Ek46+df1b87Wpmdxx5KBisvFZ
	 vD+yVGq/2OIfxOAKWvGHpsNL3+YiPen4+AZK7gUD9cxV61d53VYEw2VRg/v7qadi80aSJ
	 kpkXd6fXZQofNf15dSpTucvYnH+UC5LGqE7XN25VWSaWPOZEmenKHtOYJK/pKYWMFngGv
	 42g4khPXqmUA/OhA0c5gwTaB9KGmsSpdxjJUwLIP/X/llB8oBUSYY4IbZHWtJUkDXIUAI
	 k9ESLfGkZZBEBLSsFu4uMhjqXHS7R2xtHDLhkwQa1Tei//EdA5BaDbQksF5gFlIXFLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VoiJ4DgV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D785606A330
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 19:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D785606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VoiJ4DgV
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ItZDw2294682
	for <netdev@vger.kernel.org>; Wed, 2 Dec 2026 11:35:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=Iz/LSf0foF/
	yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=; b=VoiJ4DgVV4C8D8F5pCLWS21FOtB
	e3XuQ/6ikYeiYtZ31zqnCKYOjmkjZokM/QCvy7pWWS6wgTnpl3DC+TM9BOGVZpV3
	L08fPSpReW+ky3trbMVI0pbOzY5P/8zHneBEe09uyNUUFcuhU5tgN1PliEJShkwk
	gVU7WnvkCKmrjxuGfkfzzUxgMlSzX1euqxZ4WYoAy+pohIS3oIwNSXZY9m0bnlUv
	ZbHUa0adVBe3jFLdzS9be8qMzjkvqqBujLapLekI0s/cDPv5zbyV6ntkhcSDEG+9
	zkkAHnUqNzXEflG8bycpKtgzYrXCEzZqbDVckYeS2RhrIbuQPkR1ZAoXOHA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja52fyydm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 11:35:11 -0800 (PST)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso2919336a91.3
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 11:35:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796240111; cv=none;
        d=google.com; s=arc-20260327;
        b=XKeZSrXBTqHL3l+/Hj08vfgFoxIehG5mGqd2uKCkaaOkmQ2bHU17OACvvONuM6vHJZ
         z3tK9F7rpjMhJ5zqyrgf07mmgEy6NSSx8i1X8eiODY+gVWvSuKzADq8vR8qYpYz8EEcm
         UlbT3Jz/DIAzoW7aIP+/9bj66w4zGrcIuQf9C9GDAUn9KXS4XN4BG3tZOg0WuL0kU8RD
         l8zKPN3/svOZzmIoqvGAbofTtfws2qjiVYpjBLcTfLH1s2Metnhjri9MtJ4YG+hBdpX+
         n7DETgFcwfFijw6JoDnpW7XVciyx2hoe/fYZ+o5Kk7DWJavvIRLUxmONYXQp0HVc5+zp
         oNeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=Iz/LSf0foF/yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=;
        fh=LkGfPpV3rimqkqxJBk4eFD2Q0IWQ71v1CJFqmlhL8F8=;
        b=CzfzqMl89fMt4oh9OIdIvChkvZDSvwa9Kj4yLZHG/14RGTOGNYtco/x/hdMelPTWFw
         5boXxk2hRBUK+vqdYt0Ek5TEK02QcgbgmKLDvIFu7h/BZCRygNJ4IRXUR6kyBnEPbvm1
         jM492/S0GMo98xOU39Xd6Q6S3OQUq0GAXdxYXLd3Xub03ksa/VnDR6XpqXJ8KTFeyKLo
         oMxcyrHaeXmNtKnvl27OwaqH+Cjubo7lYpfcbZbPkpRhO588tVCHxM66Q8OiQvlJ9QoA
         AYxNrJjIxu7C0VCowPsGKxiJiXc8RpCitvE2B42ZBo5dvM7jDMfgGDr4GgEYael/B95Z
         2q+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240111; x=1796844911;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Iz/LSf0foF/yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=;
        b=ZRDDlxUp9pxtw+/QX8EYvxO5E4JYkx8zeZ0acjnI8FYeE7O5bYy1UdEVSf6RXQ80vN
         EdBTpRR5om5yUsWP2bKFu6lK2RhL0f5Ugh9xPD7ofCO8/JIqazzk9VhBhOWgMUSEo62m
         FGF8BdecpM1U6Y7aL48vn6EQ8iZZwW2m9MWPipYR+5tQjgvKXUSXPgV1tJxl1sx/eS/a
         AapfkBnlecDxhOhigVjaHox/qpLbExTZpfZDBuIOBMAF5D5RxDXNNpfuAdq2cgSWx41Z
         PkftdlTCZch8lZgFOcoCn5/QlZDb+G4nvF22nEcdRY/2gYg7mvV/S0e1DTG+B8Z5wBJf
         VhKA==
X-Forwarded-Encrypted: i=1; AL+hErGLD0OaZPADQ2ZCw3kWE7Xki1+aTYiQfOCKiB9yqLlQXVFOjmDtHI8ubuzqzXGhwv5a53fKu7k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Kn22xjPehzx3U/OhtdCuLdQPNVCpnJ7xpbzUskZriKXwHHRPr
	utkMBvwXjcyB1zC/IeuS8t/PtklrTedhb3Eh+cYjU/Yb1ceaHFwL/5XFPOeOQz7zIJbdh/mqdCG
	rRbtRLSoDwLKBzR/d1hyZ52ne1A+ScYHp+fj6Y1Qnlw7hofYW8Wri65u9rTlMuDTSv7hOGN9frW
	Iu999/9yLjS17vZhpZwLwO8j+qq8xO/iX7RA/Dn2+mVQ==
X-Gm-Gg: AZFdTZfKI0gUttpMFS0fWlXMIlPbBXiKnSh4uAUcr+yopD8YcR7K+tTSppcMhcxNVSK
	3JIq35HsRePpYMQelOlFkDZXrZHP3vQb6dHnYZlaFrE1sniJdfgzU4al2QyhMLRoG3QXJGcEHpp
	EZBvk2YzpDgfmac/wAB6re0JBgR4JbAwNU4Rh9mH/dnLHVsGDFk00373UDO6RBsdgYnhZsgz0pv
	nvKDF6mCoPh40kOWizHw8iyEVB5ln81
X-Received: by 2002:a17:90b:58ef:b0:3b5:532a:eef0 with SMTP id 98e67ed59e1d1-3b5532aefe8mr16463520a91.59.1796240110486;
        Wed, 02 Dec 2026 11:35:10 -0800 (PST)
X-Received: by 2002:a17:90b:58ef:b0:3b5:532a:eef0 with SMTP id
 98e67ed59e1d1-3b5532aefe8mr16463469a91.59.1796240109851; Wed, 02 Dec 2026
 11:35:09 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <290defad-73c4-48e7-992f-2f34e9520bd9@kernel.org>
In-Reply-To: <290defad-73c4-48e7-992f-2f34e9520bd9@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Wed, 2 Dec 2026 11:34:58 -0800
X-Gm-Features: Aa3M54rd0AhZmIWpxdcIU-fmniBzoAc4OMCUjovqE5NinORmQzO6sxx8n4qEIwU
Message-ID: <CADh2yMwjRdyiJ=EWVa8ayq7bWi2Kij0qVM607S8ur9D9a6TVZA@mail.gmail.com>
Subject: Re: [PATCH net-next v3 00/12] psp: introduce socket-less associations
To: Matthieu Baerts <matttbe@kernel.org>
Cc: Alexandre Cassen <acassen@corp.free.fr>, netdev@vger.kernel.org,
        "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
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
        Randy Dunlap <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-GUID: TL7p0ZqDLn3XeBDTfc_UNN0bkTE26IkR
X-Authority-Analysis: v=2.4 cv=CIq/zhrD c=1 sm=1 tr=0 ts=6b1072ef cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_1IyUuN4QrATX339ibzo:22
 a=VwQbUJbxAAAA:8 a=p1wUJ0lWaTvTWQNEsT8A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NyBTYWx0ZWRfX7vwhvgB4bOQE
 ovvZ2JCKTsgEUANX1SjMiHtdk2kmDIfMNQI4A+0vy4WlD5e2eH8jWY3zocKt1W0Bh/Dq13P2HDC
 4lSmxNg7YDJPHhd9o09g0cFuTYP2aLc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NyBTYWx0ZWRfXyQ3i5SJPLitt
 XqBt6XtDQ3J+VOeEGwuESxGxL0aB94b5VfjtxWdsvkJpvzlus0fGhT+fC2mkHBuL7wMdS5Roxq4
 kozdGD9A5a0WvtR8rCaFAXliMGdJofTj0OxRQrXWCpxNsEuL7cBupIGGz5A3px1Q9SEpSxq35oP
 wSoIlKKY3pQNTVQ+6RCh4Dir9Y1buYdyvcqyVWvfyTGKpXAd8taxh+we7yM7YC1W0jauCdysUTo
 PeEBbAwOmOAPMYP2PgKGVOdfAaU6WjYzkVSpc4RFR/keWwkcqDiPsqyCVuZGkx24nUZToNoKeLq
 p9Du8adAdPAdWXuloEufNcQr9cdy/Z/nCS8hxxZ3nXHo/pHi+m9WkyAxFODA8rBeboVHMFBOJcL
 SeKn1L/DAJ6efsoOEdBz3sb9HU/SkiZyotG92MJK2w1UIptyDVxYa2icSO96v9AoqVBZXnCIsmW
 7Eogme9CIO3gf3yMaDA==
X-Proofpoint-ORIG-GUID: TL7p0ZqDLn3XeBDTfc_UNN0bkTE26IkR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01

> FYI, this series is conflicting with the one from Alexandre:
>
> https://lore.kernel.org/netdev/20261122213200.3207385-1-acassen@corp.free.fr/
>
> Especially in include/uapi/linux/pkt_cls.h.
>
> It would be good if you could sync to avoid such conflicts: for the
> moment, the CI cannot validate both series at the same time. The same
> conflict is visible in the IPRoute2 patches.

Thanks for the heads-up. I've applied both, and the two series are
compatible, and can be applied in either order. All of the conflicts
are additive.

Is there some kind of change I can make, that allows both to be
exercised in CI? I don't think so, but please let me know if so.

> Before sending a new version, please ping me to know what to put in
> place there.

Will do. There will be a v4 of this series in the next couple of days.

-Todd
