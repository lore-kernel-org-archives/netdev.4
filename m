Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796751154;
	b=qV4fLe13+vwgocP2WJhQwLamgH7Mghvi5mrXDKAF/mXnunQe3L0KCJGGIdRH2ni1kDxS
	 pj9N6d87xLng91Lct54U4MEJb8afvwGKYP3sNx+NMJ/6U1+A4uuRRWcAu7uBEQakj207U
	 k5WYLXCt5g93tU+//cM6qy25QyIfv9zyjdBGK8XLeg8qZJLkQtM7TLTvlzYDj8cpTHajT
	 QAcs4rSPgxScP44ObJWURwMWaDm4a2xYRByTKcJNyVfNy7deAG+fY7uu9GsUlOZwE+1xa
	 yXkxfQaB3R6jyoNG165iIxDIdXXd3HBWuK2fHk6TI2JjLxQd3OBv/y7yPp/LMORGiSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=oZNXMGptXFVJmthdk2EUD5AzRwRM0DPfh18pUdfv3+A=;
	b=MXxmNe6/30m0ryRswVRlzDKJydVwRMuKp3sGIeml389pX0aFY/70vsFIsYAjtxjliI+L
	 p+53kFZmyeDyvrvXrpFk8WokC0Sz/C+FHGnNqx8fAEAxy+FafekO2luAz701aiBEQHv5B
	 hldd5qojGwoBX5o8bqCEsHQv+6sUK3mlowIMisK5oXM6Bg1aQMoXCpnmDgXqyUf7EgGKH
	 1s9ca7TLYwOI0NhwbTcN/XqX647HzS3mZDZNzH0AfPkNPMOtSR9JB2A8zRD4rn/7n8iGz
	 N/ss0M1YlN0xXsOiWGYGpPv/pKwE/E6/VzkKUdSF2xMrPgVyo/6s6DqbadzAgW6/Ztg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=CzEu6t6k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA53606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 17:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA53606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=CzEu6t6k
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HKZib2484792
	for <netdev@vger.kernel.org>; Tue, 8 Dec 2026 09:32:33 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=oZNXMGptXFV
	Jmthdk2EUD5AzRwRM0DPfh18pUdfv3+A=; b=CzEu6t6kaXQacQz6hRE1kqT0mtG
	e+r588ph92eX23FS3DGwwDOtPzZgYMy9Br2dEHQ4Ss32U5Ra8OfwsfcN7JMNfR5W
	LLJ/685VJv0Lfj2i1tba78mfWMMtaFYmvt1Cfs03lasWsKYPFbnGFUC51wBdDIJi
	ZaBHFdIXaxyFPOX6dI9W5hpdnLipI6SANqFnJBdPSEiCocoRbCo505aSW59KCGU1
	GRXtZ/1ybpLveDt+f4Q590rAsuPMGUwKxMaKsM6+Aq8OunH1dKUl4RXO8E1/vHvZ
	ooSKfUor04idnHFqCfxnQV3cH+OkVM7rNJLsIJQlyr3rwTkLu3lFiQZ9pwA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jcet2jtqm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 09:32:33 -0800 (PST)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f02c63901aso736665ad.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 09:32:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796751153; cv=none;
        d=google.com; s=arc-20260327;
        b=bGrGrN7/BeUcGC9aRAcftBPWiUotjOMnR80vlGXgPyeTBexbeneXhPg3ay7rza5ERF
         WnbjN4ftIMLfiyl9yDo9fcGQUb38K5Y8A0udbSeU0QwwV1xgZlqGdWdJ7mu/6iu3BzJO
         e9ZQfdESzY5tlObYoHKYuPeuadGbffhJP2i6f4rWDKqDMbcD7TBhm0wNloHigvss79Ry
         YTrK39/U3ALWssu2o/o7bGXRXEN1Fw40O8UUBWAFwralVTzg5DOER97zdsIaTbnz6FPE
         KcxcTAcNR5XgwlwhdH3qf3qBwnuzJybNL8e7E2ZbQzP7Q4jZMkny/p4wqajEZDKHDDxL
         Fczw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=oZNXMGptXFVJmthdk2EUD5AzRwRM0DPfh18pUdfv3+A=;
        fh=Q8mZCm21SXc3Mi+si0Se9BMnfEKZZIN9bdur9ksRnt8=;
        b=gqkam4kiFhtG/uD6tG92qV9CFFn830fQLp5TYuiYEczxTJLu+VKsH1X5TZVTPRUUBn
         LfpLkcAUwfvO9M5de4GWUBfgaPYiNgozmtyC0QZAREojE6XLc7qETrM3PpLSYzSkNccj
         JYRoBmejSu6ijo/C1OWxjmUMIeTXDrTMn873ZMwHCZfuhfbPKVKYA0Fyvr/azPb1Xqi4
         e1aLXbpRWo4o03GZ8Kh8Q080SJIEm9Fq/rltKVzMNFPh6hUl7TTuWpfJ4xz2tz6jmU8A
         Jh8+DuSdfO3DHMBEL2etmajix1j7LPd6vvgUv2uTbPegOjamFcCLzgQ9J4iDtbh98yH3
         QnoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751153; x=1797355953;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oZNXMGptXFVJmthdk2EUD5AzRwRM0DPfh18pUdfv3+A=;
        b=dlBBmGRsSMJxYSPiDfZ6S1geRafIW2SDBfOe704AElB/2nBzaYwYS/+6QSn6eLUhqK
         Erel62hPpqbUIfHf0UKMYqByv1aA0BOg6Ec0OSlVQuJ1MxwJSE5Wk7FS/w93oRCWswP4
         yQZ1jAUFveXiCLMVMq/efl/Muc/LGCH9K7tZcEVOt16errhjO3czsQpPsD9hz7TTWIaY
         JKqZTI9P453XpvuJiYvl4fv8FoQaa+THyLYaG4pe8fzIGYKv80Z5tu7gnqmW2GQMPThY
         gyzCv0QUceml36A0FwcSPo9ulPBuS1VY/kFXLRQkM55oFsfq1fbpdWKeu2nfEB/YNuG2
         GHzw==
X-Forwarded-Encrypted: i=1; AL+hErGGYFojPNf+PylVINWcwC5f/cvzRubtIVqJ5d5U+/ve1Lme0lVLtpbQAdcx541/WQ3YkFymoTM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc8+FJMvmbalbchuIfQK71Pux57KO5/eMjC+/c/5vXYPfrL2cN
	+b8eQCbhviNZdPjA6mgjqiFbiKeo5/DxhnQY/IFzLAmICcmeApxX8pJTLMEdevDvnZe0RH7xRWB
	4yahM2UDmADFLSTqleAsvubpD/24cVvk5JFJ6zh4MPPrlaA58rZlq/iWd/fVBopWzMVTV1VCh5+
	MOJGrHQTYVJyWqumSs/h6GVKxxgR2LS6Q=
X-Gm-Gg: AZFdTZeIsWtCrcyX0ewpZSZvlklKDChBfZRH7ASOWahzM+Zfv2j3vusOxJse6J2DdyD
	gw1/1aUUeFvgem5YdZGcnNOWjoWMTi7Euq2pkb8lerT2lez1MriFXTiB8bl/ODCv3o0CG2oFls9
	Wy7lDHl+eJ0eYacJkKnNg/dCEaGEkPXIbtSbAoIyu0BmbhOnhMMz1GcE17EZPyaHEOz5RMMz/WK
	qA2qAgACe8LO/PnpgJ0w4wA6+83VYoH
X-Received: by 2002:a17:903:244d:b0:2f0:4ebf:84e5 with SMTP id d9443c01a7336-2f3f6d30b4emr48648345ad.45.1796751152801;
        Tue, 08 Dec 2026 09:32:32 -0800 (PST)
X-Received: by 2002:a17:903:244d:b0:2f0:4ebf:84e5 with SMTP id
 d9443c01a7336-2f3f6d30b4emr48647935ad.45.1796751152352; Tue, 08 Dec 2026
 09:32:32 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124010601.3995693-1-toddfreed@meta.com> <179668620791.338576.11891146013429988185.git-patchwork-notify@kernel.org>
 <DNFEMH96QA20.K1JGIG413420@gmail.com>
In-Reply-To: <DNFEMH96QA20.K1JGIG413420@gmail.com>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Tue, 8 Dec 2026 09:32:21 -0800
X-Gm-Features: Aa3M54qF7lnbr_Zev0k97ghrkT_cIIB6YMI-3UXDG5nT2ymwW5ricejMsLUJYQM
Message-ID: <CADh2yMwgZwed8FCHKJJyf-w=zpu-JYbXkvUtD+gu=Damh1t0kQ@mail.gmail.com>
Subject: Re: [PATCH net v7 0/9] psp, tls: don't send offloaded contents in cleartext
To: Daniel Zahka <daniel.zahka@gmail.com>
Cc: patchwork-bot+netdevbpf@kernel.org, netdev@vger.kernel.org,
        davem@davemloft.net, andrew+netdev@lunn.ch, bjorn@kernel.org,
        borisp@nvidia.com, cratiu@nvidia.com, dsahern@kernel.org,
        dtatulea@nvidia.com, edumazet@kernel.org, idosch@nvidia.com,
        kuba@kernel.org, john.fastabend@gmail.com, leon@kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, mbloch@nvidia.com, pabeni@redhat.com,
        raeds@nvidia.com, rrameshbabu@nvidia.com, sd@queasysnail.net,
        saeedm@nvidia.com, shuah@kernel.org, horms@kernel.org,
        tariqt@nvidia.com, weiwan@google.com, willemdebruijn.kernel@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-ORIG-GUID: aq2VnV9ETUVZLheiN328sXH2d0BNZNOJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfX76qtVEsmkFqN
 bqJpMbe9StJM92wv4Ow1iMQO3t6CS8m13+SsNi6PgFuomP5KCgWiwZD3ZzrOk9dTuwBV3WWQQjA
 lmCJLlmhFkWFkt2FVKObjVIiirOreSA=
X-Authority-Analysis: v=2.4 cv=SvAFe/O0 c=1 sm=1 tr=0 ts=6b183f31 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=8elwO82fXORLTBIkMd32:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=4wVEM_QDFT9MArZr36UA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: aq2VnV9ETUVZLheiN328sXH2d0BNZNOJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfX8iPG8nsCvEll
 inV7MkyWKSWIqqLTW8npAZBVdbmvr+QNIqTWTJvQumvd5Fjs1WPW68OLiTpIgmkECuD9Sz5RPFh
 BsyjvDpnRDSBQ3gH8nb6ADkYu0VV1er40ZrU7G/nEKvLXfQP0J0lT4642dk+C9ISYXPLala94Tc
 t82L3iGqpCSXfCErVb6OAkQlqKU+hV4Vl2vGCllFFHLYXu2H405Dg2t3hebXqvS23E0umtOAoEg
 GO1cyzAo3ha8loYS67ENynalvixYknGdn1dVa9JUazp8eLzqnds4Z0iS8qLvGk8NjTwkRhU7U8L
 GX23HGi6mXkxH/n0UDOCQef45h3UGPWvSi0kozY/jfWDRRD5S7ibXi+qev45mpq8/kaZRxEaXHE
 KPF1jdmd6BUK4ScBYMBfwwUH0q8qrHMtHGJzPBMLFVJb9uIbRWjmmVd7fbij+Fs6Ndv3xV1hUOE
 Pda0hwKc1nOMML04WAA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01

> I fell behind on keeping up with later revisions of this series. How did
> we end up with ip6 extension headers should be dropped at the sender for
> all transport mode traffic?
>
> The commit message says that psp_dev_encapsulate() doesn't correctly
> walk the header chain, but says nothing about whether or not these
> headers would make sense on the wire or with the rest of the protocol
> implementation.

ip6 packets with extension headers don't work with transport mode psp
sockets was already the behavior. In other words, nothing that was
working before stops working. It's just that such packets are dropped at
the sender instead of being transmitted malformed / unencrypted.

Initially, I thought to fix the cleartext leak by making extension headers
actually work. v2 and v3 went that route. But it quickly became clear that
this would require a bunch more work, probably not suited for a net Fix.

We had some discussion about it on v3,
https://lore.kernel.org/netdev/CADh2yMyGdz8XR263w9PbMf+pM1MvNh015CUX69NdYCMfjFnv1Q@mail.gmail.com

The drop isn't intended as uAPI. ip6 extension headers support can
still be added in net-next. The selftest(s) would be changed to check
sent-encrypted instead of not-sent.

-Todd
