Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831258;
	b=WL06MVPZNfFzNvQnHnUlkPGhZTdTb69UE/PzV9XTEIpEWgyKdUgNwqbmDuQ+tgmr+oPW
	 BRU6peBuxtc/jioYWVerQoF1q+w8HjrVcEFW9wJa400xpHBKIbebePnbPISJOVR0PqzGY
	 O8oYzAzFMC9YGf8h1ZliWHnnfy7qiAg/ZHRYc5H8ITy69UC1AZZmL73Oa29y80pXV3LSe
	 z/2Ulck+uN0egSKvb17DY2GOk+5yHrCUTyxDjQPjhHr2KXTHvf4HQDkviyhZ+zZRaDmds
	 QtceCqJa/JUZ0oxd6YSudW9Neak6mDAQCh9NDPXqcc0UTJGJ3G4DCAIG57dJuHQ2wyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gxzkItDGROAzRXxsCT98gOxGHPTagEAZeLY6+oa0Wb0=;
	b=bU3cHl6OSGx8JFkaO4d7evYpEfsDNOlsMyaB/ve5MsMhik8g9g+27M5cVKR/T9Yov8bz
	 HDYVSU4zsEnU0tEpLOv+tzGJj5BL2ZQP0wP9miXYnJ21x7dHVINmTN6Qr72NZmam/ubWi
	 4DRVErt8TmkyY7lVriWw2xESJHa6sVkNuImf4OZVnHsjY06VZG/de5lKcw01K9dBifsh7
	 dj5u9NLA+pJmGb/nM80VOkTIeUznPf1Jodc4CsLRqn1dfeZpMs8nh8phhftOfKEsXprCL
	 1OGmfqQJvJtEifEcKIJsaziwegNJ02qvlQT4P2cY5scq3JesTkAQoiVUOGM/VS2N9yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psNPKLba;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E922606A334
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 15:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E922606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psNPKLba
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so154824166b.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 07:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796831256; x=1797436056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gxzkItDGROAzRXxsCT98gOxGHPTagEAZeLY6+oa0Wb0=;
        b=psNPKLbakk59aRshlGDdJxVpn/aeLTJfEfjbNje5Ks5JivRHL9dxLHSpUOcTAoZxDO
         sDxaEfmd7xZIn7kIu54/oV455AO+K8FTLLmOUfEe9azI8IaK+V2d9yX90Ka85BNqObRS
         QJ+j4BSbOaAE0x+2HuoXyxS+NL8xSFQG8cwF+PCHFgle0QxITkGa0XGvJhS6ryxgEmGW
         giJMHRGNjsd0D2YZ2eMNH1/NhQ34x3+LXpejE55AaQ17UNrJy0RBIjc2kAKV6/MbzQbA
         tIWtnTpK0OULIOMawjkHB003Na8OemLQSPK0Xb1M0K2mNOAuNbnJt68jkQFHIhk8Y2m6
         L4xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831256; x=1797436056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gxzkItDGROAzRXxsCT98gOxGHPTagEAZeLY6+oa0Wb0=;
        b=wfTe7J3G6AAk/Lt+ZSZX5xvhFX1qI+LRqIrB8pxZhhq/H+wElYC5Jzqw6EgLfvNmiS
         EfrCivAs73Kyj7OzCyb0kiNXGt56M9MRjrQtriOQ9rPdsC/7nCZYhsvqdDv9MGM2AUKa
         ad3Q1LVJWGTZtdpKskuzWklcEGFT/eZdyZY6UIeIYTlCoODx9IlEEONa0Tt3aZJm5pKD
         b4ilUsESp0NuJ5pk+LaC8nSLHWTGBfO3KR6RX54l6TRoop+z91oFCSJXqPqn5gm7M6Nx
         qOxBucnLurKLypP6suHXs5u+7FCfOPGw0+tG4wRo4dcwRZe/mgP1X7MlelXKmuRe7QX3
         L+Mw==
X-Gm-Message-State: APuU4Z+Tojir+tCnow4ei91aFIbtFoadp32XD853Em44s2r++lGetEZf
	fSR2dD+t0OJD1iV97uoiWx6PFOvWOg/NAw1jaz36eE7vIWBRU1faiiiB214tFn/A
X-Gm-Gg: AZFdTZfgJAfPhgqUTwFeHfrvLCnl6V5HJT1KvJ/cFfxBnaYgUdqdv2xQqk5RmF3jSGH
	jDhPyokZBvUwRrw58Ti19WmNPwualxEH+p7IraSIOB66DyjDhxHrDMN1BKkwFBdf28c1B0m1tLE
	+9rYnrsTG5Of/GNXRHxgxh+rhTpWTVbIwhLvCEkmAUdEvr+05ln48r9BrRQV66ogO60voZl+h+P
	2x8f5RE1UOYR2NKtUW8xp0gDNUKUwayihMnoJfSh5oslcS0dpn3vfpjsMlHWCoxmJaB45FGE1Gn
	FHiIa7O3Md8rrKi5YU5ySA3uSumDAAgZ+DgeZmf1s7BEOeE54up2mNPpVNrqINEobZ7LDl2pV7r
	W180ZCviKnXIXWKsuUuyHgiWzbfP9kb7zRWzMQNWKefO3cWyO4kKGAN+TBbAWRl0CRXMl3z/mFW
	/9EkrcD8W6LI9Y3hg4pv2v7D0OrYc0uVWQSa3P3P8k4HSD7n9hO5pYKSjX342y1uFcMWd2//0vl
	DC+l868n7Xa909QuI1T87MSst+O5r84mZsReW9m5UYX5/NUrzB/WLrdhrMsedrvnmLTpXuAKG9H
	mJddQhWmk6YEJItDn8/pDGhAO6TgO7MMfEU/Z9mF
X-Received: by 2002:a17:907:6611:b0:c55:a853:5d98 with SMTP id a640c23a62f3a-c55a8535eedmr8521766b.10.1796831256432;
        Wed, 09 Dec 2026 07:47:36 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c60c::8fa])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c3980csm91153366b.55.2026.12.09.07.47.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:47:36 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org,
	Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 0/2] net: bcm4908_enet: fix filling the RX ring in open()
Date: Wed,  9 Dec 2026 16:47:32 +0100
Message-ID: <20261209154732.3303644-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179682980780.3307.15327982384191918193@kernel.org>
References: <179682980780.3307.15327982384191918193@kernel.org>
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

> - How the issue was discovered, e.g. hit in production, hit during
>   development, syzbot report, manual code inspection, LLM or static
>   analysis tool scan.

Both were reported by the Sashiko AI review of v2 of my earlier series
"net: bcm4908_enet: TX ring and DMA fixes": the ignored
bcm4908_enet_dma_init() error in open() (patch 1) and napi_alloc_frag()
being called from open() with BH enabled (patch 2). I then checked both
against the code. I have not seen either of them happen in practice.
With both patches applied, I tested the error path of patch 1 on
hardware with a test-only module parameter that makes an RX buffer
allocation in open() fail, as the cover letter describes. Neither bug
was reproduced.

Kordian
