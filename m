Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265603;
	b=G7XRdDjIx8a/l4qAUP4UU8fxGEjHf0cTfVtRiwe5Tdrg7NVI71Xwkm3Z9lBe8gRNGbB1
	 JGmt3f+UljYFmOUtf+PGksHk+Az5PSZFhuPqps6PET1wmGHpVLlh5clp2K2a6O9FwMq9e
	 ehV1+8zP5D4MTVUBt90xLezLVRMzJS63JtwsFICny8v/iOCzqX6pHdm+TYeJvK1Myk7YN
	 XmseTSI/9Y+hP0w4f1MQwXoUp4FWcNWoQNhB2+F7G2e5OqLx6SrMuqd0YKT05+cf+5uaO
	 V9Ng+9YHgHXjIKdEdNHDtHDvcNAAFHrP8WbHQSLTQ2nYmUtQ1uC7zH9PipUDoBLxu/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265603;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KiOOAyktNYDgVVr025zu4IFVvescLN3S9PmR8Y7UcEw=;
	b=zVA7Uy7ufJXypE2xepzu749ECE3dncVbcmVXfnZgzyVo+vFyiIhxKf4uaLi/w3yY+fNo
	 5QuJcWPi1gS7uhTGPBnMQqShYqLHntXJvd6ad9gGPuCDo7V+9UCwwyUOT7wFpwsSFfUWy
	 U/VvQyhz3qpwfOmiMvU9MDHR0HXEAyqoTHfx8xBu607S40QGQCyAE0Dz3dEP96/0YQAMy
	 Ib6wVAIy90SXj84cuPfNgp2l4Rx3PUu57yZWLovRAzCZPwyKfEM4p7FbRF+RWjSfNULmy
	 axlSl/b1iqYd5IzAxoNMq/pV657M0OMfNFiG73gR6FjnRHoz3jEeJv4GEAj/sFu5ZJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391D1606A31F
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 06:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 391D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b8fcc245baso35011437b3.0
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 22:13:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265602; x=1798870402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KiOOAyktNYDgVVr025zu4IFVvescLN3S9PmR8Y7UcEw=;
        b=kWWx8ELz3rnlfWQjlkbHXj6LVmZCMgyK9BMgInUfs39aTegDDNoCNeLiQyCO3UtK1H
         R5qiLlNudAoBIpKxsCwwCaLIInG5MtdSj/ACyBr3Izr8JX4jQ0UripvWQIR9Y3o7Gf7u
         Vx/ShkZZ9HkgpRpgNjBpBR9GAtKLRo4nDVoLRQce1U3iQM5o8d9z0tK881ZBMQJFE1F3
         LcltLpqLFs+Qx9oQvoRvotOCtPJzJlF4kMYqgl8E5oQ/yXTny/dgYA+shcOTxOi9ZbtI
         WFmFI8HjZlS/LKatVxJEZzogRo7h+bVO7mHamYp0voczAkqms8AX0hM1kD4ejsBA4D1s
         tnZQ==
X-Forwarded-Encrypted: i=1; AL+hErFU9iOydgtvBfPYQhdLos9s+IJkYG+vH7KS1uzNN59nViSmSvZoUU5vT32cdsiLOP1KCOQ38vI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmTeZP7Wgs9/0XqI/isSms7gqTulJRbP9zKQtCJNZaPyualT8h
	GPqBNn7+hGVr7LmtM25SboKePaOL0TKGiXMm+B2CCkXKtfxR//aUUeTU
X-Gm-Gg: AZFdTZcMCwXKIhEet4ranZq40XKN9Vp+nQ6RePeA2wF0G64U83eB5zFr+qROItJLUBH
	KchpFgVYeMfkKiZpu1ggrnz6bbLfqMatwxsBT0Bi/hVVF5RbfmAj0dyygnADQaDUWXbkt05b7fs
	+l/Fi0rMAUAa5gRvMrOb0r12AMdD4Mx1xXf6KTqks+dm/SetkjDkZiOABorAnMi25oSZEbUcyAE
	kYl2QGFYN7cPlO/GWAaxBEqAaflJB7sigXIFKcvs2wgzezGoi/GN2K1li/78Z5t9aQNdYKE9ifr
	L72yUc3jxK3m+83luDiv47kx+wilFJLn59rD1CPbF1VAc2zEa7PHM8RZyGjp8bH3B1FiqE8AUML
	GkSmGa9hEy2Zz64Kel1uDa5tP/QHu8TvuZBgvML8vnW8TqXJP4SU9/DiHRhzrlXKAkwQOToeK/+
	zsJAmWyloRdy5bR6DlOTGdD1GKKppvxTtwV/qzKkE5O4uzTLBGdmFFajHFNw3tErGrM14I+jtu1
	p6DKXzy9TVPEhrw75/WRpGlt//Jk9GkOITQP5tajjC+/P7it27MErH/hvPE/d9ZO+F77cFf2qPP
	aivBHZEodANxDOGnY+SM0ppHYYzjO2A1jFrTUWxB26dmh/OQZrLfPRzfSL6m0JsSLHjXaGTwJ3D
	J36wHz7tQOd0QIu6RldtUjt46xwcsL+y17UiQiup+XQA63A8rtzkc
X-Received: by 2002:a05:690c:e213:20b0:8b3:90df:3952 with SMTP id 00721157ae682-8b91925e1acmr26661017b3.30.1798265602238;
        Fri, 25 Dec 2026 22:13:22 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8fb6befadsm82221827b3.27.2026.12.25.22.13.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 22:13:21 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Alexey Charkov <alchark@flipper.net>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	=?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ryan Leung <untilscour@protonmail.com>,
	Ricardo Pardini <ricardo@pardini.net>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/5] dt-bindings: net: ethernet-controller: Allow a unique ID NVMEM cell
Date: Sat, 26 Dec 2026 01:13:19 -0500
Message-ID: <20261226061319.76832-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261125-rk3576-otp-cpuid-mac-v5-2-b3125c9a5fc8@flipper.net>
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net> <20261125-rk3576-otp-cpuid-mac-v5-2-b3125c9a5fc8@flipper.net>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Alexey,

Heads up: Jakub applied my patch that moves nvmem-cells and
nvmem-cell-names out of ethernet-controller.yaml and into the bindings
that use them to net [1]. It conflicts with this patch. In your respin,
"unique-id" would probably go into rockchip-dwmac.yaml instead, which
now allows only "mac-address".

[1] https://git.kernel.org/netdev/net/c/ac2d0345734b
