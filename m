Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534949;
	b=1xJo4FjV6S8f1cq9Y5C2UEI+b3ocdk0jgT6XBRAiKUJ/6iGjPzCf1GHQP/Ijr/9ddBGj
	 SWp6O/5cz1eit4ArEqELyw89m+gXG8h/5dEBGXrVXO4WVubX0E8NjaiOXIX+6EHz/XH/S
	 yu/NABcn6oh0KfONGsKnEZ0HLU+sZ4Rz+lb+8fyZQM8nHApZ7koTON9behTmCd+YW8quY
	 Be8/8l1xEvGES07tUGZdfNDD80kQXWaXfFCB8oHmNjKZOQiT1/lcdN+C4iIg2k8Opr82T
	 8gQHe+Ojk5rXE6syqW1FLCKMZUQ6pIBc1aYsoW3BcmJWLlJ2GfnlAv65S+MWPeJ3YGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5xusT2TMdK/BClrAwNAslwMXXXpO1HXGugDltlNxEu8=;
	b=0moqSsHIvV/r9S6k58q9lnNq1pv0r8OGMaEpsE0txPrbde91lzOQOYFWGeC34pZn35GE
	 AetHYMs33dXUeZipa00zSKqDVG9utsKl73Qt441eQ4ocVNrGfVaE5AVHlz1ZVfjHMZ/bO
	 5zuNgC/AgNvzzZgv8k/MC68PeLBgoFzRkLjLTBqQdVUZg/8SYFepMYsH+uqDDGV2J4YU/
	 RTeCfffl+etL57vy2/SnN/Cef1QcgIg5ha6aQkB/7gzOzcAGLQci3aSxaPXkle1Swx3FU
	 qHQDlBcggPwS1KVDmHA6Yh5yRJdbjcpHnVYt7Y2ZUIgWGTylZRZPnKGISs16CY9xa/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qvtb9ALG;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50DF606A695
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B50DF606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qvtb9ALG
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f53ed6a424so7519725ad.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797534937; x=1798139737; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5xusT2TMdK/BClrAwNAslwMXXXpO1HXGugDltlNxEu8=;
        b=qvtb9ALG0dXKfXQnL6eqIABSddXs7/r6OZytbxNUFAYq33vtF0FiLkzzSL8ucCSWL/
         UBTIQ+YkrInpIATeqYSov0naPDq53e5bYqBfP1eKrXknTAwbs2KBdcH3qyupUHFK6uvv
         PRWH2uO0SkcZLQIep7Ic8LzRUWFZcFFIH1/yn69VsZVydtCnsJ5/VYObsOeavNBlblVm
         1+RYLADxIQ7TIde6n7wEdZaVwlV0V/Y86LM1Mbhv82jv3YW2O7Y4Z4NeaF5ASEqg4p82
         K3iQ38VzyMhfADf05cSFfM2yG9d2QuHjJXK3MhZT8iP1807jaiz+i8h0v0L+vqG75Dki
         8IrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534937; x=1798139737;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5xusT2TMdK/BClrAwNAslwMXXXpO1HXGugDltlNxEu8=;
        b=twOQCsVT+bl0WsBh2JBlgLqKRz4nddhtQlaJnhOSwQRat7lIwiHLp0lcNyBxLOlBWu
         ydjYN5oTPOAlSn4dGDr6yLh0Frp+355Jiy067RKMNGZA+Z+oO/hKx07jWFALlGQhsoct
         uZj8clSFwn8um2Dw0kQG/0boGPH84nVSFol5M0rlCV5Sks4fatwiIKJXfGBP19YEgG6L
         WHu0glShDJTYrCF8TlrXHJoIWsd3OY6jRshv9evNzpOhDoDyJu+1OnXX1mReC91Lm+AB
         /o88NXvGpyRKyDpAWl/7wtaJcA7DQeLOYaamix9mT762NA2YMB2cr7CgEI2UdCuDdNet
         XnwA==
X-Gm-Message-State: AB4q+uGXJKLGNcjE7HwiMG9YXIEdo0I8W5TuPWMuHoI22heA5W0KQ46X
	srzWe5H+38vD3d+BI665q9OVBSHmgXQe8MRtDOHABeawGC/Z5BaOLkq8YJZw0tFxx5d1K9yhnei
	NQbiPO5g=
X-Gm-Gg: AZFdTZcmoHI8GpW9mF+p+LiSv6i51TqQlfOI0bdz1MdD5TD88NHbYHCMtSOnpdsN26l
	SSDeDgSg+x1oPT3JbMyoN5uyMrIUWqFLQzl3NflDJYCNiXyzWrjz+1srZxF9VI5qFud7CDWuXGy
	gUMGCwnt7k20+9HZH12RJOpSGnN5JxiRo69LuIzH6umFN6ZsWVTVEPka4+PyNh33Dg1X1OyXOUi
	gg6r8/L0B6sEHy1jh3fMd/olm2/ZW/z87ENH6QmxidFdGVjV6pIpMGvXeUSDZmNQFeyZqwqX5t0
	7J1P4TbB3/oOGJixcViAILTdg1XWNm8oCcV/4944xNx83IU5YY1sst3IRw8plgZD9Q8B7m2vi9n
	Q0deBqHe/QNoCIqUkYPDwY1FC5wXPcnGtJo9j65Nbaq2UalFEU+gjCG5vHVPS/Mmcx3p9UuQ7Av
	czjKV4H0ePg58jLpJFYWJUoQ7Iu0qIb4zqXTxrwruYHxFsICjSyRtLQ2p0U1rRgjQ1nfgbA8g0x
	EzQpT4WzCMPETls+esg/NNxglgDCkQZvITEA5fmC4wybT79ZO3u/vo8txpRxYuyOtgx95Xr//m5
	GrrRK/FOCWQwbwcvNZvUSwrcomxul25CJPVn+ncjHkRx9EpqarosVLE3X7XiyViuGonROONRE3M
	MxGE9v7DQpGcgIA==
X-Received: by 2002:a17:903:94c:b0:2f5:3a4b:e040 with SMTP id d9443c01a7336-2f548cc8b9fmr22030115ad.58.1797534937022;
        Thu, 17 Dec 2026 11:15:37 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509ba0d91sm83011715ad.53.2026.12.17.11.15.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:15:36 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	jhs@mojatatu.com,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next] tc: end show records with a real newline
Date: Thu, 17 Dec 2026 11:15:28 -0800
Message-ID: <20261217191528.533547-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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

print_nl() emits _SL_, which in oneline mode is the backslash marking
where a separator newline would go.  Using it to end a record leaves a
trailing backslash and no newline at all:

  $ tc -o qdisc show dev lo
  qdisc noqueue 0: root refcnt 2 \

Move the separator to the head of each optional block and terminate the
record with a literal newline, as ip does.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 tc/tc_class.c  | 6 +++---
 tc/tc_filter.c | 5 ++---
 tc/tc_qdisc.c  | 9 ++++-----
 3 files changed, 9 insertions(+), 11 deletions(-)

diff --git a/tc/tc_class.c b/tc/tc_class.c
index 6f032147..5c4c2f23 100644
--- a/tc/tc_class.c
+++ b/tc/tc_class.c
@@ -368,21 +368,21 @@ int print_class(struct nlmsghdr *n, void *arg)
 		else
 			fprintf(stderr, "[cannot parse class parameters]");
 	}
-	print_nl();
 	if (show_stats) {
 		struct rtattr *xstats = NULL;
 		open_json_object("stats");
 		if (tb[TCA_STATS] || tb[TCA_STATS2]) {
+			print_nl();
 			print_tcstats_attr(fp, tb, " ", &xstats);
-			print_string(PRINT_FP, NULL, "\n", NULL);
 		}
 		if (q && (xstats || tb[TCA_XSTATS]) && q->print_xstats) {
+			print_nl();
 			q->print_xstats(q, fp, xstats ? : tb[TCA_XSTATS]);
-			print_string(PRINT_FP, NULL, "\n", NULL);
 		}
 		close_json_object();
 	}
 	close_json_object();
+	print_string(PRINT_FP, NULL, "\n", NULL);
 	return 0;
 }
 
diff --git a/tc/tc_filter.c b/tc/tc_filter.c
index a67288e4..ac580cd2 100644
--- a/tc/tc_filter.c
+++ b/tc/tc_filter.c
@@ -366,15 +366,14 @@ int print_filter(struct nlmsghdr *n, void *arg)
 			close_json_object();
 		}
 	}
-	print_nl();
-
 	if (show_stats && (tb[TCA_STATS] || tb[TCA_STATS2])) {
-		print_tcstats_attr(fp, tb, " ", NULL);
 		print_nl();
+		print_tcstats_attr(fp, tb, " ", NULL);
 	}
 
 	print_ext_msg(tb);
 	close_json_object();
+	print_string(PRINT_FP, NULL, "\n", NULL);
 	return 0;
 }
 
diff --git a/tc/tc_qdisc.c b/tc/tc_qdisc.c
index 18818fbf..45361622 100644
--- a/tc/tc_qdisc.c
+++ b/tc/tc_qdisc.c
@@ -320,29 +320,28 @@ int print_qdisc(struct nlmsghdr *n, void *arg)
 	}
 	close_json_object();
 
-	print_nl();
-
 	if (show_details && tb[TCA_STAB]) {
-		print_size_table(tb[TCA_STAB]);
 		print_nl();
+		print_size_table(tb[TCA_STAB]);
 	}
 
 	if (show_stats) {
 		struct rtattr *xstats = NULL;
 
 		if (tb[TCA_STATS] || tb[TCA_STATS2] || tb[TCA_XSTATS]) {
-			print_tcstats_attr(fp, tb, " ", &xstats);
 			print_nl();
+			print_tcstats_attr(fp, tb, " ", &xstats);
 		}
 
 		if (q && xstats && q->print_xstats) {
-			q->print_xstats(q, fp, xstats);
 			print_nl();
+			q->print_xstats(q, fp, xstats);
 		}
 	}
 
 	print_ext_msg(tb);
 	close_json_object();
+	print_string(PRINT_FP, NULL, "\n", NULL);
 	return 0;
 }
 
-- 
2.53.0

