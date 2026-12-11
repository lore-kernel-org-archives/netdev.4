Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797026737;
	b=coQ2IPxBs/kPdguOunwqnV5vfMCj5cn7nx+7yadp28/b1WaEZJ1N7IdeqnVr3veqfKzi
	 NAo4IJbPCU7G41NwFDXJ0HajcjvjvRYqrvWzhCOjmY2OoQZSejJ7D5PPuh34Qnnb1yM8r
	 DlLRWFmktphjKKeaxISgvslyhTZf7haUAvdu/31L2DtFYLHOXgN6PSXbHbsIY6yjba0Mk
	 usafrmCmnatY5lQQLjk2+qCvSfK8tU91ZePrhBQ5M170bTzPtEhxSLviUcu1SwArI5yDp
	 4j5SCl5IUNrwWtZWMD1YuGeBWzUGQBNTbNAXDMrZEKCcrY9GbIdreNH4/j5+mVTEwhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026737;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version;
	bh=2AEiIhwFeTUFSHu1Bgioj9iCyxnMnczn+gEXY3s2vGY=;
	b=Tz7L2SBSPZ6qi/kaEntNlAvZlgco7StHnXHuIwlxsnoz1sUDJkELkfm5zXNxvzV4btoA
	 os6lHynjGcMk1MhrTTW94MWl9C504cl6BzvgKygOV+6YEnH+c2QkEVzU4ncrgew2Ix29K
	 rlus5H3shb1+XBvsBy3ib+txUMeWTcT9QikykoR3YlDmeIVD6V5DAUVQHxeM80ulC47Rm
	 brOZcvV9aoBBmVW26EbDCn9r3th0gEhSm8ed3I70ELGpyJYM59iYOQ9hbpXgfPKjLIXDO
	 S9/PdXXGm/xOFa5Su2OBR+GD3qm5JIQjM9Kp+7auJWRzm/lmUR92xbA7R1noKmB5BsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Z5r1unEX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ADE4606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 22:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ADE4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Z5r1unEX
Received: from pps.filterd (m0528004.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBLwXTU693223
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:05:36 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=2AEiIhwFeTUFSHu1Bgioj9iCyxnMnczn+gEXY
	3s2vGY=; b=Z5r1unEXC/sYklJVnJaunf81wscbKB896nVurk2MNAYD1RukqO4Kr
	GY/yipztGV0EuyTBn6prpwyt8SA+QIWHfIBf9WFNsiVrfnJX7N+dD5WreKbqd4Oq
	XhxN4QrESFXgCMAW8/L1TQNj5SvocbIknzyqp10OoS2JBDsYhaBA8D28cuC+1oOT
	HKdIa8t+ST45RKkcLTNCXsSXtKBzNzzaoyOsD+Dc0m3HFQFlpw1lUgJj6Hqnhasu
	ZV1Blf4nBE1vNg29+A/C4qQzBvNL3VtPgI4YC9OFH/rpQQotZ2pK5l+nBQoC7DK+
	oTo2IziZ9fUeW2Bi9Fbnl4PQXcR7gDFiA==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jg0w6s8ca-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:05:35 -0800 (PST)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4f8281066c4so2250927b6e.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:05:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797026735; cv=none;
        d=google.com; s=arc-20260327;
        b=H9JJCzSW2wtqmY1SsIg6l/zHdN5BwRf3Gy0Trt15t06te9eN0X0SWkD2AbGp5MUc3/
         4d6WITSC7ARcJtVmPlk+EJCBSLX3+h3QWrd5R9+a72igyL3GoEyH6dAWBVlw6n2tw5mU
         h26kbQN8I1Is2FTIfHNnjeB1JXmAMPLlEbRqu6N5xlP9JDt5ars3LgXPeYgb961TeoWP
         7MU2UNZhLHgR2SwWEEpOhUPwD1f4Wp6EONH5Ggz8bZsj7fZYP+FN+f8mCrcFKBco4Jr0
         m1nur7UUjNfoLwy1j0x2HmsS1w8dT25nZMJ0E4d3YYtyPDrlnPERjYgtptkFLF+cwTij
         jkJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=2AEiIhwFeTUFSHu1Bgioj9iCyxnMnczn+gEXY3s2vGY=;
        fh=bZm3HXSkWQyf4MF+KJxrHQRihvpIP1l8nRoTXj76cVw=;
        b=lvvt3X2T/nCthNpn1m+636fXklhcw+92QHO7qmAyj2MgAVdBvPV1f2+xAUg18RUIoI
         /OJoq5GR/YOKRvJXFUsQS/aJnCHZIUGYyIGoXmOHFxsJQGVYGjsD7rPu2py9aw9uq46M
         48u6FGgP+zuqdJCQXGmJKz0ogmWOw55k81J6T2GVmtlNhHWqkk6vhYsbLElKmf6OD8t9
         GwqqC2VF7YZsjjwZNqvjRivyWLHo8Bb+63lF4EAjYU+M/UwoXCr9MTlIjx/n/3A7XTgi
         KdAfQ2vfNdQ6JvLjgC+FP86Pz4f6LvrsJeDDEqfqEEWREeTJib1a820rcCOndXJ0bJiB
         VYsQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026735; x=1797631535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2AEiIhwFeTUFSHu1Bgioj9iCyxnMnczn+gEXY3s2vGY=;
        b=N1fSGwcCvQtFxFI7RROKZY+nYIWNVj4qCRXTcIH8yGPF472uVWYmNC3rUhFe24oTUp
         PcmLHsQMTlDza6IORlZXZxjII5iW3CEeNUDpU4TozSh79V7OCBFTch+JOaGnr60PwMFs
         LaIrmxGp+RpZ0r8zaHOARtERq5naAL6ueeRSo+B9wvb842tolDMrGnvDW1cZLwc5izpt
         ovob3JbjENyK0KQitoO4X/wxqGbkOEKEBosKzQ6PQ4kfy0YdTWd/yVEXaKBmXbxbN+XD
         aOErVrN4iYKcVvRK6yZtCLnYNM6PQgDYk+KwNh9jCR2QMDjJhdTKpGIePaVUZj91ec/f
         CMBQ==
X-Forwarded-Encrypted: i=1; AL+hErG8UTAuWQ1HmKheXn+waM1U0H0gorlMSW3C4gb5UdB/k3GQN3XIv94Pa4MAIXRPkmHUkwJz9mA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pLIdP19w4stWmwbcHROq0GLUOSB0gYx43iLVm3+YFOALjij8H
	t1FU6siOspNKiGZ0XeaaGM5d+jnEcQDqFCw7pyxKxiz+1RO2MduER/mGSIpdzlg7FuQENC4/dF6
	QOSuSe6NIHea3i2RVU3ttiWJGsUdi6g8uI/zAQe6QyefacgWFqooFaI6DbQd8s/PuPYjgmEax82
	RSnYPMCc2uA3Fm8+i6Dr9WKNDV/rw91CA=
X-Gm-Gg: AZFdTZcGjPZmr+iWiHY/BiFLdtttvY1H7KPD35sPMEaWCGhPFYPEAs0Bf//+ln668qU
	uXLXnWiXJ8imZ8cYxFNBcu155aXtzXAQKZ54+8Ec7ubWjWEgHptcmXFR7jt5RH3iikbpwYNLVll
	8/keaMTScf6PJnOpm3yAngizhu/CSmO7UZxs8Y/LLYZNwZ9BvbhZE8kcA+GyW8lA7Y4aIuUGxd
X-Received: by 2002:a05:6808:6508:b0:4bc:fbd4:2a43 with SMTP id 5614622812f47-57fc62d9ca0mr4911850b6e.41.1797026735228;
        Fri, 11 Dec 2026 14:05:35 -0800 (PST)
X-Received: by 2002:a05:6808:6508:b0:4bc:fbd4:2a43 with SMTP id
 5614622812f47-57fc62d9ca0mr4911820b6e.41.1797026734829; Fri, 11 Dec 2026
 14:05:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179701687884.268913.17750237306935361223.stgit@ahduyck-xeon-server.home.arpa>
 <179701830966.3307.5073660804087344505@kernel.org>
In-Reply-To: <179701830966.3307.5073660804087344505@kernel.org>
From: Alexander Duyck <alexanderduyck@meta.com>
Date: Fri, 11 Dec 2026 14:05:23 -0800
X-Gm-Features: Aa3M54qWRbdwJZi2ZsM98wPh-Ns4SSekR8_AP3y1ojUjcLBGNAzK-bNAYGyE6zk
Message-ID: <CAOqJK24ehyLNS5A22z1-2DHyayF59RLDkc30qRHMhybH1jEt7g@mail.gmail.com>
Subject: Re: [net-next PATCH 0/5] fbnic: FW mailbox response fixes
To: netdev-bot+sinfo@kernel.org
Cc: Alexander Duyck <alexander.duyck@gmail.com>, netdev@vger.kernel.org,
        andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
        horms@kernel.org, kernel-team@meta.com, kuba@kernel.org,
        pabeni@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: W6T34ZdCY8mIVd9YfB1IBNzSGhjwumBw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4NyBTYWx0ZWRfX47U4kczFH+Hg
 uS2x813r5YhedD3p9IgrZwXoS9BPcJAnAdk5y/EMXtjYwxd687KC6bo4SjqwWJsH1ZVUE2+ATvt
 iHXPyC19U1ihx29ItmkWidOMhTfNuFk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4NyBTYWx0ZWRfX7Gf3dM+rsNrs
 hM50g9oRzEW7XIcZ+pOBJjLBccgECPdvF5eUpLOe4SsehlUFkb6eNY5YojIqmxvEKQ2WTz7TKNF
 aByW81Fk3+c6wiF3G/xA6eI+LElE7JlfgllzLy9o2Hhb0XeaohgVdRy5BcDT/WfHMZVJt/B5GlD
 DptHqgYQPKa+VqhlD1NyHflACFiyoEGxTYu45ULG4086/UGVDlJxhnS2R9XRelmBHHsBss0QGUq
 9CezxQrFnW51rw1+dLAcdIVHX7mHmMZj+G1OgJtg+uhggruXjU6p6FfSx9GjIhKjmRWshSqd+5m
 jyC+aS5y+kiE3ZRHiYcO8BEcsJl7dg+iAxjs86yafJIdRc4s7dctsuAYbz1a572hJs8mN4kzXNv
 Q4L+tDI7fr9t3fKHAh/iR4a3dKCGHATaK6rlcm50P2pPf17gYWpty9Q33oYuuF91SCbkc6vWmV0
 VvieLjiT9xx3SDfhSUg==
X-Authority-Analysis: v=2.4 cv=FY+iV5+6 c=1 sm=1 tr=0 ts=6b1c73af cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=GbPsI2Ihf5RTnMjR_gZv:22
 a=VabnemYjAAAA:8 a=EVnKtR7kJAco8yJuSM8A:9 a=QEXdDO2ut3YA:10
 a=_Y9Zt4tPzoBS9L09Snn2:22 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: W6T34ZdCY8mIVd9YfB1IBNzSGhjwumBw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01

On Fri, Dec 11, 2026 at 11:45=E2=80=AFAM netdev-bot+sinfo via Kernel Team
<kernel-team@meta.com> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

These are fixes for issues "found in review" so they are mostly theoretical=
.
