Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663707;
	b=e+ENYEHWLtSjW1n2LYKw5L/xOZAcH7N45pKmItNODAG5A/t2hzFkn98dzheIFcDJThFL
	 jvU5XOWa2CZgomn+k+HJjc9xNxmlfxLI6rsdRhM1FXoO3X6JdfNliTmiUcaBR934chFng
	 wV6NbjF/Mvfvlafk+INpeonheyoj4ROx39lCtkoSTYqNAQ1o1gR2NBKOMlcE0yAC+spV9
	 Gq+fcrbetg6UjfDczTztJGwr/u/cr7n2UJM6LGbGQQh6s72kaCsHXk9dZcP6yWbiKMjWf
	 /LFLCo2Z63fN3uJCkwBs06nBpxjaWkQdJKFJGBkfUuZ6SzUyEsV3hSQ0SzlGn6r3rIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MVnOLOM9MtrCclYXogFhVdOfBP8wny5LpEKBIcxhWUo=;
	b=EstkoYQjNeOqhAxclD/9Oa8H1RmflRZKBgCwRHsHFgbjsvu2f3RmHyebUDDqA2bhBbjU
	 Dmyrtenl3Ke6Qh6w5hPPJNhIdjgUL1zsHWmetiLD6UXTyWK3EdZAL2BSqDJ3DL+2i9O0P
	 G4gGtFqDjwQHoogtovoU39RVdcgKUD/KoKVZ6oeSYELhJ5QPBRQ/jLPrixxPGF6uwL41J
	 1henJPLWLh1t8v8BzBPwvzUafAtACC1AxGqipFT/ZzBnVCxzD8Qe17dOu9hU4h7XuH+87
	 SsomBkiDlFOCVjF1d6xi0MI+TvAmHLaoGS9Z92pAS5Ow57ruUjgkqQY7tuIqZ5m0fcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Hlw7CotA;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 279BD606A336
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 279BD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Hlw7CotA
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso15551805ad.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:01:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663706; x=1798268506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MVnOLOM9MtrCclYXogFhVdOfBP8wny5LpEKBIcxhWUo=;
        b=Hlw7CotAVZgvW07PjWsaCVrvdnYx1JrMckNthXxgHcmwQVfzimT0CJBDm1TON7SSTQ
         gCzDZQF4Z4O+iUIBXYP/k3rU4lhBW88niMOy4imU5FYtbZJvjgMCgyDnc546jjtr7wEj
         HWFfkERg+FEikljYVTT1l6mHp3TcU3TGTDR7q/Ul2CiZ1TuX7xaBxibsDZkwO05e4NoF
         D7BrYfGa6wtFnYR6EY46tVNTpE9wHR+7JBA3csmagz1QKV8K49CifBJA56+6Yvku1MIu
         +iF7aaW2lelh7nIkEENKVyILd1Lc4zHYpHjsheNOBaiF71oVtxuqziWw1weXREueuR18
         GAIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663706; x=1798268506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MVnOLOM9MtrCclYXogFhVdOfBP8wny5LpEKBIcxhWUo=;
        b=HLuavXyLs+k6iWaZStnLo/Uy/MdNcmKxH4naRVn2jnY9OnmNXaqQYVHMIW8DGjwOdD
         K4zPG1rWUJJFOGLKlNCkaybTsDpZVdUrCQuLZMG8eI/nc9sXFpoovyfn9PApbTs/XIO4
         XToBznqq9zJaPkpm7fF+y37kKzhJZSr15wWa25sy7mssgXDc2/3DqX08jz70kC4CqYYg
         SnBWXf1tgU7fGxJazXLpLl1zAPAnzavT6+oCf+yOFvW24LzB+BrqVRqLuCAusE43V9Lb
         vVk0fNfjZomMad8UxUSNYvzyx4eV+WWyIJ5HcjNNqjOS76EqxJ9Jg1Zqu26BkwjOqqbN
         TuGg==
X-Forwarded-Encrypted: i=1; AL+hErHXt9/E7H+4FaBISmALPDuZLeoe8/G/+4+FXW31Jyv5p5u3lu1CrRdiiPFxd6mG6nwUY5QQOJo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHubOS+4pFvsxNtA5TxZ0lm9LZ7TsC1fdG5Fcv/Oc27IAdnIzJs
	4bHC9AMEuKkVpz5lCKXu3Is9fd+ntkXDStwQnA+QZqnogo2g9x2qzvr4QFms5IftnfM=
X-Gm-Gg: AZFdTZcWUccHSMu1ZlRc3H0JxFLGB4hYZaveC1KUaTHuVKwOaRvz9A7bhVi8wKJn1J5
	UAxk55QyVMi6p+GLDbUWwGU+tX5wwIRQSR0Ir/4ISL2dKAe6w2ms4xp7fNGUY38y0hhdE3NRWUC
	zpfnqQDDqBZmoUMJQLZE7jnu/GgrMrg1E99jzgj11JyKjqJ01LPDEMe4jniPUXDbVExbOfKbov1
	jjwuPFvHx8Wk3ODKErCqlOIt0etePKk5W7dxmD+yIj16q/g6jplpZLGNyW/sTJUnjm+Ou3EQ5pL
	Xll2H9aUwDOu27ufpVTt4ccUXl1wHBjMoyiLRaZzr1wZrrVv50TXUCouGGPV4oj4HzCB2L6l+/x
	b3LIdCLJUuDCv7nfW5p8q44qH/rBam9oDzYah0DEM5iAXj1nKxTTh5kYF2xVwelJ5hT0cNHpBx1
	Qv7nKi1ZjdImOqD55yFz7NIpRzj9Bg13tz1ljO++OyyQUZOmd0xVF6CZTHRYW+PwE9L8hzgxBt3
	7GECEmE5rW8vf8Xz/uYj2zukUv64XBtA/xpNBk2e+nBdBlQNRCwVd0wEjWNTmdYKui+7X+z7ngr
	dFGagO0FfGuSECpBJS4N2hdhR6uUoczXAXsX+2XZy8vPqjSGVox5pNHSxdQfzXPcLHB39MnXgw2
	9Pj2rliVuccijTp0D0CzoaQDMkmy/ykSFw50=
X-Received: by 2002:a17:903:32c6:b0:2f0:2e6d:f301 with SMTP id d9443c01a7336-2f590d938d6mr6750995ad.12.1797663706468;
        Fri, 18 Dec 2026 23:01:46 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ffc07sm5634155ad.38.2026.12.18.23.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:46 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 11/13] net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
Date: Sat, 19 Dec 2026 07:01:45 +0000
Message-ID: <20261219070145.2228505-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <8425e305-fbce-405f-98ee-9e3b1d1e3f76@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com> <20261218085656.3904602-12-william@wkennington.com> <8425e305-fbce-405f-98ee-9e3b1d1e3f76@lunn.ch>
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

On Fri, Dec 18, 2026 at 02:20:33PM +0100, Andrew Lunn wrote:
> > +	phy_support_asym_pause(phydev);
>
> I cannot say i understand what is going on here, but it seems odd you
> set .pause = 1, .asym_pause = 0, But then say
> phy_support_asym_pause().  Does the fake negotiation used by
> fixed-link result in symmetric pause being passed to adjust link? Can
> async pause be configured by ethtool --pause?

Using phy_support_asym_pause() there was a mismatch with .pause = 1,
.asym_pause = 0. I switched it to phy_support_sym_pause(phydev) for v2.

To answer both questions directly:
- Yes, fixed-link fake autoneg resolves symmetric pause and passes it
  to ftgmac100_adjust_link(). swphy_read_reg() maps
  fixed_phy_status.pause to LPA_PAUSE_CAP and .asym_pause to
  LPA_PAUSE_ASYM in MII_LPA. With .pause = 1, .asym_pause = 0, and
  phy_support_sym_pause(phydev), fake autoneg advertises Pause and sees
  LPA_PAUSE_CAP, so phy_resolve_aneg_pause() sets phydev->pause = 1 and
  phydev->asym_pause = 0. That matches ftgmac100_probe()'s defaults
  (priv->tx_pause = true, priv->rx_pause = true, priv->aneg_pause =
  true) and avoids the spurious full MAC/SCU reset during NC-SI bringup.
- Yes, asymmetric pause can still be configured via
  "ethtool -A <dev> autoneg off rx <on|off> tx <on|off>", because
  ftgmac100_set_pauseparam() writes priv->rx_pause (FTGMAC100_FCR_FC_EN)
  and priv->tx_pause (FTGMAC100_FCR_FCTHR_EN) directly in FCR when
  autoneg is off.

I also updated the v2 commit message to document both the swphy
resolution and the ethtool -A behavior.

Thanks,
William
