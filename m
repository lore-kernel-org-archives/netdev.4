Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877574;
	b=lJkNURxumcMjXvYcdakhAEJAKHgPD/aPO06k67I0uB37hjaW6xWn6zITna7xDK6gIKn0
	 GZqAq1v9GMjH1JEe7kbFJZfY6cNFnAsUCXEQtw/rCIv7zd2PlYoMK2Rt8ZLlYwYMJDEij
	 hyA/thu13seFyCoFPaswGE49AfRzoq/5NgqaJQn3SNPCt+SEsE1hN0luRyJkMKIvQlZyh
	 ylaRGAr8yhb9Drvg66CVKgxsk2Nxj7779Ac/i8JwQJryz2NTl+vPFD+neN5lpI4XOyrhI
	 78WRqHWKODgu5iMJUHHoVVOW0dWm3QNV02tzOVdZ3IZNNBeO7nZkWGeAomVV3W1CAFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5jxxAf8y0u0b7NfdSR0e5pUtGpO/h5Zr2/xzxihz7ks=;
	b=XJXdo/pk0Vopgmy9aP0iXLWP3pIxrlH8vdOKY+QyzjElT4Z6v6qk7gLBqJPI19ehB4QD
	 7Su+SJkaWDi7D2KgeIfF54IvkTPGopIOFYGi7Qv4w4So8oOk2TOlhOF2NwQeOLOrYSice
	 cgHl2DI5FjVBSVNxEFMZ8uerEf2dj13NpVwZ9cytYuB/FjQorqzlKU4zJAUJ1TSDawtmK
	 C6D6bbQzPLvla+3g4MWDezy2ZnQhb5eskPx0Yb4H1+XXUHWAyyJKgTPaVdRPiYenpz7qY
	 jNl5JA+UfprN23mOrdVrLvBQPNQR8Qc5ExLtVpML2Jxbrw+XS1XptVCGO8kgw6rcNkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="B7yrrX0/";
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19833607EB28
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19833607EB28
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7yrrX0/
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56031b4d70eso92391cf.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877573; x=1798482373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5jxxAf8y0u0b7NfdSR0e5pUtGpO/h5Zr2/xzxihz7ks=;
        b=B7yrrX0/mpt8DbMPuzAx833gA4bC4qTdcBQ2/nDR+1XMeDgAumVk3BkRQpy9eL0McE
         7yC+Wb+ylPFUYjqCIZ+OcjnNXVCL+yEttXsaQaN2GVZ7nzBO7ka8e4tdBKsr+Tsx9fKf
         dRMkoL9vadtPoUpphC2LqOcOJLG+FScMrl8IplCeTU9soaq2I51Y6QpokEJC6JLQt640
         sty6EwnCxR0R/cMWGKibu9RwaycbNQK7VTzsT431cnQWXb9Jukybxu0s64nvWOnusPII
         2ToNUT2RilQmP9nkaPM5PSwQQIapktaLvJsZyQiYkUjYm9ZwEjRdOMBFbG1OYA0Sc23e
         9ToQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877573; x=1798482373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5jxxAf8y0u0b7NfdSR0e5pUtGpO/h5Zr2/xzxihz7ks=;
        b=B9J7Jhv/2Ei5f3H/uQsJgrmm1bEMCy3uTtZcVkaYK5UxTzRT15So9xVA2EyY7N3JXQ
         3/Zsul8uTy8kEhvrtQ12wcz9I1lukn85PSrawJF1oBRiEokndkpycNyHPUFhTtfGfi7C
         /dvBHV/GVU20KJxKJIh3fuNG81/MGmJWBr+1Cj1QCYQKv9NK+M1TIvuY40k2MEhMpbKB
         oGiSGKSv94U39JHqA0cHZxMRBY4bu3ZscZtQY2AIhP0bYk/BKYTbFA0WVV+n3620iAYx
         oXISUbA0a99jgN5jU3gUIJZqk8HjdW/gseVq5IQ4SvMBaE6QiykSIgOSq0ZfxpIAdHHH
         e2Hw==
X-Gm-Message-State: AB4q+uHcMCkiYo7vdD2CxKY3838duybFdase/uatsUNmdhQJvJG2a4Ab
	Ytwd/GR9WohZq5aDOfbJzDciTJrXc2Y8vcqY9MuML2+puumBHll2tsxM
X-Gm-Gg: AZFdTZdgAJcmw9kQLyNPs6SS/VWtGmED4flnw5E9javUrmuxC6AWqYzJiisEnfrCbDh
	Sgy/chmdLqV3d5cW1dis2DEYNRIaT9GxkNqQQ7gZw/QH+Id2FBl0gZ+GwsGbx0kzbThENh9yPkZ
	7kBaDbY9dCipBsRXqFq6z9Wa8O43j2Nw25TIiM4fLFac3qya2MpXMlGwIdH2aMLzezd58/drMNW
	p4vcDI7cpo98fsMpl1zehNoYMGYcAq5s5cDw473F6HsTMTYg2N+2YRZOJF5Z7zU6tvpUH4medni
	0uxyWF14oQiOHPCYrqAW5+FeiItZRgoc+rRYcGKwFOGrbzfke36H3+mqm/WkxpmFRCceODOVZB9
	YPxpqu7ptAyrfzvPj4lMnk/57IpaX0foHnpwu1limN3TzncVIFs1mD7FNXPo7z+TIF0rz7ysR3B
	BYfcbUJ+MqoiA8thfTIoaL8q9DLkK6u3A/rBXfYpyLdEGTAYugm/Kzdfv4SjnZUaskF+SNi9CCZ
	NkdU8tl3D16XzFQOPEJwDFbzID08NV5FW8Zy1V8BI9/z6l5OOMEtDmPuQVobeuD8UGBL25/oKGn
	wF+dgOABHmyZDKa+K66ozBsAHB7PSOy/Ob+1SSyw20SaE2VWx6GGJw23RS291dgJOy3RilPmFIV
	HQCoVYggPcBkV59liMlmIyr6n5A==
X-Received: by 2002:a05:622a:1a91:b0:55e:afd7:a73b with SMTP id d75a77b69052e-5606a688e34mr145672321cf.21.1797877573055;
        Mon, 21 Dec 2026 10:26:13 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a66bfb4sm69948291cf.19.2026.12.21.10.26.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:26:12 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Subject: [PATCH net v2 4/6] net: mctp: serial: handle tx backpressure without failing the frame
Date: Mon, 21 Dec 2026 21:25:58 +0300
Message-ID: <20261221182600.50250-5-ndokutovich@gmail.com>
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
index e30b58eb0ae4..d084efd59a46 100644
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

