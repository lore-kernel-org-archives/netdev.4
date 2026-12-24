Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798078200;
	b=Wzs+EGTu2ZRIJXoOZExZ42vQ2zac0QtVt1hH9+IrHwXB6umuRoJDrnIj3FkTFlXvC1S5
	 1RqDwsjh+W+gf0UnAXLfkYs/995SZN04BbG6X3A+Z/O9y3LXoFUAu4f5/7wYGpW0TvHPc
	 5CLxVfslbCRp6ptf1/tHEAJIlg73uV1GL3FRomVeOpfvrBfVgg+2Ui+c4vkzU9UDGtngC
	 8xCr1+zBUDPOzb+eKM/HNWlFJzyvrUskVUDgw3NDbLQOZGYp2s9AhvAZOprdZlhnDvtn/
	 hqTQjEi1RQNayx4n4Ex6jbtawlG+W08K7tj580FoNDo7y0SGbfNtkAY2PstTy3lMwDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Y8iiBjmqeSEgxzlZbFqnsqMu/qTbC3AG6mdJKui+QNY=;
	b=KyvYuuiNF+O4jxFT/F0UaxEn/sm+25Hm5ogj+wcoe0p1J+2tUs58z/YadjE9TrtSuv92
	 J9M0annFp97VUBSWNsZKG7Pg3Ze2TiZS/UhNZ0EwrPpJB5f3k5fJOa4yYTCz0jgfxR0I6
	 tmcr/iVo4iIhqREbuI31Jlk+zOwXc6MNEDlmL1mCbkXqCfOvuXkPmAzyIrGCjpIV0Tzat
	 /bKL/rp0biwlIVGXg7pi8XkVIfhOb+PkMzL+5uNA4j7uEIzG7o6vyan3HHu8N7KPUDsuE
	 e4Y5lQQuAwzAO290KZ/0/1d1vTcOLfBFXkSrn6+4KAGOpBKlL6K4rIrnPoC6kwRCHHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rz+f4xuX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C60D5606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 02:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C60D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rz+f4xuX
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38af265f23cso4786558eec.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 18:09:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798078199; cv=none;
        d=google.com; s=arc-20260327;
        b=rSH+0qBrVwE/FoMRv+E9/IjetWQF1JuB/tlKYaTJAccOlF7Ofd8qtJVdDdQJ2fAqZ2
         mKDu95aSH/r24801TCWuBp5HtcGqkvMWsWnudVsm2Sg2d1PHAbHN6roIs+GMIBVKUYJu
         pnTJlE9mD6bsBtIb5GMlbWbSnJZJMetqboH5f1Kccaj7bxnRPKcF5jJAvh459gV4ISp/
         AZqzySAGjU3cXjwTfDFRqdhiNAhpwKBJUEuot5GtXgLHYVxU3OaXjamxGBMXif7TPpq9
         VbK+CtlKGGFwvtdStzB0yTx3qM1r4Qv6/sOyHGQkf5amtCN9wsSIwlAPhh1d9m0VYn0b
         Xxog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Y8iiBjmqeSEgxzlZbFqnsqMu/qTbC3AG6mdJKui+QNY=;
        fh=SPK/LVOpmua07UmcThPYb0noQXXW/GS51mla8nJb6J4=;
        b=KeDviCNBleS78mpdzMHhI1kK6uJvud7AOBDNQLmm2eOKWP/8BpgsgA5BvOQ6EKxmew
         ASAPHuDWEZbbYccSBrBK0RTCAvAWrFkx10TCDyyrQJ+S0GzbVF2F+rcmOjy8I6/pNOgt
         8z8R3Abh50+VsEnF/ZfBgarLH2lzJzSpOBB8ojcPKbXtkggTlcyWSm+T5JpfDU/bwvev
         yNWwSiTRqoYqzzL7hCWY9Xam2NKHK+nl1nIq+UHHy2ROkT34pt/HiGHux8Xq9aC/N457
         +o8IKHiNLtFhlWonhQ3ZmLHAhqVBdjda3qH/NILafeODIEIqJqUId5LyiUoRQK9kwEjQ
         SBjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078199; x=1798682999; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y8iiBjmqeSEgxzlZbFqnsqMu/qTbC3AG6mdJKui+QNY=;
        b=rz+f4xuXet7oOwFPwID+Yezy5u69L+cZW69uLDIi2pYAAJ7abK9FgTgcgqC4h4u9yZ
         lj8RynMBdqvsXFE6p4lp2RkYqig6TgLG/KfCA+nldn9nOjg+VkwSO5zaQ77psvDAjSTx
         urKv9SdptlNigIqM7Behpe+OVIB3gYArAZr6hamKqCN9YVdCYCGa6H3t5evqthdcR+4H
         u59ItyaI0Tt5IBdtciRKJDhSuE8zjfy7oV59wmnwlOn7X+pZHAkRics1u1kYZ/VWw0s8
         bMeQI+zZdD/aUqMQY3sOXK/UrY1hOcS4UCDma5kNJq363i6g5cdWkJ36ZzdPsBgdEOKr
         O5bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078199; x=1798682999;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y8iiBjmqeSEgxzlZbFqnsqMu/qTbC3AG6mdJKui+QNY=;
        b=MwvDegfWIJHhQ7M3wAqAhGXyHdPeHONgJNI9S9sXuSWNp7xhoAlz4GASsH+gVSQVNq
         Mh4D66U91ICzZEOpb5rvcsBRIaS44th4hrqw8jbYHF+FwgknGSMqydW2W+3MxeTv9Dnp
         w03zuNCcTjKLysTqIOmdL/CtV2zLxTkGuE0peCn495NpPFXWmsWqHeIMj5ztBtjOho+V
         66sky5TbwHQNZggs8+J5XS9wKCmci2H5nMQ5fqT+4Q7dNsx1Ur/tilwrjSSX4BPUof7u
         pH2KUXI4D9avX0bo8j1hRiZCOz2iWiWBG2nkxTvuKVW8Y5FJsE7yCvgGJlBSu/VRO5sh
         dVzA==
X-Forwarded-Encrypted: i=1; AL+hErEHu1K9Us2tfJtP9lttTXFXnSTPM02JsUexJ0RRPdqds4U53wJA2eKDcxv2+tTk42BWpyAM8Qs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1k4ZF6DMQTTGrDMmm7f2dTHNxOb9mtOM1BDVxPOVtW0+ezC9l
	+XJuPtVQh7YXarraRp2VHd0EeB+y/T0o2s3q1jWWcdMVj1Nxo+8lKyu8c9be87E8WR8ig9EptlM
	UzcK8GReEHc6FqEsrhCf+txnxHSUiMU8=
X-Gm-Gg: AZFdTZfTgAh+ulO65c/LZOiGStWWpCM1LF9cSF5VHi+efGX1K/R1kA3pkQ7VzaQk5Vw
	iW0vZHyNdZaZFEQG1nCbeD0rignjMOE9g+UavXYVT1SLl2PMMZV3QcV5MyxPgKuUJfVcUpX7xMB
	29fOFvnDgcjrd3oEQnkm17AYPm5HC8QSUZEsWzM63DMNPY90qApU4UJ/YbAG8IYgNSBGxdD3iFR
	27+jO6XCFMEYc2nPpPHs93h7r+0vwYyTgWOMI5pGgijoauWzHnxMm0CYmH86KhOsZgVQHxzdN/4
	u2MkduDlTVpjx/Ggwds/pvTWaf/D4LE7Qn6MyQk/pETAGugYmshI/hXNQx0g7P6vPpdOzenrjNr
	fp316A+sj+izhLyGdscGtoEQEgZrFsCKmh5/MAfYqxpHF2dHZYYWIpSN/sg==
X-Received: by 2002:a05:7301:6a05:b0:38d:176d:506d with SMTP id
 5a478bee46e88-38d176d5e99mr2794447eec.31.1798078198725; Wed, 23 Dec 2026
 18:09:58 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-en8811h-cko-v3-0-59f82241dd1b@gmail.com> <179807785731.3287.2847931558205708498@kernel.org>
In-Reply-To: <179807785731.3287.2847931558205708498@kernel.org>
From: Dawid Czajka <czaja52@gmail.com>
Date: Thu, 24 Dec 2026 03:09:22 +0100
X-Gm-Features: Aa3M54pGMt4pSMouwj2ho1_xPX6Mt96i2wL2oEIuQNRmbsh4QF2y3rkE19wWcts
Message-ID: <CAAoboeF3+GYJ_yVoQArKaiQngpAfvmu1qmW-A6MJAKfmO0ZK3Q@mail.gmail.com>
Subject: Re: [PATCH net v3 0/2] net: phy: air_en8811h: fix CKO gating
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, Lucien Jheng <lucienzx159@gmail.com>, 
	=?UTF-8?Q?Bj=C3=B8rn_Mork?= <bjorn@mork.no>, 
	Lucien Jheng <lucienx123@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 24, 2026, netdev-bot wrote:
> - Whether the issue was actually triggered, or is only theoretical

Neither issue was seen as a failure at runtime.

Patch 2: found by reading the code, with the help of an AI assistant,
while debugging a hang on the Zyxel EE3301-00 after the EN8811H at
address 0xd was attached to the MAC through phy-handle. That hang was
not reproduced without the patch, so I cannot say it was the cause.
What I verified on the board is the behaviour with the series applied:
CKO of both PHYs stays enabled across the first attach and link
down/up cycles.

Patch 1: found by the Sashiko review of v2, by code inspection. On the
EE3301-00 nothing takes CKO through the clock framework, so the gate
ops are not called there, and I have not run with
CONFIG_DEBUG_ATOMIC_SLEEP. It is based on clk-provider.h, which says
.enable, .disable and .is_enabled must not sleep, while these ops take
the MDIO bus mutex.

On Thu, 24 Dec 2026 at 03:04, <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
