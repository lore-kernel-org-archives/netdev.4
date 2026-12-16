Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403050;
	b=oDxRLlfues3X0ikgYfMg+zBNyS6uDyQmb9OXbV+AHWaib0f2/BO5QM3E7HuKif3/uk7q
	 Wjz3cAXqDsqVEbplXWuyCLjGt1De/CrFcJ/A8Rr2G0BOcgKPRfdHfg/AerIViDODyblYK
	 IkuHUJV5ABJLhhr1jPvNqinVd8oYsmCrhsl4O+cGgz9CwKtsKgHh7mwvjrQgG8abV7R5i
	 0oS/aeUGbaijiH1VIBoQfk+R8ZJIvmKsxMhp4Hf7Su8Zi8oFtKO9vAcXES9bg5WYUUcLF
	 lAxu9Kh84OOauliZWuUsDuT4/jiQVlfxWf2PeAJAU1DUJq6tY1stxHkuj7Z/C5Hsw/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H4mXCR/5lpHEPHZuCvvDeGU6ZMJZqYzldukf976XeKw=;
	b=tBeo9EkzeP218eRjRrAg8uC5Gnq5d+1S3L9xllejnFkHRdYEQyk8qRUuDTQw+fqr4cYo
	 MOG4de63jWNj60nTU3L20MM+2ABrGqOKbhjcTZlzDSuf6ipWZtCNtR14rBDrEZrg3oVNU
	 agoDN3Ry7dVIOTHfI36FnxckdZPOmI2JgNg7o+jEGb8B9a8OlcszCq/CCpX3PGie8k8F8
	 75vkyVOBoWBDQ1tPtBBcfWKZku5S0PoJYkWWnyswM8KIyg3jdrWeUrCh4JdhokM3Dy6mf
	 rEvT7mkQY5LJMG625z0E+X1Dx+Fn+EIyIax7YAj097SSapSoI79OdYn00rYxHa22qNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2rJ+FL4;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8349606A327
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8349606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2rJ+FL4
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1009415f8f.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403048; x=1798007848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H4mXCR/5lpHEPHZuCvvDeGU6ZMJZqYzldukf976XeKw=;
        b=d2rJ+FL4dFGm9aVSamCdCtGvfPrBz9fbvJ5QRouDRKtpN8AQDkXqrVQasJWMZfLf5H
         aRL+KnYHaO8fte3YNimfUiPLx2LoltpcbG66XqAG5K2uA+LNoMyU4aUposihINkZggmc
         nOqpzUcRux7M7oiVXOIJDmtKnvZ2+zkdBl0NVxIYstSakARQpaGlZXvL7d6xYkcTarlZ
         29GIfvUeJXBJiMT8fr28TBRP4sYAYoqJduAAU0vtancO0uutssGy7im/ZFZsIFw/sSiB
         DordAOafLMBXGECIWL6nxcScX1duyLXEKeBBOFeo6S1R215qyjjZSDmaJVNARO68AJgp
         tWGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403048; x=1798007848;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=H4mXCR/5lpHEPHZuCvvDeGU6ZMJZqYzldukf976XeKw=;
        b=GdaRxpMsvd3w+rntegjg61nDmxdrM/rFSrZfKEJBUNs9EB2XADx5RijitYjqBZ4bvn
         7H1+YY6n7GbRV+dRR2VTLJWgJyR87CxIC9S0NfUfns3UOHV7V7/ikzfdUHqI7rxvThW/
         b6SlJWo/IYpkDzqMG2rkIU3QNCFmDurDBbc1vD2sjuNUEHIAzEIkSUs3D6zNHvOtJoY/
         CGOSf4Jmib6+TYoL2wj1x6tM9lT1/tO8Jf1ctqpx6lfL6F0+XJxiPhp+9T1P66JsAkgt
         3SY/ViUA/HNoBIgCykXSNtwuRWAFS3nezCzqZl3qdw/Yntn29NUBWn2ZleXLuE2LtaIa
         D8lQ==
X-Forwarded-Encrypted: i=1; AL+hErGhTznC+L+4wNqGdmJimEjFHLZHOWyKRWPFVIRmFJB+nc2YPVmg1Zg8PwXY5n7NU3X9cCJw0w4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiS6fJnEP1QH4NuOTKxAEYsk+EsgHT2pJ3bBs5iwl6/W4kK8ne
	7TnpjQN8luEUcsyI53HZ8Rfj0p5KmDeTB+LQ/hdhB3+YXY19BdImA4Jr
X-Gm-Gg: AZFdTZcbzgiUSe6h44+QZm20bvGsTDHgwJm8mzGyJW2JVCTxkJTL2AL33KyMAEsiTDq
	ewe2dlMu8c2zS7SI91wol9xTenQiQ3EPHd05X/JYE7SI6GDRdGphoQkMwkdVdWMUesvep5cG0ok
	ugYp3Pw5gDdWGwY+84niEj+CcoZYb9mmLJ9s5W5D2eNlI2SA0bBRRBMrwG9jQAhC8hQ7Rn1H3Jw
	ZeJim4FF1F2yUaAuJd+UtMFB2g6KD2ZBwmLPKveSAEY4mMjF5wK8xoA8crnd+80MQL8M19GsYpt
	GiSTB3paxzj+TVgrm0jTdzZ+XSiC2vlVjOCdZwQ6oxBGD8RzenA2d5ssQPoJ/ejaiNgUMdEMkST
	AlZ6B22rjhh4DHaOCCfznom564Sd/lFteU+OKxe33zPGuocpQPSrVrKmV9ipDD8E566d/9B24+g
	8xE6NaNjl96xNeaIrxwMz9jX8er6ensq5gNZONbbbwcj9SqOck1n103cyEq2oTfRLHfyQYMaBTX
	45ddUW71sgvA7kn8n5Wsgoef66eFC0vbbxA5qdxVwskoWZwp9FdduKmM20nteezv4vSXXzo5V1b
	/2GBcb3oGgfCd/XqW6LsZacWajgS4g8/55tOHgn03IkARPMgF7fBO0+tq3uaV425oxP7gUCHFTl
	uHL02JgUWCmuklg9r8lFl9MSNLw4RbPHn9jK3Lymzok3+UTu9nAlJwhE=
X-Received: by 2002:a05:600c:a47:b0:4bc:13e7:f9f with SMTP id 5b1f17b1804b1-4bd936cc78bmr22603215e9.23.1797403048164;
        Tue, 15 Dec 2026 22:37:28 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm135870945e9.8.2026.12.15.22.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:37:26 -0800 (PST)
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
	Christian Marangi <ansuelsmth@gmail.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v2 0/2] net: airoha: npu: add OPP table
Date: Wed, 16 Dec 2026 07:37:10 +0100
Message-ID: <20261216063717.1771359-1-ansuelsmth@gmail.com>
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

Changes v2:
- Out of RFC
- Add documentation patch
- Make clk optional
- Drop redundant dev_set_priv

Christian Marangi (2):
  dt-bindings: net: airoha: npu: add clock and OPP property
  net: airoha: npu: attach passive devfreq scaling

 .../bindings/net/airoha,en7581-npu.yaml       |  5 ++
 drivers/net/ethernet/airoha/airoha_npu.c      | 60 ++++++++++++++++++-
 include/linux/soc/airoha/airoha_offload.h     |  3 +
 3 files changed, 67 insertions(+), 1 deletion(-)

-- 
2.55.0

