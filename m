Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646416;
	b=YicZs+sPlsohZd8DHcNQiaUZ/lPjsw0XWFREofru2Gqyo/E+nS3wPB8qafvK8pkkOzU7
	 2HE8qFjIqf1y6FmDZ+6/BF5QymkeLBlcTnKQXT6XgSUgU7/iM6nxifCRY+QT+/tu++Sb/
	 ZR9Qkyq37Lzpu5i+vISjMfy+xuerjWVnozbV9TarxjOVS9NaZZY+c8ur6l8gFpGAHvWJl
	 6mt98NUvJIjmx2A4u+3KmknfXWLfxxJO5lWkaI3Tl01zq8bIduIzwZrVt4IDjHfHbKmDv
	 FyFP/amkzayIYK+6xCM0clgLLW4ro19IKBrV2D+RPR4WE0r3fbSOINfwDHqfcdpyyYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646416;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer;
	bh=OlVnD8QJdMw/WKpvUMGAfDoC/EUXyJgAT3OpDlBqE6g=;
	b=eAf0WE35DLxChbGaewQtH4Pa6ewrbJZ+zyOAIw8suO+JSkuwQ//iImvr7gCg4KiCp1ZB
	 ZQ5L7G6pW6ndnzlEzuSArGEqFEkhEp7rCRA+XcajeZwXXi2HnP4njNk+fDW1MsP6Km/Wm
	 g/pKGq4YUy84+z68q6kAoruInHZddTYhVJ5nWWEU0NE4G79qUgB2V7tRAMRFKPXFSlok9
	 u7SFq5pvJt0I49KxTkIsutHcDjG+07vxaJI0PwmxwlcHc5M98uzvFWyPIvmYZLGTrDk3J
	 wPy6el9hY1UmEqzk2iPRcBBHO3JIGZ2B8y5r2u63eaWbckFT5A3Wh2UeVX7OQCnjPNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=qPuK0BTk;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF5B606A33B
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEF5B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=qPuK0BTk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796646415; x=1828182415;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=ePF29Tjt9CzRNzBsvM1NZq3iDNyt80hZBpFXLelX9hs=;
  b=qPuK0BTkd+HlMgnvMuzQtIjxfqG3maJqmVD+Gtku9J1M+gK9jnF5YT0i
   8NF41btAF8RUitAZ2EbELlqs0KvQrf0Pyi9oTClgPgw55Pyr7EVTe1g6L
   zAM8h+ENQUTk7LJXejocp36+rxo1eZBvdda/gl72+OYni7ZTPqw3rpox5
   quNxrkUbTDhs+dnjiAweq/TA7vdaywv1FGBtLlG8t9gyLjnkmG42vwScO
   AWrYndEJbD09klKxbMc8BVbLtHQpTIeMuaLc0uWIRV+KFKSge2y2uHuqd
   UlzQn6jcLBCowzIwbpIGyTeiJTrYzcaqmGWd6XFLV9UpeXG7b+bOzApZw
   Q==;
X-CSE-ConnectionGUID: iV9+ZGNgSN2QfRZnbuUqZQ==
X-CSE-MsgGUID: 1GitM2rpQlmXgM6UJJByZA==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="298964791"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:26:55 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 05:26:54 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Mon, 7 Dec 2026 05:26:52 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Date: Mon, 7 Dec 2026 13:26:19 +0100
Subject: [PATCH net-next 4/9] net: microchip: vcap: make vcap actionset
 decoding type_id aware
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
Message-ID: <20261207-sparx5-l3-fib-tracking-v1-4-bb83dbbff918@microchip.com>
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
index 6563bd7187ab..7d512291df8c 100644
--- a/drivers/net/ethernet/microchip/vcap/vcap_api.c
+++ b/drivers/net/ethernet/microchip/vcap/vcap_api.c
@@ -1331,9 +1331,7 @@ static void vcap_rule_alloc_keyfield(struct vcap_rule_internal *ri,
 	list_add_tail(&field->ctrl.list, &ri->data.keyfields);
 }
 
-/* Read key data from a VCAP address and discover if there is a rule keyset
- * here
- */
+/* Check the type_id in an action stream against an actionset */
 static bool
 vcap_verify_actionstream_actionset(struct vcap_control *vctrl,
 				   enum vcap_type vt,
@@ -1341,8 +1339,11 @@ vcap_verify_actionstream_actionset(struct vcap_control *vctrl,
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
@@ -1365,8 +1366,12 @@ vcap_verify_actionstream_actionset(struct vcap_control *vctrl,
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

