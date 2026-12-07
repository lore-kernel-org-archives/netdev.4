Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640909;
	b=oUEjGpiJRrK6ISM3OCUfihN+JGRvxiZZOe2kLhsGGxsix93Uvwgi+qgvrOP9J1SnhjWC
	 MInK2Up9XivEBMdLVf/huUWYxzCKrkbklLNP6e0gvSTxcTVN8W1ETsxQ+h9zEEhGfB3gl
	 q0ahJVOQK+HCVxeQSutCkHpezyWdkoEut8CTl05/ttJnWO6sGr9s7J68bzDwF3PfyJMFw
	 op0APZGssmHDn7/7xhc3n3bAV6lW8WEfejxJ0iCt62JvKVw/6ZRvgruC6veApdcTjWcQM
	 Zio3MiBhRlyK20hkrotLygrQNN9Q9i1qqa1Vo9NUG6IVsGolQFMpW8bB890nyDQ0OPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=93l/p79YU3XfBywse6hOP36NJk2yVQswYwdG1AVaBUk=;
	b=YxFpjZry91kSs31AQR/m/TUt5zXDh+b4HVP6tHEBW7ETP/FTzuxhalScw9oE1DdZpJ9z
	 xfPv3D9HA773jS3syDJ0CEfax1p3hWUx6gBz505uxxLJWxnpbgOe90QYJbRBIiMpEGqOB
	 Ymo7Hp4WyyBVrO7jQMq3HQNmndu/I7wzNkVm3tw5cJ28RlhoQgoa/YWv4eSZhR9sq72rl
	 cUX4Geikzv5m1NDh4LVJDohi8OvGkD0CvhILkubQgTs77j+CsvTfZQe5hzIH2mdTQejGK
	 SXO5nWHogK/sm3sSF7FqXP2Hr1w3OdH130ZEkgaraS0uuY5DAE7BvTFgx2fJ5aVA8Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0VzM/TZJ";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDCC606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 10:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEDCC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0VzM/TZJ
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so333651b3a.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 02:55:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796640908; x=1797245708; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=93l/p79YU3XfBywse6hOP36NJk2yVQswYwdG1AVaBUk=;
        b=0VzM/TZJ/Lfjh7Pg0ouMtVURhbz7iJk8nboXwfLamoY4nCp5qhlNN5el4qXhoDy92o
         hbRBhWx9mE9Hz4Erltv0Hf6lq8UbCVeVhzhLN1jTBvwJOglF65D0eW/XuxluVzM20jcg
         EZeXYvuLkRIPArjemOp5psIJFC/JJg1z04whaCKP5hWNtY/D5MgRutqSE2LMVZPRBCj+
         WBGkQcVT3JI3Ai87SQcdl91E/BrW6pxAIS/NpbJI6efNjmma/azN1fMr4k2KlqP8u7Bm
         H9tA5csvBlaO5nM3ufM8dEbZipSpMSlOpO2rBQxnBH+PnB5erEPKjm48sWqeW93CM5Nw
         lKLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640908; x=1797245708;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=93l/p79YU3XfBywse6hOP36NJk2yVQswYwdG1AVaBUk=;
        b=dMbn1B/PDFZ41qsyvkpccC8XWpzZ4pZWfw5nIfWQpGiaQ8STEXzSl0eSG7EeW1kcUY
         d7sx01cljTNmCkkfktyABKN2eR8bla7zC9JZHoDkxBm3sVUsZLAnyIs/fNIPwkVByf5b
         0SJJtm9UwzFsWOyznqLAwiWu9ESMBydp9gWBhDo6Tmedn2xVGPu2kkXojEf2Da0nFqOX
         h4zyNTvItp8Y/8Nn/RQiPgiCAmwPho6J1yDgaQ5IeaJfZNnrBRjw4cmRrn0aKTN2LMyG
         YnD+k9QShmTsg/T8If7fiD9vHMpbAUFLH+U+QA9BxkrRw+AkJ6svvRZOL6/gd0tS8pHt
         Pccg==
X-Forwarded-Encrypted: i=1; AL+hErHTTc9F6HFJ85dJ1v5zRzDIfCKslIA2quOz/l4hbHjXH4k6fYf3Uit0utoeb+ziZctNmaQ8nJY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEF5/Uw5eGmJHKe5x/2E1NTvU+UEaRecDJbl4eAEAoLTqBn3FJM
	VEUKJIT24/tjDNSFojlS3JLqUf4SlvaWcVeHc9s0PvXQlgGBDe92imvx
X-Gm-Gg: AZFdTZcYswlevkFvkFPgmPIXkkmWj4FLoSr4/RXDmVvTfn2q367NmFw8/NEMV++pUfg
	+Ox1szcaaPknAW9BNti9jD2/VoTfOrqjuwQYkehOi06v0nBBw3Ws/mQjHFlOH5CPFWpL3KanToK
	ZJl0x/jA5SprtsIlLOB5pMgpZ08F8yHEELRWOCVyh9tjgM7QtM6k6Iv5Lmf+MWQ303KzXLmJhaK
	RY1tsvwZNPuW8Jr6Fg+j98/TSgAkM5egRYypJAmO6ObhzARFQ7h1szdFJYCfDDaFA3fLpMIo3fQ
	jVEqLjtZX29SDFfvPulQaCyYwBIXia4EC7a79fnHJ5+atFjNvpfZnm2ZXlGObRkTOqksn97d7kZ
	gr72+D53Ev5TJ3a0GHiCMFlFPaPfq6yh3k5UXmNEUbefmu2U1SfIcSt+Nw5R1yAqb5m1xkSvVnc
	tOPo8skj0QCbm7oIo6NpzEKBC0zabllm9HnQaQ2rGV90CsJ7BGfNheQY9Jol08sqr/ILa+WXEPF
	Qx26cNaAHlj0rKaSOO47oLI4l2O5oF0ThFcTNplRF3KwsH8usqG3uFZ7EcK035c0A6uchvu8AF2
	k+3hQU097UhQoUm+aZ1ARMpwBZthlYgJm+3FA698NRS7BWeD6WUBu5y1PNY6VDUg0FxvRuirGef
	jkJ6mJotsjSwdSrOsgfORpVQi
X-Received: by 2002:a17:90b:380a:b0:3b5:aa21:c5d2 with SMTP id 98e67ed59e1d1-3b5e0672663mr9883546a91.54.1796640907885;
        Mon, 07 Dec 2026 02:55:07 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm16292869a91.14.2026.12.07.02.55.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:55:07 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Wei Fang <wei.fang@nxp.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>,
 Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/2] net: fec: ptp: guard disabled PTP clock and
 preserve PEROUT reload_period
Date: Mon, 07 Dec 2026 18:55:01 +0800
Message-ID: <179664090134.2827242.12739381858639574713@gmail.com>
In-Reply-To: <179662729618.3307.14659914233958299434@kernel.org>
References: <20261207070110.2593457-1-shunsheng1218@gmail.com>
 <179662729618.3307.14659914233958299434@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

The issues were identified through source-code inspection with AI-assisted
analysis, rather than through a production report or syzbot.

I subsequently verified the problematic behavior in QEMU using the FEC PTP
code with simulated MMIO registers and /dev/ptp0 ioctls. No physical i.MX
FEC hardware was available.

I have also included this discovery information in the prepared v2 cover
letter and commit messages.

Thanks,
Yaohan

