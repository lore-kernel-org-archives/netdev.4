Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460640;
	b=dKF5hf90VfbOk775NLrHHFsQZe+A2mO4EyJOmVdLmEiabHba47dMmlZHMIY5RNJLQNZX
	 ywzeNVA1+P5Y6IKxfQ7kfdqRXO+toquBS5PU+dyDE4jnWdJB994J1nQNKg9Q9ezUuNLd+
	 shL76SOfW0cYkYm+fVb6GW7AanHJSX4VJcHrpPZRTBpGZIdO1NEz7pI6dvY7ZAn5D+DUc
	 MA8yXWj1EIpNCozuNtGa6esUFh1EiuH9T9rGlEmNqU/M7V2S0+R8I0I77Am/hS5oKF1yr
	 nOadU7d4hspgb7BzQedZLYl1MColsX12rT7IbPB/CDx51E/uYggzYscS/WEqHnzwJHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vp2qRCtASODkO2wtXC/T0DEWryL3HP902aAnDRC//dU=;
	b=qmQueUVtA0W5iLUQ7Ocf3jtCEqS7Eetr8zYs2Y30EdEV0yFYB5AJZwOwy5cuhS2UAbXF
	 gcnSiyrZ3OCesq/5rqYHkdtr8x795GesTgQHSdqHuYkH4gMoPRDqauzOK0sTCPzU64vSi
	 WVGCLH3z+ZhYjIQCL3arDTv5/3QWVBQXFAoPBxbMr5gWpBOZsQ/PqNUyzT0T67tX1lJgE
	 qTyEbekhXqWXXJFrRrHw6dk87Ulwebm6YhCUjPPnLU8ajmnLAAObHOPkh+FCKb36bLCc+
	 UBYPrQdypUdiOzlLVUW6lJN28/2/EAjknASnq9S0X4kFSsOJOM/RnMkoiykU9Dpt8eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rAPtIQ31;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20691606A32F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 08:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20691606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rAPtIQ31
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f066a193bbso13450265ad.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 00:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796460639; x=1797065439; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vp2qRCtASODkO2wtXC/T0DEWryL3HP902aAnDRC//dU=;
        b=rAPtIQ31J5Y9L8yDBxX/OVNw9pIpWvvNfIbIjcEwiDXSVJp9+efKgaKof7yloui2aV
         AaWng2kHLssNwREi7dsp224r9/XmZF9reCLJyXkx3mNIVmTbIbj9WSM5yBa25MnJfpC7
         faeym9MxMUNUwNF6g9XWuuxALsNJsgCztdzWGrK9MThOKuPX0RCTCk0tPa8Xa8qL28l2
         BiBUngTGMX1NMAkkUznR9tDuv1VZi7tsVSL2ddrhYdQI8a+hDanXAwxT1JYAsOeVZ9rh
         o+d1qlYaEelOqncgi3gMJfzNMCZG1Xpfs5J5bykwFAgRpSOAs7U2dQRm37ADTQ/X1+yW
         Scag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460639; x=1797065439;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vp2qRCtASODkO2wtXC/T0DEWryL3HP902aAnDRC//dU=;
        b=qLgLM8slmbwleYWdu1wHK38jSIqYodKXE/cotp37nq1mbTNGyp9SFCKX8Ry2NnchpK
         H+Tiwo6evHwhh1mBYBISHIfUITwqs2lTkp1P+PGSDqe8inorQ9J2zprJ6CiGJwiM0IAO
         3TteEEaHMp6GYvHsm6QF3C7Nvw3dQlJuNTirsxhoWWfGBaq+GDI0ei9xAUtNAhkVUsON
         KXXiUdOz1nY9Wd5GWgLgn3AWCAr3vhHGl+82zwALd6xc3M8bkicTyb/gb60ASkmtGG/v
         suFg3/ZcQFMLHUMe+ENKzQr2JdGHIhfgC6jDyEEzQKAtNzC0w9qQtrCxXvM35XxeiZb4
         +CSQ==
X-Gm-Message-State: AB4q+uGynSs67oUuxYKXfwPp+bMsB0C2Yc6Uy6fopnxmb3DNAPKZxsSF
	qsCa/zM7uRTJFVXuHMdfVqqLK4tPH6pS5cgHcDmrjp+QP4wjDpxJLlF4Gv5rMI0dtQ==
X-Gm-Gg: AZFdTZfMkBIj437Gcr9VuNtAiME7xxe3ccsOVoePuJXzLjZzm3DT/Y/Q3M6NBDHRSvl
	LJ3AVRPsKXznGa6RUNfzPNWJrNemBgVc/WZOJqyYNd0CCA6YoZyyzSAJMssExeuMkSvgG3EyquN
	FhTcd58hVf3d9JIFAt+CLSPdSo8BSl2cU4oyvV42mOyjeNE1JZxyPTZAbJsJ9syWdt5FFg+qBh/
	Pin4sglbpmAAt3QFJJq3hncZ5B2dfj50m2ur8PNEhHz//sMgIuaM9/Klka0SdbFslSuSdnBv9l3
	oc27hBe8F2jLBHi+gv5fe3FAtSKjFh5Ki7ny4srunT5sP2uc7ylbhLGrH8/qhXsf7e3Wijc5jqH
	TsIJ33ZdX7sxJrEajRbGrpWRupgZIeQSSrROZFpyyRVGrmvuOsZBKctP7yB4jSsJyZlNJWrNp+a
	JENFn4gCl6H0WZzvwOxsBuemS/hVEp24c5wgbsNFuyAjc5WEQK/JDwbNr5y1nG62OqbwL3VWpcq
	KSHsrxQF73BO6ErguRIVZfc2i+pwIMvFfTZIDpPe45CQLdv0+twAHfo0gjbkcMrZed8RszLddfC
	UPReUfakQG35kLLSI6RX8nzMWmZy+/3BrUQu45G2qQSvuv0RbCHdjP7DSjYGsQXNjlYU6CJnAyS
	Ar9MDvSRLVj/LBSA3Osc=
X-Received: by 2002:a17:902:cf0d:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f1ba13413emr40913485ad.21.1796460639437;
        Sat, 05 Dec 2026 00:50:39 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d62bsm24884125ad.39.2026.12.05.00.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:50:38 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next v2 0/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Sat,  5 Dec 2026 15:50:30 +0700
Message-ID: <cover.1796460469.git.jjc@jclark.com>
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

Changes in v2:
- Patch 2: set the bit in a set_phy_mode() for Agilex 5 (Maxime Chevallier)
- Patch 2: note in the message that fpgaintf_en_3 was disabled during
  the test
- Link to v1: https://lore.kernel.org/netdev/cover.1796106489.git.jjc@jclark.com/

James Clark (2):
  dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
  net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from
    the FPGA

 .../bindings/net/altr,socfpga-stmmac.yaml     | 10 +++++++++
 .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 21 ++++++++++++++++++-
 2 files changed, 30 insertions(+), 1 deletion(-)


base-commit: 62ae6527877e8012d85942763a8f3e9a66839e3e
-- 
2.56.1

