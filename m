Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796753874;
	b=KdlGgxd0bDLE251PzvUvx8EJNgZybOK1NiyKdOu4DaY7hr2Memt4+8EjUUJ5fEAuOIHy
	 xlNjYAHbSs0cEzw4/ZtZz7ZotKTE4KxxErjlClW9to94ZmfpvPgbcOp8AzN+HZQb7zfSP
	 cfO37cNFnqlqAryF8PAGZuxodRH6VZJt3PukswuRlfXtiohj4u+GlOZdsW+SyEc6JrnGf
	 TVDPiSN791sZ8RuUZzPmAQUVyNNC3867Z5pupYgsxWJvMLNmeMyNbx9Vs8Ua5vDR8IRi6
	 KiMsufxXMdidsQ4V0WETeroGbLyLbhJgAMM6s4NJ+J/l8jzqw0qp8smt6kVDMjZF1qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753874;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=/QkTXMPiXn/AUKJtLzTR3eho09bdwkjNLJGbVwA6JeE=;
	b=WptmMsvbHCWLJOlr+bdnHxsJBaZRAX1M/fX2RjdkJIWFLMqC8Z+rVKJipYYqei7RCi/I
	 AmW02rEx31rhZiZRxIshvIVkvqHO7aBoVQGecWTV9wLjBdnEYDHpEUlbIl/njhcp3HMXE
	 CTp4rMstzH14PdrthUjSRR6Fd7kb9i9Lv8M0m6rYaHPg+TikPKAKeF22jeYor3gR6dloJ
	 NOCnMpqJQ3TQJdHzBGrK19iiw3+WA/PlkpT08gdYUDYecsyAWDzQFCRdzvg7q8vXEtzan
	 u28ml/Th3+KRLfwVWhvP9dCdtsQMYtP52m1u+j3X4SUAb5+J/l+Z/p9HIboj0KzwzGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=YbxuW7lh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459F9606A68A
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 459F9606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=YbxuW7lh
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8I6L6u966623
	for <netdev@vger.kernel.org>; Tue, 8 Dec 2026 10:17:53 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=/QkTXMPiXn/
	AUKJtLzTR3eho09bdwkjNLJGbVwA6JeE=; b=YbxuW7lhbHEdoX/DMaDjlMn+5DX
	60bYmtW1vqtyVTS9YwdjhjzkUfqalaXG7BRO4bgXlf1O/KSqtOyHSeVgllJ31hM8
	ngvyNHPWfw2garbLUpnTA5UWzwQ7yFHOt2/xnBsymPU4Wad3glM/uLIB/86r5B10
	Y64EuJg0YvjUQNU/C76KSk9nq3/bAmCvLkqb2hJVJHtpenz+oopfEVZN4bQrOsrk
	PJU4MHNuF3MQJ0+y0ZUOsmA9rNArFE/y/P4vrNpkttxjMOo3C2O6d8KJddyCdPmP
	Rv78nSae8/xQqAIzBNbM3K0bcFNYE0XvV+MCjMiKoGREtzrHIhrI1o6NGqg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jej982avd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:17:53 -0800 (PST)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03a137f6aso969235ad.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:17:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796753873; cv=none;
        d=google.com; s=arc-20260327;
        b=Gi8/bLmMdOYWeSToDRtYwF5QLBk159tYdlL+pQsyNid+zB6eIj8yiztzOIj0Ql5sSb
         Tx5HDSzS9WBXIzXwR8elEbJk4a0gmhDeewQZ9obMJ1UTqXBivWNh0BsdDwa9RTxQKqz4
         DZZ1f3wihZnzeDulgYj6kl92wTvy7NUR9rlulHzimBzWVUvKFjxJ+tcHoyo0jtvsbWPv
         EF1vbtvNrLciX99Ci6Q4lKea0uKYqbLoPloLgYakwql6E1Yi06H4udhgGIKYY5XAdIgM
         8pPZBCaqiNFZBcP8tvuAQ54v5do/oRdrb9MlqzUAV7gOeMdkWLvRgM7wvVXApb5o0MkP
         j1EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=/QkTXMPiXn/AUKJtLzTR3eho09bdwkjNLJGbVwA6JeE=;
        fh=G6WSeII8kHaBmEIjbozv0lTQLt+MUbRPH73RQmROW9I=;
        b=mSpeDrtyeoRmNXVMikvL/WO9mhqcK9CySkDLEqTbVRnIxxUc1gc5yEO8sje1MhxUX4
         G38AggiiMzCsEpaTK2+R1Ts0OojiJYKEm8npUnGpF1RluLCqINchKA6haLQPgkqKNcgm
         CJ+Ql5yg+IlXwq0KcP7HYco4eHgASsoLOX94RiccVfJdZ6ZuEJ28sZoeV2OINsmhOikP
         pYrXijWON+4Bhe/olWOVPbtEllJVCYM162aczEfffFoCNiB6mK4hdUXGhWADfGw8RHkn
         vc6yFj9MCSRCZ4FMrcHl0o8p6/qqi8CGQea4EfHUoUhW/VQ/pEEu3i75C0API3eMyG5Y
         VHpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753873; x=1797358673;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/QkTXMPiXn/AUKJtLzTR3eho09bdwkjNLJGbVwA6JeE=;
        b=bLT+DFc5i/twNnmyv/XKVSADDmW9rs1NXNLRfdwGvB4S/0skHq6LU2D2Yt0fGBBVET
         4Y4ujcP+uAvv6Ad8eECHcICU503+3gRdQqquYWG2oyZ8aWXD34PCsX9HCkuXLZp+c91Q
         VHcGnqnfhS7DTODTbMXRlGC2joeU4n+T++c/g+uv5XbnMfsJM0QQv06hpcYDG5ABl9B3
         HZfh/C2YUY1oYX0aAbctBOXbKZRVehq1sm23YsY+qOWoIGr+DJ+xUf6xzmtc9oGnoU22
         RA6T0t6wFw7m8GLfiMnF/DCjK7dGcbuYJICFI6jrCx6ciBttDT4DhDlPGAQpIFvkObLD
         nZIw==
X-Gm-Message-State: AB4q+uF+dzm4RsjrHQmX5vJtJ5WoUpsrI5hZuVndQ3aSn5CnkBfHLde+
	I5GOjNIYxYbopq4u9zamZsCPtke5AWLi+gyp68yASj/OFQ1VF4oPTbIxWXZYpwnFX4ymAJzibzt
	MBqyI9kkKIzbDS+NOlnJuVbW0AhrqP1rj7CIZ72F7RH62hhMyQohMC+FUpev+t94di9QQ0Wde4u
	EGK1zIz0FYRhk5uwJW1h1K5EJs+UrvpMtd4o+a21vwyQ==
X-Gm-Gg: AZFdTZc9VW1H3blO5yOr5qGvep5lr7ZJvYK78GuILiqdIZoYZDzmPtErZuxzmw7yELy
	U9yggrCwxZz635Q9pMGMP/QJs+wf9jLMhWZsi6oJmQMhs8GjFGOxivJKHuuyq15IVitqY+KIWLt
	fnUacMmC3EMHg7r8w0JW9ObFg6bnyxSh6ZJcOIbbNLwdCD3+Nnp7dY2sXLwjZKPD8AcnSpmgSDX
	fsKFE+Y0eFziwM=
X-Received: by 2002:a17:902:da4d:b0:2ef:de2a:3bae with SMTP id d9443c01a7336-2f42c572479mr98035ad.30.1796753872796;
        Tue, 08 Dec 2026 10:17:52 -0800 (PST)
X-Received: by 2002:a17:902:da4d:b0:2ef:de2a:3bae with SMTP id
 d9443c01a7336-2f42c572479mr97715ad.30.1796753872335; Tue, 08 Dec 2026
 10:17:52 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261103001143.246081-1-toddfreed@meta.com>
In-Reply-To: <20261103001143.246081-1-toddfreed@meta.com>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Tue, 8 Dec 2026 10:17:41 -0800
X-Gm-Features: Aa3M54rzYmkeAdmHqbaeZwz1p9dD_varkeRzeN4RCiaJ2HHSLRcEXKMOAUcEEnE
Message-ID: <CADh2yMyCE98jM_wyM7yEkun3hxV2-r4+QgbWbcjwNORmj_-xtQ@mail.gmail.com>
Subject: Re: [PATCH net v4 0/7] psp, tls: don't send offloaded contents in cleartext
To: netdev@vger.kernel.org, toddfreed@meta.com
Cc: linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NCBTYWx0ZWRfX2fQq/jX7nkJd
 nsqgEFz3PYvcBa7hAniRJmfye+7vUJRVqp2BsBKmgAPUwCzfCZe1Mh2VovXXchgWZGfyPOR8KH6
 ducm4GE0kXf4SgxbGXvUTM6VyTdesG8=
X-Proofpoint-ORIG-GUID: 0XFk1u78zJN9zQeNTPlJInoKvHgadXup
X-Proofpoint-GUID: 0XFk1u78zJN9zQeNTPlJInoKvHgadXup
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NCBTYWx0ZWRfX+ZVlg3pTBAim
 AAEamv5ueItTXaRpOsBc61rVPArAq5nyrT3UICAz7Hy07zWkDVKojtEtuzlT19psXPZlE2z3aST
 NLlJr5wBwSmbnBJq7TMZfTCyLH0dtfQYkOL1zEV8Jw3XtUyr15m5B2H3zQa0eaXF0aB3WmiCf/z
 ewoBPIXfGl9+DLiF9EgYBw0wcp/vKOKSSQubQU+U4pNqpwGfzm6tv9QbDnszYzuBjZ1e+y4FDD1
 B83DJ0tbNa8hIrWQhPhWWUNspJ/ZP7Y0Xj7W3ZJ7yGe/K+hZB7S09eYMHuKSysF1VSx1wKemG+X
 u7OSWubzH+ihn7ri+Bz6PGA7UrAXUOwM6zq0Y1ZqJ7ZfLsU2BgzI2swySqbvlhgKtN4iP8ligv/
 SD+A1p0MEkvLCeTOKBoEW21x1eBXz6HnBR8zUJPL2KrMVDPuU3yQnqsK8cTGUGFLLPnZ7wdJSAF
 Rb4RSm2hxOYj2tqjxJQ==
X-Authority-Analysis: v=2.4 cv=fZo4WEQF c=1 sm=1 tr=0 ts=6b1849d1 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22
 a=VwQbUJbxAAAA:8 a=Kl1t6K5uzBFtH4BB5mwA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01

I see the build errors on CI with patch 6. Looks like these errors
happen only with
gcc 13 or newer. In any case, I've reproduced it now and will fix in
v5, along with
any review comments.

https://patchwork.kernel.org/series/1235064/

pw-bot: cr

-Todd
