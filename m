Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445821;
	b=aRoA0p2ZKN3qFbt/FHChC0MNf9DVj5plaeawLXMjwMhUUCup1tkjisElGT2zfkbQ6hb5
	 YN+ZvMPEEb3cojyK/mCPjdYRuGkd2VyuDDpxftEPUwqcb0mhsSd1kCSbmcDXj4LNxuDmP
	 fIc9ksHeFokGGkEDFTRyoUql/vtifUm9oz8v8ZZEQsNd454SH2BX8cO8SAPSXr98NsAg9
	 X9rRXvorhZ6+8VCUqrCeX+e3TBwLGEtal8TfKSvrO5oMRSEcpT9ajj765hrlc6lpWYvSg
	 ZnTy9fjV9j7iMB0T88MZFx8IhMP6Z2jzbaoIrThyOW1j+wUe3hTGqubKhyuZJWGeeqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=68o7sBe+iDsmW7NuNi2wHOBM/J8nHDb3/ntLGF8RxK8=;
	b=i8w66Jgcw7jsujHuvj2rcSSdkopjMcRWjuarJOZ1d3JiqZN+HOniGosokJuJLvg8jh/c
	 iF2AbApTF98bTWhxYWTSNlmAr6uQRvt+DepBRXI27agEunkbNRmfLjOsSDwJ5+gzNsUo3
	 Z4V+pNnUhQIA4B814MwrCgzF0ipSHFxaV0kwEdTXe5JX/MmlO2qNCscG0UMTod6He6Eah
	 ZzWkmKRgUG1VYQ94cJ9xULDztPd1Ws1BdpyABTvx6aXiFg4qRQjhEOA9WvXUSTYMPUUop
	 Po5fgcDy5R8od4VizYFVqBagH5+PMadzsQDwF1uTqK6PmCS5y1DV9dV22ORsMY+9dIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ysBXHlGR;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BEEA606A322
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BEEA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ysBXHlGR
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-921d2f3d65dso21018196d6.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797445820; x=1798050620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=68o7sBe+iDsmW7NuNi2wHOBM/J8nHDb3/ntLGF8RxK8=;
        b=ysBXHlGRHYt3qcSqUx1FFnZc/vSVy+3zODA7WdbWBw0Ng7Y8iMwnD57ADhqW5KnX8n
         97T92KlsYcQwqUhWf2bX6uXMWcVCloHE9gFUe2iOLnumJQ1ziNmz5IHVJWq4sLN9nH5A
         swl057Cupg5siDAJUM2c61W93W+2BE/tFRQqV7fyv7GvkPDDYNSswA/hsy93iLlX/uXp
         T3Tq1DZ2+YKt85oRmvDRKUiy3GcVhQE+OaqSPaVPsAHVijAiw4g1Q4zhDklOT6KjqBEo
         WbRxlLQ0lYGwyg9EfUDK3sKrDbeT00odFK4ysnPD5zBa9+rsLzBa3HwjrYFrPWzCAiaO
         sxIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445820; x=1798050620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=68o7sBe+iDsmW7NuNi2wHOBM/J8nHDb3/ntLGF8RxK8=;
        b=Tm8EPSkV/KqY9igQBYR5YdiY0UkkgSmB+pHG/3XZXOXwHI0SrYZxVCqyEg3GYvMWkB
         agnN0sXOqEmvObM/RO0PHMqDIRBHHc0JX9ZLnVZ4SMIpm7vSrWiWRJydKgMNvEKyNEfw
         ljaHcOXEhTaH2T3aSDa453I01ds8S4W4MFQRNH3nUWElNWD/pOtrczfjcCR7K+9TqVHT
         4HM5hMYkT6gpObPimj7v0bSN64eHZWarZ5S9PZoX07RE0m5UQvhvKYoS/f65E/kdPZin
         E4wfd4e+BuzinFeivfLEJt5ap7fsoRI3HmwZSai09EynrIN8xsfBgGAAlTlieobzhAgx
         xC2Q==
X-Gm-Message-State: AB4q+uG3yknyArqDN/c+oRrQyV+x3iVgoKnZJm7l3u6AkNow93/jWAwA
	GCeiGDZnqr7q0r0/nFZiqlD3HS2MWq1lP6OQpE1RWAcaaW0/9g3+KgRPbfC/RaR8JRNV7fJv
X-Gm-Gg: AZFdTZdx67lky+AICy9Qg+2IVTfc560pVfqQ0fKo2fc7l9eOisrbRKaFHUGUgyX1tFa
	12ybs5C10YbWI8CbCqS9mPWyjrBS5X4/5PmmNleU0bFM3hfj7mRFOuBhfIkNS80UJ761oC+5WtT
	cT6Xv3GLI/f0D/8A0dMChUDzbLNrWuqvQfpVL8JCVkN/sAU/b2c24N2vLecegXaCAQF7ZQkEEky
	K7pC5F22ScKAv/Gatu1lMrBzLAuXHDiwGQwbQuK/U2l2XQJN4guWAOuPVVNz4go1PnUGd2Wktfw
	wiU0T4OkhDN2gHIOdtjeQeZ5tq/Jq7HCrQBTEaTHPsI8Kht5MEbfeYbkASxY2N8M0bnd/kC+CbF
	yAgsx0SB7D/LItgxn4MBD/EpZSr7aRJYrkk6UFlVqBTO8I53uIY0b82iGZ1CxADDqdkzz07OarV
	aTQ8vnJYNKT32rjD0nZm4yq+BCgRdfYVrk2ZZDmQXr1/xbxyrzN4y241oyXF1gdqYyy28LMY2FC
	tlo26HAF14lEMsqfaR815BPjVDEe1GB7cKpOI2pB2WEI/ywX+fP9wcoaPkMkx7+nzB4cejoEPmw
	X92cPcwi+AvsSuALdqKX6VXBgCiAz9XygMAiK0v1hMV93F16Pp1KaFO4SsCN0xhZR2YxJLtoR8L
	6J3TSaaZb0Yxz/T2P3+qZkC5prQ==
X-Received: by 2002:a05:6214:5888:b0:91e:9b17:2be9 with SMTP id 6a1803df08f44-9243681069fmr59426346d6.36.1797445820390;
        Wed, 16 Dec 2026 10:30:20 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243586fc4dsm24001256d6.41.2026.12.16.10.30.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:30:19 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Subject: [PATCH net 4/6] net: mctp: serial: handle tx backpressure without failing the frame
Date: Wed, 16 Dec 2026 21:30:05 +0300
Message-ID: <20261216183007.55-5-ndokutovich@gmail.com>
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

tty->ops->write() returning 0 means the tty has no room right now, not
that the frame failed. Treating it as an error puts the state machine
in STATE_ERR and stops the netdev queue permanently. Preserve the state
and partial progress on a zero-length write and let the write_wakeup
callback retry the work item.

The escaped-byte path folds the byte into the FCS before calling
write_chunk(). Once a zero-length write is retried, that would fold the
byte into the FCS again on every retry. Update the FCS only after some
part of the two-byte escape sequence has been accepted; STATE_ESCAPE
then owns the remaining byte.

Fixes: a0c2ccd9b5ad ("mctp: Add MCTP-over-serial transport binding")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 drivers/net/mctp/mctp-serial.c | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/drivers/net/mctp/mctp-serial.c b/drivers/net/mctp/mctp-serial.c
index 96f7b0d2f4be..c07f6fcb4036 100644
--- a/drivers/net/mctp/mctp-serial.c
+++ b/drivers/net/mctp/mctp-serial.c
@@ -131,9 +131,9 @@ static void mctp_serial_tx_work(struct work_struct *work)
 			dev->txfcs = crc_ccitt(FCS_INIT, buf + 1, 2);
 
 		txlen = write_chunk(dev, buf + dev->txpos, 3 - dev->txpos);
-		if (txlen <= 0) {
+		if (txlen < 0) {
 			dev->txstate = STATE_ERR;
-		} else {
+		} else if (txlen > 0) {
 			dev->txpos += txlen;
 			if (dev->txpos == 3) {
 				dev->txstate = STATE_DATA;
@@ -145,9 +145,9 @@ static void mctp_serial_tx_work(struct work_struct *work)
 	case STATE_ESCAPE:
 		buf[0] = dev->txbuf[dev->txpos] & ~0x20;
 		txlen = write_chunk(dev, buf, 1);
-		if (txlen <= 0) {
+		if (txlen < 0) {
 			dev->txstate = STATE_ERR;
-		} else {
+		} else if (txlen > 0) {
 			dev->txpos += txlen;
 			if (dev->txpos == dev->txlen) {
 				dev->txstate = STATE_TRAILER;
@@ -166,21 +166,23 @@ static void mctp_serial_tx_work(struct work_struct *work)
 			if (len == 1 && needs_escape(c)) {
 				buf[0] = BYTE_ESC;
 				buf[1] = c & ~0x20;
-				dev->txfcs = crc_ccitt_byte(dev->txfcs, c);
 				txlen = write_chunk(dev, buf, 2);
-				if (txlen == 2)
+				if (txlen > 0)
+					dev->txfcs = crc_ccitt_byte(dev->txfcs, c);
+				if (txlen == 2) {
 					dev->txpos++;
-				else if (txlen == 1)
+				} else if (txlen == 1) {
 					dev->txstate = STATE_ESCAPE;
-				else
+				} else if (txlen < 0) {
 					dev->txstate = STATE_ERR;
+				}
 			} else {
 				txlen = write_chunk(dev,
 						    dev->txbuf + dev->txpos,
 						    len);
-				if (txlen <= 0) {
+				if (txlen < 0) {
 					dev->txstate = STATE_ERR;
-				} else {
+				} else if (txlen > 0) {
 					dev->txfcs = crc_ccitt(dev->txfcs,
 							       dev->txbuf +
 							       dev->txpos,
@@ -204,9 +206,9 @@ static void mctp_serial_tx_work(struct work_struct *work)
 		buf[1] = dev->txfcs & 0xff;
 		buf[2] = BYTE_FRAME;
 		txlen = write_chunk(dev, buf + dev->txpos, 3 - dev->txpos);
-		if (txlen <= 0) {
+		if (txlen < 0) {
 			dev->txstate = STATE_ERR;
-		} else {
+		} else if (txlen > 0) {
 			dev->txpos += txlen;
 			if (dev->txpos == 3) {
 				dev->txstate = STATE_DONE;
-- 
2.43.0

