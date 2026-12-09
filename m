Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787464;
	b=Ml7Mh14LhRFc7rd0G4ADpu7CiNfFVKCtV96YpSQyLznuZpvmi9l+CoR4BjTw6RzIyMAY
	 i87CkkIXVjjQH8/GPR4UEWk+Hq5xRaWFNOIgkrJT5RpqLidjBEcPBXvPZ5MI3QN267dnP
	 p4BjV0X79thLERW89bVf1niTaFYoYMOnfpMBB1B4fWUlYneb7s51tdRKcGdvas/QitVYY
	 kV1ZG5Nv1m7mHzZ8Jvc/9UpWshvxtrGDH2WWt3x3/H3c86y+9LCJftJpyZvxnyuhJaWOX
	 MY5U91E6f9AZbA+vJQ3Zl5jfwAxywYI5y42kGqXkkALWe3oxGXUAMvCDL1fy7i7GUZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XSkdeHZFs7xDVVZJjLVPutaJiR5qBsCDS+zrLTGqC/c=;
	b=I+VkqypXSzGdE0PP2thWswsXHJ3fA2u/u4DhfYI/kKtu48bMWlV/h98Wsl1lP8mFjah2
	 On6u+moZxS7OBtZuxIqcAdgTleEOyX5qWWu4a+XKBeF3+JpF2L4QhSAmwcRFJYm8+Tigi
	 6CC+zycXWjvL6A2oWsD+CoIGnPalty5f08IV5IsxG2oYAjKq0K4T5pJjQs21ucF1nNkYh
	 8RzE+u6cfjTaZrafhwPnZUw6PG7e7YGiWfNDCKEe7RoPtCTdAFpP5zNhykO5PGOttpkSa
	 X0MVf6AxHQH8i95sJvbS4gGZeBT+fDnnoVGCutZiXGbH/6SWf9WtYu6cxMTt3BNdnQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ld2SpK1M;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3D6606A33B
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC3D6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ld2SpK1M
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3874cf36e63so769692eec.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796787463; x=1797392263; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XSkdeHZFs7xDVVZJjLVPutaJiR5qBsCDS+zrLTGqC/c=;
        b=ld2SpK1MtGKvOImetoZEpMZva8jQBtNOacRqM8qH/mnA7bwX1l7HWYGOwT8gjEGRVk
         IqhDF6YcgrpkBVAqUMsLAeeRpM6MchK31MiM9Xrymuhs58c+2dgKCgo9dg5kZT8xFAf5
         4won3M1Oc0ov0UvNBY9/9xfkyZhdTg76F7wKj5hSY9zzZYS1lWn2MxyVYXuvecQo4odC
         tGqDUvV24xDIrYB66R4Kg9uQDaCBZld0V0DK+XqpSa+90R61+zaBaRTL/0xGCt+wnpg2
         YWe/MHCZrXOpL+iS+KfAap9sgEatiVOwKhH/j4E1POKolgd0DrQN01C2zGzjl7tV+Six
         qg3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787463; x=1797392263;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XSkdeHZFs7xDVVZJjLVPutaJiR5qBsCDS+zrLTGqC/c=;
        b=1hQMQ6Nzd6+s3fytOBMLSrVkExjp+k6Va7nhrqNfXBKUX/bARMTYmSLF2TSkMbjnVu
         qNEShbXuY1CPZLP84vPfBqOIYefqTPpD8jmjhmzqkhUM2pTDFVkr+2N04dJAeC358iua
         0LRjSpiTQcC+p3OR8K1pB8yXig+H1ngzrHdg66pSkfkByxsmLL2AJh8iLvQPnelitcQK
         8f08ccF6FOoF3ZKHEag1gUhL2JjjSZk1tr5/EQCgMt+2f2d0e8nEId9ASYkLp0h9lAAW
         Q8ynW9Pbg4VwLhwD2jcb8QT79B+s7vYiHK1UOSQIqTmDzuswfvIiO9eAHHZv1859sbb1
         XBAw==
X-Gm-Message-State: AB4q+uGZ/bm4lhmCA/yAFsNQsvWEuGBZ/cx011+pZhD6rAXgBRYMk2t2
	KscCufCRXmBZK6q2FsXuCQ5cE0wJNaEGS/uqOpWtL03Hlt1S/rxYnWiSC8MdyA==
X-Gm-Gg: AZFdTZf0b+P6iQQUtU0vfWYSX0msuOatAWMOigHqKYByfq0xaBrQ6CDJZCGhwJ/Sazg
	PupCWTYlro4A20bHHOuw0s5T8GrG8B0RMrhCUdUKFMlS9hv57AZG844LPBYCvfSNaqcNhSiXSV4
	eFt6+A1H2xc4aJK3/rYyrcbuxsVBXxgz69G6kjijKw2z5fWaXGS2BF1OtL4V3ZeCCkWVRcpxhpc
	tjnANLmlUAUq+LmWX9J/mUZyvIAxycod8k7ZY8PgSxA40ywUxL8pael8gk+x577AecePLRO+khu
	ZhUlUQ/FDAisHhIjQGLXhF2IHwCwymvDc16rORxlG23oqYGQ76qa5RbWLOR34WmVJrLeqrOlIsb
	od1gIAkOCeOc45k/AHvLhWmWUdKU912aSNBqcPn5Mz1G0vpB9jPinsZly09+ovU8ZEUCXN3czuE
	H47jkvoNVPcMHBuAamg8w2jdYtSnHTweoQxOkw5DaxD3nAOY8KPyLVzjNQ9IyHzr3ey/mvHleYT
	cEOukJqmnS0CfGLju0w5sj/N6kEBhnlM6qiM85+JJc9kOWVfIcf8yogQMSZG/V8Ds2ayRlnpJuo
	T3DLO2OPa9wlUpgU22Ui31+EbboPZddGPWlJN9TpqQXjUKjUJdlu3Pt9JZfGIFocql6Rxga3kzM
	7MfSUdOs40aBeyS/R+ydQRV6hB2XvMKDLtwQe4/yJH105dQ==
X-Received: by 2002:a05:7300:e9dc:10b0:369:5583:bf4c with SMTP id 5a478bee46e88-389bc3ae415mr1489602eec.28.1796787462791;
        Tue, 08 Dec 2026 19:37:42 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2b5b:868d:da64:3608])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6bacesm2956930eec.13.2026.12.08.19.37.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:37:42 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>
Subject: [PATCH iproute2 2/3] ip xfrm: bound the anti-replay ESN bitmap by the attribute's length
Date: Tue,  8 Dec 2026 19:37:38 -0800
Message-ID: <20261209033739.2472028-3-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209033739.2472028-1-dave.seddon.ca@gmail.com>
References: <20261209033739.2472028-1-dave.seddon.ca@gmail.com>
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

The ESN printer checks the payload only against the struct header, then
reads bmp_len words of bitmap, so a crafted XFRMA_REPLAY_ESN_VAL with a
large bmp_len reads and prints memory past the attribute. A stock kernel
sends a bitmap that matches the payload.

Bound bmp_len by the payload, printing (ERROR truncated) when it does
not fit.

Fixes: 0151b56d1029 ("xfrm: add support of ESN and anti-replay window")
Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 ip/ipxfrm.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/ip/ipxfrm.c b/ip/ipxfrm.c
index 37754672..193e3856 100644
--- a/ip/ipxfrm.c
+++ b/ip/ipxfrm.c
@@ -877,9 +877,16 @@ void xfrm_xfrma_print(struct rtattr *tb[], __u16 family, FILE *fp,
 			fprintf(fp, "%s", _SL_);
 			return;
 		}
-		fprintf(fp, "%s", _SL_);
 
 		replay = RTA_DATA(tb[XFRMA_REPLAY_ESN_VAL]);
+		if (replay->bmp_len >
+		    (RTA_PAYLOAD(tb[XFRMA_REPLAY_ESN_VAL]) -
+		     sizeof(*replay)) / 4) {
+			fprintf(fp, "(ERROR truncated)");
+			fprintf(fp, "%s", _SL_);
+			return;
+		}
+		fprintf(fp, "%s", _SL_);
 		if (prefix)
 			fputs(prefix, fp);
 		fprintf(fp, " seq-hi 0x%x, seq 0x%x, oseq-hi 0x%0x, oseq 0x%0x",
-- 
2.56.0

