Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911292;
	b=cmNsv7ZYwnVL4SpdtOcbZ6TqLT+uvVMT1Uv63VrR6FzOVkp/LUAeDG9iL4Y7lpCeX8si
	 ZP9vPGFcHeYVCCXpItZMjBytdLqM2mxq8k7CwLiZil5nmeS+T/6Vg163ldp4HqU0JUL1+
	 t4ghCpi7XIFW8CRBeoI5oR2hZzmGB41axcXhnPATYHH+uQ1AhE3wbGPMDNfGVfV3eAbhF
	 4uPzvuRas5oeKJAJplmica8z+whOEhBCFTEnE41zaIpDaCf2CjU8pdfEt/CzmqbRMzO7G
	 cY65f6HN5nPf8BZdKm5EPc+o43j/eaGvDJDzcmG9n5wbU9/SwYmFD++9x8jiq1f9Sew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911292;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer;
	bh=zqhlEGkCQSLOQ6nKfDIunNeIh2opx2LSd9pH6uUymhw=;
	b=4hxZTAUx5UOyKFVCyDr5AJKfLivyF+8EjTigMcE44tKjOSBsnbUOf8s3QnQP1iHXm+Wg
	 jHGFGv0xXzL+2Em8DTem2JKF2KTQis5cNqYPwVi9cm+BpR7J4he1YfC4ZyVm8z4bSAuuc
	 omxFHQyPGo91lgQATsCoR3Yvo/0drmZqp3q10Z3bpqpCA6VaVTEu1TTwW2VuaHPwTlKk6
	 20//looKFBIYcHujWVcMyX2xmFuMmh3QLWJXh3T4OkTi9pnx7jiQ335/2qha8ii3ztBVA
	 lZ8kGoRck4QDxlZvhYQG5/4dZtSbQeu5ODARo4J4jd9sJ1wHvPqvPsXrfN0wND7FQYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=S+ACOlxr;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46CE606A335
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E46CE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=S+ACOlxr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796911292; x=1828447292;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=o5HIaGeJ2xdRErSMFLv7eAJJQj/LtrhNk/H60mRcQb4=;
  b=S+ACOlxrRudJG3d+1vmUBOrU47HGG49+v6LSm6N9B/GH5yvc+Nmati0P
   +WXHu1mSvGivQiJlhW0oK7+PCj/1nLL9mA1o869pzR9aTm+/9kIZH/8iC
   VvKQoigTDLXeEFW20J/CGardXoMI+WrHlZ7nj8Ws/zcebOlalItZU8QHe
   4f59L2etjRxpdEkWUTAI5BN0qOU7p9Up+HbUj2mXD9qTcyw4cHmnhk/tV
   c/yPvE/C6nn4Xhj61Kzrbj5PgiED7FK4nyPYl+vhIlR41xXX4+I22wOuT
   5tSsAuCByhA8r/5yWG/u8psmscfFBfWaRLvXKXsxNNKiOcVHV/dCYOABz
   g==;
X-CSE-ConnectionGUID: KMfESh+gQzqi7w1LcdTeEg==
X-CSE-MsgGUID: ERvQrxfeTEGFgkjGkpK9HA==
X-IronPort-AV: E=Sophos;i="6.29,89,1794898800"; 
   d="scan'208";a="299139380"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:01:31 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 07:01:31 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 07:01:28 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Date: Thu, 10 Dec 2026 15:00:56 +0100
Subject: [PATCH net-next v2 02/10] net: microchip: vcap: rate limit the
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
Message-ID: <20261210-sparx5-l3-fib-tracking-v2-2-a267d9b3606a@microchip.com>
References: <20261210-sparx5-l3-fib-tracking-v2-0-a267d9b3606a@microchip.com>
In-Reply-To: <20261210-sparx5-l3-fib-tracking-v2-0-a267d9b3606a@microchip.com>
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

