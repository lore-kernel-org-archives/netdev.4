Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579361;
	b=iWJiRmXJ2jahgJ+lGVpglg90iTawsCw5/Us75rvZzP9qf4Me+rGDfVDqQ3g/Dnz98XOc
	 qVi1i00TejEF8wVgBNHO2k2gEL6tcxAqbj7pGFAyuP80OO68J/7knRRQ934E7sdCG0Fvv
	 9UPDjaOJyrHp8Gs3ToTPOZt6Vju7eNCMcJrX3otU/HASlMeHpJ0b53Hp+j0Jjo9X6Maba
	 G2KCre3UJp1z6QTjKr83FneEwed+FtkO8Yg1s38Z7y2vYNPlko87CcG7HWqhWVPFFYFmu
	 qOTWVzzkx9uaIopZUv0skR8CZOfILCViw/AY9DCkhzgVna4c1Py29vI+DoOCSW3WLPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=maOQKX7cwZBzVLyDKiNe26ncf7r1fGeJn7U+izAi6j4=;
	b=tapaERf3Mwjpq5uG5CvU4vjhf9VFrZ2/fFfVpw+PSX83NC5z7kIXmUD+onQfrfBrQNGZ
	 7kHlMobZu0zPXevaHv6BxnPb/qsd0LxBUrCT217ShiJcbFmuQM9Zpvx6Q+2qY5LJQAOCa
	 LXL1IT7b9P/htvTfp7lUfqO1Zu9GuGsfBlVbvZFlYXDxTr0K86vNLKmxYyM2xdWONrJlg
	 JJcifDRexuSyzbotEZO3h751zLIzOWlRrrMUo59zPxM5vx7ZrwGvevzEvu+KrQA/YZalp
	 9fX/URF043FUEjY7b/LhGyV2U1ZXA8kB8UP/HQY9hAFMB7K8akugUXOfslMgs/SwE5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qx8ciPzE;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95986606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 17:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95986606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qx8ciPzE
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1339cfa3dso352959a12.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 09:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796579360; x=1797184160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=maOQKX7cwZBzVLyDKiNe26ncf7r1fGeJn7U+izAi6j4=;
        b=qx8ciPzEHTrg3sQCaxZAa8ICJZREHRGxdH08i6jQ1YaEqGzIjN93M6WKU1YUllTfIL
         5znLCuMLvIgZ/vTYyfxsYI2KsHbU1ShFp2PZcT/Ac5mXi59OYWauFleiqXfjeT1U21xu
         Jlnj4wfTqHrIHEAglJyAjRbQaPqluQWsahF5GWSiQqKb09LlRf4s3hD/Bt1JS1jQA8e/
         Ypt7dhV6S2BmtACU46BWoZWOs8k/IbOCD5Qy95r+JFVvdEe3zuaKtmPKYxTGJAYMt4bc
         qc3Kqmxp0XWf8CnXT5eru5UlAUk3A78VtIkyVSVyR9u5pqzTRugpArh0e7abrmVyomd7
         0U4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796579360; x=1797184160;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=maOQKX7cwZBzVLyDKiNe26ncf7r1fGeJn7U+izAi6j4=;
        b=ibqw3JCwB8i5Z3jd8czEb8kVYSqcF56ZmH8+hEEO3IHqd6CwTZWS9hFLXvq5An+MW/
         nYjOc1xEPIr2162vqXdz0zYb2i+ddAnrdsAaF3PO+b2MHqRHgW4RaD2xkmK+wu0cc9ei
         MeEip46bMERurDDc2rBONSZzdT9Wf67TZK01oI8MolCAis3tQm1QFoYRCVNdXfDUvFOw
         x7TCPPsOn8IIYdA/ryWDEHBN8iZ6BLrcGJFCrsGuceUfHw3hsahw/GisWnvWkpVqLCrO
         iqrnAANS5pXhFT3SktZHIuF+2m2KC7EeVXBrRodpu7RnpN1FXS/8pN4A4Ve41hJnR/sS
         CQMg==
X-Gm-Message-State: APuU4Z+2u/vlWerFhd7w5nQK6qOr1MUzJ6YzduoOV5UvGkozyevmMLIq
	hGj3tHWA53nJoWALZEFujxbI5AjI/Hhd5/OPeNEcEyI9NebOXPwtU3lwDc2AiQ==
X-Gm-Gg: AZFdTZdJ3bgRULLO6113VDVOkIurd7tPj5Ocogn/YPKOQM7eEZa5Ahy8aVrl1mjepXN
	W7lfom44HDbcfqXvOGf9l1JlW/0V/cN9/eQu9CTtgmXEKu9gA8J9ask4+QbtGTIrYss45y5K3TZ
	AK0XmTvZSiKViruP3ptcswh4q6WNbpuQ/+Tm+eosBEw/brNuwc5+nK4OaH1yDlaws3lFEOP9YId
	ONdpqiO7KRm5AQDJ6wWb2fZh6OLGrhNqE2H5KNPTd0txTdhhykGWADY6QJmwoMKuGM/7H24NcN3
	2JcNLc4j8g80Fi3WQIyJTRoMlGdvQQ0FeTt4aAEciQoZ5Q/um5vQ+v+i/PxOFcATYECtyydKX63
	hbROVBtLLdYlyPpVGikv2nZ7mKaQ9Gl7hECrEJVfbw3dMnO42D5x0lv4gyDLXO8BEJhEnLYrUP7
	jaTh4V8wHqKD1SUaicPeweN8Ifjqp9FELVM7xlJKgZzHzih7Fyx6LmLj6g3hfqVlSxAe7z/R8+3
	Gt+SZYbexmUzZeM5f8PHX11518uww90MZtgC4Ysu6tOSyLY43aXNOT+TjSXUnyjlqa8YMOoypea
	mk3keFcvKzlfqBzdYXtbYtG7NwGzE1luug8rNwMFLQ/5bSbCY+dFEfPBvke0Lept30+BlK3LQ1k
	ROwaiwz3bIyuaVKloBELdU94lLw1I
X-Received: by 2002:a05:6a20:a124:b0:400:b04a:1798 with SMTP id adf61e73a8af0-4156281dd2amr9222815637.64.1796579359838;
        Sun, 06 Dec 2026 09:49:19 -0800 (PST)
Received: from prodesk.jp.hucpa.eu ([2001:f70:ac0:df0::454])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce14ac081c7sm535461a12.29.2026.12.06.09.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 09:49:18 -0800 (PST)
From: Tomasz Figa <tomasz.figa@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH] net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
Date: Mon,  7 Dec 2026 02:48:41 +0900
Message-ID: <20261206174843.34371-1-tomasz.figa@gmail.com>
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

QCA8K_REG_EEE_CTRL_LPI_EN() is used as a bitmask in qca8k_set_mac_eee(),
but was defined as a bit shift index instead of BIT(). Wrap it in BIT()
so LPI enable bits are set and cleared properly per port.

While at it, move out the fixed offset of 2 bits, making _i alone
wrapped in parentheses to address a checkpatch warning.

Verified on a Netgear R7800 device with the QCA8337 switch on a port
with an EEE-enabled peer that with the fix, after enabling EEE via
ethtool, the MDIO_STAT1 register indicates the MAC requests TX LPI
correctly.

Signed-off-by: Tomasz Figa <tomasz.figa@gmail.com>
---
 drivers/net/dsa/qca/qca8k.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/dsa/qca/qca8k.h b/drivers/net/dsa/qca/qca8k.h
index 956338893032..c33871f63cb2 100644
--- a/drivers/net/dsa/qca/qca8k.h
+++ b/drivers/net/dsa/qca/qca8k.h
@@ -174,7 +174,7 @@
 
 /* EEE control registers */
 #define QCA8K_REG_EEE_CTRL				0x100
-#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)			((_i + 1) * 2)
+#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)			BIT(2 + (_i) * 2)
 
 /* TRUNK_HASH_EN registers */
 #define QCA8K_TRUNK_HASH_EN_CTRL			0x270
-- 
2.56.1

