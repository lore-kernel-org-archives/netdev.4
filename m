Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953845;
	b=WBoaH3UNSPzG3uOChciR9eLnH1+e4qsAC1GfQxhg9hgJ8cwnIRkR0I/1eLPNWVWv7CCC
	 aBdWxblsH3Qm1k3gw28H1gyct6H70nJsfgb6QrJK7FP3CKBa5uZTo7bfLcxEzNYMb8FLx
	 QCv27p3P/Z/wIXLYZGJ/PHSQ4Jjbf8kLtLYTINLcQwAED7PcvwmO/ltlTgilRVnKXsCsy
	 03iRy8PH+tpQ8hF1I32ICJMz26IGG/z65xvgxfvtNxGi8tb9wVLkoCSY/KcYyI1PP+UiX
	 VO8L4ed9vowzIUHpEClc4UCcyjhFX80iiWYIyg56u4GgmZbGk0kk2O6bsbTrC49iUZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rf83CKuPBpVtSTjkgr/ye9hGpVoOEJjeEUj2itkioTU=;
	b=Dt6XRkc9jrzKYdPKo4rtpIlsA1uPA/JgTH5Glmr3ypFsJNEfzaBwQXWoBwb9Bzh+c3PU
	 F58k1Lxo+GSZuxkddNAJe4Kf2J1Gnj9/y9CyB5YEu5ektUm7BNq28QEF20k6wtzDWzytp
	 /8Wvo62+KmBNu1Oh+lCLXdFYNfILnP88GzheeC2KKx6UMonOQvoV/FNxE/WkNyb+U01IR
	 qOm1Ro40x/g3iKsBdWpPf5GKQWMKEOPClJUgXqEWDqHl2OAOMqLGCFJnN/pn1Mf2sT1CD
	 B55QY0Ji9aghgRHXqrgCEXBHJZIuyIcnwMYdN1f/wQ9xeCwIy2IG2CIt0tGQUS/dfJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+I4AAFh;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04436606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 15:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04436606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+I4AAFh
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so6910585e9.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 07:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953843; x=1798558643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rf83CKuPBpVtSTjkgr/ye9hGpVoOEJjeEUj2itkioTU=;
        b=J+I4AAFhyARe1PlaIkb3332WcOPaL/riZ2SpC4dXMSsH4YmKBdDnred3FYhyu6m3BI
         5uce1iPtjzOLfg4ODWrR1vsNMJuwzvcKdpzQ70+sGa1aCom5D2n5fSeKZPNX05VzSdUA
         ayIoIIqhuu2rkUz75GUUTNFWfO5SCXQpgS1owdfFqOa+KxIgp+0rvcxkDraB3WlRY+9S
         IdZhXFhhhx0q4zJ3HVSsvC6D0iEZrfriMbfzNvPMddThcmcx3WmRkY8jHB9YKOJ7bXrQ
         eWWr0vj5YlB+5PuskxdkOrngkTTYaWbFPM4QvtZuxCvajZ0NMZ8TYsChsV2dFCyhe1QE
         cDLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953843; x=1798558643;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rf83CKuPBpVtSTjkgr/ye9hGpVoOEJjeEUj2itkioTU=;
        b=U/33/+HupZWmd7ihIY2zOlTEXqyIc3ex3CYWnKHbLT/ZRy8C0BDjeeNtlXwG+wfLkc
         JY4dyyu0bY3pw7z/iLFn9xzk7u6kkoUL9zOOYzbusJl7vFVzaAkFjZvXaFY08sG1RI4s
         HDaa1FKIehqWiFQbrEjSlK0cY87CgOVFyWI/bReBy4gJ6GE6sVm33inMo3YSGQbciEWB
         X0G8IEIPkyJR+CbFpksAkZxB+foG+J+4oBozwsHzruLi7C77ULeXdF9wetDXkm4vb7hK
         UCvWDUvgdMajoEktRwGS4NHzQnBMsH59vWKtXMBV3hqicP4KQ5f07acM+OPR+EmY5RI8
         6gOA==
X-Forwarded-Encrypted: i=1; AL+hErG5IQGRVqEBOw8JjlHFy5KWW08pVQ1XEbe1EAxhU8udzH3ESc5VoQvcI80DS2i2+EoWgc4YYjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3JqrtvvOzaROdhBd5lKqcA5JegrkBFLvhcZt5TzyK24lmXhh0
	idFTpJHUh0PY1P41j3ZcnoEnkMbWSrPAODaNeMnhFywOCeJ5kOyQc1KNEhTtV9zq
X-Gm-Gg: AZFdTZeQq+FsXRIiC7y7eAo0Td1DwmEcN1h2MX7Z2NHwNLZofINXH/U4/B2aCNTYu8d
	2eu0ElFrHASAw3/nKhB7bqlIHvyD3Y2uaBhp82nSjhZD9IvyBi2MB0Rk9vycqj8dUdkb1hXEKLm
	ZH3EAiZMFjo9mWXazERRSWQeAJRhyoTmKOp2hF99BUPYXni1/kbooPgt7whfhdfvfbNz25Oq35c
	m4KDxOsAuDuUY797kKXvhVoXXD4b5yZAAE288OBw5F43gX2lB7jkfbywiNUPtyOOBXPB/hNfElJ
	1CS6PFIR2Sky+toLgxxpuMakDIZqOwbzkEt7bswCRNW3sAEeBW/gLdJ1q3Fx/S5sAFpXJY8gHb9
	MJxKmf716g0n9LdNMQrtS583KzUskwx+JqRmEAdZVUxr0NWKGrYgiEWwGPDtQhWCDQjTbHzT8+E
	6hZrdxr3u6QeW6jwuYXc7P2lTwJTbbngR2AZ4OvENY8SSnyaJ8TD22fwL2GBjHVL2jBhZ5FTVhc
	WHWxmlhdu9gUdvZhi30MNJ7J4VwDlOwjDQdNrhh4xdgp9YLBG1+uQJjaAk7Emv73oZ9QLb8uy6C
	dTY4Z/kFlAV+2Oyn7Jrcukxb84RVVMXlZtU/OCVW/aZAgXn4AXU9kVKMR0qJ51pBc7M3c6BGX8j
	HBpYujZ0OLaVOWCk3dOXIbgiZNahJItKoDuTF657KdQrM5XNOYn6keGDqbE4/9RINdA==
X-Received: by 2002:a05:600c:4e08:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdcf8bffbfmr44738985e9.31.1797953842965;
        Tue, 22 Dec 2026 07:37:22 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (ip157-104-231-195.pool-bba.aruba.it. [195.231.104.157])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm251430705e9.9.2026.12.22.07.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:37:22 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH net-next v3 0/2] net: airoha: npu: add OPP table
Date: Tue, 22 Dec 2026 16:37:07 +0100
Message-ID: <20261222153711.369425-1-ansuelsmth@gmail.com>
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

The NPU can scale to different operating state from idle to normal to
turbo. Attach a passive devfreq that will scale the NPU frequency with the
CPU with the use of OPP table and opp-required properties.

Changes v3:
- Add dependency for clock and operating-point
- Address problem from sashiko
- Better handle probe order
- Make devfreq optional to support old implementation

Changes v2:
- Out of RFC
- Add documentation patch
- Make clk optional
- Drop redundant dev_set_priv

Christian Marangi (2):
  dt-bindings: net: airoha: npu: add clock and OPP property
  net: airoha: npu: attach passive devfreq scaling

 .../bindings/net/airoha,en7581-npu.yaml       |  30 +++++
 drivers/net/ethernet/airoha/airoha_npu.c      | 116 ++++++++++++++++++
 2 files changed, 146 insertions(+)

-- 
2.55.0

