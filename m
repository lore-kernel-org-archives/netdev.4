Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990902;
	b=oSWqQGF2J+g/0Vew9SxPLLCQTA7zPVUe+qB6sO2PwJ6VvuOORPk1kR9IUPrDFKe/o3QE
	 8wnr3FB/XHoo+O9qZUEy4917l7pxF4De27l+ZmLj77phjvak9W7vPz0OmE09bObGEoNDc
	 jFVOyezt93NPqy0xfBThqsu8c4RtVb8prsj5AfK/vgGQykCGBtSLO0krej3z5tt+m9GET
	 m0BXnVYAWcSeDSYcFY42ShtEm92EbjHIkS/hQyIbXV71gwc9fE1GCJBvCIPrEjSw1lueI
	 b/JgSMYno7rzDn2wN0iNLKlEFnMw7DK2eiWJjDYSXezvfeSBGD4O98UNz6pTBin/NVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uvObaFqY66r/rRcaQwBsMev2hLs0bboSEH/PCD4WN6w=;
	b=4tJP31ITs3DztweK22zJQh1G/7sl4RtMa8c0z0QqEYw8EHMkLU59m+4wqtxWeYwUIYZk
	 J5EufTorc6SgSyX/X01x6QK1b4TSCN0QSuL1urTYk2QqzG/8bkPVm1dhV/b7rLyWTJs1W
	 Fgke1viuKMnFEDg0X5TqeLZ7G4vzCUrY1hRKSqg/OfK7m836EN17txpqC4Falzyh1YEFA
	 Vrs57Z6U5JQFWb83VrBtHnFA83todHT3+5JO3Dl0JLEyU7nT2rkd+j1BoMhh1qaYzDJlB
	 50BtQhLWL0Z3oR4k/GguaXC+5aLPPHQv/Qv2XOhcj16OUySwWwfCnR9IXHSK64aLPRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=h52aAW5y;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC1C6606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC1C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=h52aAW5y
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so509384a91.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796990901; x=1797595701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uvObaFqY66r/rRcaQwBsMev2hLs0bboSEH/PCD4WN6w=;
        b=h52aAW5yTBcg33T1FsnEtjiGRU3fqLskW8d48fx0VSzcsoCkB/20ziAI102ZgMMmrc
         E1tzf0MHvH7FCNANj/742jNJKA39JFanrm6RAT1yB6a+BG/GzDFJvLfkCrqhABYU+AJK
         H3THGIjGEqQIL0/dDUGrN33yygcDYl3P2myvvzSthvGdpUAmf2xQb7y6+PcdvtwHmQmA
         sjqcGlH9kaGDjD8wwmH+s1Ef6kEvNcjSEgb+DklqSpyRTD8CKKqDg2d3yj0fv1onC8Yu
         dCYw3fBBSAHCLu0OCzri7jKE3+iiZigXIazLhZnP62g+gjJS5g/CZpjSI/oY/VgQajIS
         qicQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990901; x=1797595701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uvObaFqY66r/rRcaQwBsMev2hLs0bboSEH/PCD4WN6w=;
        b=asz3+igtLrbZ/bZA/2uHxDWtW3+iEn8kG/EEW5pb1IWqkJgMx8lq9UfnRCvBF08u4Y
         TK4XN42IwkIuLfM6kjKJp5KmfRb3/KKeHvRYfFrDZYolNLGu8aEWxHAVxReWzXXrtgvX
         RFpH/LqR+wH3mrZrj4+P5jpgmjKWTQGRJGzDH4N7V+0zVm0M3SyTs9nylg9nL7hfmRsY
         x8/85I0kOLKn3JX79BLk+/+K6AC3BII2GklFM4ZGfI5ydpwUzQXolKelbfCx4edWy01o
         SurjwwjPqBIKRTF5uiw+HiozxBpVYt/+StsqfIkWGgj5WS8dw0gB/340VhTn6oRxIx0l
         zHPA==
X-Forwarded-Encrypted: i=1; AL+hErGuNnG4BXPx7yV0+Aw9t8jRB22d1iKkON+w9Uof03GczKVLNFryrI5k+O3SFQ/C2/xQWlu6sbE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5o12KnXecyftgPM0Lnoic3CCm0t1QWuoKEPjtG1MV44k40Izu
	vdiBC76uhob9T4EjgHM1f+hH2UCJphXbdQfirGd9sSVN7UlMSgY42Voa1GxYywRcWw==
X-Gm-Gg: AZFdTZftLJBJo3Iyf+ncm0Ikdvs2RsZa16+HL0JahzLS/F8nugBSGq3g2eJi2z+EfGc
	EQ4ybdwLpde1+OOzepen4Yk5gbaHWt9+4GM9dnl/KGL2By/a/ObTYP6BaWs+35PT02BNkN44SE7
	iJkvjVI9kUJZV6CtWgAOg46KvZpJ2+jzz1RIGTw5t0F5bz1/wP4sfrMhvyHNhsyphLWZAw3Kjq4
	Kcckeznp2yAP0PKevjby+hwNqKroAlZq/t1VHLcfJ6uxJMxxHyB8zJGajv0iB6frDGeCdpvsIY4
	JkI/k/7zzS6NPDWtJax6tM/QvDeonNZNdQ30Th3qXarJmwoq+dwtrLAi2rH5ohZ+AJPvmjHnrXc
	mr+FojpMtcjeiR6hEAqC3NYgrFHchmHYEPligNZU+bVSvqVJ6Y4wgSEfgLjT1mCAs2kHCHW0vkq
	kLiARa4WnFfsx4Te4+qZjzrHt4fyOwMHx6Sr6lb3HDwe2PdZyb1/r8iKarB0RbOiroN8bSNXHmh
	aCSH9k6GhAFJ4C2uVT6GYW+daczYBy8hMgSr3CcclkdPVNtM1cCC+dWqilw+QnuZ6rAlGl4vh4A
	4ALN+rWrYB8oah4hBycN08i4q0TP1QuEv5hRtB2H8ZpjfXP4ZzvF6hGyfyNw2IzL15t3G8GxLsP
	dDfejWK3gJr/yuXNFgMPU
X-Received: by 2002:a17:90b:2f47:b0:3b0:a1af:e4fa with SMTP id 98e67ed59e1d1-3b8ba7fced5mr2116391a91.24.1796990900891;
        Fri, 11 Dec 2026 04:08:20 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc41bbcbsm2211258a91.4.2026.12.11.04.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:08:20 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	0x1207@gmail.com,
	fancer.lancer@gmail.com,
	jacob.e.keller@intel.com,
	lorenzo.bianconi@oss.qualcomm.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: stmmac: xgmac: fix flexible PPS outputs 1-3 before core 3.20
Date: Fri, 11 Dec 2026 19:08:14 +0700
Message-ID: <20261211120814.933627-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <63c0c041-305d-4063-87d7-07afb423f842@bootlin.com>
References: <20261210111619.874604-1-jjc@jclark.com> <63c0c041-305d-4063-87d7-07afb423f842@bootlin.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 12/11/26 18:00, Maxime Chevallier wrote:
> Let's not re-read the version info here, it's stored in the priv info.
>
> I'd rather have the stmamc_ops updated to pass the missing params to
> the flex_pps_config :/

OK. But should XLGMAC keep sharing dwxgmac2_flex_pps_config(), and so
change behaviour with this fix? Or should it keep its current behaviour,
which needs its own small function in dwxlgmac2_ops?

Before commit db456d90a4c1 ("net: stmmac: xgmac: Enable support for
multiple Flexible PPS outputs"), PPSEN0 was set whenever any output was
started, on XLGMAC too. That commit stopped setting it for outputs 1-3,
on XLGMAC as well as XGMAC. But its message and review discuss only
XGMAC, so it does not look as if changing XLGMAC was intended. I don't
know what the right behaviour is for XLGMAC.

James
