Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744431;
	b=YSM12IJTz3o7E3uRZUQNhi3MkjLg5jBfSBqheey9IkUAYPx0t44K9rGaffjDq7dIjxnI
	 MR4SLjtwyDm7x3H6j3adzwPaMRWqgN5MGzDAUykVwd+pIaj1XODOgPnIWP8mdDWr+VUiW
	 AYg70Xo4aZ/0ew2WwnP8kN3XJiRCPF0QG6+Dgx1Ygkb8/3JxYypm+DiUbBwtE5FAahb22
	 eWgSP1/IeX3yMV5KCMaQ2dlJ7as7n27/ly1G22hAsYI+DrVVBq0sQT2RgJSYwlxNPka8g
	 gns3iyjc1EBOq+FMn7AJ6wvTNyV45H0bTffi4MoO4QepqM7mT+s0dJdWhJzsMKsgeqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744431;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=uavqGNXFtNPovwXE4yClSzsCs4z8oBYWkv1pTHUkgD4=;
	b=0V5p2I6U5jAgM9gYBq3wCp+ig3Eve5SZMIS6Sz9oQWynlQIZCcOE7DdMheSTZS8YCMW7
	 PNM79iV2CuBqgrR2RZuUOOJCWM09jb5eWeJxnmswnhOWvBJiCa/zgIks56vUVf+O8ho1s
	 09hRixNqjwCgW7rb4twE6GYFqBn7vP05RBalF/MAAKOmVdO2jiUzJlnW8YA5pzF1bUCiL
	 rHs5nq94Q4ZaiJyreaGY6hDjGdQsqaRDi3gOWkOY5TC94jZYX+92PQK9IjW8KqCN8sNLB
	 il2zICR+5q7XZlRK05g4ppKaBSOz7uBI28njliqcyRM1VDg77C9e3DZ3VRbqGwc1StA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Zlg4X3m8;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D2A606A334
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85D2A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Zlg4X3m8
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 160D74E4189F;
	Tue,  8 Dec 2026 15:40:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D787960259;
	Tue,  8 Dec 2026 15:40:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7B9CD11EA0861;
	Tue, 08 Dec 2026 16:40:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796744428; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=uavqGNXFtNPovwXE4yClSzsCs4z8oBYWkv1pTHUkgD4=;
	b=Zlg4X3m8aX0yUbI1q8Kf1XDIqhmcP27ju8pL55ecx8xRxkxJl6P/EMivECn98RCZDdjByK
	/iDrPLVMy8oUQ5xgFTob+q8C89lgmdCMovMyU/pxj5coYvjiAASCTZp2rcoK1qqZcX6PMT
	E3Vbhx1DcX8R3LKuwrZqOhi97tpyPvpTdk8XYatJe1uwg9uILSug4BMsTk1v0J2jxACSUB
	q8kjHHnWtXmZgcZ7jfI1b7jY+LT7D2ulAEz6t/Sa95Mbmpy48q8d+lr/siXUOaF79CmSUY
	a4Pyv7sjcPK83ZoHMXrQrCo2qaTAK/ORqmnOBr1dnoM8u0dY3EbsQTwYu5JC7A==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	matttbe@kernel.org,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	thomas.petazzoni@bootlin.com
Subject: [PATCH iwl-next 0/4] ixgbe: Align the Pause behaviour
Date: Tue,  8 Dec 2026 16:40:13 +0100
Message-ID: <20261208154019.39592-1-maxime.chevallier@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

Quite similarly to what's been found on IGB, some inconsistencies in the
ixgbe pause handling were discovered when using a X520 as a peer for
stmmac kselftests.

In this case, I was testing dwmac-socfpga + Lynx PCS in 1000BaseX mode
by connecting that to a X520 board I had lying around, it was the only
PCIe card I was able to use reliably for most of my fiber tests.

However, the Pause handling is not aligned with ethtool's expectation,
the phylink behaviour and the recently introduced pause.py kselftest.

Let's address that, I've been running these patches for around a week
now.

Similar to IGB, I'm targetting -next here, this behaviour was also here
for a while and is user-visible.

Thanks,

Maxime

Maxime Chevallier (4):
  ixgbe: Take the user intent into account when pause autoneg is on
  ixgbe: advertise symmetric pause only for full flow control
  ixgbe: report asymmetric pause as supported
  ixgbe: report the requested pause settings when pause autoneg is on

 drivers/net/ethernet/intel/ixgbe/ixgbe_common.c | 14 ++++++++++++--
 .../net/ethernet/intel/ixgbe/ixgbe_ethtool.c    | 17 +++++++++++------
 2 files changed, 23 insertions(+), 8 deletions(-)

-- 
2.56.1

