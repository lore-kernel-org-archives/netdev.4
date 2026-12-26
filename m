Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798316478;
	b=kOlzhmF5ncmzZ2f4ZW2qDV60g4jqQFouHvxFbRXV+aiGP1JmpAaJ/Hxtj0jDJeAK0A1e
	 9Xue6gON9hezka8wznC2hb1KuYu8v6ngNZd+lRYpDZXLGgsMrIbh39ZeqrUVNxE8zhFsP
	 aJws9KRsztVBtHl4mutW79owaWhTi3JxfmsfyaNUIskvPGIV4JNuX7RhfZ+oCsBEqTXpY
	 zxmzNW7GKyTq2UK22He3ihN0NXg40PQWL3EEpcRPBlRSfzWBmG33hPM4W+3FHS0pzJqtH
	 TqpcwPXWuAs1FBKffsnRbmOqyY5cVmH2EKNt4RFS5bezwq9lxwmRIJD0wpsHug4Q1gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Z6aNgq1ecoHoTZgk4imqi+QAEOdTqS38uYyH4j3XOO4=;
	b=AQemmDbZcq60p/jAYhrqo4ExDCqDKzuY+GaWT0rXSgQeEcvJ6st+FXbjPSYaPs5JZmmG
	 ZkJMl2WHjpFPUuBofJrJl2w22pmif1FfdoBhJNyVJ1hHdZqV4hX3NjaEqRHeolJMkP1wg
	 +ivQaiAyirqKcAxmoaJ4OA6RG7hNosVuVfLotzhh0LZgJ06cLhW6D9x8b01S+OzFxYV4F
	 II8vVVasmYjT5as9kn7mwg4lc0lLR2JwQ8sCCXqCQjDNVt+/oTj/dwmQOzEiBjguWkwQT
	 qs9sZ+hGdrBKH1bdDyUtrqralKGjrJ4E/VZRP+jnpwpCWQe/tC8V1kguLpEK5+NAc5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=goljWo6V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C96D606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 20:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C96D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=goljWo6V
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-68093fbb824so2810392d50.3
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 12:21:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798316477; cv=none;
        d=google.com; s=arc-20260327;
        b=qlqIF/ftazYFXCQnkHC4CPcLsGEpG54ZeinjUTxe5M6Gnz8mTODAT636Nbi/HVK9h2
         gmjBrC8qlM5YCSDqaNdyNb9zoxSlT6vt65YIzFuEzxq2yENNyEu7htbmIMuoGjeG8sI8
         119MnM2wvg0BLwiW2Q46kgNHZXBHfQ47Hxr+QfaLp0pzW7nBNKbqrT9wYbcS2iENs1YS
         63u/EFfwZ0CZ5yXdbHYLshKqFHI6Jj0+2Hqn00v9zlO4eESq1z2musLdWDVt34GNelNb
         3r+DP68C1ICC5LxyxgJb9notodvoAECckPU+x2AcJIuSGf06V0tHCKlhssSqCUM78Kj1
         NN6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z6aNgq1ecoHoTZgk4imqi+QAEOdTqS38uYyH4j3XOO4=;
        fh=vdMktouaTWz6d2OAt2masISU1xFjns8HRRk0dmYmnzE=;
        b=jK4msWDug/jbWPdmO4Vi7bbDvPrQ9PSZTfUCh23nOd3gJYiKTX6WLw6G5gglG/BJIa
         N5jn4LCdHHXCFucfilwFev28W7cQJfV2AMTgEa79QuAlXpSakkBQQdbtm/vBOon5GQQg
         wkz0nHu8XJA9w4lbh1vWQB/emD/kSnX8SUZJGPaD8wBAV2dvwdxIrxJ4yIyPmaTF6fkL
         kiP22KIJP2bXTEtrqs794TnKzRxavok+1CuHZgoTyrOuzqwAFN8Ic+ibTW1iZ6F7L0tA
         6tlvpkDyq4m8pNq7GtRWx0/0eGwDG8xdlydtrtyJ6PyTC9k3cdxF5hvTbJW+U1kgjUqD
         Pk5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798316477; x=1798921277; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z6aNgq1ecoHoTZgk4imqi+QAEOdTqS38uYyH4j3XOO4=;
        b=goljWo6VtINt9LqLs9BBli7RJffCd3vWLIb9REWXDfkzkRv1nqrqtZIb72eFMCssMJ
         kTI2joM2AaoQn1M0bcsx0JelfBzHsfq0qsJJCXB+Mfv0LNUXAqXZwogkq1vo6bSGVwyF
         FRkz/TUvIp2aibVTNOFhqjNhWF7pNY5vHx9eg5gE4eT12kIfjj/s4+Hux+EoiNu7nKJz
         D74oiue2PmePHQlySPY4Yt0yPceKzQjd5MuoHOxNn6dI9smpPhrEvwLB0OzKc72OLIPk
         jN//0c6CDgixbHvynX7p9/cWcjdkXm1RN1yeWzyA1wr7rJK2iUsWO9xST1gKdHIvC3Ma
         Eqtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316477; x=1798921277;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z6aNgq1ecoHoTZgk4imqi+QAEOdTqS38uYyH4j3XOO4=;
        b=S/tPC3SlvSpSt4ZZUQU5csOfyrtPf6aHfT422ewBwH/Kgu8GkzJhVKdjnYHv21WDQv
         qF1Lqf72IWsJqlNeF1QENeETnScRi33bQcU/yeYRzTkJuApplKTq80bxp/zYVeajLkO6
         55fjZ7gV/8C8Hok1TqxejcxfVBdiBfHwrtXeEH4w+W1mv/IGqqnK5nvEqpJLC9FEN56q
         sf25Tuk+u33Udmjfv5c6ulZkKN4N2sXvNACzTavSlQFV0woPIj71pi+rXbYrFY1b7b2x
         cwGrgmppV3XSzs3hk6d9UcZPDEel7SSpAUZwq7t8Jf7x7QOHfd1DqHy/cGhV9sblSomS
         kOow==
X-Forwarded-Encrypted: i=1; AL+hErGIYNWl6cT+cHaD94yzvQRas+FnUdpibbVuzdi64j8xC1FIpU/i5G4vsGvHVEYR+tRQBEeLJ5Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFMTGTG/g3XoN/cZVFt46Gn5XuIG8qpvOvSmNJsZM9hJmLDjbS
	4gesJv//SphxuQ4sl+cQb7lgfRlCUfj8H0xUCBiv26uje3WdWpamhFkzhKZIuQ3I3Np0YJE/JTK
	ZIyVQXaN3rtCqh5rzZcTvyd1hS/zDKCs=
X-Gm-Gg: AZFdTZfcQNjYjGK+4Bg8icX7cuDrML72/29f9Y4o5I0jTFBmlYmYSIS+qS3mmf4UwMa
	nS6LO/moFcCLVmVXHCJM6t++GhSJEq98e8cU9W4qZjvXoJwQkK5DU3qfqu7Lmk/Zk1D2YydM33N
	45SXnwdPmTrxDx8bJt4XoI0rgWnlvI3ZcKCND7LlPg/4yMDD+U39/sO3/65qFOeDIt8hMQ+C52v
	4SWzf3K+nxdHnea7I7VEGgCeLh3TjRkF8KzJaxd2rswVKS9cX8ciWPe06AeYXjWpOeDo8GeHwmn
	jjZLpA48kG8oLldFUJIj9NVuLZRGfR9SAS1TReTgF2n2UzXwQz6gfVh3uf128iHTSyv6FND5JEl
	2yZW/k3k2P2EkAa4Wu3bv9OmMIS/YogqfuyndGrDSt+k3q33LAyPIVsN+8g==
X-Received: by 2002:a05:690e:b85:b0:681:f445:9a7f with SMTP id
 956f58d0204a3-6820eb98d57mr4039381d50.98.1798316477084; Sat, 26 Dec 2026
 12:21:17 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226191008.298169-1-albu.victor.m@gmail.com> <179831255951.3287.7048956422279699445@kernel.org>
In-Reply-To: <179831255951.3287.7048956422279699445@kernel.org>
From: Victor-Marian Albu <albu.victor.m@gmail.com>
Date: Sat, 26 Dec 2026 22:21:00 +0200
X-Gm-Features: Aa3M54pNORhHEp5W1F0AShbLsIYomMVsIO7fDRLPWfCApub1VrJbDL4M703hqDo
Message-ID: <CAE5KA-Ot-S96tuvoT5yxd87O56ScrL8qY-sT-Yk_uw2vm8R+8w@mail.gmail.com>
Subject: Re: [PATCH net-next] net: natsemi: handle closing a suspended device
 in netdev_close()
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, "Martin K . Petersen" <mkp@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On SAT, 26 DEC 2026 at 21:16, <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

The issue was found during a manual code review of the NatSemi
driver's suspend, close and resume paths, also prompted by an
existing FIXME. I analyzed the interactions between
`natsemi_suspend()` and `netdev_close()` and found multiple
operations (for example, `napi_disable()`) that could be
performed more than once if `netdev_close()` closed a
suspended device.

For transparency, I used an AI assistant to review my draft
patch against the upstream `natsemi.c` and to polish the
commit message. I reviewed the final diff myself, and the
underlying investigation and fix logic originated from me.

Regards,
Albu Victor-Marian
