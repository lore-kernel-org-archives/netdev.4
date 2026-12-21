Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877571;
	b=Xvc+CcFQwmYQXGeqpeBDlXuLN/8wBcaqv3SsOGigewT5/vxhw9AcMPdvarpH183eEB2F
	 rMsD7XwFrmAlH3oayjplT5s8BwAKBJiHw7OrPY0YoZ3CT64UZyF4Ti5k07RoozbT4FJWW
	 VYl7U5mqq02TaRuK6ki40P1sRt2+YpZtP5Ps4CecjODuvHpARPFyqrQNQOndGqQdZsur6
	 g9BU9lA0Uq5dzABJwnfWR3NikjRkVB3V9kTnu29a+Ny38sqqewYarUwq2Mgkbeo9dLo4q
	 stle4NJ7ORqEaanoQVWLEaQkqLgpAc6Dzu0nysB10NZhU/Gg3j19aabetKHuFfYIZSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wuBVmGcepEeMBDdZWBBGvQ9ul5QncO2hniPs4xLB3Yc=;
	b=n5BFQyUzd+EEEAn14gcp790tfZMylizeDz98Su8QAlLWaw4FlZMrID9GzPmCgzUa191c
	 wqppOTweXWq0yZXxydif5HWPZA3Lr9lPSeQz9RAO9Z4du+6159qxqET21LKEofhOC3vPK
	 5Mh+VNIianC5SigrOSDPjl8ibuwUILXgQGzAV4gI2RBQMmcAotW6l8Wztz8wTpOnxmc0u
	 jzcNfcabO+245CBaFQVLm7IqEU13IruM9H2jBB97ZVgTg1P5VXEPnrnIwOTy0+pHTkohj
	 yUcDIxE+dovwr2NWTUhjmo4crjggAH+kt/W6xsM8i1NdHMBJt/lQNfBHliuOoxe6bow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQ0FhF0R;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318EF606F9FE
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 318EF606F9FE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQ0FhF0R
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-951589aea94so258490085a.3
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877570; x=1798482370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wuBVmGcepEeMBDdZWBBGvQ9ul5QncO2hniPs4xLB3Yc=;
        b=tQ0FhF0Rlz5P7oh+q7MBQrYwa7F7RoPxbOkNYyfnQ+GOW2jtSSdyIs6lYeOa7ri7t5
         OXp5QRluEX0zZnUsL8aNTRv3XCZS2fbLSkdAnCl9cSsQCuo9A0x8RL2DhMW+uZpDue9M
         PGS7nOxsP8zdmUzGXxHH16qF8d7goqSrslzJ+oHfEUzcYhYS/hcDiu3Yfbc+pzCk7wlL
         U8B51Ecf0k76kwPGsmTMa9Xoq6euSTlyTy/grneqW5ZYyUahUFOLaVw/fb6P8lwMJ/5R
         uqB/uNk2bbTg6Y6YmrIZ52EttHy9QKvNAXhmnSN9GRUgpEOw9HJ/IdzL1QdJjOnJ7QP2
         iw/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877570; x=1798482370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wuBVmGcepEeMBDdZWBBGvQ9ul5QncO2hniPs4xLB3Yc=;
        b=Y8Ilk69FRADnLWERJUU2BR5JuaSuiSf3hQQ5AQubtNP2H8FLQZW3tQxvInWDm2DJOo
         A6hFkwvcEoAJPvphvHv+c1bksc2lyo1fKyD8ueyMLY3IbwsnIfaXlcBx4nv+cCmDCVuY
         OREBMxmYReQ+n5u+b4Yb+OoDCsjh5UbGnAIOdehy1arV1m1QLAU9mllb/Y0oYtxvA86j
         vR6zhCkylHqIZZR4zxt9Mg8COWYHS068NJU/miDfUNayTyhDFPc/WeC0GXZueSa0Wp56
         zLbKcqN/TjYTnJj8UOeq49q2otRwGODpGi19bR9CgLsZOPUqyZpcpkjnaC39TkIQOxlm
         ZWQw==
X-Gm-Message-State: AB4q+uF5muWjZ5JsJdQSMZJVjdIIN8rU0w6sH6gnZMnjdDn83ijHgabQ
	fn3O8qLxBZj2EsaP5W9PXyFG5G778U9zimY4geRS7W2ula2ZFLxynphhHjIHHrD5thM=
X-Gm-Gg: AZFdTZdX/WWPAbZuKd6fRI+1EH1CLQ52C6pHH84NlPIDRlJ9gMg8qDVpqsJozyV+LJV
	0BQDHb5KXLAQ5LlhKCw48N+RNe0H4bMylOBzq5GB3sdKYtWwzEIcG9iXKzJ3Vx3SWEcBm/3Zzy6
	OLvgRJ3exlC1pUpYqwgW9lVBJ/vzR/NkiSFXVp5jYdF2DppBW552Ew0wfqkPLr+o+A6IuO6808r
	BI/Vala0CZ9wkDNKBC+n1hUbHCluY2QQDvAuiJ55Dc70JR7Vk3hLmZETRZX1POBuCftgzvTzz2x
	Pqe+AAKECInQ8hig+ZfWCVaqnHypioFeBqqBz+MK3F0KzbU69/CGSo3piLC598UEFLiViNZG/m/
	3O5XCymzABLXG78dzAMOwfov6s5S7lvimFX/xiFToAi6gLCeZ4bgq9eHP+WVCPd55SKjWqXYj/0
	fsPmbxDgecRQTFsRVITaUaCf90NIh2ODiVzOWB2s+BsvNPX54v3d8WtWUAV82wCQ1XQ+tUZgybJ
	48MA1Ky8bBX/g7aaAXRi45kN0PaMZOa9yejWaalIRSkZFzJlOEEDB1xaMAyLt5BUHPJp77dDI7Z
	ljHoyZcMxMSKskaZfeuJ0hDPLPGKvpZ5xdZauZFnwf2J0UDiWomUiAszBENxjR8aFZDyp8z18lK
	4aMlXaQG6dUVqUxHAvmyeJaP3Ig==
X-Received: by 2002:a05:6214:5544:b0:924:9470:5938 with SMTP id 6a1803df08f44-92494705afemr51296856d6.0.1797877570088;
        Mon, 21 Dec 2026 10:26:10 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248fb96536sm26410096d6.4.2026.12.21.10.26.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:26:09 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Subject: [PATCH net v2 3/6] net: mctp: serial: fix tx state transitions after partial writes
Date: Mon, 21 Dec 2026 21:25:57 +0300
Message-ID: <20261221182600.50250-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221182600.50250-1-ndokutovich@gmail.com>
References: <20261221182600.50250-1-ndokutovich@gmail.com>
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
index 0cf6acf216be..e30b58eb0ae4 100644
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

