Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329688;
	b=czLiaYUr5p2jGY9CrQX7fQLnWKjg9N4zcqRxx7Y8RsXmTrdKhVBInJqySYSrOroB5mYz
	 DuTl68XD48XNZmRAO2CNXLkwUrRrtW93lgIZT+/ua7Ovi+YDgtMuPRWh+OLvxfO+bKKU7
	 Murt2aTz0rcJVKXVNhxAvrDB3t0B30u11yK09jqDExYv5LNK1qomfI0Lm/uZhnJR5LbRC
	 oxq+iErpUc5P1rrkpn2po8/Hw+5tXwH4XKbhv2yM6l23VdImzP9UrRZ82x09Yx/t6J1sB
	 N+LOiiLJQQFzChb1m7ormFwenCGQgp3xHc30B7pUe0vRADXpYs1HpjL0zR8nFgRsttA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=+MfWpTTuEQ0WIKCugIFbQZgFb2riijpQruxZVO1XRpI=;
	b=qdDnlLrsxVCygVgerR/6Cg40ONJSyVgRWivcly9KY/rr9En91RgK/8TChfcq7H4QYz0g
	 Avgp/mALbhgWKyAePhaieQ02/X2husqmMsW7YEUTMM0pETYv+b9r+xRwFFY9akwMBpKQd
	 ypvv8p6HMqIhwM+wxGs+uKh3i0K7vyYVlTawEX4nll4kElyEHlM5xwdWCpB+HpQadHTXL
	 60aBJ5sh3vf8rTuMfNH1MDgFjXHatqtm3F7fB1TbgFogXgTjkubw+xVb4VD7Wmfel/Yux
	 Ea7ZPK82cdZXQWjv7nW9qIU9xR0ty0FMZqp7HvWjTspvJPsADxoysAnomTmLz5JwiNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nVJQv/Qh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CC4606A321
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39CC4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVJQv/Qh
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b595601695so5421917b3.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:14:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329687; cv=none;
        d=google.com; s=arc-20260327;
        b=bmgUSYhrkUAtkAB85dKKvrGfbX/5ZK9rONfceV3zihIzdIFRNyBps6iuMY9SazJFsq
         oWjWAE4uBNaGenU2wlO2t7QcY7pGb35uwrtEGqsSkwigpxpMpWW0WXht33ObdPlOScon
         5aZ6m+E5tz+Gnrkuri2EavlTP+4VFCzKWIODw7w/o5hBq5FP9wfIj1WeOFzXE9wGFsvo
         vbCKdyRVSQ3PuK1olmgjm4VrjPS+HV0ETv4YafrDr3erEMBJgwUPC6HYcp6XkGFyv0D/
         jNNIFPHJ//sPzR3TvL7BK2KL646y+4zruq4JtDr5BOTy15rwLMH118RGzwXZf+T9qDB2
         Ta+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=+MfWpTTuEQ0WIKCugIFbQZgFb2riijpQruxZVO1XRpI=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=RbpSPwQftpqCUmbigH3xjvbdVIVPMd314ArqbY01EcnHp9hCVPliyatCXVEWfGNAsE
         IOzVadkDv9nbYnZJM3uuG0PhP3CukXaGokmY00BEqWfI9Vs0+QvhUKDigaTlDY8xSnxT
         +l3Zp4cig4qJu+DSNcK2eJi3CNiWJ2cIJRON10UqETbv/0Y8UuJvCkkNECqBs7ggOdNU
         SInYb8ugoW4GywwaUfeSvs7IDX/BwXEobHXaTlwSTekC6TGiHGWS5hrMNwVXVmSB6ISA
         pSCcPAtp++R3qdWM5gcQ69IVwi3EvlauEhYPoQcf2ZsS2uaPVdTvMOl3JiI5b4MaS2X0
         eV7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329687; x=1797934487; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+MfWpTTuEQ0WIKCugIFbQZgFb2riijpQruxZVO1XRpI=;
        b=nVJQv/QhVI9nq5sXl/unsyQC4XFzDcRxIU+9J5ReF85l+B1jbhjMEhDPrNvsoUIEiV
         /REK7lR+ExvQrmabEHYwmHsQgekShQwvdLvK4/3woEtsJzCDZVjce+cPJI/0AMDK/3mF
         llMCbD0+yi96z7rhN+tGeXmKSgjabfcYy9ZGhUE44g4w4wvFN4UOZuVemRyGgkP6egqr
         XvsknsXs4Em1UnOeoemVZmYW2c5SgqJfHYPedio/nx/b6AdDjlF9b8bCAcz5tdWSTTRr
         +49/Q5aV0FplOkj5SNDn80QTnonlmsDuaQRCLjQn3c+cfN67FCFXBQZBC84x12y154EW
         ijAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329687; x=1797934487;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+MfWpTTuEQ0WIKCugIFbQZgFb2riijpQruxZVO1XRpI=;
        b=cHgyIDC2p5iO3CC+0t9MVF847JBl9jf3jEZdS66yHqeP6LpmlNdjAFGX1tciUsWCur
         xxX0D2AsFSGmynRrY2IVdu+nOfEO6Wl3gsl9CsRycliR7p6Hhit5hj4NouSNK6V1R2il
         763rz8MwARCPJRkzs/jb79HQGRgQfU7tBfkgQMO70SmZ5yqua0QPSh5wk9569PzTGPCy
         FAX36TeZnkG+u4Lp1UX1LE96jiU8BepLxkVxWX2EnCwVmbaRStpldq6xL6hyj+dTyR1s
         yv6SVRugWckW7Gzhn23gDrDoNJTcF9UJ+05IY/rmWWFWZP9aIC/cNuDIU8d6wcpnATxW
         Wu5A==
X-Gm-Message-State: AB4q+uFGql4p47rjCK95mOWf9QjSwRV56LLKsKeDXEw25GLxFfUqlNxf
	A8xr/VDPUvs/4/LqxAfYRm6w1DmQeXvfvqvj3FsG1MjHKBL84HRaKMAMsD+xvRKAXpRh1bdtrUF
	gPSu1unX9hZSDBtLVN3IGFSTgVXryOEo=
X-Gm-Gg: AZFdTZc/umRDAnZNthdZ4dVcEaXUisGadQDVUKVUHatSn3kqKvb7izjZYJ8K1oTLHRp
	moRqHZvx9s4sUWy0OE6Na+Z5aUiq9tp2Tm39HX7I5iZzyfhLASLd6P8vWG7vzuHE3icmiG00W3T
	v9OIMh1FGTdkTZFvCRMmaHvs2V/AG5cwWrwjwajEJ4t4TSyL9ebke6Sn12oh6h2RUz9TcZ6Ai8N
	4rDL6Pj1ZHh/P5gg8XXQ0RCF2+YnkXrIk5fPl7ri8y9nK0EiLa0crrTT2pQXLPfcCoAIorwFMxX
	YE7KzLrwVVP8iunG5VCzaMnaSUAwOtwDAqYXib946awMuOffoMl1mqL/vBAfW7/k7xmoTZvpSpO
	JcwtjzWBu3B64HvGUZHb/6xmuSOv940YJX4sK6fV6wPb8rjzDlRCMZLHU46im65N2N4+6jxeMDL
	I6T6QuWwnwjtt+kdmEYO7YZaPl8nnX42SBkzA5vzjpvwTSwkf7pHUddIzxe0TRt9+UZXjE4fDJY
	E6HGoO88twIpNlZDt6gdRPlCujT4pusWwUtJMaTTw==
X-Received: by 2002:a05:690e:4791:10b0:67b:e78c:43da with SMTP id
 956f58d0204a3-68067e1f8a1mr1864421d50.122.1797329687343; Tue, 15 Dec 2026
 02:14:47 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 04:14:46 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 02:14:19 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 15 Dec 2026 02:14:18 -0800
In-Reply-To: <sashiko-outbox-269632@kernel.org>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
 <20261213-mt7620-dsa-rfc-draft-20261208-v5-3-04f79bebed10@gmail.com> <sashiko-outbox-269632@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 15 Dec 2026 04:14:46 -0600
X-Gm-Features: Aa3M54roR7N-lxrl0PmfnwsIXla7J99uB6dc426gEl_HlcVfbJUOUgIhjALp0SU
Message-ID: <CAKb52USUEJeEVrz-H9sQuii7ZYrnXbwLUBfLfjoj7t03MPB1ow@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v5 3/8] net: ethernet: mtk_eth_soc: carry
 MT7620 DSA ports in DMA descriptors
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Can this hijack RX frames for non-OOB DSA switches bound to an MT7620
> conduit?

Thanks. ETH_P_XDSA alone does not identify the tagger. The integrated
switch uses a fixed tagger, so I have not reproduced this with a
different protocol on MT7620.

In the next revision the MAC tracks attached MTK_OOB user ports on
NETDEV_CHANGEUPPER under RTNL. Both RX and TX check the active port
mask. NAPI does not dereference DSA ports during detach.

> Could netif_keep_dst() be called under RTNL only when an OOB DSA switch
> binds in dsa_conduit_setup() instead?

I moved netif_keep_dst() to the OOB attach path. A standalone MAC
keeps its default until the first OOB attachment. The request stays
in effect after detach because other users may also need the dst.
The extra reference in skb_dst_force() depends on skb_dst_is_noref().
I have no standalone TX performance measurements.

On a WE826-T2 I unbound the switch, brought up the conduit and a
VLAN upper, then rebound the switch. Both connected user ports
passed traffic afterwards.

Thanks,
Gleb
