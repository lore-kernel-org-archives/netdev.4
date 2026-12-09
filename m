Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778017;
	b=LQcczoYPrX9cs/cbSHzsg+7QQS1WHqRpNy9fgO3GPSkqfKSyfom6dD98CKYr6yQQ2Z6g
	 1zxiRzGWtZ9VUDZOZz3+1JHKSUNZR1nCVduCTtUlPL5EzUHD8mar1WGqXoyXqL2XLUOZB
	 Cpt4h2DIIhM+LKi2G1AjXf0BYBrpSy6/VAlAH8stGC576t+Iw/FzbKRHDCH/q9UZfRniJ
	 T7Ucpua+DIX6/N6NE205ealHmpeuv3u0c/QlXUrvPcxP6boQ8Y5uymtAmEUpqFyIiDYwy
	 TkGE+mXU3RnLNiwh1mjZAxA8ZLYYyIQxcBV4y5Xrz6Wa955v+IX8EG7JmrprcgBWNFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Bxbf3QY0wAsy4yYrP/etm9zPdZe/ZJgcTHyM8FuWbk4=;
	b=J81dVwBE8JE7MZSSQyn9o5YrlP2/xNQ71mic5AE3TprQ40XR5RRQLZY7eTPMC+h5giUq
	 E22o+MwAaTNfSuQunco/2/3qnXnyDF/3XqUE/XLUBPdCYwLZf54ofv8DKE41K8ieF2L6h
	 cbR5PVAQIxDvaLNLBRmZ0GCDOaBlIJWw1PqkDhmsX3z8xKGiU1Om0aXUOVrmJ5I5InMEH
	 rK9QatfehYDVbpcAynnHg/nuDigST64Up9t4hw9U/aZ5hySUdNga48NfbI4y5xEYptOn4
	 FTcm5rYbqVZ88dpHDpsgSHcCGqjDg4YK7X6WSgbojvslu5kEPUHtHbzpOqg/uOJSIlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m03eLr7z;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7047A606B1D7
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 01:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7047A606B1D7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m03eLr7z
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso660319c88.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 17:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796778017; x=1797382817; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bxbf3QY0wAsy4yYrP/etm9zPdZe/ZJgcTHyM8FuWbk4=;
        b=m03eLr7zu4Z7LlJyF66AKnIZcmiJFuaeFAtcqW2h66hZoF5qzJ6aZGG733niwN6Wky
         M2oD2uOel13IFhyzSkMlff0ZJixOJ/s2XhZWcmJQ/5XxoJYq6k/vrXXIfLkprgEv54h9
         5XiBWjqU8EGiDYF+Dppjym3P/HJFcFDqkhjrYxb5RMVe1xEfXtaGhALzL9DsMU+0cIvH
         PruFCgTHK2aFBegoHgH5PBima0qwT34Bhtmjm89o05CbiKG8e+U4j6KMYCrzWc8xKNuz
         NpeqeSJiG0xYxlCunuzAY1mIvAh+zRnNP3CKs7smqbTw+xk9GB/sGRH/ExmdP4MG/25v
         91AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778017; x=1797382817;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bxbf3QY0wAsy4yYrP/etm9zPdZe/ZJgcTHyM8FuWbk4=;
        b=gKili38/W1SbWg072rDDgbnZGzwrzWwJoM0aqd2qeEGUyT+pO2Y5s4kdQUywPeaXC8
         Luj/DnC1ck3EtBhr1P6cp0jhH92dt604lKh052jpp3wLZbwFjsdfxCPkAtcktSLSWluO
         DjgeJmuroy1dsEk4SgbTxa5BUCQgmq8Mv/Ix9uGUQmNTX2iTBgpmvEU1gtlH8bQ77it5
         jwQm4IdlFbal1Cpe6dmL4cNQZTMKzVcco6TYP728Gx6wG6OAId0/LGQXku6GHSjweyWK
         SiWDNElb9t6GlqBgtL682KhvZKJlkC4sLX+ttNl+kYnGp/bZCoHIwsfxtDdpVU9X9hs+
         BgRA==
X-Gm-Message-State: APuU4Z9ENCl0gswofb+4CZkLwsykIvcP95r1RBUW34V5yxqnM38JT7Bs
	KsvvkxH7e201fBRslRflOsR9fs4rfO88Vm2dVW21olog0NnrdJL04hO15h8yiQ==
X-Gm-Gg: AZFdTZeN0qGBWgcnggu4PBPVQBFXuwGB00sYriQf728sYJsbv3/Im/nUVjocJ8gP6fV
	SLH9c41Wbs9+GI55GjnCCS3lglcz/2Oef/4dBrhj7SyjCj239EmJ++4GXwj+ppV2XJ8FPwJv8e+
	f1+5S+4c02al6qWxADRGAuq0k8EWZFyElaaV045CPXRH8r0S1cD+uwaSNDmfGb8rzZAmTM0W49W
	nQn6TiOrDFrL40tT89316asXdqcXKKUqm169JD5R7fbHIkexWQLNCY62BEw0dA9LOZRTHHg1LjO
	wWRU2MwvWcrYAQd5BVczopAM7kSfw8Qfr0I2V9Uh9S/KFRizRlIpRpUHbVlRHpJ875/8ykS1fSL
	P0RfrTwZQRtxP5GaumK6UzK3kwtdIXz4s2YFig9Cxrcc1QLqLDVYZ8IlWhQhn3wyu1kSBI92HVL
	whvdABlvk8oOCkutcDL3rRq6UADiaGkHMUj4PV0xxe4Ecy6mNQrzTguhI1k2fmJsXf2cWK7CxxT
	gu7TUrm6XcAuAH+Od+D4cmucAkKAtFEnVNef5225UyUHXL9Y62rhqU8T5Qr108IpLBBonddvCjk
	H5NpyLljYW9jaAjQnQ/tKyVlgXzPBlDRXEFiQRxoPV3A0rlr4Qw9HPBijrkQ3DaMmhQ7JZthLf6
	wlluKwd1HeUmzbWmRdfE8fvlPartQCpY=
X-Received: by 2002:a05:701b:4247:10b0:1b3:a22c:7f37 with SMTP id a92af1059eb24-1b5fe8e31f1mr805932c88.39.1796778016206;
        Tue, 08 Dec 2026 17:00:16 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2b5b:868d:da64:3608])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm2322035c88.1.2026.12.08.17.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:00:15 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2-next v2 5/5] ip route: reject an rtt or rttvar that overflows when scaled
Date: Tue,  8 Dec 2026 17:00:09 -0800
Message-ID: <20261209010009.629310-6-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209010009.629310-1-dave.seddon.ca@gmail.com>
References: <20261209010009.629310-1-dave.seddon.ca@gmail.com>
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

Check that rtt and rttvar still fit in 32 bits after they are scaled by
8 and 4. Today

  # ip route add 198.51.100.0/24 dev lo rtt 1000000s

installs "rtt 463129s".

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 ip/iproute.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/ip/iproute.c b/ip/iproute.c
index ce7c9ef2..5f69db4b 100644
--- a/ip/iproute.c
+++ b/ip/iproute.c
@@ -1332,7 +1332,8 @@ static int iproute_modify(int cmd, unsigned int flags, int argc, char **argv)
 				mxlock |= (1<<RTAX_RTT);
 				NEXT_ARG();
 			}
-			if (get_time_rtt(&rtt, *argv, &raw))
+			if (get_time_rtt(&rtt, *argv, &raw) ||
+			    (!raw && rtt > UINT_MAX / 8))
 				invarg("\"rtt\" value is invalid\n", *argv);
 			rta_addattr32(mxrta, sizeof(mxbuf), RTAX_RTT,
 				(raw) ? rtt : rtt * 8);
@@ -1432,7 +1433,8 @@ static int iproute_modify(int cmd, unsigned int flags, int argc, char **argv)
 				mxlock |= (1<<RTAX_RTTVAR);
 				NEXT_ARG();
 			}
-			if (get_time_rtt(&win, *argv, &raw))
+			if (get_time_rtt(&win, *argv, &raw) ||
+			    (!raw && win > UINT_MAX / 4))
 				invarg("\"rttvar\" value is invalid\n", *argv);
 			rta_addattr32(mxrta, sizeof(mxbuf), RTAX_RTTVAR,
 				(raw) ? win : win * 4);
-- 
2.56.0

