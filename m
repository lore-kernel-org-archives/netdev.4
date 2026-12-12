Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035352;
	b=kN97Ix5zfZoUzOFnSC8sEkEUSxNecCuUImofgHjPbCfNDRtzKmETS5yXYTUvBrs5J0Mr
	 kUC8BZzjnOE7kNjZUp9bYsRpv5z2ZDV+pk8vnPnJ+HRVOBq8J7XkNIfECCNQwXcGl0ifP
	 82FOPuvJTwoWj09L13msfUDEX6uwCFokHZ0GVTSJJX9QMwx8DqqubXIDQPO/NijdXuc/7
	 pqmHNDzAEyW/nU6Jxkpv/l2cwTux9YhOmiASxdQdzjctO6aFyx8b9GQ2ZQq4wfoclzuN9
	 vCh0Wt0N3vCDFusfYVXeCk/TgszMW+3FJX+YNcHnq8TeCW27s5Bh+mHp0w+kRbSiuYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hwg0UC9EdMHk3+KD2vchG4gi4nfg5+Yvj8OA6K0iiK8=;
	b=HtorEj8+4sWnl54DQNKbPj5C2q9jRdRnbP+8/48MhT3YqV7HcHr1c+fQ+zk4WihHvxef
	 6z5lshifcSYvNWmxdMbar+Lg7x8+hqJArhk5SKHI7r/pm6tcrQShhts0q4Z4JYR0Dgcv0
	 z31MyWW+aUcBUUPgoot55z+sgvVrH/UhVzquEjupmO4UyttToXlRQlE6ufH1Oh+9YgfJv
	 /QFacKU+C9v09760vd+HPoP0Dh6kuykvVO5I1QH7F6lnHrPunBogNWoUlk8a4dpuNKLoz
	 i2Y0QyIloLUjxjjKG/4y0nOt0SCwv/eNT8wHNMNLUI4uhZFLJuGYureYu9v2sqXo3yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UcEAEjz4;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DA7606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 00:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7DA7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UcEAEjz4
Received: by mail-pj2-f1.google.com with SMTP id d9443c01a7336-2f1a3901066so5670795ad.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797035351; x=1797640151; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hwg0UC9EdMHk3+KD2vchG4gi4nfg5+Yvj8OA6K0iiK8=;
        b=UcEAEjz43kT2VDVbMfLykjE0+C3MwwEpPGXpeMFSsq1RwRUBFcBg6qe4XbIuMyNQ6x
         VShvgpjgt7xVCm8MoOH02lPk5Or7GCgj29zdHKFfTAyEF+DGoMiuTD7jNp6HCxhOADSr
         +0MOhNQF03qVFWRotO8dQqkn9Nje7fp20im2WrmzitEDo3dPXbYe6cftKS3B9p2dYebG
         waigZFfsVo9Xe14RTo2Nc0djkmVNjkri8CuToKfN6ypcaVaMaH6FzQSzSeip2NGNWyCM
         NNUFNqiq2dG/FQI2f1YMO/I3mypEnvIT/jFfNLYdLhAR7wviDpObh1DiAmNttSP2dCqw
         EHWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797035351; x=1797640151;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hwg0UC9EdMHk3+KD2vchG4gi4nfg5+Yvj8OA6K0iiK8=;
        b=D2nxZ4sKxaZrDASeA5GhWgP1EzA2XY6dqGaJIX2XWaIQixRiu95b6igvmwpjJxPng5
         f0MLjdfQTzVks9/ylOUEgYVLmm+hNhWcAQ5h7LOPAh57KdjOWVxLYPw0wIo9wznl81ca
         dM5q8ZT7rJmBx3uCBxrjJAMvn0m8e0mkyA56glIEBJF4QCqZFoNquGiXvT0KSN+JRQg0
         ztjcuZg9E47e2pgy2G4rVnR9pcj5lULGh/5cWRW5zSEfkGvEth+2gtELBR8nPr4Wf0sb
         pshQ1+d6meI/jvolf52lDmpY7w1/VVwaXqAXuSD7UqbJq9kdgeXwvaoJ/Pa3e3deCf+d
         sHfA==
X-Gm-Message-State: AB4q+uGlni218OycL0q0olv8AUFvhu2ZZnR6chwuhJJhi/fnaHBMly2U
	+zuFjjFKZsB1v+LKVhhI/2wKtyze1IlR+J6zRD9jCKRH1p84iNG36FPKwY7g7uwbrw==
X-Gm-Gg: AZFdTZcQ8ycVgjaEVWOp+6I4Eqrcjg/RL9UP7qJ8q0uF3pAArYRNXEevFFKuUidpnHu
	KvzHtaqAdX0OdACu2GqwRQiM+9MIRo0EJITy1xfHO1SKwSQAXOCzq47yW19ka6gZt1GjTML36rh
	ZwWVPzcTvy4hcqpBSL2zppHyTduPSXTSJFjidtpBi3R+WGInLxe3KCB/hT6WThh5nPLGysFKcVu
	X2Siu7YEI0XMAQi1fgAM4rcLVvq/DTqY/ZNEkCECb9LesHEp65vOAoK7zSZk+KJUkJU61904MOo
	Ir9amVgqrADyYPplM7PaOvcDdg9eZZWlY8CTRPm+q8vunmgAkxobCqGQ4ls4MC99QQW4qG6ZVs9
	BMtH8aOxmkGLQsBC0dhbQcQI40FEGyRBccsrE69jKk9FRJilnDkSSvNH++BCfnc0KDenEXPDcUw
	V5xcJYYDnfExQajOklmwzAUTRYlTf2NgUbTxYMvmGDt67uLPmlGaSbsnNSyGNly9pqvgHoX7/5X
	3KBouWtuoh8rJbeRW+siRmj9rXfEbKK7IjL5ZVqYHC0O5JSP/FnSFYp0/JX4Q2bJwpGKHMaFskt
	o8SizFJiEHTkvNMKJETfCvfwoR4x2Mq0tABsE8CrJrDkBF/UMxBoLRBu9VU6BxocpH8pXkUeqCv
	9fmUGFfGJ3zAskQN++KA=
X-Received: by 2002:a17:902:d2c2:b0:2ef:d9b8:463 with SMTP id d9443c01a7336-2f47ba0535dmr45879275ad.35.1797035350876;
        Fri, 11 Dec 2026 16:29:10 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm28102965ad.31.2026.12.11.16.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:29:09 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
Subject: [PATCH net-next v3 0/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Sat, 12 Dec 2026 07:29:02 +0700
Message-ID: <cover.1797033254.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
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

On Agilex 5, an external timestamp trigger driven by the FPGA design
never reaches the EMAC. The EMAC's trigger input takes its signal from
an HPS pin unless a bit in the System Manager selects the FPGA fabric.
Nothing in the kernel sets that bit.

Patch 1 adds a boolean device tree property for an EMAC whose trigger
is driven by the FPGA design. Patch 2 makes dwmac-socfpga set the bit
from it.

Tested on a Terasic DE25-Nano, where the trigger can only come from the
FPGA. External timestamp events on XGMAC cores also need a separate
series, which will follow.

I used an LLM coding assistant to help prepare these patches.

Changes in v3:
- Rebased onto the Agilex 5 TSN GMAC support (Willem de Bruijn)
- Patch 2: set the bit for the Agilex 5 TSN GMAC too
- Link to v2: https://lore.kernel.org/netdev/cover.1796460469.git.jjc@jclark.com/

Changes in v2:
- Patch 2: set the bit in a set_phy_mode() for Agilex 5 (Maxime Chevallier)
- Patch 2: note in the message that fpgaintf_en_3 was disabled during
  the test
- Link to v1: https://lore.kernel.org/netdev/cover.1796106489.git.jjc@jclark.com/

James Clark (2):
  dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
  net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from
    the FPGA

 .../bindings/net/altr,socfpga-stmmac.yaml     | 10 ++++++++
 .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 23 +++++++++++++++++--
 2 files changed, 31 insertions(+), 2 deletions(-)


base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.56.1

