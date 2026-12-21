Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877569;
	b=zy+GjSS2/uUmmsHKcMWcqQp/0QuLabzSWBzP0NhY7aTxGRwzg048N86fxdTr4Y7OUbWV
	 p1GpG/4wBlYh938InUYECC6mdGzyStmtcOX2l/xkGC2rDrA/TDXZfNrkehoIkxGAuwLjd
	 9KzZG6HCM3usowFeSGBSQHmGS3mSA7/AV3PFyE7y4yJyxGhhf+DhIbe9d1TLMQ1vY2/Rh
	 DOvrdalMhiVISpUirB8Lz/8S9k45JCffimXgX/IMCWNv8UW7YSgkdOdg5sj3jha+hTxIF
	 Fulmo6H4PIsItd855Y1qNM6Dcx/mfLkp/8M/L1il2y/7qT78GO7wzd+2DVFy1336vPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=msjv6rZuhuMQwiYhwKYKBKQVx4ua7Wz0UCutKdaPBvs=;
	b=jVVFoFVxnpNrCT+vxYYRMz+fOR7xsnGgcsRHtsR+ZDjbQ7yP7ReHsrypKRZCt4eJmTdx
	 3cgOyRDvvEOM6+akkBMy5USVQp+A1J6JS8YO0FBKblcsWUitazxDvwCASC4y8qRvYTbIC
	 1ghecH/xUyueeHF+NSvGwVdULXNB/SBuZvp1ZRqfuEMMnAsyu6koaDreYsr96pgw0ReRm
	 ycdDahxBCHpAWmSfEqhbg6kVh7gGPv6qZWYP1JLqE4v0YzUgtilOLps1BbjpwGqsIpBoU
	 o4X0PS1WTlv2F3EqrHX4rnOqnQZrlm1al6UxXBU1Fl6VdqbhhN0tmbbMKBMURK0cBmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEfbxNWK;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B189F6071471
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B189F6071471
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEfbxNWK
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-56031b4d70eso91761cf.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877568; x=1798482368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=msjv6rZuhuMQwiYhwKYKBKQVx4ua7Wz0UCutKdaPBvs=;
        b=NEfbxNWKK+xYUa3edYZOuxJQxivgj0FC78OrWEZejb8UFR3Tgl6bOGg7nBLh+MJxb7
         kkjmz/PUecd9Z8ZOW0s7mInGDa0rNJobTUMbtNuszuoivqfhtGhjOaA9l8bQ0iXUKsJm
         58K9YPn0oS5j0NbNm5Vft7EWFbCCD3+z4u7J6ifC427WVSMDGNJJbA50WQ6+sQ/6YdiB
         GxfcfFPnAg7+i75U6R2qO0mVcOQi3KMCkV8TTGPtBZkrepyd4ueBNtZ5Eqr5iJ4ZkVaH
         hXR/HX9jJbROZR5cPtXGUGAfmndUlzjtXzZzpimg/9+3Rz2knMFQ9yziClaE0a0k5OVG
         HlZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877568; x=1798482368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=msjv6rZuhuMQwiYhwKYKBKQVx4ua7Wz0UCutKdaPBvs=;
        b=edBF0nenefnkpOT1Nq6wYm6pfV4iFDYoXFjQvGOEbrSKmsSjjzrH9R/qhjB+3COjxo
         fsjnA8FA+oUZEWvBZQktrvi0wft1P5UHVfd2yhQoTSQwrDW4IfQjsYz0XIUkkrc8+frl
         /c2ZBFpa6RiwfdeDD4vCcUY9sV25RRlX+i4fFNZB3yJ39PAHZWb5lb2pudmD2ZleMtCJ
         OskZhK07dBAhhgXG1F6DL/IZ79MWeO6ERurwUdwRLnaLjF/ubqBZpj0swrLy7nWv8Xnj
         HEMQE4/nOhdOca0nmrIK2aT/oEi/O30ZTHOXCKohq2EbTi5Bxyt/PNJfZqS67Pqte08J
         C9Wg==
X-Gm-Message-State: AB4q+uH05Qt9Vo9S2h4GECqKajOqlSIVAS6C7YPh18AstDyAZPo7tXj4
	gSX407PQNZERZEpmGgOidT9wscqPYrFlCr3lST66SbUfoU12YZa8UQSWatmPHdIQjTc=
X-Gm-Gg: AZFdTZc1ivuo+AtoM2lgvZR6fvQe10TIp97EEcKSAvqUSKlzI/wb8rZqcNV+yAL5Yga
	LkE/L0pzpo5zAOJrccnvvYneHVzxbOCT+04bQJiD1LCIeewdQlSllycW/T64/66Yp4W+gYOqxpG
	bxEBzIT/2ojdgd/PabCG3fc5Cud35MhIChJ+NIF8RPjGI9h3ZUQO0MzTK7/I1BiOV9CqlXkvkYz
	AASrgPVVqW8IUxEE6Pl62eUCHMjdGCRDhaX5kRwupfonzGXtyJUVy2bETKPQjI5yBUk5vFHC39t
	UJ4Ey1mw5D1VnnbMH/V/xFWOGgJ2kXxOIivRNZ73bu95IR6u4gfMUEGVKmZ7DEjDexMU3ntfw4j
	jWrtdV6YXYtBJWtLCdAmNmagT95PWZAoc9NyxzXyNoQq5dvWfDVlz9LCuMfikjNAiTOB1/CmB5X
	mjWxrcyqYjrqmBIGmK7YySUQPIxwmD3Toq5gvvcsvwhEwfYOqfDnm3Myd4VaRcWEz6t3+p6uMwx
	Ysgr22F4bqY3BLCdHT6YEjjdlaAGo4nkE5Nv8FGIrCyw1+r5ImU3hA/ewJGgsnsKfSgt9wNldmj
	0FDM2mulx7ij/AX14AT3Lf8Is7/numrYoymvJJAjS5EktS4MAZG7KVijrFNSwjeqC2VRANTAKdX
	UFqykFZKNXNowwJxWCevviKW9AQ==
X-Received: by 2002:ac8:5d48:0:b0:560:6fd1:f75d with SMTP id d75a77b69052e-5606fd1f9efmr121360021cf.8.1797877567547;
        Mon, 21 Dec 2026 10:26:07 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924842dca1dsm39963646d6.29.2026.12.21.10.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:26:07 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Subject: [PATCH net v2 2/6] net: mctp: serial: reset rx position when starting a frame
Date: Mon, 21 Dec 2026 21:25:56 +0300
Message-ID: <20261221182600.50250-3-ndokutovich@gmail.com>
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

mctp_serial_push_header() and mctp_serial_push_trailer() enter STATE_ERR
without clearing rxpos when the version byte, the length byte, or the
closing delimiter is invalid. After STATE_ERR sees a BYTE_FRAME, rxpos
still holds a stale offset from the aborted frame. Resetting rxpos only
when STATE_IDLE falls through to STATE_HEADER is not enough: STATE_ERR
consumes the opening BYTE_FRAME of the next frame and leaves rxpos=0, so
header case 0 rejects the version byte; the next intact frame is dropped.
Back-to-back BYTE_FRAME delimiters and an unescaped BYTE_FRAME seen in
STATE_DATA or STATE_ESCAPE have the same problem: the delimiter is
swallowed as payload.

BYTE_FRAME is escaped inside the payload, so an unescaped BYTE_FRAME
outside STATE_TRAILER is a delimiter; the two FCS bytes in STATE_TRAILER
are sent raw and may legitimately contain 0x7e. Handle BYTE_FRAME once at
the top of mctp_serial_push(): outside STATE_TRAILER abort the current
frame and start a new header with rxpos = 1; keep STATE_TRAILER in
mctp_serial_push_trailer() so raw FCS bytes and the closing delimiter are
handled as before. Repeated delimiters keep rxpos at 1, and an aborted
frame no longer swallows the opening delimiter of the next one. A frame
truncated inside STATE_TRAILER is inherently ambiguous with the raw FCS
format and keeps the existing behavior in mctp_serial_push_trailer().
Header case 0 now only rejects non-delimiter noise because the top gate
handles BYTE_FRAME.

Add a KUnit regression test for a raw 0x7e FCS byte, an aborted frame
followed by a new one, and repeated delimiters.

Fixes: a0c2ccd9b5ad ("mctp: Add MCTP-over-serial transport binding")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 drivers/net/mctp/mctp-serial.c | 57 ++++++++++++++++++++++++++++++----
 1 file changed, 51 insertions(+), 6 deletions(-)

diff --git a/drivers/net/mctp/mctp-serial.c b/drivers/net/mctp/mctp-serial.c
index 0ef28dd3c83b..0cf6acf216be 100644
--- a/drivers/net/mctp/mctp-serial.c
+++ b/drivers/net/mctp/mctp-serial.c
@@ -299,10 +299,7 @@ static void mctp_serial_push_header(struct mctp_serial *dev, u8 c)
 {
 	switch (dev->rxpos) {
 	case 0:
-		if (c == BYTE_FRAME)
-			dev->rxpos++;
-		else
-			dev->rxstate = STATE_ERR;
+		dev->rxstate = STATE_ERR;
 		break;
 	case 1:
 		if (c == MCTP_SERIAL_VERSION) {
@@ -351,6 +348,18 @@ static void mctp_serial_push_trailer(struct mctp_serial *dev, u8 c)
 
 static void mctp_serial_push(struct mctp_serial *dev, u8 c)
 {
+	/*
+	 * BYTE_FRAME is escaped inside the payload, so an unescaped
+	 * BYTE_FRAME outside STATE_TRAILER is a delimiter.  The two FCS
+	 * bytes in STATE_TRAILER are raw and may legitimately be 0x7e;
+	 * mctp_serial_push_trailer() handles them and the closing flag.
+	 */
+	if (c == BYTE_FRAME && dev->rxstate != STATE_TRAILER) {
+		dev->rxstate = STATE_HEADER;
+		dev->rxpos = 1;
+		return;
+	}
+
 	switch (dev->rxstate) {
 	case STATE_IDLE:
 		dev->rxstate = STATE_HEADER;
@@ -382,8 +391,6 @@ static void mctp_serial_push(struct mctp_serial *dev, u8 c)
 		break;
 
 	case STATE_ERR:
-		if (c == BYTE_FRAME)
-			dev->rxstate = STATE_IDLE;
 		break;
 
 	default:
@@ -560,6 +567,43 @@ static void test_next_chunk_len(struct kunit *test)
 	KUNIT_FAIL_AND_ABORT(test, "Ran out of chunks");
 }
 
+static void test_rx_delimiter_recovery(struct kunit *test)
+{
+	static const u8 fcs_delimiter[] = {
+		BYTE_FRAME, MCTP_SERIAL_VERSION, 0x01, 0x44, 0x7e, 0x17
+	};
+	static const u8 aborted_next[] = {
+		BYTE_FRAME, 0x42, BYTE_FRAME, MCTP_SERIAL_VERSION
+	};
+	static const u8 repeated_flags[] = {
+		BYTE_FRAME, BYTE_FRAME, MCTP_SERIAL_VERSION
+	};
+	struct mctp_serial dev;
+	size_t i;
+
+	memset(&dev, 0, sizeof(dev));
+	dev.rxstate = STATE_IDLE;
+	for (i = 0; i < sizeof(fcs_delimiter); i++)
+		mctp_serial_push(&dev, fcs_delimiter[i]);
+	KUNIT_EXPECT_EQ(test, dev.rxstate, STATE_TRAILER);
+	KUNIT_EXPECT_EQ(test, dev.rxpos, 2);
+	KUNIT_EXPECT_EQ(test, dev.rxfcs_rcvd, 0x7e17);
+
+	memset(&dev, 0, sizeof(dev));
+	dev.rxstate = STATE_IDLE;
+	for (i = 0; i < sizeof(aborted_next); i++)
+		mctp_serial_push(&dev, aborted_next[i]);
+	KUNIT_EXPECT_EQ(test, dev.rxstate, STATE_HEADER);
+	KUNIT_EXPECT_EQ(test, dev.rxpos, 2);
+
+	memset(&dev, 0, sizeof(dev));
+	dev.rxstate = STATE_IDLE;
+	for (i = 0; i < sizeof(repeated_flags); i++)
+		mctp_serial_push(&dev, repeated_flags[i]);
+	KUNIT_EXPECT_EQ(test, dev.rxstate, STATE_HEADER);
+	KUNIT_EXPECT_EQ(test, dev.rxpos, 2);
+}
+
 static struct test_chunk_tx chunk_tx_tests[] = {
 	{
 		.input_len = 5,
@@ -622,6 +666,7 @@ KUNIT_ARRAY_PARAM(chunk_tx, chunk_tx_tests, NULL);
 
 static struct kunit_case mctp_serial_test_cases[] = {
 	KUNIT_CASE_PARAM(test_next_chunk_len, chunk_tx_gen_params),
+	KUNIT_CASE(test_rx_delimiter_recovery),
 	{}
 };
 
-- 
2.43.0

