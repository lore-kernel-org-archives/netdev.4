Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445817;
	b=gqg4uAPpbAdR0BxiRu2uoF/EneCk8jqvhsJm0tAci9/BxFYqlA+Xjcg66zgpG7AE+4yh
	 0htbrVsU5ad+8VFdS1hPjMMGVt1nfJ2gbJ9P7ERaiQ8vpGwnCBoWH8YM3u5RufvNdaUIj
	 6fBAI3LReXez0onQYwax17Oz686+M+flxEsMJp1vWhGNyczo6s8NC8sywTxeKwLCgBFl1
	 o+E8monxXcKKy+GbJerY03Rm3ttG+xWTwkGwaWT2GdUKpEMQp4kEFqwi4JKC6pFiux1hL
	 9E3eRozrWnXB+zkVYxtFBH4uT34ltNqwO7iNGrrNquyFkgDJQfa9HC22onVGHVPumSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NJ0fCyQI0/xXnUTG+0tPtIHazoA8SFoh6k37gYlBsW4=;
	b=Uxv5AHoaf7FYrecVJM1USWW7+0Ij6PP+WCH/PmdERM6Y5fkLHjE51CmX6i33mB7fdrcu
	 pUb7ow4EJ4xPcQVhKv1T86h5jKotScSOkA3lEgi+1nKMiULILtJTHy6k1zyE1pEeEIwwF
	 pgGjlMjG2kNea4sIvblmaoQKnLV55+I4oBTbeRf2yDZ6K66eX6apW0ZN9cB4b6d7GizQp
	 kGqvN7W7qDiPVlnCAd09rRkq3R6rONff1lKTjcFqsMmE25vYfjfSxJrCJoQsKOxiChLPN
	 zUsxc7aZHTec1kXzt3kjuWeIrjC/eI68k4BVmDLkBBmesbjW3zfsz2D3uPAFduQvOIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zhsKIZyL;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDD1606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:30:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABDD1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zhsKIZyL
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94c95320a9fso245726485a.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:30:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797445816; x=1798050616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NJ0fCyQI0/xXnUTG+0tPtIHazoA8SFoh6k37gYlBsW4=;
        b=zhsKIZyLPNJ661YkRGJ+vpGgvfNgTret2qpJCwyreXD/xyY4tqba6AzwIiIJT5IXrH
         fTG5pQJNbpQ6C+Y57ihb9nf2tTgS1uS/KzRD+zGe94bZiHG2dcET8pJ0C4pVPETgRzSU
         blQ/okRt/Ir8HX0+8eYnrsGytfQ13emG0UYadANzt7nm3Yl7gpvqnz0lKiaT13sT/sQA
         G/Dc9wwKXbXQMulOo6iSAeYy56ayBBWRMAfWrX3GJtiQCCLE1LAGBKO7yxSXmyCDYxg0
         /LYtf7pk0QcBO5aPhArazlye3sKjq23tREpzvsM4YwS+I8KkaJTNIfQBeQivEILbNFCr
         +/4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445816; x=1798050616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NJ0fCyQI0/xXnUTG+0tPtIHazoA8SFoh6k37gYlBsW4=;
        b=Ylwb9cANZtvegfM4PbnIkpTBbgC8k8keCXP0FxKDa+G0AlbRb3WPeGz6ARuFRgFBld
         B2FcdclsjVsloGUwdLV2LLe3ZtH5BZN0ZfMGBqhBQqa1mhYswyBzG6xf7EcYKkowowlk
         YunCmaDqijlF4ZxGdyLn7VhRkVA1bKLchy+OeTOFCRpPCJXBw9XSpbB+OqwUf3o9dr0u
         NXHwcI/voQdx2y9fc07AGfPz0+7FOGFY1ax3f+CVxXonOqTBCxZPpPLvX28acbB56tHa
         LKhDePyiO6kuoRf/bOXmfDdmmm+Xe3CZHnWKW5NvkO92y5xEXb5ef8k/UgmxXFtUNUNk
         IBXA==
X-Gm-Message-State: AB4q+uFvyKn+LfXu/i8WvWR1zShgSWTENQOEIhTI0VDMmn8YXveOZDLb
	eqUrjVBsXUsp0Gv+JFso30Baqs9LsPMbTbqPTp9wMITPgEUv1uT37WZQ
X-Gm-Gg: AZFdTZfdeip5g4ZbsgPcnuddB8OZwZ1Nxrq6P0sylsRBB3jj7a14xhh0TjjEL9AKc9e
	vz8mXmGRUNBpdFCFDVN/ordbKogt2IV7IoNtHDpb0bnqqPqyKRRWXANYeQkNmw8j9wP5x17Dxrm
	6myVTvktNfxPKzrNaSTd7vqvrakzStyFQ4BakCRTCOpZU/eawpVWP46MF7m4MkhymVt0xByln6P
	w2jnq382UlIqIMuCI0iaARcws6T1NWxq63r2dmoV77MJ3yaurCrATvFvEzyT47jm7iuQR4/0ryY
	MIjo4GLL+6cpzPpBabe+Co5exLRjC8NOW9loB9xPCtQPNqiim+vwC2YZxQKnKRj42BLQ5nG68/A
	H+WZv2E3ICdnm6qXEWtpCIdDxlchg3ToN38d/OgTMmH4cBsRe7xXa5rCDVAneYekKfM4w0mzm7m
	jdHS+5CURTXWRHwdUsJYr/S3PMWftjxSlsmJkvDOV1x6Dj/PQTyOR+QF/0nb2+wwViDNgE7oQt8
	ygnsfABUGWbsvFvlvSEsR8IsknuQHH6CinwWACcY2mvCyyKlHXE1wF74DTMAuolntJQoSZ/yYFp
	wg8PZAHfWN30EasAM0pAj/J/a1En8ZgIsmk3MtjLpTUXkIPrIrXDUTdopSd/08aaIxa/BASAYs1
	4yTYgywA8IOVTwpcYFnAwnFpwI34Lje6pspghTUE/iylWXx4=
X-Received: by 2002:a05:620a:44cd:b0:94a:a95f:dc04 with SMTP id af79cd13be357-94d435015ebmr668967385a.12.1797445815517;
        Wed, 16 Dec 2026 10:30:15 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df63e1fsm235053785a.9.2026.12.16.10.30.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:30:15 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Subject: [PATCH net 2/6] net: mctp: serial: reset rx position when starting a frame
Date: Wed, 16 Dec 2026 21:30:03 +0300
Message-ID: <20261216183007.55-3-ndokutovich@gmail.com>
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

mctp_serial_push_header() and mctp_serial_push_trailer() enter STATE_ERR
without clearing rxpos when the version byte, the length byte, or the
closing delimiter is invalid. After STATE_ERR sees a BYTE_FRAME and
returns to STATE_IDLE, rxpos still holds a stale offset from the aborted
frame. The next frame then starts in mctp_serial_push_header() at that
offset and fails again; in the observed stream every following fully
delimited frame was dropped.

Reset rxpos when starting a new header from STATE_IDLE, so an aborted
frame cannot leave a stale position behind for the next one.

Fixes: a0c2ccd9b5ad ("mctp: Add MCTP-over-serial transport binding")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 drivers/net/mctp/mctp-serial.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/mctp/mctp-serial.c b/drivers/net/mctp/mctp-serial.c
index 0ef28dd3c83b..6b6a2bda3760 100644
--- a/drivers/net/mctp/mctp-serial.c
+++ b/drivers/net/mctp/mctp-serial.c
@@ -353,6 +353,7 @@ static void mctp_serial_push(struct mctp_serial *dev, u8 c)
 {
 	switch (dev->rxstate) {
 	case STATE_IDLE:
+		dev->rxpos = 0;
 		dev->rxstate = STATE_HEADER;
 		fallthrough;
 	case STATE_HEADER:
-- 
2.43.0

