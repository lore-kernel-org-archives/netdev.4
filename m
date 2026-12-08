Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729872;
	b=GqE1P1tKSKzKFoIcOjRnBsIDLXCndhPp60OgaEiqaaMPF4XIu5faEzQR/t00t/Rt2dRb
	 eVVtTUqfX+IoS0Eik+c70cCRKPxp6ooudpW8OmI4x09EFC1yBJnRNpyqI3bsvKUNl63v+
	 TDe+xNA4lL71AXAfF4hDxAp9Gr44mMh2TuA5scOkPLqc089+wOQTn6xn6Kn5Ot0as2+eo
	 sOZaeRldLlL9oiHv2okj7+xMM07p78V0/VMKFbv2t/zBJB7wxcjVoya75zaaowzL6SOur
	 7+ipRk4/5sMykuNVq+XvqC/GcXXAyEd69HLKKQtAgNOzjx9JihWhuLFWjFSTb7x1qAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IwEwVqoHbgkZrGwQPszhO/FIxojwx0Ty51kiUSiY5So=;
	b=KtaBkccW7GndfzJWRIKnuziixR58piOQSi6uDwfwXZXROX8pxz0AaaUiR+9z1Os3WFvQ
	 lx4kKkjWtWnPRlIAgVudnLbCGhjCGcbJ3KxVLpj4BJ2SpOQTEkuVl42P/aXoB81PRjVJa
	 9tr6T/syzek/pxhLe5bs8HWaNSSOFD1JJrf84kaX7OK2LXR7zrZJN1uWTYRrSjxDtKIHU
	 pzGOe0JFFU5FKlmVRn+7K5q1WsvNfTgpE1SN7ofrlobSqw0qiwX7XNSVte39DVpVRoWJS
	 4Q2BeU8X9Bln5drl4dybN1pHGKuQ1fEAfnxZ4db1+26a0fkE8oC+oFN0e3jDjFOfwzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEZ5SCQ3;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FAF606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 11:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2FAF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEZ5SCQ3
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso630852a91.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 03:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796729871; x=1797334671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IwEwVqoHbgkZrGwQPszhO/FIxojwx0Ty51kiUSiY5So=;
        b=KEZ5SCQ3kJGaMyIxXkQRZ96NSWigEywZr6fpQGcp53BPxeWX+6LeiqGAGJbk29pM3m
         8G++A8/brMfkUCgtum9TKqEM35DKzrpmvGfGlpmEAzFY4PSM7WLelguZjn+GtytNn+9t
         moo4EnkpFk2NpIvxrs+vtxrmY3kyHScXS21VyO6myMbwWr4SacWswa0s3tAHfbXgTs24
         02aoRwlHmHTnT93A6cY3daCfapMGg9/hhYK/kiZYoPTf0SLaEoEKhA22zt9Re7dgUrz7
         LH1qpeMqsU5UlwFHjzSveNnukC8WR1f2CJj3+wAa2VuYowrFScLlAMObRfWt7U+6JAYj
         khIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729871; x=1797334671;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwEwVqoHbgkZrGwQPszhO/FIxojwx0Ty51kiUSiY5So=;
        b=VvewSUTMxYCvMJ941C2xirqPUQFjJsCkApTWR6Q6uYE2ukfstpQ+rYVg1+voHssOpv
         xZX5nXyHF38vrQubTBixMDjVwQDKeL/xjTPsvkr4gMAkeML0/kfHNiL/oCkYgVS6QLcC
         A325YMHK+WLwvcMCN3EoljVyeJR+vmwXwh1pbhFjN0VlbRMk+nQPdhpIQsezueSt/at5
         LXEpiE4vWzsVE4j7DRV8DXnZJBsq23EmmbKmOOSnAPUJAV+t0frSMkEg6tVcHRMZhlh2
         UfVebEtpNlfnYrLnl67xoq5LVquwj9sG6CaYbQhwpKbmFgwHpyC7mEyiAWSV9XtX6Aut
         23Xg==
X-Forwarded-Encrypted: i=1; AL+hErFdxnjGlHoNIpcBjlL3hcSzbxGYj1V+0Qb7D0PBeOcMj6N1eI9DxzkRYMrF26TnW0Q3qQu6FwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFyoLcKKwTQGBBVzjm5CJI6VM9xKqdaoJt9lUcebbfnjKGe0xg
	XEO94LmSBJapANU6w0phxbfezKr6MTbFXsjl7HVouqwT9qMJoOBZ70ys
X-Gm-Gg: AZFdTZcxLoSgvbdqxeL59u5nTr8DJuWdz/FGbQaHNF8aw04XhbSJn6Xm4/8vJXblrC5
	y4uC2mMRFbW+k4wYySPu3jHNGA8tVPEvsTKy+yAlyVnha7bCK+7DTxtHhkrX1Sp+AjUrS17gpEf
	Zw6tcsv5bNZR7jzCuJWu0ovP8O4neHQuVkHsA1xCXVoiSZRg0Bc+xWsanA7iU3uBNG9+6gSQBKb
	aMgC5sNbDfwiPFHh3UVhhkVKItXKRgpwo2Wp07UhkHfzmZJQLtEj+Yz93bmK5I4IMvcrYa6lUpE
	UO3a7iLtWL6s3jL2xAN0cA0nW0ijkQmN+OUuA+7xPFbs0ks7c82s+/cv9MAlVaHA5BBIuc2hx4i
	L7GPNdONpG7LuWdm0zSuVM4RAdeAJk/JWsZbkMX4I4jnDhA/IpDZSpjY6t0yPTSQw8yO1DThwuY
	rBhomKogOyIzEgbmCV/FVFhJx/izTgjVcaFz2NsjX71hLLKkDXre6BJxphwC82nh6ncnJujbOGd
	umr9B1nZwXZdODei7NaRwuGa7dXq5FLCXUfcyvRt5e1yoNVpmGCd88Hk9gnVdFe2D4qZP/+lZpA
	ZuSYufZ08wzuzad+ADewjGDfkaFaZdJhe+VLOw==
X-Received: by 2002:a17:90b:4a84:b0:3b0:ce1c:e74f with SMTP id 98e67ed59e1d1-3b5e0636945mr12802466a91.27.1796729870949;
        Tue, 08 Dec 2026 03:37:50 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce16711e4desm1002634a12.14.2026.12.08.03.37.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 03:37:50 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: theo.lebrun@bootlin.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	conor.dooley@microchip.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: macb: subtract TX ring DMA base when computing TBQP index
Date: Tue,  8 Dec 2026 19:37:42 +0800
Message-ID: <20261208113742.39658-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <DNF9OEO3JZFT.2XAXAWLHF2SR1@bootlin.com>
References: <20261207155916.60538-1-idleassetsd@gmail.com> <DNF9OEO3JZFT.2XAXAWLHF2SR1@bootlin.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Théo,

On Tue, Dec 08, 2026 at 11:08:16AM +0100, Théo Lebrun wrote:
> Is this commit message LLM generated? It is super hard to read and gives
> too much info.
>
> The only way I could check your patch was sensible was by reading the
> code, then using example values to figure out that the computed offset
> was indeed incorrect.
>
> Please work on that! It doesn't get better the longer it gets, quite the
> contrary. Thanks.

Sorry about that. English is not my native language. I can read it fine,
but writing in English is very difficult for me, so I used an LLM to
translate my notes and let the commit message get way too wordy. I will
keep future commit messages much shorter and simpler.

> This paragraph is brief, clear, useful. It however doesn't mention if
> you faced the bug on Phytium hardware or not. After all,
> macb_tx_restart() isn't called in the normal path.

I did not hit it on Phytium hardware; I only noticed it while reading
macb_tx_restart() during bring-up.

> Actually, re-reading macb_tx_restart(), I wonder if we couldn't simplify
> it greatly! The whole computation you are fixing could be avoided by
> setting TSTART in all cases.
>
> I'll send a patch and CC you.

Thanks for taking a look and explaining. I'd be glad to test your patch
on Phytium PE2204 once you send it.

Best regards,
Harry
