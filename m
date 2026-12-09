Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789829;
	b=05enQMptFjTzYdRcpUoJGL2CoTXuLC1QwKBaxH+Ec6MXeIob90RBqDemZa6ph3AcLGa7
	 SKQlvIjwd1YYYhat7JetF21RODZrbe38S4XMcILqDZ/1QgUx0tqcsZKWip/lF7Cv+kuOa
	 IWxuWcN4Fg4tifA34xcOQSG1tnwsn417xtCJfit0O9gCN9Hs+pcwLuOLwm0sDmR+aS3nX
	 bg1IZ/QOADVbcgJ/iSAyUw4KKRCPb6Zz2gwyiceOjRtab7fFlzkoC3cwcZLy3+7vpCSxC
	 LFluYx76nQnSc2/a5ht9LyoRJhIrFOKxu5DD5vFLsufZtJ01akG5JimHYVqiPytq0eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=fYjxVQs685iJfwEqgW2xGTSTMUudyIj4acZvQpzaLMI=;
	b=fFyy3+ZyMrjeOheWbV/C45luBT5zf2/AMEPwqfjljcRkPcRaW9cy8z6iKLf9zrU/QfTK
	 8qnmm1mjeVGJn5TkZieqRR8zSui2wUEXbjRfM/xxhdVgVmvG2pcKjG2BsJ5oybXQuUo6v
	 euP7htSPGxq5xqduk9dnsX2TdY7fltx2sR4k/cbB4t71L9jV/6l4LeWwh3YZB/TzRXAJQ
	 SIKH/QjgoSLclbBWSK2npeWp0DqSAgoMV96QdQn0FhZuG/RpJ+nNP2ksvR32ZA7d3WadH
	 YfMVr4vn1zaPptU9Sd7yWMPmqsNoHiL5P3EzNmhXIriIFCJJUWrYX+R9mxQDNYbtwFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pW3zf4pp;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F134606A330
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 04:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F134606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pW3zf4pp
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d3e7ba879so10215791cf.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 20:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796789828; x=1797394628; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fYjxVQs685iJfwEqgW2xGTSTMUudyIj4acZvQpzaLMI=;
        b=pW3zf4pp9iwiVtJ6sl8pAxbdtCWQaexuXuBuCp/SK4apaLtIzQpHfLahaB68KHZz1q
         Q+jYum3whK0/WKJ7XDnhA0AC7iHKtWBpeiYeXjDdJVelLgs7Y3jM1UyX9W6KYzcrbSqn
         d7LzsQF5LJOJA7SPALefpApdAMhqyqnZrNSaAhBLGABZA4Slvc+Va58UBiDEWXjRyL2a
         8jno1kQchH9SYIuQQ/1uPHLUSDDrXIZTj2FPgZPt2gLd7w891KiwdMerTPs1+lOINr6U
         2RhOJwvRqy4xjRovJ1oh0XXBhbT+UgdlvAx7Ock5f46jl85CYkoN5B0Jr9gqYhEyhDRS
         HlIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796789828; x=1797394628;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fYjxVQs685iJfwEqgW2xGTSTMUudyIj4acZvQpzaLMI=;
        b=K9vmC8jYW96DFu2qetGZlzXYdXFpBUXgVKb6UrUqEBZY/r/3NhlcEmwYfYn9xkhH7q
         Kb1yGnFjA/mUsoc0O/pOPKoYUcnTobGf8SmaSGBrWPG0kW6v69s4sT5YNmeJWjgDsYz/
         12UmZwOWtHJmplGbn7cBb2goTl/RM5iBt+oJV4MaPl0cxTeOtApFkq1mTZmb7AJnxuzJ
         7coN9lUjUkYHWbYAdiHRnQNJpbj7JFVreaRZENXR1B7jePr0FM3Ik2m010JuN9tXeSBO
         OSv2u8QIUr9JIYBbvNrjhb/UIYMHaFBdqtrrRSoTzu1fI82EBSHTkieBd0Im75bR7aJ2
         Mp0w==
X-Forwarded-Encrypted: i=1; AL+hErEaCtdNM2QpaqTW7lNzz1KfMLU6fAP19yOjBc0xZqyYvKAXPCOttdUuaJJ4P9VqJIxle2cjQ20=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dpw+UYyo9frTgC5ZjyS9G2J1WCJPv8nIM7fcBsGPKbk84tQPg
	jWWIo+JsLVLJE8yIOiRPsPMvxJsAQVbUZ7LiuyVTPuk6u79Z+VhFx+7/QFRifHZmguUSSGHLy9D
	qeA+A5+XVNg==
X-Received: from qtbq23-n1.prod.google.com ([2002:a05:622b:117:10b0:53b:fb6b:5bc0])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1211:b0:55d:3198:255e
 with SMTP id d75a77b69052e-55e7d9119f6mr18348421cf.8.1796789828160; Tue, 08
 Dec 2026 20:17:08 -0800 (PST)
Date: Tue, 08 Dec 2026 23:17:07 -0500
In-Reply-To: <20261130013002.3513695-1-alastair@d-silva.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130013002.3513695-1-alastair@d-silva.org>
Message-ID: <willemb.e6f72de7df25@google.com>
Subject: Re: [PATCH v2 0/7] net: stmmac: dwmac-sun55i: Enable Orange Pi 4 Pro
 GMAC0 Ethernet
From: Willem de Bruijn <willemb@google.com>
To: "Alastair D'Silva" <alastair@d-silva.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Richard Cochran <richardcochran@gmail.com>, 
	Maxime Ripard <mripard@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-stm32@st-md-mailman.stormreply.com, 
	"Alastair D'Silva" <alastair@d-silva.org>
Content-Type: text/plain; charset="utf-8"

Alastair D'Silva wrote:
> This series enables Gigabit Ethernet (GMAC0) on the Allwinner A733
> Xunlong Orange Pi 4 Pro board on top of linux-next/master and BayLibre's
> A733 GMAC210 series.
> 
> The goal is working 1000BASE-T RGMII Ethernet with mainline drivers and
> bindings. Tested on the Orange Pi 4 Pro with a YT8531 PHY (DHCP, ping,
> and iperf3 at 1Gbps/Full).

Please rebase and resubmit with target net-next.

Without that patchwork could not run its tests. 
