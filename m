Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.220.189.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931542;
	b=RAcGcJ96Ba3ZJwexcXydOC2Cu1QU760LUBiKoJPIC2x1QS3ixRr6lXRKBwvQs4HFPLFe
	 ZEJCgHOVGccb26nS5TYrl7t47RL9JQCAE7qbWKlKYkcqUu+JlEnZz3u8ht2U7wgmPVvEG
	 Llokyy5Rc7jzkF4Sb2qmL+Zqu0ES0uqYSZgLLUmF5Cym190Xlg7PQQAd/pqDb3x8nvuf5
	 /pWbY31CFD9yRfqw+Jm2Jy3hCIMKPt9VSoXIs8PSmOFq0dChYA8CXvqx0kNw6LGFeUFT2
	 brdZ2RnzJhQTb01RkuYc00D+WSfQuBcoWzojOBzV66Y8DY03VMXEBSWG6cxQdYsVRPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931542;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-UID:X-Rspamd-UID;
	bh=b4BV22sbDhTRIaGPKQa01ufyDl1UDJ97Qt8B0q2lXIo=;
	b=2j7WW6nQgpqsRDMgVlVmbCCWQ9jGu0h4/UX9O1WCcP5gu/Wi9OkrXisBKVnwQJIAIf70
	 syIuvUAKQSSyElS2JP6GpqbuP7deDqRiBETcIEhcyDwU1quFldiX/S/uva2IQ3TKdvl/c
	 aXqkMUmvMraawfIp5/Mju+5e9FiJ+PVXry9sA9j7fKNKbsp13BtAjUtsVRLKL8IDPG9Pk
	 ka97tfq+Ktbvfo4iYQb5Ot8lZZprExeakSG+rGptRrPPAhA965NdOHIMshuZS4tDsLsVI
	 HhWeVmSadcv/tBzg38FRTqEc1SGM6ScaAuceLb9tEt1A2whmojNQ7M5vO2RPpO6c1pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tk154.de;
	spf=pass smtp.mailfrom=tk154.de;
	dkim=pass header.d=tk154.de header.i=@tk154.de header.a=rsa-sha256 header.s=DKIM001 header.b="QygfI7/q";
	arc=none smtp.remote-ip=85.220.189.104
Received: from smtp9.goneo.de (smtp9.goneo.de [85.220.189.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981D6606A329;
	Thu, 10 Dec 2026 19:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 981D6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tk154.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tk154.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tk154.de header.i=@tk154.de header.a=rsa-sha256 header.s=DKIM001 header.b=QygfI7/q
Received: from hub2.goneo.de (hub2.goneo.de [85.220.129.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by smtp9.goneo.de (Postfix) with ESMTPS id 7D0562404A6;
	Thu, 10 Dec 2026 20:38:52 +0100 (CET)
Received: from hub2.goneo.de (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by hub2.goneo.de (Postfix) with ESMTPS id 7E191240118;
	Thu, 10 Dec 2026 20:38:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tk154.de; s=DKIM001;
	t=1796931530;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=b4BV22sbDhTRIaGPKQa01ufyDl1UDJ97Qt8B0q2lXIo=;
	b=QygfI7/qH/+fn5ietKi2fVevwaRpZ1C/+hRFVdOZOMd5rK93YUUr4b0u2k2s76SKtWsv2K
	DxLqbtt6vCvGB7zdfXPX+LkD4Cupo//Frz0DtVAKP1UX9nXb2IBT4TCbz32euA5ovsTE+5
	VeyfGNFiCaKGOzIlJ4o9PKaj2oibefluSvjo/4Vww27YMG3SoV2ex87aqmrtth0uvggoWt
	6CD9D85FtpS+RIpD6XBPvizX5RXR9fF23fnV9TTVNsBoKlQw7eeNGAQ1+9JBQKDtb5kDgh
	B6Tcgwlj9KwbOxHmVVzKwZ8utVuyDKf7NsL+5CMvUaHNuoQ6szyqi7YRVa0T7w==
Received: from CASE (unknown [195.37.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hub2.goneo.de (Postfix) with ESMTPSA id 319B5240090;
	Thu, 10 Dec 2026 20:38:49 +0100 (CET)
From: Til Kaiser <mail@tk154.de>
To: netdev@vger.kernel.org
Cc: Luo Jie <jie.luo@oss.qualcomm.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lei Wei <quic_leiwei@quicinc.com>,
	Suruchi Agarwal <quic_suruchia@quicinc.com>,
	Pavithra R <quic_pavir@quicinc.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH net-next v3 0/8] net: ethernet: qualcomm: ppe: Add IPQ5332 support
Date: Thu, 10 Dec 2026 20:38:15 +0100
Message-ID: <20261210193823.1419650-1-mail@tk154.de>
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
X-Rspamd-UID: d50392
X-Rspamd-UID: 98be37

IPQ5332 uses the same PPE architecture as IPQ9574, but has two front
panel ports, a 200 MHz PPE clock and different interconnect, buffer
and scheduler settings. This series adds support for it using the
per-SoC configuration introduced for IPQ5424.

The binding describes the four interconnect paths, the GCC IM sleep
clock in addition to the four NSSCC PPE clocks, and the 49 EDMA
interrupts. IPQ5332 uses the existing EDMA sys and apb resets. The
driver changes add the platform configuration, buffer and queue
management settings, scheduler resources and arbitration tables, and
limit debugfs counter access to the implemented entries.

The IPQ5332 NSSCC driver and provider node were posted separately [1].
They are needed at runtime for the PPE clocks, resets and the ppe and
ppe_cfg interconnect paths.

This was tested on a Ubiquiti UniFi 7 Pro XGS using the OpenWrt EDMA
driver, which is not upstream. That board only wires up PPE port 1,
so the test did not cover port 2.

Changes since v2:
- Rebase on net-next with IPQ5424 PPE support. Drop the standalone
  per-SoC refactor and reuse the existing named EDMA resets and the
  multicast queue table fix (7baaa2bed6fd).
- Restrict front panel port IDs to 1 and 2 for both DT naming forms.
- Split the documentation, platform data, BM, QM, scheduler resources
  and scheduler arbitration into separate patches.
- Exclude the unavailable GMAC/XGMAC register ranges and add the
  IPQ5332 debugfs counter limits.

Previous posting (v2):
https://lore.kernel.org/netdev/20261016152449.934312-1-mail@tk154.de/

[1] https://lore.kernel.org/r/20240829082830.56959-1-quic_varada@quicinc.com

Thanks,
Til

Til Kaiser (8):
  dt-bindings: net: qcom,ipq9574-ppe: Add IPQ5332 support
  docs: networking: Document IPQ5332 as a supported SoC
  net: ethernet: qualcomm: ppe: Add platform support for IPQ5332
  net: ethernet: qualcomm: ppe: Add IPQ5332 BM buffer configuration
  net: ethernet: qualcomm: ppe: Add IPQ5332 QM configuration
  net: ethernet: qualcomm: ppe: Add IPQ5332 scheduler resource
    configuration
  net: ethernet: qualcomm: ppe: Add IPQ5332 scheduler configuration
  net: ethernet: qualcomm: ppe: Add IPQ5332 counter debugfs support

 .../bindings/net/qcom,ipq9574-ppe.yaml        |  91 ++++++++-
 .../ethernet/qualcomm/ppe/ppe.rst             |  12 +-
 drivers/net/ethernet/qualcomm/ppe/ppe.c       |  72 ++++++-
 drivers/net/ethernet/qualcomm/ppe/ppe.h       |   2 +
 .../net/ethernet/qualcomm/ppe/ppe_config.c    | 177 ++++++++++++++++++
 drivers/net/ethernet/qualcomm/ppe/ppe_regs.h  |  46 +++--
 6 files changed, 375 insertions(+), 25 deletions(-)

base-commit: 71a58f7ebc7cdd7a9aa4de60749280058e1044a7
