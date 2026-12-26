Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265606;
	b=hNAhDtTllSEnWTL2oJmtwpncHKwZCEjIoMjdhNFZ/1E3o+d6BJOOvwfshvbPU8uh8YKx
	 6GrkQu4QuXWiSeX4PHRkE44RHiFngPEln/4ln3r9ASGxp6kad1R05w7NxnVjsOqqpSpTz
	 stm7g1DIEOylbeH/jBePs43oExBt41yLBjEeIdc9DGqpqeJY/jiJn9esmLBb6XXQZjoak
	 Q1Xr4RKFgp6UY62iHOgxPMO9ofL5tjVRlZBn8qU/O0lVrSB57gYEfVwWT7fST1jOme+RA
	 eb/lJoWt4dE9PHzEG2nIBrAB2qnU9ePvApRduXHehGE+gxn30aeFlf81NfMdbWsf6jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265606;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=skNbhpRDFXtgylkX4UG6qpzQllWiFCDo+1F0krY1HLE=;
	b=vCwgnb2zt3sBG6++/JostLB0dKOmD5WUK6Fs5/ORWuUxo7hFn2LSNM+IxizwsSSGtpgp
	 dCEaV4RFPMssQRVCCT3IjWmAwvlncUqtSnfecmpibMc+VOW9T6dx46s/7Vt6LD6jnlgql
	 4S9QIlAbWKuyRr/KByCW12AfvZKSaOtgkRMvZs4q+4q8QOIaRM6oKXjlJ6DH+rR3CXRfD
	 NyrxugSVA6LR8BkgtnwycOH+9DE0ZkMB/ulEs5NNc5Xnd2m/vfg4+LWa/vYfQHSUd0uKe
	 78vLQNeYrcwjG3acgcYIqMQCUXrqw+SFNhyy/EqJ0x+qnYmocRUZMVYTOApV711vvVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6088606A327
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 06:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6088606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b8f0a24ec2so38203927b3.2
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 22:13:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265605; x=1798870405;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=skNbhpRDFXtgylkX4UG6qpzQllWiFCDo+1F0krY1HLE=;
        b=fRqdrT9PPAoRl1hBPQVT5pOwERRrS02D0qgQhCA4PIKDSvvLCLuMAzzQ3usMRk0+HV
         /xrSlTsWfyDa5TG2ooYuYwq9y0AU/P4K3zUsQ5LkbGTh8IguGehvMdwdrN5WAEKLu2Bq
         4SmVVlADPdEeXTAx50fhP5Rj4PVx5km9dsn1hFyfTzonlIsXW9ChJoKHjhmxHuiPyg6B
         AMT2mamIuPiQS4/Z1NV80SbD8U6mw57E4zhiD+nKMHdadQ1h8NVhN1FvrM9aZyaCVIDb
         XHi3y7gaK8vgMf7GmrjDY+0uRIO2Yy8y78LU00YQveltSHF6DUJS8blz/pXhhFL82frs
         V0cQ==
X-Forwarded-Encrypted: i=1; AL+hErF8cUipJFF0T25rR8tDqRLwpwW8Z6GYCySDBSkClcwNd5u//vy8K+NgUJo21vk+7KsIXSRenBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeU7CR1bpPWuMmKf/8J7sys5ck+MQ+rTZAK4Y/jL77GeNwtiU6
	4A49NgHLj1TsB5OrMhiGIXdeco6R5Vy/NEsUX89PLNTlrlpmJHm+cMTW
X-Gm-Gg: AZFdTZenOuv6N/xdIbeAe/OA/AK7CN3kD1rEP9FpY9+zd6LHpPb0ULtWr5sWvxxCDst
	++9PWxoNiE0uPJt+kCuw7e0AaSzJWeJpscxl3mGqSVAymFi7I7SyjrH1LZ023FvCDg0z2K58yLg
	dwu2FvLj0H5bSmvupD45TBjfSI+SZIBoC+CEBE/y8C3Aoqi85686WmJ/EkI8IXSkV6Jx3Gm7uoO
	LascHTaZ3NrlOhCk7FHOkzFdBzub9uwSPoFLR3Nx3EpVITLALUT7vAbiREFmr9qk1AxNMWUsvVu
	xu2IEtC6UCR4Zlyrb9x/42XaeeOC3ctvOoLUXeODp+Lrj80/rqMJtu51QIqjc2zKbJULmoHdthr
	X/XFZXmXybrwS9/WSVhjpnW4ZIJ/mFfITY08S6y13HZI/fGkBVsUbczzzRasBIEZLWLdkFu1H3I
	UNK6ryhaqaIu1IkVNgZjsd0llLe9kJylVwB6h4+DwvRegb7ddK6r0jllzpeb0l9dURVohbj/HX6
	pRBGvcU1hgPeH6kWE+W49lyuJqF4ubJfVWSJixko2G8mVn6a5ww6Pg+/3W2aS1T6MNdYXyYniHk
	nE6UETrv+/cXzLGS1mbB1Kglv7q9wnSiEAyEx4rl19QNLvU/VFG4dyt9HX1yaXwyzv1spwX6TLF
	28EoWZ/6y3VkGyr3XHuJITjoBjQHsUvTYTL9tGT3bzxHsdMs0xaM8Rg==
X-Received: by 2002:a05:690c:f8b:b0:8b3:bb2f:4106 with SMTP id 00721157ae682-8b91927fd2emr35955387b3.31.1798265604964;
        Fri, 25 Dec 2026 22:13:24 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b91da9b7b6sm54539377b3.21.2026.12.25.22.13.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 22:13:24 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Michal Gorlas <michal.gorlas@9elements.com>
Cc: Jean-Marie Verdun <verdun@hpe.com>,
	Nick Hawkins <nick.hawkins@hpe.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Po-Yu Chuang <ratbert@faraday-tech.com>,
	Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
	Russell King <linux@armlinux.org.uk>,
	Tan Siewert <tan.siewert@9elements.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC Ethernet controller
Date: Sat, 26 Dec 2026 01:13:22 -0500
Message-ID: <20261226061322.76856-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217-umac-v4-4-5b09ed224277@9elements.com>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com> <20261217-umac-v4-4-5b09ed224277@9elements.com>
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

Hi Michal,

Heads up: Jakub applied my patch that moves nvmem-cells and
nvmem-cell-names out of ethernet-controller.yaml and into the bindings
that use them to net [1]. Your example uses a mac-address cell, so for
v5 hpe,gxp-umac.yaml needs to list the two properties itself, as the
other Ethernet bindings now do.

[1] https://git.kernel.org/netdev/net/c/ac2d0345734b
