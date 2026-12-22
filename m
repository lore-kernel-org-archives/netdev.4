Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953865;
	b=vc05GeY99P98qdaN3gsTLvBNBtldwuBuH5h4qvB80AkpTGXHaF8DLNv7UhvlVBFacl3b
	 0KOK3UXhKGO2ZZHc1Ten6anPExhJPXUWSMM3HfyX7C6Gk4bR5gMYGG3VD4I/4o9ftQKaE
	 WWdznDrOX2BIwAzXlfSUeFRFYFBPIC7WYNkNWyVlb+2Yj7KYrl6rgnl4uHsm7uu+x3vya
	 PZ6Vu1YirxVwHsAfjqB7BxaoEVC1Otq073Z/vVd9avtuTSNQZIJg6vEuMc534mP6U5sZR
	 syhu2+rpuoJCMgSk02gPkk18m5Kp6ihulZ9v8GAKx3LuVkejWBDY6GNYc2nim9HK6ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=cUC7vAe2wfLBkrbbD2ISQ7UN74hXccEo2ljDq6NNjLI=;
	b=h0V3/TS0Ccl/rK2+fOoIJMMEk0aL8RqU5cDnQ1gbZeTHGnS4DnCzKi+toAxkkKcelMAr
	 5pT4m9uf/MkH91RbIfVG8pjK5PUZqvYcU+0i1c8O7nWBVD/k5kOFClPakLLvUcFfNpLFT
	 JnE28uHGAXdZjPkwUpte7tVuGBFdBAkNshleqfVetljR1P8RXTCuTlLctHriDr/RxnQO7
	 97vvRUDIPqc4weY9wzFJi8nk+PW8wSFFA06x2yoK37TeggXkKiWypgD7VITch6aEXBxv5
	 CFh9ADUjmBN5qQea7rs8jhYAkrajVdxoLnAzuKhKf0CCVOgQQNkEG8I+4fpg7FTMwyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=ZJ9CbLXr;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBF2606A336
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 15:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FBF2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=ZJ9CbLXr
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so9103715e9.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 07:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797953863; x=1798558663; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cUC7vAe2wfLBkrbbD2ISQ7UN74hXccEo2ljDq6NNjLI=;
        b=ZJ9CbLXrtCQ+4Q3YOr40+xufGnzXVv/NA1fW+XESofu02Mt6brvfJ5KiaOKq0AtYfa
         01AamW6/mXXg3Z2ApvFLll20z9Dc9MO2YKZzqHWzIl2oFoSF65bSHnaw0e5qP8WXq+ny
         1ie5leulbUALOGdQxzm+IlX6ZNFxv8QJNyPk+V3fCkIH0iccOTcTzIRo54SWPlZH6kKf
         q+QioOkB6UK5sdNNbSG/o+oPPuN3qLecRaXbK+apfQhgj+k2OLmCR+IBkGJby111G9Bo
         GNHjDDlvjVmWh9/A9v3D6O38UDNfD0HKuYjvQpMnswL/C4kPD2pcxhq3olARS97Zk1KH
         Gpdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953863; x=1798558663;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cUC7vAe2wfLBkrbbD2ISQ7UN74hXccEo2ljDq6NNjLI=;
        b=TV30XNRNzKOw/lcD5EFJe5Gl76eJmGRc+zy+7EyXc4a/Aa2aXKd9gsG04UHxtO8RFN
         gFPFUQPg7iOceZfRw+qupTGwbIF7z82/4dB4uYz/i4O2zl6zVgjerE01kn6wEihDxCDr
         ZssWbY6BFPBfyJyzGG1wKYidImyp+zmtWYyy8ahLf5m7vDFHjptlrWXE0Yx2jsVzCtyo
         UBcOyz+INvpCi+0k7kIL6FjLkBodMXoOrEihch76mJDKXL5kfEI9VA8+RxZ07QtbgrP8
         gfiqszkJJ8VHf+AAoDAiSPY66sRczT3mk0Fg2l1hVlUcNTDKjVldN7khTywCXufF8ocL
         LnoA==
X-Forwarded-Encrypted: i=1; AL+hErEjWMdPYPVeYofo5zYvUCP3dRfQ6kHWP7YepgSXtvKMamHxCY6VwRrE1+rdonS4H5TCWlqruqM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnLqWNFQByl7/5PtmRLZPClukKXudaicLFxcBsXdc3HVmEDYhr
	xSkX9p6R7uwcl1aOvoTBVapEg03LSvuvWCdtGbSKSEOna6aXZwdY04e7EF3EYVFJbA==
X-Gm-Gg: AZFdTZf4YOI0fREBonLGGVki85FoGj7r5iF5eGS2GZSOnoitwYtk2VM+J1427zYqNrq
	bdccCCDhz//EljpvhJS22dZKaESJUgeKDYAWSacvidATf1Aty9buwIyvAfs5W9+7MODnTV+0Buq
	va4PFlwddyK6y2DbThHTAGpflcDG2sfo5PELlUvpY5+iN2J/zsfJmFccUV3eiUkWT8fbIEg78lu
	xbbvQ3gU8SpVRXIwvtHtMdbb3LIo3A9VDv7DH/+4rHzUSZXoqdYYAlwvv24w/0vFz5O/Qk2jPCr
	k1W8uojXHuNIPUfWHD0YVoW/aRdbwCD0Yf+5ePLFl85H1FZ/L5gx62L55SR9jhIdqmIArg1Bukm
	T0epJ5LmIWGxx7ClEFcAr+yIU7VnrukOesyOk5Y3pJQAmT4yzIKrAfdyvwy5CyEd0I5ImLUI4Rv
	UZ81d5zWBt5KOYfGbllzO6EaaIEha/gnMZd8tIPj1JIshEvx9hPQnhlU0m+GrrJPcw+fgCHqTTc
	972Ci7F3J1IjH7rPuiqJQcFHaplInKbQnYABgaW8ztlMEEUXJB3WRhDc7YAz5Bfl6aO74pSXSyL
	JnDvCmqEQuyQWYsbSRHarxom9PiB9uIYrRk04nz4Vgg/AGxIpGhSzdw8SZWcijYiuUcTbw==
X-Received: by 2002:a05:600c:8b74:b0:4bd:c248:797a with SMTP id 5b1f17b1804b1-4bdcf88f629mr46415235e9.5.1797953863532;
        Tue, 22 Dec 2026 07:37:43 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm245379275e9.11.2026.12.22.07.37.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 07:37:43 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:37:41 +0100
Message-Id: <DNRDG9I7P3GX.D9QYP9R6GTB0@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>
Cc: <netdev-bot+sashiko@kernel.org>, <verdun@hpe.com>,
 <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>, <robh@kernel.org>,
 <krzk+dt@kernel.org>, <conor+dt@kernel.org>, <andrew+netdev@lunn.ch>,
 <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <hkallweit1@gmail.com>, <ratbert@faraday-tech.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
 <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next v4 5/6] net: ethernet: add HPE GXP UMAC driver
From: "Michal Gorlas" <michal.gorlas@9elements.com>
X-Mailer: aerc 0.22.1
References: <20261217-umac-v4-5-5b09ed224277@9elements.com>
 <179787964766.3147.16663954144813611385@kernel.org>
 <DNQUBW9A0PT3.1JZ9BFTDCSHUJ@9elements.com>
 <51e8987c-a0a8-48ae-a938-044446d2270e@lunn.ch>
In-Reply-To: <51e8987c-a0a8-48ae-a938-044446d2270e@lunn.ch>

On Tue Dec 22, 2026 at 11:27 AM CET, Andrew Lunn wrote:
>> > If the reset also clears the PCS registers, would the management port
>> > keep reporting carrier at the old speed? Its PCS would stay at reset
>> > defaults until the external PHY link flaps.
>>=20
>> It does not clear PCS regs. In the previous revision there was the same =
remark,
>> and I have checked that case on the board.
>
> Maybe add a comment to the code, if there is not one already. Knowing
> the scope of a reset is something a human would also like to know when
> debugging issues.

I think that I haven't add it yet. Will do then.

>
>> Again, all boards "in the wild" are having two UMAC's (phy and ncsi).
>
> That is not too strong an argument. Can you at least make a single
> instance design fail in an obvious way, an error message and return
> -EINVAL?  That should keep the LLM happy, if you care about that, but
> also make it clear to whoever designs such a board that they have some
> work to do to get it working correctly

Alright, will do.

>
> 	Andrew

Best,
Michal
