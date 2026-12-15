Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325863;
	b=1VijAcYw2fDaJdS19AswfT8+ykuK5ccRdsLeSJIeg3LOaz35I+ABZA6Fk/gN6vo2WYwY
	 9CgEIGFs4IzcTjV+PgZjFNNG8e2gFXFNITswyskl7L5GFeYyBA8Vr9x83uO5KBL0j8rfH
	 J+lPLnmxHnSfu4Xy3Rgy+nozESiaw5V5qrvK9sD/HCclhpxt+l0M2z3FkkW2enGYUq5gA
	 qkPivRmaq/6mfECk2S0vB/5Cgr1cSp0YKpdmJZad9hH+vDjaW5HASgVPbMCMSvp3sSwf1
	 gD2M4PD/2z/YyvnU28hHOtT4kMNXWkp/zxzb3gQeXv9rFQRiHpN+JIg+/ixxxz2EyFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325863;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer;
	bh=x73yzMLrVf0bdon0SKC2x/oVz8OvzLWX25NhhFMw+W4=;
	b=aaJHCcDjo6u2RKjKZuaHXYYixlUXsLmUb8y4rGbs6DkT//V5kPLy86ApYkON3gJ4lvBx
	 kb8r57ChtcRgRELIvpKnPG4I54OGaBhwcYCLfPxy3eFSNbGusebnpjzeIDjH5tAGR9Oic
	 gqwtDgXNS3HiZ5xrb47fP+kL9CZ1Uc4ybqIbPL+5u7fcv4meWPJ1CsJgb6t5IBcCW/3UK
	 BfPtUZJikTzZ4GHa+BUWtIcwFPJVGJJSAC6cOkMnxqXmnTaVLdMJ8RyDiRc1CBqwrlcCG
	 1sUCS00tB/5IagxITVrDMcbf5BsUi52JUms8gK1+oesN42Y8P5Ftg5OI0zlwld3BP4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=LYfv+BK9;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384E2606A331
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 384E2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=LYfv+BK9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797325863; x=1828861863;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=Z164sbnTsPPAlcFFmhz2SRkTPBUPlmlafADkFRuiVm4=;
  b=LYfv+BK9LMsJrxIVJvI113F03uvULW387A1Bl0ULffJb5NbUF1wvPByc
   JT3Ty3n2IOTOG3IQyIGF6FkE91GMsT+F9CiU2cB10xGE7wWnEijUf77iA
   xPna+ONAEHXFkR530AhwqODqqm50DDGxd+VNaP3V2OgActbAzp9snpKGX
   Al+keDSwHFfLGM/DbokuILptOpNJegZRSiWEF0oEoEfgSZdevKHTGDRje
   Q8CEP0VzRoLbVzZgseTKjc4oJf5BAHDcDtDtJzMH6QX9E6dZPr69UXBOj
   dPout3klSBHbsJ6KJo/jTIZZJaRk6M5L+XdGf9pLHuz+KP55ARN9PIlSX
   g==;
X-CSE-ConnectionGUID: kG3cfbIbTqW9hGlvUAHSkA==
X-CSE-MsgGUID: /6qJkJfoSHK4PaCUwwH3rA==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; 
   d="scan'208";a="234935277"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:11:02 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 15 Dec 2026 02:11:02 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Tue, 15 Dec 2026 02:10:59 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Date: Tue, 15 Dec 2026 10:10:06 +0100
Subject: [PATCH net-next v3 05/10] net: microchip: vcap: make vcap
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
Message-ID: <20261215-sparx5-l3-fib-tracking-v3-5-5f6325333bea@microchip.com>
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

