Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796507287;
	b=VNQLIxDcNbpOCB+c/r1JsCoP2aEAIOML2Bhe/HHgi4h+h2UuGCpv4vXTdF7XwgdxNasF
	 pNgozCBW/581E5YY6GD27drN7UPeO4Uk6zUKmq5rBPaIkVZAzLGBkB7NGBQoAp0I1g10Y
	 +7BVRUG1SpMJh3TQnG8hWR0Dvj1j0ckUBG6AcjKo52gb1RYeHLUjlkENN8sAAJyOXCtT9
	 0AVPaIJHj8beSqgUYvvYPHzTfDJRsW4Lnhbv5vGjagqcmbixaeeUx/+ZAIv8wasQ7HgIX
	 TUBqKdqnfSosG1hiDqGiLwD/Y3CZkNkFQzx6+Y3pVskrntyU+5bkqpxaLYjctsCHkLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507287;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ikE6bZP+TVh1u9Ln360yF56LopBT2N9d1lxcKZYEBKI=;
	b=s4BbB6J6odM/P59X6HlCbmWwCnyf2BquR+yIajVCIAvCgntmocRX+7jxc0COPnZf/To4
	 RvbRbrt8XccVrCrKhGLJ6iZ5RAQlxb96DhN5MYNIFbLz5KL6wuQnVUL603ZLwh85nQ/p9
	 BCCmDSG/2Ju9cjgvIa2BmV+E4QV1f+wrfYkh6rrUQ1ssR9T7rbrNIgRzxnFZxbDovorj6
	 v2XXVgDDzm6dGbgnGgcKXsoudBkaLxhlJ5bhDwUkhcArv/WUREyQp84atlGvnirEUduxN
	 zJ4Pqkx1qkmNhjXnNH5B/WH+QJOiE1yrQRgxXP851NrigclrEdgPFscLGLotGv8iWeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzpGuUKP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF73606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 21:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzpGuUKP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 974531F00A10
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 21:48:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796507287;
	bh=ikE6bZP+TVh1u9Ln360yF56LopBT2N9d1lxcKZYEBKI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AzpGuUKPutyl196RkUjpVhQG442e0bVUoGAoAZztx5hXVF6tcrYRW+5jC3JVp8pzX
	 pyX/OFm49JdcW5oBrqQ23IhnkVlXDMLXGN6RAVv10QQEaTrnanvfjOZbODMT3iaR9X
	 eUyMWlCK5+wwqjE/B1i/aSiEVZ9+yhSKYPUiPGON0UTH819LGsitlj8UAShAvkJ/ZA
	 AIfiTAgi4n2ZRcob/1Z66Dky/1t9z27RfKL0Q550kIgdxXQJKOZ5IobUOSJkT8JTa9
	 2f1lYdZJScd3KUtekMQcsLPbvd9Y3xDKkFpcR1YEvmqM5FART6xxHAi0oxBiqZD/bs
	 Mhcmyx+Xutwrg==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b00804c30aso14195181fa.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 13:48:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE40/uRH5jZH58gCBMs3Fpyv1lwNUt29pQ8CB8DZSI4sSoRLdHZL1f6AOLjp8Z8ajAo8ABX9+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPmae2aBmc/RaTo8+a8SGf7lbN01w3Sp2oz0JlSDKBjzV8o/US
	imXpcp8fu9GsmY3PZiGBKiBQJL1Tr+36a/8mDzG16xxKVle4LIaep2LBMUs2pgLURP1KD2J5LW0
	PfTXnNXNIwrN7eNWlKvT5QtTNiNNedks=
X-Received: by 2002:a05:6512:12cd:b0:5c3:6be8:9281 with SMTP id
 2adb3069b0e04-5c379a1e777mr2003910e87.36.1796507286413; Sat, 05 Dec 2026
 13:48:06 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ecbd05cf-9dca-4901-b38a-897c1fc3dbb2@web.de> <179635201453.779478.5221702166865365006.git-patchwork-notify@kernel.org>
In-Reply-To: <179635201453.779478.5221702166865365006.git-patchwork-notify@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 22:47:53 +0100
X-Gmail-Original-Message-ID: <CAD++jLmAWAnx0RQ25DRytnHQvCZHzaxqPzy7EnbLB3V3pnoy4A@mail.gmail.com>
X-Gm-Features: Aa3M54qv8idi6BpF8rHn24qyoEYNC-GO2DofkODMM1D8W9e6G0Hd5UsdP0am2TI
Message-ID: <CAD++jLmAWAnx0RQ25DRytnHQvCZHzaxqPzy7EnbLB3V3pnoy4A@mail.gmail.com>
Subject: Re: [PATCH net-next v2] net: ethernet: cortina: Use
 devm_clk_get_enabled() in gemini_ethernet_port_probe()
To: patchwork-bot+netdevbpf@kernel.org
Cc: Markus Elfring <Markus.Elfring@web.de>, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, andrew+netdev@lunn.ch, 
	christophe.jaillet@wanadoo.fr, error27@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, ulli.kroll@googlemail.com, kuba@kernel.org, 
	julia.lawall@inria.fr, mirq-linux@rere.qmqm.pl, pabeni@redhat.com, 
	linux-kernel@vger.kernel.org, kernel-janitors@vger.kernel.org, 
	andriy.shevchenko@linux.intel.com, festevam@gmail.com, f.fainelli@gmail.com, 
	Frank.Li@kernel.org, tobias.waldvogel@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:40=E2=80=AFAM <patchwork-bot+netdevbpf@kernel.org>=
 wrote:

> This patch was applied to netdev/net-next.git (main)
> by Willem de Bruijn <willemb@google.com>:

Ooops that conflicts the more urgent series of gemini fixes that is
pending.

Nevermind, I rebased and resent it.

Yours,
Linus Walleij
