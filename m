Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=167.104.49.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188746;
	b=rN5iPQSRSYtPQ1bHC5tMCmHpKs4vk7knKAlBWJ8WqjBxpw6oIRb3x9K5edvSAS1F7IyN
	 2E88uj8mwIz9mSX3RBE0b2omQJhxArcfdsf3GAWZ1AlzIXccJ0vcJ1mL5duFB3icgaKjl
	 9FvNroTk2FeUirrYqQme+MBEwRYf1q7RTyMCOm93KRtqgdscBzp7cVrG48OKoIwfGQnMs
	 6L9eH/0PotWhgiOvYvDBCs+t7IdkSO2IvnDOJZf3llL0uO/Pyq3Qh27o70ZWQAe18ZIzK
	 tbU+w1HdzPVjlZAJUP469YRpCl5MWdrH9Bb0UhEMwdBOtmadBc7rAihPy0qzbaDt8tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188746;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=h1aazkn+k8H2mTwonrKn+dLOSjVdWe0ZG3SZ373jzT0=;
	b=Kowhn7e1EnXLNtu512Ix6184YU5z7y6EBzVRskCHfIR7VyCLg+Hjv0dp3rZIJECM2Hn+
	 0vXRgCdZWairIhg2Xbp5HVphGbM07QlfvS1vpvI6AXL5lGOZwun7fRTzDJ0PsxoWSEW3I
	 w7DNyAawgb3RV7v83T/3AV8B58nW42gUx0RE758I6e6lSuNarq6u7EcDPs2ToqzGO9aTh
	 PfLdRXLjRrze2KIu5O0H5HzmDNyvcTJvw55Ngx0BsC2W/1MlAPd1ZPTR3ZL/1SF2Sv0A9
	 IRM/+phWdCMBx2ubJ3KbwTWVSxMtt/qe1W88zGDYC2nh1vSGwGEkzhPcP7dmEeKX8pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=c127.dev;
	spf=pass smtp.mailfrom=c127.dev;
	dkim=pass header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail2 header.b="Bp/TnprT";
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b="PJDxBFK/";
	arc=none smtp.remote-ip=167.104.49.167
Received: from sendmail-50.purelymail.com (sendmail-50.purelymail.com [167.104.49.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF8D606A33E
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 19:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF8D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=c127.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=c127.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail2 header.b=Bp/TnprT;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=PJDxBFK/
DKIM-Signature: a=rsa-sha256; b=Bp/TnprTf+6XdPBcwO6n+4tKVn4urtx0ziXC/jI3Jgb1w+4Xkt5dN9IgNhwUxF0zHlFE/elDJxN8ylFZZCwbtagyCl8syG2E+I8UxYbake0m45zIk70uGEQwuGffNF3EfuqTR4o1znW/wuny6CGfuAHiGFVzLoWTJsW8rWaMVax5Lj6NW8Exh9eJE27rWtynN5JuJ2Wu2LwPw8lPO9k8+10OSQQaZ5ezgEOTTs2B/Y3e/ZKJzNIXSMzq26oYkzktWuXoJbY5Y005M6gjtMIwxtX3JwOFbQmycHNqmb5sWLM+KEoiV1YQ0Lvvs3HE69D2jUXKn8TvM9GzJ1GFhOI0Kw==; s=purelymail2; d=c127.dev; v=1; bh=h1aazkn+k8H2mTwonrKn+dLOSjVdWe0ZG3SZ373jzT0=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=PJDxBFK/+VNLQubRXC3wZCONtx8/aYZqAFyIs6R2BE3p3udqC/e/czwlqOd3pNQfy6G5LqUWGygWQPRHgwcFdhu5US72+H6l+3EkvTzBxcYTyRYnkgR81hbjnXa/F47+O6thZGlYhsd2FLQEmNK80sQn+hG/8MCfxx4/KsChV4tBaJiXL7Tartw4vpYYFEPFma0GJX5zS+qaWlQOvO7NwjqMyo+fM6im6fWPl6z5Px1fJdG14srsE2CtKHGWwfs0yHQYgU75LJl7xUF7zjYLb3wjaZSyHt5aFVkOXEVgU/4ykqDns+0FDNXUwrrkAYFoXbF3l3Ca9V9aLIVScXNfcw==; s=purelymail2; d=purelymail.com; v=1; bh=h1aazkn+k8H2mTwonrKn+dLOSjVdWe0ZG3SZ373jzT0=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1017243:43747:null:purelymail
X-Pm-Original-To: netdev@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 891853844;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sun, 13 Dec 2026 19:05:08 +0000 (UTC)
From: Johan Alvarado <contact@c127.dev>
To: netdev-bot+sashiko@kernel.org
Cc: kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	davem@davemloft.net,
	andrew+netdev@lunn.ch,
	maxime.chevallier@bootlin.com,
	me@ziyao.cc,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	zhangfeionline@gmail.com
Subject: Re: [PATCH net-next v2 3/3] net: stmmac: motorcomm: mask the MSI vector during NAPI
Date: Sun, 13 Dec 2026 14:04:45 -0500
Message-ID: <20261213190455.474704-3-contact@c127.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179697795601.3148.18029619962628994357@kernel.org>
References: <20261208173011.28240-4-contact@c127.dev> <179697795601.3148.18029619962628994357@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

> Should stmmac_tx_timer() also use the vector mask when the flag is set?
> Or should the unmask path track the DMA mask separately so TIE is
> always restored? Either way the fix probably belongs in the core patch

Yes. In v3, stmmac_tx_timer() uses the vector mask when the flag is set,
and stmmac_napi_mask_irq() never clears TIE while the vector is masked.
The change is in patch 2.
