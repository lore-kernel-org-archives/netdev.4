Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411182;
	b=T2fpVbfgRW7AO71i6MBMebcIjpqMY2ZqazbKS9L+iQPsfRFe0VmmlQLocPNyS1nlKe5A
	 DzU7NRm+A11Vn8oCgqdG6njo0hm3JRtG4Ir8IPOQIg0MqGvAr2nTY/DDmqGC9LI/iB+Nv
	 R8UoPX8wy4yjTYhgZ3/sIzIvM2F5X0q3FjlHUxlss+ZkxLItMwZrCTyyEX9Tq4J3b5X3g
	 B+x7bjIYOK9AzEECtheRkGl1yBrwSaes1+6roq7vLPf6NRl+nMSfTorFY3hdMSoNCqoat
	 ZKgAowv0dyzcE54moH762bVrfZJf6PjSZZhxSe17oauIKEgYfqzpX7r/J5rjB0xBU9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=81pB+7IxOj1JIFRbnFGuG+Ebf120vc1g1oVisMJhAcQ=;
	b=fS/6SGY7RcM8zofghKvnvIeN9LKY7B7TVoF6ooLg9+/cVzwXEoFkHCZNcRPrI5oGeWTe
	 zR0hmWHeBPC/mHiVMWBr3vEk51O5xIy/0HRACAC9sbIrwCSrACoqr4kOdasy9VOZZezHP
	 7b1hLGBI6b/1+/MD8h6rsuS+FoO2EWaMV5b9L1sWP0aXQvzh7xsPAgPYXO2mOJkb5pg8L
	 H7ICYNYPrbSEkntSFkgkp5V2VehPTCeQGb1WyT/0gEyVFIemZDh+WGXJBXqrnV/VGcR0N
	 y5hLEFG7UR/XzuebLpRZXXFnYHWd00erpPQUfW4jXIuDJ/8vxkBsZ2waupheVm2athw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+TluDa0;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA8C606A685
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 19:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EA8C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+TluDa0
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385c497bf94so2911035eec.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 11:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796411179; x=1797015979; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=81pB+7IxOj1JIFRbnFGuG+Ebf120vc1g1oVisMJhAcQ=;
        b=e+TluDa0YWXBFu4ETHGE4MsRs48Tz6PSuHLjh9aKBKhJ6RVhtv7JVAsFBjctRjmhV0
         0IlGursjcVZxMnt5L9PGdUUnN9toYXz7B3Xe9DyAVPGujCkdOEUm9vF9Dxcaq214OEhU
         txfUFzy8XwFEcyxyRB3Cj4G45I8qxCJShvTnAl7nwGUg/v9yeeUQk//5rbW2dP34NNMN
         DfpT6izP/AgtTSbb6f9CvRpW/bCjXIXTXQ5Xw5aUoLuNMlHtbC1V7osd2HLSbGFzI/Wv
         vLlMpM/gMqJY1pM3sKx0xEPRA/8bUD7Xff9secsEourR95bA41YeZfc8BRB/InWIcPKL
         O5Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411179; x=1797015979;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=81pB+7IxOj1JIFRbnFGuG+Ebf120vc1g1oVisMJhAcQ=;
        b=tNgqU8Jan2nJv4/BuCeW18gBwq26oX7pePGAqTi0pBCh4oy4t3UPJFukaWt/hF6zUl
         RZjRmPoyTVlUIPOR3suTxR8OiIegJaguKP8bM4hdgjDi3e41/Q2RyvutdfG2jcP9ihTy
         yIlLOrbX2hzGZ2Q1bg9kzg/2bwA7au+z3c7LTJ2/TpsLZXB2Ja8YCaQ6KAH/U/9MIPaQ
         F1gFvO8CTCOBsOr5AmuwFyRV8tpv0XVKJWjOba4VBTLWHakLC/mjQgfZQMu4u51O8oos
         Lh4J5JlgvepD8FNDDVt4LHS6hf/MOoCet+ZM7utSgZnvT+UT8ZNbiTC362rEGw8mBQxH
         myIQ==
X-Gm-Message-State: AB4q+uHg28Q1J8rfIRXrE7XLDTxqFesfj+mso353syooeT5+VQPnecAX
	HA244YNklyQnc3rQD5FTokoK56A+WHJZVnv/KOlruhExgGJNcvryJsJdzHl6+SD1
X-Gm-Gg: AZFdTZd8PQZe5c5PE5gNc9q7YevCgjC3Eg2nENGTAU/XFJfaPF+uQt1UMH90B2e2AO8
	5jJJn2XWfxZRlgdd9ZGEEez7OZy/bgqakjtofsmzeTH7x+IfNNOEEt8Z3GCW4GqOSHn65W2Cz1b
	0IwBJER2u9aac4SzAMCsLPBOEqFH0+3AXf6ACyi8v8Ic+bWkYAiGgSE6rJ5SVOgv+J3Jig2URlh
	qR2lEz9AQOxl5KSawuayGGC8c+4QY+TBvpcbSkkMxjJpZPqqsPZISfI6GdNwL4Kl9rDvRspyuhU
	1UcSboMvxEXZ6xw10VifgZEL9Us+E14cxwM2SnIWoAIpMSu5hspTcEOwYXdiszvgmc71+HgKaYL
	ZBxbNssMVt5crCmU2sydPvAHk9qfkRF2+PuRoFQVH2FEWUQJj6FdZULIBf3wOz5AdtKvxuXJ/IQ
	t1oyfL7QiAvyE/t5Me1dma8Gz7ZULo12Isl6Wz+64VSpnbpI1pbUMa1gP0G3Y5JbPcMgfeFmLdh
	7qeHE9At++RIRK4Pl6jkL0w8m/l1Os5tT0ZReDTBaQv6hjjDQao0SLmDBmQMAzmlW1XBSB17V68
	UxLhM+++EpAJJxFJcfDByfWzZxzYyRwtcNvbQ//KTwYdlOLInnqBhUnQsJ6EyXKRvAIqd5lElGM
	mglzBvCwqUCr03ov/EY5HNJnp8bdP
X-Received: by 2002:a05:7301:7109:b0:387:5351:9efb with SMTP id 5a478bee46e88-38753519f56mr2493650eec.32.1796411179053;
        Fri, 04 Dec 2026 11:06:19 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:ac2:3b38:fcf4:51a7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm10400518eec.5.2026.12.04.11.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:06:18 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: jiri@resnulli.us,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH iproute2-next v10 2/2] tc: pie: print avg_dq_rate in human-readable format
Date: Sat,  5 Dec 2026 00:35:38 +0530
Message-Id: <20261204190538.642275-3-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204190538.642275-1-hemendranaik@gmail.com>
References: <20261204190538.642275-1-hemendranaik@gmail.com>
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

Print avg_dq_rate using tc_print_rate() instead of displaying the
raw bytes/second value.

This converts the kernel-provided rate to a human-readable bits/second
string (for example, 10742Kbit), consistent with how other tc
schedulers display rate statistics.

Update the tc-pie(8) example to match the new output format.

Signed-off-by: Hemendra M. Naik <hemendranaik@gmail.com>
Signed-off-by: Vishal Kamath <vishy0777@gmail.com>
Signed-off-by: Mohit P. Tahiliani <tahiliani@nitk.edu.in>
---
 man/man8/tc-pie.8 | 2 +-
 tc/q_pie.c        | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/man/man8/tc-pie.8 b/man/man8/tc-pie.8
index 5a8c7820..ec0d4af2 100644
--- a/man/man8/tc-pie.8
+++ b/man/man8/tc-pie.8
@@ -115,7 +115,7 @@ is turned off.
    qdisc pie 8036: dev eth0 root refcnt 2 limit 1000p target 15.0ms tupdate 16.0ms alpha 2 beta 20
     Sent 63947420 bytes 42414 pkt (dropped 41, overlimits 0 requeues 0)
     backlog 271006b 179p requeues 0
-     prob 0.000092 delay 22200us avg_dq_rate 12145996
+     prob 0.000092 delay 22200us avg_dq_rate 10742Kbit
      pkts_in 41 overlimit 343 dropped 0 maxq 50 ecn_mark 0
 
  # tc qdisc add dev eth0 root pie limit 100 target 20ms tupdate 30ms ecn
diff --git a/tc/q_pie.c b/tc/q_pie.c
index 04c9aa61..97690d49 100644
--- a/tc/q_pie.c
+++ b/tc/q_pie.c
@@ -220,8 +220,8 @@ static int pie_print_xstats(const struct qdisc_util *qu, FILE *f,
 	print_string(PRINT_FP, NULL, " delay %s", sprint_time(st->delay, b1));
 
 	if (st->dq_rate_estimating)
-		print_uint(PRINT_ANY, "avg_dq_rate", " avg_dq_rate %u",
-			   st->avg_dq_rate);
+		tc_print_rate(PRINT_ANY, "avg_dq_rate", " avg_dq_rate %s",
+			      st->avg_dq_rate);
 
 	print_nl();
 	print_uint(PRINT_ANY, "pkts_in", "  pkts_in %u", st->packets_in);
-- 
2.34.1

