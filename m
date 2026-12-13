Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203136;
	b=rhLHoigaBN4+6XCtbNKeiiQ/j9XdrFKzw8X5AxLJuXgWEPnIgYbPmwbuR7I3qY4phN2f
	 rrWWUEH+w7STfzV4nF+PsBsnkKM3PJQuHUVgD9x9faHD5KePO5Qea9ccNYokMWoLFg19y
	 D/QnpdHfsLVxM0r7cuDZqqI1S0YJ/mW6oQudqVF/2ta/atitMz6FNpf8fl/m2hyaCW6p+
	 igQfFW5DbczU0eQveZhIdNetX0pZzeNuZqEoypi67IrY1wo4tOHz+Wspp+Y6YXnTFV/q4
	 HyaxIa93TE6wxjfhGZijjRiIgaJEh4YoI0nOZFLc5bLMFmiFigdH7fn2teV6OgJ0ibQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AaGCDYQUWmBwUpBytpMVRnuwUdKEnLFHjHvi3ynlux0=;
	b=cw3KjuGOX9KHYEW4U39WCfC2Tsv9fpeHxnf2x6rthWify65KDe7SJZBllIieoX5XWRUX
	 j7yglQeVm1W0btCrrylcI/DIOZ8FBT55oXkifs9P5qOVJbn3tPW+l6dyiJh/XLX3BnK1R
	 vZt/2s8BdvV37Wp3Vpz4cX28ogfHwJHdeL0XUO90yEhrpEa5FkgjhVq4niHEBBGFRqLxe
	 aMKtT5ovsFl6nV0xMAcyn8P1tVyJh58EyoLYGsv2l3FbwX6yyc81N3bl6GfDkk4Fumfpx
	 gjFTyvm+izKYr9TPg8A16XhRzw22xCqAnhALFc15fh/SefaJU0pomZNYPPhCvnmzo9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMiKepKZ;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8246606A685
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8246606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMiKepKZ
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2761c69fbso4800472c88.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203135; x=1797807935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AaGCDYQUWmBwUpBytpMVRnuwUdKEnLFHjHvi3ynlux0=;
        b=eMiKepKZxfVpx+k1itsw5HSChAyLTA0lM6MQjY51PalPA/plYM6nhcf/aqzwPXWnv2
         wzWhQDP6O/zvi/6eEhV2dwOPGV0Hos+h4WmpyLsyZFuLOdYYdoZYrUhpzpR8cxZUD3HT
         PYB0oXG9c9nIbTKXEYHIsikm8XJewUlybduwMils1NJBuJXSukw8WVcDhHzt5B357HBR
         Mxoa9NH+thEndt8gyOekLBJwhWHDv+nzNbeTI7xIXgHLvOCgMln3+j7KfPz8roBee7r/
         YnrOEwriEtftDUz+GSae1Hfr2Ne9fT9eK6vqr5Rt68ywy5ntXiZJVuTkl5MYBuq9BXy4
         Zg/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203135; x=1797807935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AaGCDYQUWmBwUpBytpMVRnuwUdKEnLFHjHvi3ynlux0=;
        b=2kp899ta1p76QNGBCEXVg2ltYNsNLtTOz9g8h52kAZDs1llH7Km4XorjNa6H6X+61g
         T5sb+O6Hqpz5knDzwBrgOLQbrMkk+2vOmQpWpNVxFTpoT4gMPv5BXSx/J8hPLtTV35CM
         ihB6ufcMPFDf0Y1wwzhPZgvhi0ozRM9IXCkDB1pCxVp2OaXOHbz7n8RDf4+3sZpULa6z
         cY2dc8SepB5H1xur+hae1L4JwsUrX4VYqJvOmVPIPu/YLitdQrK4qLX0codXEiiCaSUO
         /iWDbOIbyeMCS8olGgcTowT9WNjvI2uOGzv4fCEWe/vcQIBvPTwlBOCi1+JtLhzOYvJj
         DmXw==
X-Gm-Message-State: APuU4Z9VYYcyxbd9QwR6xhJKZ9IOcrNVq7+fVzhywf5b5HKFRuGhRmVh
	kAbQ1tkb3B9XEj0NBSoxD3OjQrU7WesYK07W6ZRRa3lqExFkCWO511gNUmAe1A==
X-Gm-Gg: AZFdTZfPAK7VH0yewyjVrBLjG9dc/e8RkJKN+vQhNDR2LcR/98HEGI9LnjGnAk5yBq5
	heIAyyBbFlSkt97pkMheIFpHpSvdadiCAx/sPsxwsRJHGd1OLBQkpwmTetx9pCWmZi23r01ByBH
	lFTRe4z16BizsU7D+SLEQs+uKgG3osXeOjJRF442SQ3OpKr9bE/zCcbmB+hX7/e3d4xkJZ3b0GX
	HRpV86MjYaKBz8Ev50lA3Vrbf2l/GcsEsCbzVJLZvkrfkRaBEP3zYM1y4YdPhdgTTPq2kL8AlI9
	+HerQqkiBrUJJ9srfvkDX5nIe+owSNE8Nb0OPzZDit04G0573ZpU4iymGjSRBHwTHD5sYtvizHy
	5SUtStL6DyIH+bovdr566bJuMP7Ub/rMzFzGUtPm2S2Qxp+U89PW4MtG5Xmw6x9UnazM/xHGZfn
	gtA1uBBh6X/cFD9hpR9TAIBgDRe7bo1XjEiXjBIyM8+twSIBrN7mFgK7v4oCr6r69TvpCEBrNlN
	W7+YerwSlAHgUvsdK7dTtI8t+P7hvnVYRBJNEtHznIpfZsYEm41kRd13hq+VMCVvf4cjiDphPAa
	KLyGtEzV45L0hpaE6DgM2omA6nljp40+gd78uku1AqQByzWUbB/07f3i6JzRk+mw2ktJp4oL7zP
	vN7H3dxY/0j8KgUHDrLnX4HjbQwvnAUuUHzF/y73q5iF1EQ==
X-Received: by 2002:a05:701a:cc41:20b0:1b2:6d5b:36bc with SMTP id a92af1059eb24-1b621bc9c5fmr3963576c88.23.1797203135104;
        Sun, 13 Dec 2026 15:05:35 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:f1fd:eb00:2fcf:8370])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm17902188c88.10.2026.12.13.15.05.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:05:34 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 07/15] ip: fou: do not send the request after a parse error
Date: Sun, 13 Dec 2026 15:05:21 -0800
Message-ID: <20261213230529.2107201-8-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
References: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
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

do_add() and do_del() ignore the result of fou_parse_opt(). After a
parse error the request is still sent, with no attributes. The kernel
refuses it, so the user gets a second, less useful error:

  # ip fou add ipproto 4
  fou: missing port
  RTNETLINK answers: Invalid argument

Return when the parser fails. The exit status of such a command changes
from 2 to 1.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
Before, "ip fou add" or "del" with no port, no ipproto or gue, both of
them, or a peer without a peer_port prints its own error, then the
kernel's, and exits 2. Now each exits 1 with one message. Nothing was
added in either case. A valid add and del work as before.

 ip/ipfou.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/ip/ipfou.c b/ip/ipfou.c
index 8c1e061a..2fc8a14e 100644
--- a/ip/ipfou.c
+++ b/ip/ipfou.c
@@ -192,7 +192,8 @@ static int do_add(int argc, char **argv)
 {
 	FOU_REQUEST(req, 1024, FOU_CMD_ADD, NLM_F_REQUEST);
 
-	fou_parse_opt(argc, argv, &req.n, true);
+	if (fou_parse_opt(argc, argv, &req.n, true))
+		return -1;
 
 	if (rtnl_talk(&genl_rth, &req.n, NULL) < 0)
 		return -2;
@@ -204,7 +205,8 @@ static int do_del(int argc, char **argv)
 {
 	FOU_REQUEST(req, 1024, FOU_CMD_DEL, NLM_F_REQUEST);
 
-	fou_parse_opt(argc, argv, &req.n, false);
+	if (fou_parse_opt(argc, argv, &req.n, false))
+		return -1;
 
 	if (rtnl_talk(&genl_rth, &req.n, NULL) < 0)
 		return -2;
-- 
2.56.0

