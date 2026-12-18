Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609544;
	b=pSwnI37rhmhXfjV7cQrROLu/kpJkHz1uA8eGun+VsV1qx7c8idOCYAMhrmItqb5GznO+
	 7JVRkmgaGY8709csbgTxokIBfwSsKPmmEAN4UmjA9HhpFVVTP7NsAMFGP1+rcOi7QaK0p
	 YKLH6+rEXfC+lm1DiIhcijKFJLlORAXA0nofbtJJMLss0k4L4s5DYlAypPaZftehI54Kt
	 IR09F8jrQgxTy7LRS7/qAPEwWwqULDueADTcbK7XkVhC73B1pQMsETaEhiW5Oya6O61ei
	 txY34/3AY6nTJRmorvlv7lheA3UjvxUAiwM9zrpiSSrvwpA4Pnk9B1gNpcQ0zYqrOFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609544;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zthswf76r0edRHjbrjl01dMNcT64bo4c2lUM4sa7Ac4=;
	b=pGYCBcY/h4z/sybEO0wvwnkYFwIQ5gEHBpyiokKfNPoJG9/dmQ2kFFOjbr7xx0DqpxN3
	 0zbKaamWwJWfBGKFsBl7xQ9XGJpAQn/pBgl88q6EPxQ6gXcl/03adx3YS2+05M1IucZGW
	 12JQudmxC9W2225avpG+zUJG1g+ohYDrDTtVwkG7PoValjbTcWTIdD72AAogckSMsvf1C
	 wypdtjM6FW8gVAVa2TRy8a0uSWX1wUhxpmBtryzh9zB1/DS2k/C1evJhDRnn9//bOV9zX
	 L7QjAduSj1a382vQgbPAUwLfqJEmvUocI5P2vwL3fJSEl7IWudHbUZUa4LFuM3uZFkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cLsDdOJi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SkNxosla;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DC2606A6A2
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44DC2606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cLsDdOJi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SkNxosla
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtwHf2106296
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:59:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zthswf76r0edRHjbrjl01dMNcT64bo4c2lUM4sa7Ac4=; b=cLsDdOJiHINVUylX
	c8LQZr2p49kFidEQsgsaRPp+Nk1L8bKtlRBWOW+cILYwC4fKHQCIUetdSe1l90Lb
	5Nf3AswImCMbqDe28L5od3vcaD9EjGF0adcxM67EAta/Q/d1+U9dB54onjM4CxRl
	SruqamLevOlYONrnKi7BIWymsCTREX/1jpaxV8wUJDKCt48+fPOs4HyP9wPuv0FO
	lmHyOkxQIBzlsedL0OFAWqcU4Q78da933LM3zIfRhGqKJgdBAGLThtW/L4yB+yvG
	cEvmiHEHQsUbha5dcSuGHgIQUr2QwqyDkRzXYLXgOru6Q+7KEmRBLF5UgW4Oc8yN
	r7PABg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3rt02-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:59:03 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94cf0da7f56so499321585a.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 07:59:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797609542; cv=none;
        d=google.com; s=arc-20260327;
        b=FyS1sOB+pESc8r5gxC3PG5WPtk8BF8XS0pnNj1k9pAkWnKWuaEB+rNJGon4CYBkd8k
         OBKbAOGzR+kaY8+Zt3epXz523i6eEe5VL69r6DFGQQP3emgY74wq9lP+/RcQ8MOHADLn
         OEMWDxcLKTd754PH9Jrvj+SssJmBccQdHCI7fF4UJz+hkdGCjFZl+82WlZ2x56t2mTnC
         9+SwkPZ+ng/gsxDriHqyCRsoPHLgqP9mWUIlGQw8ra2kS58Pxu1yBz30oSWb/uKPXILp
         poxjXRDKjxjdLRQnG39II0Nz1PV9cm9KqCnc8lutaYKIwu01Wf/ROdb5dVS4dba7WXkM
         Hgmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zthswf76r0edRHjbrjl01dMNcT64bo4c2lUM4sa7Ac4=;
        fh=nVxqp+WWen4jbLnE3A/VVwZuqOt65nzjwn/b3enrd5E=;
        b=jwkpjfDp3AvM3DgrwrdfryV2ABcJzoFkx1ru3g5Pg/Sj7TQsBhQM15GuIW+qww7gA3
         GUjAreSxKTcNy4Me/AvT1in/hfyOi/NRB2RbqKU3TSvitEsaFFmZcabNq2Fc87fjhn21
         IHPVaINBk0vq5jxH+IUG6ga/Ui4i6ILzfN706bwe/uOuOj0okfxFj1Xucd3oC8A206Xg
         x1mN26DA/u8VYw9g/p9NqHYIQPiH8SGDqkM895VZamCkCISI7hq8Zs+gvL6uD9t9poOH
         dLsFgXNPjCpC1zoVXdeOr1vlvTupYX4xrph4UcKOnKEabs6O9hSI1GiiexBvl8O/9PrR
         Pwog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797609542; x=1798214342; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zthswf76r0edRHjbrjl01dMNcT64bo4c2lUM4sa7Ac4=;
        b=SkNxoslabPXudeLtV37tTScUFMDoVH61MbJdE8v6JyE7gC5ggPBeUAWgxc/YGgeQ0J
         X/Nrl+fUra48Glh+WJ1nRxQDeoLmPzENhk9KqJLbfKSV8kov37day/fFqpG2+dDKtg4Y
         n8JT2/GJS0oApWsZOdd0oWdf9cFTOyus5A4wCl3qUuUMaWu3KFTAJEsf+bhIn+Rhcdrd
         Hysq8OeqQwfN7572B1/nD8akzggcFPT/7dFt25D2q81Z10+tC3PLrm+w2hEBcZFgVz/J
         QvNf5dJewtOI+6vtO6lI9oDBxKilFlhLbKr4ygmJ7GHwBpHMZ+ZsAmT+W+hqangyUDu7
         9Czg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609542; x=1798214342;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zthswf76r0edRHjbrjl01dMNcT64bo4c2lUM4sa7Ac4=;
        b=nOT2A+e/J9PrLB7RDc7cxjpklO4Un2dO6t3jFzrreAL4TcUW22b0vEyFPMaHhJbvBL
         WiX2CGN4UBzq59hr1PMG4XDJqqnLOcKNvbCE9rOI1rsiZ0ExjzHdo+a5Gr3Y6X7Mp63P
         8UodQ59To0BrnZk7Jlcb0+JCFXBNs99HxQhKiaA1Fa32wAQL2BZ+i7oYY/i9qyCbaSbe
         LdJHkE8JwJ3G77ZlUaL4DlHxfGFZSqA2xsKkpSkwfTtDUCvJJRbK3LNe9dhjSkEKRWkj
         CkkVblDSPx5X4uZytNiRpAAISC4yG2vDqyFPgu+cCrm8SL5QUKXjvo2EsCF9aR2cfctn
         OOrQ==
X-Forwarded-Encrypted: i=1; AL+hErFXxNJXK1FXZB3UcuCb8XXSgCYO2hmsQ432TVwF2KP1srcoYbkpJUTnuDK1y8kaQKCDKiETT5k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrx4ULr+R6TEczJPHP6JZKSrfkQao431cS0uxvLQVVB/SYX5v0
	JPgRkcF0nOYrpnK5RiJQfdeCR46PAFcDIimu0Fp3Efwn03BNB28jXBZbMsv6PuPr0351bX+rQXP
	2ZSuMtwT6SzJYaA0O3lEuKz7znlhALf1ltT2LRAct6HFiEZwERqbtuCGcv8FJzx0FJMhaNjYSfF
	f9fSiQUYHL17qhOF+SMtTr37fw1JqcpOerzg==
X-Gm-Gg: AZFdTZeEv2biNg0u0omMdj8UUKoDsRi2Kq9RqRaWf2Nvl/v4Rka06IBbO9c43Tpi32j
	A7etdoOXfD9U1gPHuScftoordevzyRdtDhwZlLS3zNJUMn63WmnqDze/0oraASyJo8kVGLQANNH
	jwN2w3VJGDYTcogaxvA4e0Yo9XgJGR1gKXY9/w9I7bYaaxYKAOmX9YttDpiItxo9TCxqroid4Ke
	hCVyyOIlkd9jfqhuB7QMnPScgjlRHeCOzVuD+5r7XXzyNpuU6ht887PcFlFccqtv2yADlNbYkxg
	DSZLFsUY8nKCTXUgLzjBb4N1JWM/TjXsh4cibe0=
X-Received: by 2002:a05:620a:4502:b0:93e:c12c:9dd0 with SMTP id af79cd13be357-9504ea65cdcmr491620985a.80.1797609542439;
        Fri, 18 Dec 2026 07:59:02 -0800 (PST)
X-Received: by 2002:a05:620a:4502:b0:93e:c12c:9dd0 with SMTP id
 af79cd13be357-9504ea65cdcmr491615685a.80.1797609541961; Fri, 18 Dec 2026
 07:59:01 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124172627.41847-1-davidlwesten@gmail.com>
 <8a69bc6b-b00b-4906-9be5-b2ef633825d8@redhat.com> <DNNXPDGEITTZ.3Q5UKGKHPNYF3@gmail.com>
In-Reply-To: <DNNXPDGEITTZ.3Q5UKGKHPNYF3@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:58:50 +0100
X-Gm-Features: Aa3M54ptSjK_1GFo39TeDHg_cUPis1Iw2EAj1zkVTrr0JCRYC0gWT9xXYEgUpiI
Message-ID: <CAFEp6-3bFjv4C99pfFtrND-WUdt+2ujTicf9YVyiZr4t=P97Bg@mail.gmail.com>
Subject: Re: [PATCH net v2 0/3] net: wwan: iosm: send the host sleep message
 on every suspend
To: David Westen <davidlwesten@gmail.com>
Cc: mail@maciej.szmigiero.name, Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Abdun Nihaal <nihaal@cse.iitm.ac.in>,
        M Chetan Kumar <m.chetan.kumar@intel.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: WNVdNqC7uhgaMwt4aCUwOJ9kZ0TNyXGf
X-Proofpoint-GUID: WNVdNqC7uhgaMwt4aCUwOJ9kZ0TNyXGf
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b255847 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8 a=j61SP0_kYRhl3t59dCoA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX0JPwUpxiSRDF
 x2mMykK8O23PGbg92YvFOkS0Lw3qrk4bPfrQkmeN3AMyWQqspk+lg7Eh7YyO0Uz9eBfbJDxZnO2
 bEjlJMomfVnpztu/MZgcTHmFCcOWO5b6LgIChctlrBQCMxF9EJ4LJt0wLsAq2LaNIUBRcnKKX0T
 KVkzXUC1+pdoUgCF79G4LkN5Uu64n1RNXRn7YLU6JI8PjTg8UVLTsKaiKxwP8FAuwP7EI7XOX7h
 R5HhUQofZ6PPd/RARD9TfP98abKVl6/vTgcJ+ld5mkQ8Lujtoe+HNMEGGYCsg7WZ9vKMWDKd/HE
 u621XFGWkYdIRRCLCyYVZHNCfREknws4DG58qDMuHSxmAOiyXdyVZLc90mmwFy/grHpoQbsG1P4
 gQfEHtSi5YvvvyAn4X5/4L+fCUNTmIVbDbKiaI4P8jYojeY0dg2wBzp45eeT0RHsbKONMBk2X7B
 Ndq2HVz5JYwLciigBwA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfXzt+rt3wNVSdQ
 uyQQhPzYUxExcwLPNhgeWywKPO6wX/EXPckEbi2m0GPsSsa1VwRd/FOCdCA0VvvQ2hxOOKc3Djn
 3oiPkqaHbKpeZtbeJbt3WFG1cE7EA5I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180063

Hi David,

On Fri, Dec 18, 2026 at 3:39=E2=80=AFPM David Westen <davidlwesten@gmail.co=
m> wrote:
>
> On Thu Dec 3, 2026 at 1:29 AM PST, Paolo Abeni wrote:
> > Loic: could you please have a look here?
> >
> > Given the 3/3 size and the possible behavior change to me this is net-n=
ext
> > material.
>
> Hi Loic,
>
> Gentle ping on v2. Patch 3 removes the doorbell path and has a new commit
> message, as you asked on v1. Does this look right to you, and would you
> like me to respin it for net-next as Paolo suggested?

Yes please respin, I would really like the issue pointed by Maciej to
be addressed/closed as well.

Regards,
Loic
