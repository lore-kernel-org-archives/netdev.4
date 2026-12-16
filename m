Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445819;
	b=VCQVkQ6wCOFoetzyxuok1xHJRMNi34gc1Gh9vBug0J8MMfngX1gVHYfu/W4BtjP2QXAl
	 n37ETXvLOk5fltXZ+o5DEsjO2GMNKqGQhJp9UUDVEAk8gCUk/AiHU56Rdlj3n8WNVzxZ2
	 CXomuReApnWnoNaT5drLv/auCSy1yTz/0JVv3/5dKk+Z3hUrSlLi/FtaelbNSo771VlnG
	 h29PJ0+p24miGI5RAsTCo4QxBJ4iiLJNkDFPZJA3RM7qxxc3x1NyvCAZjMR6uqI7oFL2O
	 t5fFTjddEj3vIBtuRK509HHjnyYvgbh4KefrJEDv5PXZN0wqn308txXJ+wjbHuyvJzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oJDTS3ks27ytzUkLOnlA4jA1WnMRFrvSbFEBwApAgTk=;
	b=xlpwyvWjryUMv7T8haLtcZILSpkN6GpjfI5adpW24Ds3yp1NchtfKwWmaubaGpeH5S6R
	 G5v8DkBoGhQ+dQzcD6jalMeeEpAroO1Ob84+r3dArmQjJIbwo+H2G+FQG5d3etXMQZUQN
	 5rdZGzmSt3555NtkiMvN+51DQec1FnV/r7fK+8YaNLTQIdeHuWoo4oJk9/WO+b53oqO8F
	 CUb5EqG+i/l/uvoS2/Cuwni7AlvSAJV/6Nje806FrRK5sr0quxpQef4FHG/UCIVKQgQ+O
	 ZS+Pmv1b56u86ALZuFY8y5K9G9a0LN5a8OKVoOInpGQDRshX4Bzkcou/WBlDTMHvCBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P/drDp/d";
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D779606A326
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D779606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/drDp/d
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-945e6d9ceeaso219942285a.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797445818; x=1798050618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oJDTS3ks27ytzUkLOnlA4jA1WnMRFrvSbFEBwApAgTk=;
        b=P/drDp/dVhm2kxJbEvU7Cw3weWYDWo+VXiNUdLSutAXR1hWhACorFwyy5xh4RjHwl+
         0jXoFv5S9I5D9o0JAovw1V+oK+HEvSBUlKQp786i2adIKuc5vWsxRnJljRj1XEC5Chmi
         Q1cSL5D8g6FF3RZtuePyO4JTA8LpoqeTfU9slTTw/ZDjFxdjcBrkoXgUbaWwevHLABhD
         u7z5U9G+/Rn48WtIZ+SKVTHVVNGIIZglq7A1X0vghaofzDPRS+TgzWWm8dcq8X0bqWFw
         +y69og4g6Ybi+cKDEOr9YLS71K6o7nLY8YQAUw1h5bxXVaGXiigika8JF2IXADklErxd
         KbuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445818; x=1798050618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oJDTS3ks27ytzUkLOnlA4jA1WnMRFrvSbFEBwApAgTk=;
        b=i7EKjBmbdN6hpNsjXh1rk1BkKbwSzJwOXxsSbmnclhxxFb7Sgv9cBv9c61klrudEql
         hgn4Bg1WrMAfNZ68Ng6uYVjZBgLohd52gs+hkAWtCur1hQOvAaezMhtk9QS1GEZ91i/M
         bQMzhAOcb7jpGwPJy58xy24/Dglga+RBCF4mzjtcQr2xpLXL2FL5w9vINXoDlbD17QJS
         XPNtS1ciMCIFecD5ISwXVWymOXBL6Jql1nkcHatSS3ezsIfcWOcu6GNMA8O4vNMJdLsS
         Gjo/cW4sbkEopMwR+CIAo2kT/0VGAEga1utxcCn4E1h6GT8uLv/ibuZSlX5Zm3jkMBe0
         gtpA==
X-Gm-Message-State: AB4q+uGYgm5C0iV2s45+eRJvhL53d55tC0CYldIKrY086afYec3EyDYh
	go7XUFr0u0+HVWz/RkWXoM/j38lYYZ/YPJlVwLEFij81iLgMAUl3dbSwiP27fReLkIEiZRZw
X-Gm-Gg: AZFdTZeCkcpkkhjpj8CGnhERF6+QkOth3bre9gwQh2bkevGV9uu85ugaARFLeV7ELT/
	RaZ3vDbqi1PcsX7ARlZT+wG9O9UQD35iNcEPTtj4cGHPrbb8ntYe/DHfcBvmZ8+b1YAYvYkvq39
	Y8bOVfTPKACKXRQ+BMo/rieQzaNeLCuGMxgChV0J9DkK8aW9pGkXtFsAPgLtkFrs7SVK1cGkP/2
	nuhXC67SufKcm7nLhx7znW677uN1hGIh3k0uT6mIZb0NAyS/PRqKB1td1JSLvRUxDIeMZrH3oit
	Gpbi7lDuM1RB4eZQCbRD2QqCut8m/iK92CUUcjBUgFEWAu0C2Zj6aCuaMjfMp0eoMUfZVK5KQMs
	7sFfjuEqOY6pPaVLcDeJoSYUGTE9IuCobDx6BFBudOmme1qA3cBfmIc3F1QLfVxsMVDYYt2Os/m
	oCTBPJOMnBK3EcApWdKazq6+l6IBnzzctxt9VHhq3rsr2Czvw2iRtAmJCI8cypWq32+le5nvcNU
	F8RgYFx+T1Hkw0udCZlNIyVUS65GOf9putmQTLDCPDNPNm/huKNGC0XWOR5TTP2IQ4JKGPG/QiC
	A0rvSjID90VQCEMPxL31fdxbTBJxWnGDnkBz46LGun4ZGX44jeEuIbhWmTHPDubjrHXDlEiuHk3
	fJmsV9KPmvKktdcT4jxg2uZnr5heuIp9E3XSFMeiVO41MUFs=
X-Received: by 2002:a05:620a:4448:b0:94d:713:da4b with SMTP id af79cd13be357-94d4952e0bfmr622577685a.61.1797445817906;
        Wed, 16 Dec 2026 10:30:17 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f174353sm232269985a.41.2026.12.16.10.30.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:30:17 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Subject: [PATCH net 3/6] net: mctp: serial: fix tx state transitions after partial writes
Date: Wed, 16 Dec 2026 21:30:04 +0300
Message-ID: <20261216183007.55-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216183007.55-1-ndokutovich@gmail.com>
References: <20261216183007.55-1-ndokutovich@gmail.com>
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

A short tty write can leave the transmit state machine in the wrong
state:

- STATE_START resets txpos on every entry, so if the header write
  accepts only one or two bytes, the next work item restarts the header
  from byte 0 instead of sending the remainder. Move to STATE_HEADER
  before the first write.
- STATE_ESCAPE only leaves escape mode when the payload is finished.
  When an escaped byte was written only partially and more payload
  remains, the following bytes are also masked with ~0x20 without a
  leading escape byte and excluded from the FCS. Return to STATE_DATA
  when payload remains.

Fixes: a0c2ccd9b5ad ("mctp: Add MCTP-over-serial transport binding")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 drivers/net/mctp/mctp-serial.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/mctp/mctp-serial.c b/drivers/net/mctp/mctp-serial.c
index 6b6a2bda3760..96f7b0d2f4be 100644
--- a/drivers/net/mctp/mctp-serial.c
+++ b/drivers/net/mctp/mctp-serial.c
@@ -120,6 +120,7 @@ static void mctp_serial_tx_work(struct work_struct *work)
 	switch (dev->txstate) {
 	case STATE_START:
 		dev->txpos = 0;
+		dev->txstate = STATE_HEADER;
 		fallthrough;
 	case STATE_HEADER:
 		buf[0] = BYTE_FRAME;
@@ -151,6 +152,8 @@ static void mctp_serial_tx_work(struct work_struct *work)
 			if (dev->txpos == dev->txlen) {
 				dev->txstate = STATE_TRAILER;
 				dev->txpos = 0;
+			} else {
+				dev->txstate = STATE_DATA;
 			}
 		}
 
-- 
2.43.0

