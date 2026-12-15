Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325855;
	b=1GgpTRvkcnRBK9X5XL5sPtcIPbbw6amBGOlg0K6AsTEmlZPouybpZPvj/MruJmwPBun6
	 0Q6WA/x15Hr6dKIJpyCegz/PYX30sJJihkZQal5x/vX/T92T1rlOCgkDbEE5l0LjEDRdP
	 AygQiWD0W3qFeLBpm4ziQoOhcfRjcHn7TJFKm22sA15iL8rKEwcPVvV1B5CVPqdML2C61
	 2+rAU3b8u1ewMB8qwr57dtoYdevoz88ZDEw8srX1sdXd4bqtv+nAor37p2PsraUtF0yqa
	 L6uB8LdOBOC3it96asUYt7yiPZKpm541DJmbWbJ1XtM8NtnW0yH36rPg8fQBSHIfRbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325855;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer;
	bh=zqhlEGkCQSLOQ6nKfDIunNeIh2opx2LSd9pH6uUymhw=;
	b=B/RPh/YV646DIKxTBHp7EeR4lwg7HhC9NF/IsDav6ZmMb/48tL8ReJ+NNDZ85nCKObNR
	 NR8feaEDZdtZqrdtRz7HxxEHq9jTYYzWypBiPJD3lhfGQ64V53ZIn1WKjRrZuWgWjf9hz
	 GmQ6znHozZ0l+nKJjAE/8DelGi2E4oIbz82KUVYw+2b+I6tTN0Hw5LRHhCG0xAJQxDIOz
	 pNExBDFmvpXd/HxGqqIJ4IGLxnU34yP3MpB1V1gGyM2dMxtgApD/+VfanakL9Azk67DW3
	 v9qvYO85Z1yTlpcoiUt/yQgv5Oej86mDw1h9kKZQveCSBa+H3EK1s758kz+RAzW+fDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=CYVuPjJB;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C79606A33A
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C79606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=CYVuPjJB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797325854; x=1828861854;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=o5HIaGeJ2xdRErSMFLv7eAJJQj/LtrhNk/H60mRcQb4=;
  b=CYVuPjJBXwsIVWkznu58Wl6eEIYlDuKVjSqUwSGZD67iT/OBhqFX/d+D
   0KlneqfGsAv4MSNDmsIBqNJ+KPFIfAE3bDyESbSkRDdApVppNUm49Ejmd
   5wpTLEp/W7aXds7KRebLjoVB85EqUSZQEJ0ngDLHjct9B1kXBcqvEDZQY
   vdFSMEnLSVF+Xwj8m0TKvD5k2ly8ayqL3Y0EXLVE4sSEp//zmKqJWWkiP
   K+uXZuETa6pqRqNit8uNBkSSs6hfLmOBsqk9DLwTsOfOUPmpak21MM9/A
   iVyeT/Li/oN2wSXDM+NZXLef2n84SQywyf3UpGIBZA0eh61om97i05MsB
   Q==;
X-CSE-ConnectionGUID: BL2CLqzWSumqGP5xq55Asw==
X-CSE-MsgGUID: d7PiZnBXTdCxvOZEI6f1ww==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; 
   d="scan'208";a="66916821"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 02:10:54 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.85.144) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Tue, 15 Dec 2026 02:10:54 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Tue, 15 Dec 2026 02:10:51 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Date: Tue, 15 Dec 2026 10:10:03 +0100
Subject: [PATCH net-next v3 02/10] net: microchip: vcap: rate limit the
 messages of a full VCAP
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261215-sparx5-l3-fib-tracking-v3-2-5f6325333bea@microchip.com>
References: <20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea@microchip.com>
In-Reply-To: <20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea@microchip.com>
To: Steen Hegelund <Steen.Hegelund@microchip.com>, Daniel Machon
	<daniel.machon@microchip.com>, <UNGLinuxDriver@microchip.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Horatiu Vultur
	<horatiu.vultur@microchip.com>
CC: <linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>,
	=?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
X-Mailer: b4 0.15-dev

When a VCAP has no room for a new rule, vcap_rule_space() and
vcap_add_rule() each print an error. Rules from tc filters arrive at
the pace of an administrator or a script. The LPM VCAP added later in
this series also takes its rules from FIB events, which a routing
daemon learning routes from the network can produce in large bursts.
Once the LPM VCAP is full, each route in such a burst prints these
errors. Rate limit both messages.

Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
---
 drivers/net/ethernet/microchip/vcap/vcap_api.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api.c b/drivers/net/ethernet/microchip/vcap/vcap_api.c
index 4fed72509422..6563bd7187ab 100644
--- a/drivers/net/ethernet/microchip/vcap/vcap_api.c
+++ b/drivers/net/ethernet/microchip/vcap/vcap_api.c
@@ -1712,8 +1712,9 @@ EXPORT_SYMBOL_GPL(vcap_is_next_lookup);
 static int vcap_rule_space(struct vcap_admin *admin, int size)
 {
 	if (admin->last_used_addr - size < admin->first_valid_addr) {
-		pr_err("%s:%d: No room for rule size: %u, %u\n",
-		       __func__, __LINE__, size, admin->first_valid_addr);
+		pr_err_ratelimited("%s:%d: No room for rule size: %u, %u\n",
+				   __func__, __LINE__, size,
+				   admin->first_valid_addr);
 		return -ENOSPC;
 	}
 	return 0;
@@ -2339,8 +2340,8 @@ int vcap_add_rule(struct vcap_rule *rule)
 	vcap_rule_set_state(ri);
 	ret = vcap_insert_rule(ri, &move);
 	if (ret < 0) {
-		pr_err("%s:%d: could not insert rule in vcap list: %d\n",
-		       __func__, __LINE__, ret);
+		pr_err_ratelimited("%s:%d: could not insert rule in vcap list: %d\n",
+				   __func__, __LINE__, ret);
 		goto out;
 	}
 	vcap_move_rules(ri, &move);

-- 
2.52.0

