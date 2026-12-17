Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469370;
	b=VJiF/SLQrKUQzWYPRPbtPocidNT7QPCrWnvtqESKhxH4/ZoRjOgfbzaBR1yQkBtb6p5h
	 uPlgtAk1wWxnhhe7ry6Lzf8am9rh0qfg+PwlLsB8UKSdLwA9ko/B2c6C1P24F3kIxAZsm
	 TJ6Wdx6+mWm+BT6d+h0KC5/p+CgyCWa6kOICbboa0kPy5XXQoMZExcJ6VW9kGluqmZUe5
	 KjM8VmPK4ii05c83Ubg9INP6ponTOFNbzhJ1BykyRQi2Ccs2iHEPsglNftmMAcvvMQTM+
	 1mAB59sx4JImm+Z6pdGTqDTcyfGdu7Qw3eNC8mmlkDgSfp9x0FuDDxF35Zmr1SQ3ZVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KMOBbWJGm1gEqGw+VcHHIg+iiai0RIHUR76SFvrIh3Q=;
	b=SOSVb0r6w1rye0XaVIOklfG26m3VPTH/W9bxBJwtUCXP7AN1SriWL7i2r+9CFa7Suuh1
	 YjpUZ9fYp5Hg/CFOjm+EywNtRnbI4w8R/t7c0rBvf+rGGuwiB0EWzasPVvpfTJr+mXNK/
	 T2G4dyiVW7OE4Y5olvqL62G5Iwd5+yy3Dj2gM1bdccqGdtBtUi94Ba5WZDZVhq6gPZA1e
	 OFXb6d+eYSFgny/tzisfvEWfAECcvhG7bpEUsiWzsQEp/mS0SQQFgAmqe1QH7YXimW60G
	 9JbyZh6LbEAtKPVFjohb5Ae6hUxYdNEQZ2G/JAVmt/l27T/P9D3JfmxbXFwCPnnQbQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QxGEWnqD;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA9B606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFA9B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QxGEWnqD
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921d9a3a6edso2551176d6.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:02:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797469369; x=1798074169; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KMOBbWJGm1gEqGw+VcHHIg+iiai0RIHUR76SFvrIh3Q=;
        b=QxGEWnqDuy8TJOiAowrMkPZcs6tkcvRmlouGGXqWy4sauyO3fjaXgDMBS2nzuYO53m
         hO152xBCnS7Hzx5mNNbmR19HfLyuI6epPkrJ8wfPhfLNJnFToOrlFnySQDQOx20fy8Oo
         TA7fOfGvCCV8ya2j43w5KAjQH3skhvtHiDkKwPIyWf6VgYuo6cxzCrqoCGGObwB9//yZ
         OLusXlO+qYtykJa48KMe0kEz6aO0aLrZ31ffmCp+T8P/c9KF67IHHFIPpzTcchlDw+69
         GbsqDhGJR+tMowJYY5pHQPFNzK2O0MfjY0KSEbpxrVY4E1upka4ZNDlJ0rOR1pqW71l2
         4ivA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797469369; x=1798074169;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KMOBbWJGm1gEqGw+VcHHIg+iiai0RIHUR76SFvrIh3Q=;
        b=Rx8B/bACQcIx/qQ4+eJoc0GbiiItSpqxUG5Jow1HdN7S4NSVfv4ioWQhOsOUZdlSk6
         mOEuwOjxS6TcZn+pt37+zkALjQn6thfj+OHytKWj72knNXqjlDDK8OTOtiDmN4ptZuvJ
         6LMQyGX5hLpcyZaDqCT6t/BIBv7IA8q1m67YxWU/SlpYCv8lKuhRSVeBMcn7uwrP2Q4a
         QBIGASVvDLLF0JW+NPFvjEIVSKdIOJtPbsbM7BuWae/RHP/R54bT5zqFEIZupPpViTVE
         1KmQcobf+//c/YJffFWwJPnmswhSk39/chf4tzs1gdbCzI50cWVczMJg4J4EPfV/r2WT
         IuYg==
X-Forwarded-Encrypted: i=1; AL+hErGppj7kVwgLhKvWxQnJYeIunHI0BtHbod7RdwNv5//AntIiijFwcafdrjHYGiV+GyY7zXKx5J8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzyGD47bUqaP8XrG3g+SIsMqxb4KEciDTkIx+ghKgXrfoSj+JU
	M310DSuG6sv8227D9GW8AabMitmyQEFJjj894bKmF4T1avRaT9ggw3nVHnW5yHJpTdqRCZfDdmd
	PZMNT4AV1GQ==
X-Received: from qvbke10.prod.google.com ([2002:a05:6214:300a:b0:91f:8f6:9128])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ad4:5ae7:0:b0:921:dacb:cc31
 with SMTP id 6a1803df08f44-92453391227mr5368266d6.52.1797469368440; Wed, 16
 Dec 2026 17:02:48 -0800 (PST)
Date: Wed, 16 Dec 2026 20:02:47 -0500
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217010247.577731-1-willemb@google.com>
Subject: Re: [PATCH net-next v26 00/15] net: pcs: Introduce support for fwnode PCS
From: Willem de Bruijn <willemb@google.com>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
	Heiner Kallweit <hkallweit1@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
	Maxime Chevallier <maxime.chevallier@bootlin.com>, Simon Horman <horms@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Lorenzo Bianconi <lorenzo@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Daniel Golle <daniel@makrotopia.org>, 
	Zhengping Zhang <zhengping.zhang@airoha.com>
Content-Type: text/plain; charset="UTF-8"

This series does not apply cleanly to the current net-next tree.
Please rebase onto the latest net-next and resend as v27.

-- 
pw-bot: cr
