Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550384;
	b=zBQ/MYD58M77WCkqYWChLvy1rMDLg8didJKG5pJrGQVp15SLpvvvGCij2Br44nzpnBZf
	 IBv2YA+gH5aWzQTtu6KjGR6huHDKyxaqSENsEzLRgWo9S5C4a4BkunE72TsWJgEFqMxTD
	 dijcFD2IPhjbkq0Kl4xD3t4QkcWSA3Fc9ekKApjaDxYPXkgSNsg7Wlzzfb2dCd2U0PaIu
	 1e+f0GErQKK55h1JzljI461ktrzU2D5HsTYyDKcuBhrgsgfR2CsEVHzSxDUkX04itdqpP
	 m+gVkx7IHy6YyzUZ2MKKOzPbIv9lYTvK41jhyYO5QgyluYVSCt26TL0UwImNa+TxUWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=i8odth2M4PViD/DnaJkwj5dGWzwm3kdpVLu3kvntIP0=;
	b=U+ubjhBlYwbpQ92zxevCt/NFJmfyOonWfTxaRlM0O+5Tf/kYt7WxC8EwtF0P6ykgAr0K
	 FeFGAqSbL7mfhexzdFQGx9V/KdV68zApdKa5Os6NTsJJ5CXA+nnMTc3Li+pWlmf3szzTx
	 QRLsVPWzZWGpFYQ1hb/2nx/GleRr2yZ/soLNf69vVLC7Wtx6mSTM3PTSauiGxqBrKsoc4
	 GZFTMSt/ZsHCphpB/Ofx/yrInEYP+S1+IZND9QNFLI73oginQAxF8JCRvPZj1ApEDXwie
	 Wh7eRcDSbNID7qf7hQshXxMc6mGd9hFYoFX5/95ShXgbJ+Pu5H2sx36rlJyvQO6sE5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZhyUSKbx;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2659D606A68A
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 13:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2659D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZhyUSKbx
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6de3e5774a8so1651212a12.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 05:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798550382; x=1799155182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i8odth2M4PViD/DnaJkwj5dGWzwm3kdpVLu3kvntIP0=;
        b=ZhyUSKbxdZOtsf9bXui7m8Smnpapbl/3vuW8dUWdEZMy79HDJmY5Sb4/7xuz3458Yk
         ou2LqdDok03Q+/gFwB6eeYVlOoSZt1uNCWrm87J93p81GearAJo7mcBy+IoXQgRmfytu
         Q7eM/2WVY0jfsiGuGDD1n06u3PmLZC2umwUpagj18aUC2SBpMOP6CoAn1vsndYuvFzjG
         523mXdoUBpbFvhdlV2ZSx1ysCn+ClFJqm9lFnW7C4v7SU6dDUfO8uyImCg/rOPE4N01P
         uE2CERhQQQqMGoR7GFurPvvmW/KMTCwr249H3UVsYIRs63lD4n7oLuNttzfuatDVN4Zd
         hOYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550382; x=1799155182;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i8odth2M4PViD/DnaJkwj5dGWzwm3kdpVLu3kvntIP0=;
        b=1Ua9EpWT4w49OJzWve6EdmiH42J7YeawbC/5n1K5AIHrt5CvU/ZK7dFkk3q+k1x7sJ
         MzzQOytmSx7BZyx0W8MPiuokjVAunfJCVvUNyDwiRUNSZdKGMDMLhnzXMfF4l5lVAcdr
         IppxVz8U21sgPhq1sCrIkKO3lSLXdvXPiRZF8EogKtpmm8ttEr2ZR84o66k84hMEJJR7
         MTfmYCXGsyawEaY+i7vipWdxSONus5OgMUk1pmUuuVlN1Zrt6gEugjjw1OfgCdpA36pI
         05ZhJQAq77gVROQnMVEtFWkVwTDvBXbdnExi7WqvcC0ZEkRfrmJq9PN/a2qlzpFpfJ1j
         aShA==
X-Forwarded-Encrypted: i=1; AL+hErGMcXdxHTF6a06tbByg/Hxcy6XxChqBObxUiDR4HooNLOwkRVyqNzUFm/vDftxxdgXJvARVAy0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdMCR+5lQ5ODdkqD86Qfau3TuHYM9Swjr9eAtKMmdFeM3QOxBx
	c9rdeBru+xA+ZwQnEurKT61F6izNbp0MP7XKnPZy0LKkzE+RAASWSNiKL6tMcCInSQ==
X-Gm-Gg: AZFdTZdvJc2uSxMR3nlIWYJs3fijN0teEYiErdcuUa7NV+jz6gUXyDrAluOdtDqgYSg
	5s54yIdQZIXDQDD2YAJkxSLWKC0rPFd8BOeMv95RfQFQCEaka78NDhAo0hHVjU9EoJU8ZyirRf7
	gNcL1JKPBK8r2RlpYJbau1fMFzn4fzJ8xMJkVCP5dwT5L614umkfuc3rfp0CYNbUCFlt19TmXAT
	9lstm7sS1l6dbv1bI0Sbzg+UDxUJbKbyMrJdWcsTHArQ22oileUYiI0EZdf0IafJH+q4nmTrdgB
	ZmGmiuZrd1NsvWbPxFNCF7vU0OJs3PCgk+tQErHctDdHHfhA1xZXc8esRcK/izRk6EAhP2dYRcY
	cclvd7gtoSC4ioG+63BEpmIeaNuMt+r3l1KAeMVx1lqN5NX2ltjBmH0xL4GHX3ADSoQ9LrbKZEU
	43/g5LS4BIBkJsSDoREw6NYRBx1kSP3ca8u0waaXRiiggW1syAaVwrMF8k/Bpot7CawPbap7kB2
	LNHdsEjDlHabEB2fi5XHqgaTuYFdrXX4m098mpuE1uuHeKxkvmNm9MN1gdn0JyiVvuwDuQsJbBk
	BjVnM4y5x7rmqTndWqbrmk8jJFJcy1F7NMby1yyFVL52kT/pW9MEa1cjiaCOi4KwPYxkGMM5T9x
	yVPO2brPZMhJP07G2HHoH+0Smw13oisUNtdyGPqDwlJhr6vaHjDJh8q4/Cdn+4Qj2epLATSYvf/
	MrjO82uoxoZ9Th+ooAa6z+YhQCWcBIpW3faVSCPx4v42/aOiQ0/PLpsojVoXnDOTzt3bUEgtvpa
	3RWXvl6aY+NPA0VCXGtlE1Nm6cgkVXehCzvuA+d5fNCGRdLI9lIe6M426afoDLCmfZBtlwZw7Pe
	O9smoMCO6WwYh2Wx/NIPDxK1QCH0X8ypi3IQ//Z6Yma6J8BYQfqiHjHXXeK35IDx1+oGpnkEK+N
	pGmTEqzPp
X-Received: by 2002:a05:6402:c703:b0:6d6:b1e2:4b36 with SMTP id 4fb4d7f45d1cf-6d6b1e25c20mr5056853a12.32.1798550382398;
        Tue, 29 Dec 2026 05:19:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d76.dip0.t-ipconnect.de. [217.81.61.118])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d4981dd0e5sm5607867a12.26.2026.12.29.05.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:19:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: krzk@kernel.org
Cc: andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linusw@kernel.org,
	luizluca@gmail.com,
	alvin.sipraga@analog.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] dt-bindings: net: dsa: realtek: require the mdio node on MDIO switches
Date: Tue, 29 Dec 2026 14:19:39 +0100
Message-ID: <20261229131939.6748-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <72aafd2e-9742-4b07-9d9f-54e748e9a867@kernel.org>
References: <4f7a5e450a6191302547c1118cf10e5a645cb217.1798035621.git.julius@bairaktaris.de> <72aafd2e-9742-4b07-9d9f-54e748e9a867@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026 09:53:33 +0100, Krzysztof Kozlowski wrote:
> > I found this with dtbs_check on OpenWrt's boards with such a switch. With
> > the change dtbs_check of the E54C is clean and dt_binding_check passes.
>
> No, stop using downstream arguments for upstream changes.

I will drop that sentence in v2. The user is in mainline: the dtbs_check
error in the commit message is from
arch/arm64/boot/dts/rockchip/rk3582-radxa-e54c.dts.

Julius
