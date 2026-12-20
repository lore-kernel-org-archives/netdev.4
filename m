Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797731909;
	b=FhSJjevOpT5Tyq+7HPolNQ6yEHRQHtGx2OzAx6YtEgrDeJXvhXlh0lnHimvfLQdD/EaF
	 adziSWQSzwAAefeC6ad4EBfPaFUe8AqeuMie2MRDl2nDB0kKrvtbt8sBg2EAYCVn4S62g
	 xmEz/2DgTS+goZ4QJuLNIonsfzq4VUJ7Gt6hjg/Gu2Km7T3W+c8mOHbgtKO40gAcGiZBN
	 ffXuR3QUr8gloBHYATTckNlxnMNTeFfeJ+Qitr+j4ODmM8L335zVaC32pEB1PmFKkrV41
	 /NhlDCKH8JtDOIEM+Edxjmv4AzXoUh1gUu/+G4n8Wx3PpdsLUYt3/rwLJ1sygkF4rUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M4G37f89QA8/+cCn+OpN7gHCQWtvsIkPUorapJsmymY=;
	b=sZ8Cl5Bvo/X7mLfnm3x6nmcnTlj9ZnWEznO2EhlT+5jM9X8vXkcya47FwbuTIONwKoZZ
	 6RGNuOx2G2D98Xh9zyIBWsr3NcdEh8SiCJ0lpBPH+zATRJrhIYORqHinJrxtwIGB5WXaV
	 3jAEkEZ+/D6nLL/n7HC4s61jYcCiax9mYavyHOek4TC533AARbRg9HhmDHXM2kiZSNFp+
	 wKe1jMpkxyc9PZZ+XCkHUVgvy8/++2XSjPa2EVGD/xLeGf0HKXYhf41b/9JV59qusqojI
	 f/YXKzVlzCKO71gA79JkS+9T7VJEAKPSM626QVgLzrsvt0V3leTxXkwI2peWzUDTX7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K4jsNgPv;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65505606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65505606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K4jsNgPv
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9c5e97dbfso302028a91.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797731909; x=1798336709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M4G37f89QA8/+cCn+OpN7gHCQWtvsIkPUorapJsmymY=;
        b=K4jsNgPvsOUnsQnSU/BPQXRDT4fnSKBbF0YLuOfHmtu4NxxrgCeOuI2dlMM6D/Vfo2
         /flDKFt1YDAiOF7j/KShg8C3D2gA+ml1Wr/obJaKbODhZoRTs2H9bgUvYHKAhRuo1A4t
         hXLty9ENLjl8seUAG75ImtYkVkaVZET8F4te7cXtFPQmQD7hSqJGai4ytqdxBjwVvqwH
         Iu3ghN+9lCsub/Q8C+V3Cj2JS/r7SlW/dmTMkO8artNXWuJ0WwDkjhMxWp6pLrRnXM5a
         mbs2Ai8N0lzLClHnMRCq2BggVDmajYNEzk/sfy0GjVzprQxQBgVk9ljALE76YfpTeLbN
         Pp8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797731909; x=1798336709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M4G37f89QA8/+cCn+OpN7gHCQWtvsIkPUorapJsmymY=;
        b=vP+S9+BY9bInd8+5+W/BxwXEr4LdudSqFrOUOVj/b0RGouHd3zhPcFjyB2elTJxEf6
         OSYIlkCCdxY+AbDCwy54aBfc+iskrm9lg/stLtppNrPfV7kpvObaL1EFD+b+dwdtvKO2
         3vQrKV433lhGAsBnfAuJ6gEacrtjW5/FUR/Ro7cRcChAeQmQ9LMuuo2BU3lMTRyew3En
         jphU6WHVj5ypgCDA/Isy+FKUrHXc0v/lzuZvEUzBPVIvBHESEVYyE7BDBx8DQZ5C+yUL
         KIIzwkAt5k0NiYis3GjxF/AOp6HlWbi1XytPHhBLg8psnCfc4lGgrPU2nwAZTvW7Cag0
         AGvA==
X-Forwarded-Encrypted: i=1; AL+hErHZqriQsQAxmRl7NOAdD5/fZU/M1cIdWTyZljdRcZDKL5CqerWQHTHS//NBlI4eEUoFqA9zzTk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHM08nuJO8C0Ebkqe5QqlNx+/CJ2m9LSg7zYOzd4rvTb30Fa2BR
	qWmtKtgUa1U2Xn18DH9FlWMS/G1VX4cU5WGzhahySteQRKEWi05OkPl7DIWlPDGsRw==
X-Gm-Gg: AZFdTZdA1sGsicxLaVT7vfXwtlbt96JdXXMu+8brtUjMVaRCLP13Kj67yEVjJCc7F1N
	oizgBOP73tgpiXXPOCJyP9AHfEzX0Wj388F8ms0Wx6iWBpSmOWaB3lyfRHFhtX5p/4wnfA5VNJE
	W0YgAu3negISvl6C5+jubQyYDysNMrAaH3RYzg30TNMv4yuCAlgHjQCvYwjpQTo1OOJ6XUaCN63
	r2TJ799aRgINbfDVJ6KUWxkSNCY7MzaF04tAHzfGfWGPESW8t8Pp5UyNHA8X7GM+9unMbwrCdHn
	bUoEONl1B/l9JGvJYDgjkfox4bD74g7ccrdkDzAhbmMGLBQZ59jEpYiGJKCn1CtteUURrG3lTCf
	y6QXoA13qnsdLMTv1p85GcvhChcMnDhCzlNWcARfG1m9xXExVuCDz9774ZklOTPIuEQDtp2AXKd
	5ON2GWWWhVo/cKKUTySrYW+JvyhR+yRLBRNayFU/sFcHyfnCa71TP65twSiwRzWc6HSuUiUYoQ8
	GdXcnYfh0bHrb0j66HxYAI7Dn6lFdKlkJxI4bw0UANpE2K/nWFqMh+68vcinQJZBv8lITWQLoKJ
	aUr/IqnE67ddn2Jvb3w3DEXuKVgimn1ZIbo1yJI278oC+wgEVxpueV4yTAT1h3+Ny4wRyFW4oI5
	a9LBXGy2xORzxLObV/JbAT2jbJ96pdpOXYoD3RA==
X-Received: by 2002:a17:90b:53cb:b0:3b0:a1af:e4fa with SMTP id 98e67ed59e1d1-3b9b68f789fmr2312613a91.24.1797731908710;
        Sat, 19 Dec 2026 17:58:28 -0800 (PST)
Received: from cantal.lan ([58.136.75.69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ba73c1fcsm2220260a91.3.2026.12.19.17.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:58:28 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	richardcochran@gmail.com,
	zxyan0222@gmail.com,
	muhammad.nazim.amirul.nazle.asmade@altera.com,
	rohan.g.thomas@altera.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v2 3/3] net: stmmac: xgmac: enable the timestamp interrupt for external timestamps
Date: Sun, 20 Dec 2026 08:58:22 +0700
Message-ID: <20261220015822.1754064-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179772744651.3147.18070904436086263491@kernel.org>
References: <4a155a3ff6cbffc68709c086c96db8f2e6f5993f.1797505982.git.jjc@jclark.com> <179772744651.3147.18070904436086263491@kernel.org>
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

> [Severity: Medium]
> What clears XGMAC_TSIE if the interface is closed while an external
> timestamp channel is still enabled?
[...]
> Would it make sense to clear XGMAC_TSIE in stmmac_release_ptp() or
> stmmac_ptp_unregister(), or before stmmac_free_irq()? Ideally the ACR
> channel and STMMAC_FLAG_EXT_SNAPSHOT_EN would be cleared at the same point.

Nothing clears XGMAC_TSIE, the PTP_ACR channel or
STMMAC_FLAG_EXT_SNAPSHOT_EN on close. GMAC4 has the same problem.
GMAC_INT_DEFAULT_ENABLE includes GMAC_INT_TSIE, so the timestamp
interrupt is always enabled on GMAC4. __stmmac_release() frees the IRQ
without clearing TSIE, and nothing disables the channel in PTP_ACR when
the PTP clock is unregistered. After close, GMAC4 is left with TSIE set
and the channel still enabled, as XGMAC is with this patch. The same
holds on a shared interrupt line.

This is only new for XGMAC because this patch makes external timestamps
work on XGMAC. The close path is existing code shared by both cores, so
I think it is better fixed in a separate patch.

James
