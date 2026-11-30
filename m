Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027585;
	b=j4PlgNOuhammMgRttE5H5Hig3koiL0mFNeLyLjLIaeTOUMKsEgzmT1ESPFaWbzfZyp5L
	 YC4gVuF2tVDrpDT64EqhtAmYyDq5JjyZXU9uIwhsKjbfug+RLCMHK6WU5cZKOcSPyeNDC
	 +BLaVXb02jrJkPmnzDxnQZLwVGByQA3NESqsSZ6P+SQG9f8TAzQAejboAZdX0Vx7EwyRz
	 WVPYLdKMhMTKBcn6lEP/3WqXJqFzDc4LqDa2/ePm0vxUhhOX/TkHZC7e5Lf8nG1hPImdH
	 gKEPevpT+aJiICbVpIShLEnARG6ei2aS6RsiYXpkIRwO2q9/1SZamu+K/bwlpfLSLOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027585;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QB0ur04UBB10dRKVVvyvkjKn+MUhmvuO0N7IAko5NMQ=;
	b=rkuRtfqogEYd5Z/wxuDOun8gG9fZx1hmIdYjF/jMRWtMO8ZY6SC5uIDr2ZPBPnXYORJn
	 +xk08obqIxXiwN2jQSj4oeIsYkDcW+yIuyBDwS3ubN4PB0t1uEl7S2EwvRNvqLTADR/2h
	 7grjHcEABmLk2ypmBYiCtw4j618IgmKBCnpMW3WqhhEB0feQWBoEv4eVHlaVl31eM3hYR
	 BRImyCVpKCzX4Fo208yNuAvh2LoNIWbSIK981uGuWl6ldqiRyLgwnqsa9cE0u+81qFDD6
	 Gy/g7Maz+LnEJEfq0Fgo3Jmh12OufR0lLSb02L1+yTtXGTzR9lmAAJ4iD+njjssJa8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.148
Received: from out28-148.mail.aliyun.com (out28-148.mail.aliyun.com [115.124.28.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8267606A327
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 08:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8267606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1609604|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_news_journal|0.0791597-0.00714518-0.913695;FP=16460970918450089777|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=frank.sae@motor-comm.com;NM=1;PH=DS;RN=11;RT=11;SR=0;TI=SMTPD_---.kD8KfwR_1796027573;
Received: from motor-comm.com(mailfrom:frank.sae@motor-comm.com fp:SMTPD_---.kD8KfwR_1796027573 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 16:32:54 +0800
From: "Frank.sae" <frank.sae@motor-comm.com>
To: andrew@lunn.ch
Cc: hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	davem@davemloft.net,
	netdev@vger.kernel.org,
	lingyu.zou@motor-comm.com,
	xiaoyong.li@motor-comm.com,
	jie.han@motor-comm.com
Subject: [PATCH net-next v6 0/1] net: phy: motorcomm: add YT8831 2.5G PHY basic support
Date: Mon, 30 Nov 2026 08:32:52 +0000
Message-ID: <20261130083253.3367566-1-frank.sae@motor-comm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <7a511164-b5f4-4aa4-83b6-075d83098ac3@lunn.ch>
References: <7a511164-b5f4-4aa4-83b6-075d83098ac3@lunn.ch>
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

Hi Andrew,

Thanks for your review.
YT8831 uses C22 for auto-negotiation itself.
The C45 MMD space is only used to configure 2.5G capability bits, not for Clause45 autoneg.
Calling genphy_c45_config_aneg() was wrong and caused AN restart twice.
This v6 fixes that issue, we keep __genphy_config_aneg() for C22 AN, and use explicit
phy_write_mmd() to set 2.5G advertisement capability which is following `rtl822x_config_aneg` 

This is v6 adding Motorcomm YT8831 2.5G PHY basic support.

Changes since v5:
- Fix yt8831_config_aneg(): remove incorrect genphy_c45_config_aneg() call.
  YT8831 uses C22 for autoneg; C45 MMD is only used to program 2.5G capability,
  not for C45 autoneg. This avoids double autoneg restart.

Patch 1: net: phy: motorcomm: add YT8831 2.5G PHY basic support

Frank.sae (1):
  net: phy: motorcomm: add YT8831 2.5G PHY basic support

 drivers/net/phy/motorcomm.c | 385 +++++++++++++++++++++++++++++++++++-
 1 file changed, 383 insertions(+), 2 deletions(-)

-- 
2.43.0

