Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338931;
	b=SbsOVInWPcCQmBAq40fMTD/UVMD05dDHO93NPVB/6ZQQCdDKRt7DNBSupFoukFD0fDYI
	 AN9c9qkorcSya3rUKjIW3S1oYGkNS4or5ueCxeOpZ3QeauaXKOLxYMfqp7fCQo5lK4d0l
	 kDoA1pSwhTdg/RDYickOQs0qOrZe+Yl/7T2Y7rTVoonhj5L1p4Z2yfzF7mUn0Its7I/he
	 2MTt2WwrFsUYm5CrqT3JTUDqLfPA2tptS916axgGE+PwN1d7ESJkoh/MqsGeQRveXBHDI
	 RdnER27xwzYVGpq1DGCAS4xjoMrlYwPJqT27gZJYZ19ZpZEjxUjIfBql0kF7j9TUk1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338931;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=e0ez7cBPN4XJiWcBOqeM94K1VAgUxk+6kUeebLI2occ=;
	b=UroePdlcZhdECLldahPRUVtPChHytlZVKCjMgIS0UX8Ilrus393L5NRR3FSktm9mgg+q
	 RuCXBefCzIyjuaPyq6rXMbCcp/rdCm56OHVvc1ZHEWX4H3lvB05M6MUnQCTbUpgwtjZ2A
	 IsFuShroa227QzmIEyjrQhi/hQTkYbdhz2FSdv0kv7C+Wkdj4BuDaP/aLUBj9UUbN5Bpf
	 Bp6mnFUTWwiLybiFpfQGnzWgRoNUqCsXh8nGKgS8NMuWvgarDiIDK61cNa7BIr6zmrcCl
	 fMo4ftUWYOO4WsHRlU6E8BjiepqnGwKuJSCQ2TdppQlZJosVT5NM3dYY51rSbN85mFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526E5606A32D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 23:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 526E5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b60552bebaso3150627b3.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 15:02:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338930; x=1796943730;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e0ez7cBPN4XJiWcBOqeM94K1VAgUxk+6kUeebLI2occ=;
        b=d7fAchCe0wNQ8ZF/OmZykDqnYQv6HhjEVPuKPh5XjgKyHgklWXcOER/Uga9V13jE4z
         et6sfmWpuaRd+2Qi6T1uxNuReF5Jd0e7lkH2I2TJRY3jZK96ET7MU49EUdTrhf8c5Df9
         Y5qSUKycN5Tx3phW7lPjcvxfenIEqdIUf7IooN3K26Z6Bg2tx67DacD640wZzRUY7GbM
         Lg6IWCsGYnrE9q8btpGRxHa+GL/40T+exRyGWWvZ/20/e9gbabmpllHNjAIf4uI4RnHj
         v5LouC6rOvfhodiuWsgk0cQ1Zp3WyqTfms+kB6bKxk/jOwExqL5/OXsFxRBbgUM1S1mm
         Q3dQ==
X-Forwarded-Encrypted: i=1; AL+hErF+p5UrQBGs1Zwz59ZMjk/sktWZtf89qwRHLyBNTAcmK2SGNtD3Sygnrz8M7rJ9g/TcDC/r2vc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kGwoO5sq3DA9j1f1f0YQkw2xJiubg72UrCTv6f8YiSdoHGVgL
	OZ1zOklcMTx6dg6ojadS3+0Pnu66Zk75UjY2dBy18UwD4TfTg3NnAF02
X-Gm-Gg: AZFdTZeQBHMYvT5E1n1Td8pYPRWOLpj9hFbYKFhmIoV6DWNUCg47jaPo122F+pTcvsd
	lhiMCEjjEZ6OEjTaqqWuuO7oYAcWV0BpdxUwurNup9pyyGCHwj/uglBeDDMwbVHyepodV51sK9Y
	hn+A9hbIocjl+IOFa1eFOlZUeM9v4eKrJHo0K07G1+3zWODyrIgHgEJkB305lu7wS5sBVltU+5b
	MHMREkxR8nKFwxHQtuuyEKNpQz1oK5WY0aceY2dQoFkCmCYJ6VybWuOzziv00Kk8b4pxN4YYiyH
	/9RuDKz8LVmVVGMB8Rj8m1cjvuSwSHKfDu3zQ7ycVlCICpJ5e4onoFZVeYStGzwKucx57ngepTJ
	i6ZVzFdc0jqHB4PL/reQ//Gxfd7iZ+APkZcCwi4MtwBPBK88P10WthP2VatH/Z7lVUmyMTHaFea
	+ClGNX06/svjVdaaKQsSycbfDxaymeYxramM+mOgnSCzTCVmm+seMYazmFfxrSgIzuBYhrZJ3aC
	ae1Am8vOHxewrKdZzzLF519KUv+OhbXAzgN4p7wUhJzrYrYpU1HU/Th7OQytSipQR5ocd30Dynk
	hAV/xZg7kZjn8+w2qV/FryCr/nTiVhP/DC16FUe7O3oOj7WwWM6MNDJ6TYX+7wCf68QzEaZwNp8
	TOK47G8MqhdGQeQ4eVc22hWJ7ENEqpBI1
X-Received: by 2002:a05:690c:e3d1:b0:8b3:4b5d:b26f with SMTP id 00721157ae682-8b660da0ef6mr2281597b3.50.1796338930304;
        Thu, 03 Dec 2026 15:02:10 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d547e7sm1830147b3.17.2026.12.03.15.02.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 15:02:09 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-next v2 1/4] dt-bindings: net: add the Intel CE4100 GbE
Date: Thu,  3 Dec 2026 18:02:06 -0500
Message-ID: <20261203230206.80920-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <179630953121.127483.54201531801061673.b4-reply@b4>
References: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev> <20261203-e1000-phylink-v2-1-0a8f80515363@telaak.dev> <179630953121.127483.54201531801061673.b4-reply@b4>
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

On Thu, Dec 03, 2026 at 03:52:11PM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-03 01:13 -0500, Joseph Telaak wrote:
>> +  managed: false
>
> Why do you need this? What is your intention?

I meant to keep "in-band-status" out, since e1000 has no in-band mode
for this MAC. That is a driver limit rather than something the binding
should describe, so I will drop it in v3.

Thanks,
Joseph
