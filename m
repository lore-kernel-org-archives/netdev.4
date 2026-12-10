Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911300;
	b=PFSOfTkxdjzPqtLQgeIYUyX2EZDYo9ba+v1vp2wUqtW8jUvvwDDil+ATQGesbVCdTLGq
	 NQY+WCPbKbElqfHO50L7bS2NGJ9nWyk6D4pUFeRBSLOc7kcfQopEjFI9HF2U7VRHiozKA
	 aZYNCRvP4lb5XJmZinSY4lJ8iCnBWOxmjgDTTwbKCLFwhYEp+aq38BGvs/EeeKTmZAflT
	 +fz0iYyQaBPVmDmz7/aJdt63OcQUOODCkmpZCwV+j3MsJD1MPLx5UlQOeutGRYKBepoIY
	 t4t0F9RUGWyJalZfzf/PmPtCtdcVK0HwkjagHdMoYlZ6Re+9+Rw5pSM1kLSWPAWC9tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911300;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer;
	bh=x73yzMLrVf0bdon0SKC2x/oVz8OvzLWX25NhhFMw+W4=;
	b=QczlyPRkY2vJSV8o7LrTtRnAZ9NOmNxB6zKViYfPY1WA68GwOuX6Y6qJHgasYonfOcPj
	 jo762VE1VnN9l5vlVbdjZGBC3PSmwsA8b20H2G4pRiC4HuA5uwQBqHEqFRVFV97bjmIBz
	 vQn6T+u5Zd94yYzLtUUzRRdjx3rE4QzeKO06lTi9MruDJTRBO/upQzA386iae+XBqGN9a
	 lPB/kNweedkltaT57VHH7kroNbkMk3eOMoIqNnYk5mnJAwOsngo3x9Ro+jDzDytBAdGLO
	 Ohdxp/LFoHn1kYEh684GTnhddYfuViRJq8DLYnHWTJV+NSobiSrRYlLED3k6iO2LH2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=ZoMrLlYQ;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E6A606A331
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09E6A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=ZoMrLlYQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796911300; x=1828447300;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=Z164sbnTsPPAlcFFmhz2SRkTPBUPlmlafADkFRuiVm4=;
  b=ZoMrLlYQ5y8qlVeXjcMEFUGo6qGNrwYhQrjLZnyqjjz9C9f4mYLWf3hk
   IOwmBOLh6kMKsC5eNlQlLPp/jnUInLFOrqoNEoLDD4Iu1fuCEkdEZipgk
   GRXZIAUy7SXCE9YPcJwT5w6dIWaCD0Br61yLohfkD5ZxoiE0pABfBRt8+
   I8r/T2y4tehmhuQQrl+Erqip9Fy9yBW4jwxN+Ityju4jC/dn7/Ui2H7tI
   gRtz8/EIUsDKZN4Q7sO8gOGoxUHDe0JkVH1ysdSTaQA92aKLFNUiv4Hp8
   P120hELwDzTblLRDo/Qyo6vJhJin71flg6BTGVgDWQSYeVwtOgCp/olCv
   w==;
X-CSE-ConnectionGUID: bWpOQCFIRrGCMkpFoW9QjA==
X-CSE-MsgGUID: qhaTbYF8TCWv6l6aGSx4YA==
X-IronPort-AV: E=Sophos;i="6.29,89,1794898800"; 
   d="scan'208";a="78694571"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:01:39 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 07:01:39 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 07:01:36 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Date: Thu, 10 Dec 2026 15:00:59 +0100
Subject: [PATCH net-next v2 05/10] net: microchip: vcap: make vcap
 actionset decoding type_id aware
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
Message-ID: <20261210-sparx5-l3-fib-tracking-v2-5-a267d9b3606a@microchip.com>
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

When reading a rule back from hardware, decoding has to identify which
actionset the rule was written as. The existing logic was only aware of
the actionset subword length, which cannot distinguish actionsets that
share a subword length but differ in their type_id field. The LPM VCAP
actionset model added in the preceding patch introduces this case:
ARP_PTR (type_id 0) and ARP_ENTRY (type_id 2) both occupy one subword
and differ only by type_id.

Decode the type_id field from the action stream with the field
iterator, at the offset the actionset model gives it, as the keyset
verification already does for the key stream, and compare it with the
type_id of the actionset.

The check also applies to the existing actionsets with a type field,
IS0 CLASSIFICATION and CLASS_REDUCED on sparx5 and lan969x, and IS1 S1
on lan966x. Encoding always writes the TYPE field of an actionset, in
vcap_add_type_actionfield(), so a rule read back carries the type_id it
was written with.

Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
---
 drivers/net/ethernet/microchip/vcap/vcap_api.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api.c b/drivers/net/ethernet/microchip/vcap/vcap_api.c
index 0df468d1223b..a72d787ae3c8 100644
--- a/drivers/net/ethernet/microchip/vcap/vcap_api.c
+++ b/drivers/net/ethernet/microchip/vcap/vcap_api.c
@@ -1324,9 +1324,7 @@ static void vcap_rule_alloc_keyfield(struct vcap_rule_internal *ri,
 	list_add_tail(&field->ctrl.list, &ri->data.keyfields);
 }
 
-/* Read key data from a VCAP address and discover if there is a rule keyset
- * here
- */
+/* Check the type_id in an action stream against an actionset */
 static bool
 vcap_verify_actionstream_actionset(struct vcap_control *vctrl,
 				   enum vcap_type vt,
@@ -1334,8 +1332,11 @@ vcap_verify_actionstream_actionset(struct vcap_control *vctrl,
 				   enum vcap_actionfield_set actionset)
 {
 	const struct vcap_typegroup *tgt;
+	const struct vcap_field *typefld;
 	const struct vcap_field *fields;
+	struct vcap_stream_iter iter;
 	const struct vcap_set *info;
+	u8 value = 0;
 
 	if (vcap_actionfield_count(vctrl, vt, actionset) == 0)
 		return false;
@@ -1358,8 +1359,12 @@ vcap_verify_actionstream_actionset(struct vcap_control *vctrl,
 	if (!fields)
 		return false;
 
-	/* Later this will be expanded with a check of the type id */
-	return true;
+	typefld = &fields[VCAP_AF_TYPE];
+	vcap_iter_init(&iter, vctrl->vcaps[vt].act_width, tgt,
+		       typefld->offset);
+	vcap_decode_field(actionstream, &iter, typefld->width, &value);
+
+	return value == info->type_id;
 }
 
 /* Find the subword width of the action typegroup that matches the stream data

-- 
2.52.0

