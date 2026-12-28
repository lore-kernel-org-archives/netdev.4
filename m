Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441612;
	b=MfGISkJZkHb7e5qM3duRYBHvARMsEg+53jWC0K77hNcIX9sPYuOR9NJKvpt6z3Rl5yXd
	 +Or+mCD2o28Sx7pYBY/es0mhkrvli1FwDO4PPDqHMZPOyYmS2tXhabx7AQNS0zanUISro
	 7/JgeyEsfOfHRDl5KG8x5FuiTM6cv5sUX48eY+/izt8zXmpKuegLheHjWj2Soin9VYV5I
	 zg06LfFBqgXsQM8298oRhCAB0ab+d4wQOuaL8FPHWMpZOqQQWQeSQu/3DYtZkrrW1Q4st
	 H2QdAprkzKNgT2KDL5j/gr1GvcwXp+NY7jyiXWnvT74O1lx2yKqUYrOwB+DZN8M93Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j1RzMS5d0z4QBOg0YT1i1x3h2ZuxyD9aVd8BV9BKH9c=;
	b=ZaUBoJgMGE8bpW/xdStQPccv/I8doqKRl8nnJHEL1wWsffLuLCH0OP1aCUJNXchpNKmo
	 Bft+AX9VHVoGaSRVEN+4/gU2R0wS4vAoUbGsbqTRoggaw3kInuTlIu0GcjtoAFfSPFGa8
	 LnoCGOlrFV6+hP5sJd/NJ8+l/dbVB7nu7O6X4/umWrRxw2EOhDVW4gTQv76x/5EViXPuD
	 ujLjOw7zibcaGRdKm9Ri8NOiHYDpULM80rIajWQkILP1+1npgMcfQ9T+laj113oZdqxdf
	 XEHU8sfngk58F7qezMZ2Jj+JBHWfoabLf8X+RopUcOwbzjsf7th0sclJINGeCAGO2HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Fpq/wxrp";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE60606A682
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 07:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FE60606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fpq/wxrp
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce490455db2so110458a12.0
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 23:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441611; x=1799046411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j1RzMS5d0z4QBOg0YT1i1x3h2ZuxyD9aVd8BV9BKH9c=;
        b=Fpq/wxrp/b7GigL8o1j1EMRTq2U6/vTekllf/IA9lWHU/l5+glg5Rzq1qaiKqmN26J
         L0mWkfs0bAMyu5mg+unoV85B8l3KXBS6AspWgyhS5DE8mmZiPmjgbmNA5bzXeUvKx0MI
         Qdyw2lGXvvazl2c2cz2+DKc3Dl1VWgy4en048xvPhDOWifacRM58otuhSPYdQi10GF81
         mu24y8B5VHP7QLUSzRqbZh7kZcQIhmcwXvMvY/GZFfKEbbx6RFpvy5KCBtPJmoA0oTRw
         bNdOFbjwkAzXG/Lw3LVGZjt5G3/IhgWb1Xbzmqw7/k5JHR4xZBWI58j9cQ1t5tiZRS3W
         NCIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441611; x=1799046411;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j1RzMS5d0z4QBOg0YT1i1x3h2ZuxyD9aVd8BV9BKH9c=;
        b=QA9SvllJdeUSFNPflxXNyc22ynBRKCKVlk/HsOrg1UrovHYxwak47/pP+YVpuerHHj
         kcNsjetTeHRbp1E+UvfUTriEIVtkr3pDkSy45bD/ZiAQS38RYHaE89tr7xmS3Wl1yWPa
         ZrmARaCsN5WPRr9cI0ckQV//CRpS94GTAqu1Mhj/0PS4WypCU3DUCPMbBwZUfqsJOE99
         vabL3DCQml7gEE11GNGdKM2ZAfc3BQLit7EJLigeBuv3UjkTM1/sC26ILmzgZGZ0iYtC
         RGtRN1+q8E8c4MIV8Z21xyALiFOnDkK69IuBYtfF8a/qvbEYJAVUuGgd/hThjkO1reTA
         Souw==
X-Gm-Message-State: AB4q+uEym3a3YnChcUqo4pEeWmSJbZfUb7/82dE8d9WMdhzRTTHEzq3m
	G8sGdPo504kUy8xVCvs0vAYDSF00aPeG+ImcYyBlo2Mi+9FK1gl+dKez
X-Gm-Gg: AZFdTZeJZvzpKZLirukwUwKH9TG4eQjrYjny1E7MKHme2ujNd09qPnSV8BZHICqKgSK
	iJLdi6YQ8nsGm0u99T90H0Z/Uin95nOmUYBr+uyy+I8JAjVFo2RufsNvYJvFqsi5YQ9lwPw13we
	BW0sUd+Gvqs2MImqnSbOhmikuvYQhUHC7JNmXHNahoJQSWj1kgQRaVtOnQnbDSmt6COJzfsuDCd
	9NpcMOiIgkmP8C2cYEzVuY6tekvx9HBEB20stNcWGaOmyEJbi7m5ayZFIekjUMfLMAZFhvmYMb9
	jUJa2S9ieCDaejhk7Uyakzn+btGYlQoXYZu+8AtZz1h9wyjSbPo7KgNHlpmE9yQ5w29OCVlPQXg
	UBwYxPuPSxoIS32sFEISgCP76DHknTzxQwrmDJKEZV2XrzwcvtKuoSp3/+VwKMOkMGarYXz7fKc
	vAhP2bmEaLaE+sVO1jSQoKb8JrDRKb6pyyipi9bReHc3DRvou04shikGQxal60Tz6DoLz/7WTOS
	JklokMYHED/RojgJZJhlaRxD0kfBvvkbjvX9wM2zy21y/qo1fvgB8N+LUgTkXbcEBRTPqolZUYC
	BmqAFw+JDyY0HtEP0QDFlWf2tYh+0d7egol3
X-Received: by 2002:a05:6a20:c786:b0:42f:2215:ddc7 with SMTP id adf61e73a8af0-43067ae65bamr13494950637.7.1798441611454;
        Sun, 27 Dec 2026 23:06:51 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm19310342a12.23.2026.12.27.23.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:06:51 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Krzysztof Halasa <khc@pm.waw.pl>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v2 1/3] wan: wanxl: widen card->irq to unsigned int
Date: Mon, 28 Dec 2026 15:06:33 +0800
Message-ID: <20261228070635.1922244-2-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228070635.1922244-1-0xbeac@gmail.com>
References: <20261228070635.1922244-1-0xbeac@gmail.com>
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

struct card stores the registered IRQ number in a u8 field, while
wanxl_pci_init_one() requests the full unsigned int pdev->irq and
truncates it when saving card->irq.

If the platform assigns an IRQ number >= 256, card->irq either wraps to
0 (causing wanxl_pci_remove_one() to skip free_irq() completely) or
truncates to an unrelated IRQ line. In both cases wanxl_intr() stays
registered after the card and its net_device structures are freed.

Widen struct card::irq to unsigned int so free_irq() always releases the
IRQ that was requested.

Found by the Sashiko AI review of v1 and confirmed by manual code
inspection. Compile-tested with W=1 on x86_64 (0 warnings); the
IRQ >= 256 truncation path was verified by code inspection only. Not
tested on physical wanXL hardware.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/wan/wanxl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wan/wanxl.c b/drivers/net/wan/wanxl.c
index c9873f0..a1c6d2b 100644
--- a/drivers/net/wan/wanxl.c
+++ b/drivers/net/wan/wanxl.c
@@ -66,7 +66,7 @@ struct card_status {
 
 struct card {
 	int n_ports;		/* 1, 2 or 4 ports */
-	u8 irq;
+	unsigned int irq;
 
 	u8 __iomem *plx;	/* PLX PCI9060 virtual base address */
 	struct pci_dev *pdev;	/* for pci_name(pdev) */
-- 
2.53.0

