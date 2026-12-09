Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855565;
	b=Hue8bS9Iveg494twUkyD2wVt8BbzFte/pPIhBvztTR046TsNTLDkcjL+G3uRHOcgB4of
	 lYN4D58jKxdtDLaOT5kYzNx8rioG1Q8dG41YzwJKQsodbxIPtdmlPJvj6JM/Patj1cNk2
	 R0YpQndwlq8vRrvtN23liPHBVFwr45DLYYrnbQ+5my3OKiAnTGonfEQCHiv+b0zeOR1XA
	 YFHXfseV1/TMtgx98t9CHFY0tPq5dWe5jbqsKHKpMk9o43rWNsIhPN2kxV63aq5GMTwKY
	 rZRiOLq4/EzM/zmQxUKfypDpL9tzTqHxIXN68n/UoiK87PoBPxOvOzOrw8CF1P+7hdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FM4XvmWDf9cCE3Nqbs5N7k40SUXT/TdrNH+SW/ZmVyc=;
	b=StgXY0gJ9hyTUj0xT+7iMrOVUD3M2BW5yXLkmxujRNj50IyUKIPBzIoDe582pANKLFt6
	 GEfFC3NXRuGDSKPxDIsqVNV1zn1YR2eaaBjx255SfpyXZtCYM2c154bAA7AcY6bPkgrFg
	 HuSCsfCDPK/DDb70CTWwzKt0kh1gZiti2da13aYvwtqw6e0GtheDppag7ug9u1TMHJteh
	 VegYLzIoVZehc+loUq0WnU24d3QwP40OAQ+JSpjKGsDzAMRhr9N2f3l+DLoaGJW5WsgQn
	 SzYSb3YA3NMtO0/F9Su5DbwyVdlC16ly20igpR06gk99Tj07SgxhouAUFAizJO30OvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGd9yPDb;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 433F7606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 22:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 433F7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGd9yPDb
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so1023308e87.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 14:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855562; x=1797460362; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FM4XvmWDf9cCE3Nqbs5N7k40SUXT/TdrNH+SW/ZmVyc=;
        b=jGd9yPDbd9gvqJtmqn6ij4BYAPhnNUukGjy09kin6POA3Q3Z9lHigZgLudKRI4b1HU
         +0SBiYZCewdZ92WSGyof5FGPvyF8DRhl+r2aUrXLqzl9Mn5zv+XLdKF6X7BJlm+p4ewt
         k0oD46ZOYFlGODwxVnEMNcX0Q6ADb0hnMEGABPRj3iIKYbCM5NMLk51rI12uZq6H67ve
         XeiXbJvQeG9xtyVeuQHsZYwiyHYcy+5PJxZuIS7hYw2YQwFdExlEXQu0Cj59sb6xTeK0
         kRmso7cvYz56yWg7f0ZOUJwKbpDOd3pTCABnPWEWtsnW4jH2HCr0QVQ1dTaI6f386p4l
         FpBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855562; x=1797460362;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FM4XvmWDf9cCE3Nqbs5N7k40SUXT/TdrNH+SW/ZmVyc=;
        b=xk0U3Y5Hny4WUIauKGj2kvpxdrLqynCbrvXV6IfRn8IUeLLv6SZ31jyK76bbfHo3xI
         d7CLfaYGdOToOIoyUGEgpwG+Aih0sPZAndwTETGoNDDuzZS0WmC6xZFxGThqhqfD8rCC
         Sts4bwLzxa5uGnvW6yxrK0BEkjqCGYY8NkoolKy94mftl0qkHdoUIMteGVQub2iYJYZN
         jGoZAPhLY22GicKyV1E2ejmdfrHP1BWXisMt3gu9dugD8aZvk8a+gR3GCSzalyr/aBft
         skIv0R1wlSltfGjgH5qULhJfxSj45s3DHDloTX3SUrUVVHAGRI1m7T/Kkb9IHK48ZkrK
         ClTw==
X-Forwarded-Encrypted: i=1; AL+hErGi13bvQhhHhTXFvkq1Z7yi/mPt3rURsUJFtnHDlTd4J9ehFklj1xMI/T01eednoNyON9OBsbQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDbRtBOMSXXs4IHE4HxIEw+jN3220dVeakKqr7FvXtbAmeSiib
	2TOiSHbJqEh30XH4IigFJAuDdU775Jbwio11tQZwBr3Na4ZMVuAF9qQ=
X-Gm-Gg: AZFdTZdaJEk9S2waObIufSlWTtnMtGe/YX/A/F09on3ruB/puEvODy43/vjKAbMQ/Iq
	0ue/twFcHsYCj1cgaSjzXqOqG7qS12L2daDT+8WL5XGGHrIk1MbySxKG95O3/FcyC6O4micQepg
	+yWTc322IHwL4XitAybBX4aN3kFmETQe1D52E91vbZFBN64aUF3DZboXMBmEJQAtKbRrun+ung4
	sQNUoS0lYjyEVH+rpPqSFfXlOMg5iL8LPuKFwRA5KqShj1mB7J0C4SdQuTg6Vohp5l4ByJNqOTB
	erkknOnRqM/Dy3Zba8QhlhfLoFJLubdl2KPNBOnl9a+XxV3E3X60voKLakGCEvvG3YqOCfV5+MP
	uZwEt3tclT0ZZ1DZcfm/X55+1yAemt2o5agI48aUewtWqnPqW59fVhJN/k9nfY2yVfOvnVbpsEu
	yvZyimzbrBlZ+K0X10XFiKcawWZpJn/hVZhEbiE78ePJEzoSVqqD0zjvEopYXhSoQWfhgbMqwQ2
	CxTve0nUQzCgxwlRIqlk7J06YPgKo7odaxq6CwDSOD4/3vpn5YdrndgpJ5hsdKF4HUvCmXrucIa
	JETdRlQWbEka/Qz8TXFz9BlshOrxiimGZTt3NQkU1zcxHKqhqR3h+Q==
X-Received: by 2002:a05:6512:304a:b0:5c1:4a42:fb17 with SMTP id 2adb3069b0e04-5c3b4c1b405mr963272e87.59.1796855562452;
        Wed, 09 Dec 2026 14:32:42 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45e2865sm816593e87.56.2026.12.09.14.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:40 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Thu, 10 Dec 2026 00:32:18 +0200
Subject: [PATCH net-next v4 2/2] nfc: s3fwrn5: i2c: Enable the supplies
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-m52xq-nfc-netdev-v4-2-b757b24adcca@gmail.com>
References: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
In-Reply-To: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, David Heidelberg <david@ixit.cz>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Asdlerto Korry <korryasdlerto@gmail.com>
X-Mailer: b4 0.16.0

Get and enable the optional supplies before the enable GPIO is
driven. Boards that switch one of these supplies from the SoC, like
the PVDD supply on the Samsung Galaxy M52 5G, no longer have to mark
the regulator always-on.

Signed-off-by: Asdlerto Korry <korryasdlerto@gmail.com>
---
 drivers/nfc/s3fwrn5/i2c.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/nfc/s3fwrn5/i2c.c b/drivers/nfc/s3fwrn5/i2c.c
index 783c87425..c13cfab8b 100644
--- a/drivers/nfc/s3fwrn5/i2c.c
+++ b/drivers/nfc/s3fwrn5/i2c.c
@@ -11,6 +11,7 @@
 #include <linux/gpio/consumer.h>
 #include <linux/delay.h>
 #include <linux/module.h>
+#include <linux/regulator/consumer.h>
 
 #include <net/nfc/nfc.h>
 
@@ -144,9 +145,14 @@ static irqreturn_t s3fwrn5_i2c_irq_thread_fn(int irq, void *phy_id)
 	return IRQ_HANDLED;
 }
 
+static const char * const s3fwrn5_i2c_supplies[] = {
+	"vbat", "pvdd", "avdd", "dvdd", "pllvdd", "tvdd",
+};
+
 static int s3fwrn5_i2c_probe(struct i2c_client *client)
 {
 	struct s3fwrn5_i2c_phy *phy;
+	unsigned int i;
 	int ret;
 
 	phy = devm_kzalloc_obj(&client->dev, *phy);
@@ -160,6 +166,16 @@ static int s3fwrn5_i2c_probe(struct i2c_client *client)
 	phy->i2c_dev = client;
 	i2c_set_clientdata(client, phy);
 
+	/* The chip has to be powered before EN is driven */
+	for (i = 0; i < ARRAY_SIZE(s3fwrn5_i2c_supplies); i++) {
+		ret = devm_regulator_get_enable_optional(&client->dev,
+							 s3fwrn5_i2c_supplies[i]);
+		if (ret && ret != -ENODEV)
+			return dev_err_probe(&client->dev, ret,
+					     "failed to enable %s supply\n",
+					     s3fwrn5_i2c_supplies[i]);
+	}
+
 	phy->common.gpio_en = devm_gpiod_get(&client->dev, "en", GPIOD_OUT_HIGH);
 	if (IS_ERR(phy->common.gpio_en))
 		return PTR_ERR(phy->common.gpio_en);

-- 
2.53.0

