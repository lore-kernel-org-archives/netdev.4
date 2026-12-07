Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646411;
	b=1Pv/SUoMfAv98ozjTIZv2gF0jmqmSgUMVxeh+jlsfmylbbn2WK1ULCFPEe3SN6aipgnL
	 /KelwE4xeaGGkvJ6TsGGLsDzewGVvCyswAiIbraMI0St+d6Gyr0ABZZGdBjrCvsagMf27
	 OtNU3kxj09927Dk7OHjUyCR4n80p+RVzA+ajzdcH1uHxOlADalyfGKv70m76y71yk0iWX
	 Qr+dMEbBJGzTM4HPlFJxqcEHet4tN3amu/WTZZGeArBMQDwK54cLnPIzoaRzYNf23iM+d
	 zHA9Z+PIMjQOt5HUJTC4YAeeiYDqRxjPRwcPqcBb43QO7T/aHgRj0o7W5fuHar4VBJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646411;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer;
	bh=zqhlEGkCQSLOQ6nKfDIunNeIh2opx2LSd9pH6uUymhw=;
	b=h2W8MhiRzh1cJVwj9e5cMJB20Kat5Q5SPNeiFIH5GQmwZ+eeP71VVz8wSE/Xjf4Ud/84
	 ius35XTo2jH1UBprCoH8WUu++389TrImMhBjuFv4Zrmh4Y0zuoXEFZHS7Bc7V6zb3tJJG
	 p0DxOAPo6Gwz4kdsaPCNAu7t1n/k8FdTMJn1QZkWW1fH/30nDuYujLpugN6UPNhOKw5fF
	 Ufsiva73vXGvZTl5f0CjtS0X9UKMUZqDIrFqXb5Q8o7VR6sfvnxzDT1hDd6S4PSF+OGVj
	 W86MgvtEGK/tybbSu1Sa806bVKmbWh2lrKJlKuWrxrIFJyuWR9GW4WuaiJBMokWXt7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b="NO6/GM4M";
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A842D606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A842D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=NO6/GM4M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796646410; x=1828182410;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=o5HIaGeJ2xdRErSMFLv7eAJJQj/LtrhNk/H60mRcQb4=;
  b=NO6/GM4MMvhHVsd2w6AFM9FZKMt9v/ZdjP3exVDdLSp2f6m0aOK5tC7x
   Mk01OSenx8UiwO/fiA0HNLKc1cI+qFE4OD5RCLjqefxhDrtrjjgLJ5pg6
   /AC6ZNSJkT5MHMs3nlusNk7aYpnnrap5Bro+Jhpjl5lcuAB57+pgMK2uG
   CQ0ETHbOm88Xo1z++qk5pIuAPCz7A7tfNfE+znLtdZwgnMU7QxQ8WLlkN
   Q1WsOWrQ0nrSE6DU5Aoyu0Nb/hbuI3MxkbyYOCQTfoAq6043YV4ZwYq5g
   +5xbuiE30T+g/HufqcGrkBQKXyIAvbcB7CHNo/w0VgwI0pXaX3jMPVem3
   g==;
X-CSE-ConnectionGUID: cJ42VxWGQ6S5TJChYt7aHA==
X-CSE-MsgGUID: yUl91kHzR6GCSSbbGG6D6A==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="78476739"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 07 Dec 2026 05:26:49 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 7 Dec 2026 05:26:49 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Mon, 7 Dec 2026 05:26:46 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Date: Mon, 7 Dec 2026 13:26:17 +0100
Subject: [PATCH net-next 2/9] net: microchip: vcap: rate limit the messages
 of a full VCAP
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
Message-ID: <20261207-sparx5-l3-fib-tracking-v1-2-bb83dbbff918@microchip.com>
References: <20261207-sparx5-l3-fib-tracking-v1-0-bb83dbbff918@microchip.com>
In-Reply-To: <20261207-sparx5-l3-fib-tracking-v1-0-bb83dbbff918@microchip.com>
To: Steen Hegelund <Steen.Hegelund@microchip.com>, Daniel Machon
	<daniel.machon@microchip.com>, <UNGLinuxDriver@microchip.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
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

