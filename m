Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744437;
	b=uvLiHubpIBlCmrKu/TQBlEUID/xkEEtkPlGDCEbI7OOq6H+Nc8WEMqFO2JzkxOh7SMcd
	 tr9UdH63pPnYvbZVCeB0pRimh1+v/3N2TKCrPxFQU8eeUwxqe2zJZNyO+ECRgdrBGNsJU
	 Z2yJeGtDWr62Bcp/gHy8pjt2FXdPBoGm28Z6qeIzhGcXsDJ1paczISU19uX82eUEpRr0V
	 y0P7jjJHe4cS3UkP32+hRxsjt7hNN5UvB/6XaKs0ammdSANor96zU0Y87GztMXCbhUba+
	 DiU2hiiGIH2a4d4aYBoXb6wL8Z1EAf23/H4vzM9nP45PRO0maS8fUSVNxRK7Bam3YUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744437;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=L2cGL/WrHx3qK/5fsaWP44P96Bp6jCIpZr7nbYuZ8k4=;
	b=I9udt5JPs0B3hRvZI81YNv0vFxtDzVYVSAl8NPUmzvBpkibIdLBmA3J575elQdWjS/N5
	 REQL0Mxtf2/Fl4e32vwq19J5Mc5lZClOnXvXoKp9MOtQ7MT1B0IxxhwsGJNUU7r3vAxGW
	 YlOJwByciGwXlg2FhdRXBMtAoGvZTjRuaCiZKdlva3GJ+HKPz6gYB0LJb8sA4aNSalIcf
	 qbWbnumasaJwWoTMKuKvdmBq6t86Ce37rCDlEo/GFfz/lBVFkTUpyJOfjFa0foO8KuymC
	 6TtWAEhIGhXZLdh+NF3z6dQit07krnBBrjT6r+FvEpfR9+X0hJowErjm3ba7qFFowjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sBCtdAr2;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDD0606A6AD
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EDD0606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sBCtdAr2
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 5B3EEC08C97;
	Tue,  8 Dec 2026 15:40:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AE21E60259;
	Tue,  8 Dec 2026 15:40:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2F99511EA0861;
	Tue, 08 Dec 2026 16:40:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796744433; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=L2cGL/WrHx3qK/5fsaWP44P96Bp6jCIpZr7nbYuZ8k4=;
	b=sBCtdAr2pCJBh/s/BXKD17NtsqWZeQz9QU5Zq0i7u6TyjSpADCuUWdBmVAnhkr5oeommur
	UZL+p9h49miLEMkHtH063dE+Vv5wja79hLE74QBBvmuglFNs1bLqmxSqdjaVxa1OJzxUur
	xahm4tbiX6CFJzxSD/M17BQWWTeDRG+lQTCwEBp2rozeWJXrHbzvK3xqLIEK7RQ6m4yxX8
	TsH77PbKAJNQGeaHYe3WbiiYzD/k5T/84z0tIWcngUC++Wo8laJPDiBNFNOcBgqiCLkn4/
	FjR5PZ2QqeqTEMDhZ5TWkdAd4VcULlksCiBbCI0w7UNYiLVx8w9Nq8hKGqzWgA==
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
Subject: [PATCH iwl-next 3/4] ixgbe: report asymmetric pause as supported
Date: Tue,  8 Dec 2026 16:40:16 +0100
Message-ID: <20261208154019.39592-4-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208154019.39592-1-maxime.chevallier@bootlin.com>
References: <20261208154019.39592-1-maxime.chevallier@bootlin.com>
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

ixgbe actually supports Asym pause, let's report it. We already
advertise it, which make it even more inconsistent.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
index 3f406918203b..f052da4c948c 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
@@ -406,6 +406,7 @@ static int ixgbe_get_link_ksettings(struct net_device *netdev,
 
 	/* Indicate pause support */
 	ethtool_link_ksettings_add_link_mode(cmd, supported, Pause);
+	ethtool_link_ksettings_add_link_mode(cmd, supported, Asym_Pause);
 
 	switch (hw->fc.requested_mode) {
 	case ixgbe_fc_full:
-- 
2.56.1

