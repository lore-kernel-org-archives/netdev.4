Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099180;
	b=vt/lYqfPPAxiRX+GNCH7opMrsHZ5s1R2dBxBLDQDhoxK7WWaqitLqTaemgS7AHhohsfh
	 3ZpnsHi50WMzKggir0+FHKMz3VUhh16JyX/mfOEmREaLAEQtrDNHl0smnf6zrQx6GL04P
	 2ZDx0eYbLH4ALRUqhNf0jkbvT7Ug6hNL9A8ham031bqnsMi21ulkby+cBriJl81NGl0Mz
	 Xp0nQRjfy0EB8tJ5+Nt4nlx7gOXYd5SLZMVisXAk1qd9mu/PjfgDPulk+WoYvmeWyaBXx
	 kMZE1GpAwlFb07KIfN6QRCrE2zUC6yP5Gwlm3jn3Ajk7nt0OVe/VGFxNEf1Vw/PP5cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ecbLp7oIRuh7UylDs7xwRAwp2pxi18ETUMc6LH0WSnU=;
	b=VbSfJKr7BrJW/GLLrhd27Ftb/GntR14iMkY7nNglc3lqoTfylp4O9+bE6UABWcU73kti
	 fVRyc15xjCJc+lrm50d1mYDzP/feBMR3dvTXG2uxrvgAvMG78IkU6dRzMPmy+bbK2g714
	 gaeEtnWCwiYe77+IEbGOYbrKof9TQ/Zzlsoa0vgdkkkHbP76yIELAtT3neVJvV7y6tBtV
	 R1tu0E9NDwhj/mkSnt5uYHh36T17Flz9mEewWIfROT/BBJit7t27pASRB3eorGjOidEKM
	 dgh1/vstDfCMFqBkiqM4Qaru8Ye9uw2ixmGWMwRZqIxNYmmEfaAyqCbhaXy+h0ZMyww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ebNFXQm;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03669606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 18:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03669606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ebNFXQm
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e3b22e971so851315f8f.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 10:12:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099178; x=1797703978; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ecbLp7oIRuh7UylDs7xwRAwp2pxi18ETUMc6LH0WSnU=;
        b=0ebNFXQmp9sXIBNe4SqFO2d4rhxeD135DDJcTiEzJwBEoF39wSt0HsDPSDP3FEhydD
         oO4zn71SSEaJOg8oWAxD0FTjppb2SKjvx7REJtgbONgvhVpmbv1RVLrWjd5k7nDfg01S
         X4l5TD/4Ut67ThjdcyP0pNTXSfOUb+HqdvGoO6ICuoj6ejDn3lx/HwT2t/so0zF/GsV0
         xBuG7J2jkRTSxYsEfcQN4Bid+EYDdAPG9mFuHMugShJ3AMgoI/6TGwIS13/jQTv4C6Ii
         coXeHkVpbFiGWdqicLXnJcpc0MqlWaP8BX+aIMvub964/5yy23mOIO2AJeO2R97miBJH
         DepA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099178; x=1797703978;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ecbLp7oIRuh7UylDs7xwRAwp2pxi18ETUMc6LH0WSnU=;
        b=LWQPwywW8jRjfWAsXr543XJ4YuZbF9cgiXfXQfcdKsYODv5SxzSY3nNmp9ZjdIbxUl
         z/I4cQFvOiJ9JDqDS8Z7PsXYSLKQ2ol1PyMCKiMcsLKQ7MH93GTM4JAymBG0jHOdhOu6
         +tkZgxx9/06F3B/TEWJ+k0cr07q3KH4j7qG2w8mApzlZHZVde4j5TpVtp//bDZFBB5t0
         DD2JFUhbm774sTkmb9+Q8jJmlDiJ0v5+do8nRaMwEfIfLbtVu7y6B5GqX864oIov5uZc
         CsR0LIlVjpYD7N2nGjBWJ633Av3lgL37VA0DEFzygSngWYOyeWY4HBoC5A2gxYEjoWlM
         e76w==
X-Forwarded-Encrypted: i=1; AL+hErGuQ2r60cLgRzOJuUuJ4Lhfc+MmVWHuztsfIBHeeq19dcvwePf00Zn0J6kt4pT1XRvBi24oIkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE65rxjWMAChOp8UQHBTLTJtXnxWEBC+qW5IaUUFAnOTtQuYOuI
	HOdAp9fLGMGdWtw73zYdPS6T23BFbU90cyb4Q1O4QdHmTLbcbm4JJAbyheF6ae5G
X-Gm-Gg: AZFdTZeqVI0DXDUybt5grTZedDbIkZQTyEaXCPVM3fZ0k6xY1mv3f3DcI4U5QKRSaKa
	KURQOfRS3eMslmkffdjVJr2yKhG491aCGXOOmqnX2uyrqYtdGXQapfiZn9I0shQD48NnyQXX2q/
	0Az+RkU5uSwpbu78Xsh4vzYDu+6JPg8/IsFTHKyKArvfCNjj3DTBzYZfx/leKVEAnByjMTjTsWi
	Eu+qB8GRq3JPhfNT1Hbv/Le/7fU0Yia8+255wrXN1BIK+TC5jlQu8zAECzj9+yLg4gTpLaTHhkq
	yyOpEg5YABh09r+VLhiooxqQAfaLDtfIGYAI/3lk7sgAIqWFeUBlyX8wQXb97UX8QRZ+4FW/eEq
	mF816KjV3mm50ElZ8IqBs0ocZ2JU1wl1qr3P19Zqn3iSmOmfOFy3N28y4ANlA7SCYbFLFC+qMX/
	+I20fz7g9aVTVeZegjlZA5tOg2rE8A/OW+asGgmVL7VWLlujeCYdCRnXYJh41h37IbuhbASJYxU
	YQs0Zif2VUDV9yghPo0bjsErdQKHIpaemfrQ7DNTTbyDNYB18Ib4TLVGYO8eW9zXaHpMNjH0GrU
	jPtOf5loGaOInN8AXr+gzg0Eq0JpHRQEJKNzMOEpHvrWzcdJ/PrUsqVQ0E07xykJpTEIOZkemAJ
	Hkd5jVrGjcXqZVQ9MF54y07r4m0vnrhf5/hISuGknzjBpxPfOKWY5IjQC
X-Received: by 2002:a05:6000:240a:b0:495:5c83:51b9 with SMTP id ffacd0b85a97d-4e4e884af18mr4246455f8f.50.1797099178164;
        Sat, 12 Dec 2026 10:12:58 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e341e7a178sm13921394f8f.22.2026.12.12.10.12.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:12:57 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH net 0/2] net: phylink: minor fixup to PCS handling
Date: Sat, 12 Dec 2026 19:12:37 +0100
Message-ID: <20261212181250.1371335-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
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

This micro series try to fix some very corner case with PCS handling
on stop and replay scenario.

They were reported by sashiko while working on the PCS series
and confirmed by code analysis. Very hard that these happens
but they are cleanup worth to fix.

This merge net: phylink: prevent PCS polling from restarting during stop
and the old net: phylink: do not request link replay when stopped
now renamed to a single series as the link fixup that prevent a UAF on
SFP context is also related.

Both changes can be backported separately but it's really to make
sashiko aware that the UAF fix is already handled by a different patch.

---

Changes from the first patch:
Changes v2:
- Add second flush to address race condition with concurrent
  phylink_pcs_disable() or a subsequent phylink_start()

Second patch was net: phylink: do not request link replay when stopped

Christian Marangi (2):
  net: phylink: prevent PCS polling from restarting during stop
  net: phylink: honor the disable state during link replay

 drivers/net/phy/phylink.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

-- 
2.55.0

