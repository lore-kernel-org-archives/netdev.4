Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361383;
	b=ft4uxtTaYgzpNM04m1dzNV87BSPXR8GPr81G7/ABAWZrjCzQfCeezmFU1cI5vCBFG2ot
	 Ap2qse4oRaOnf/OSz7OnrS29Lc3IIPgv0/p5NKr/7MqAlHEkInA3pjBpR1Evk9N2XTW+S
	 9xhTRbKbUZeZ7BWqFeAv/QgJkMx8t3zbcKjcS31l2xB7UZRXRkZbri0Jr7pkAzXjLm7Fb
	 7IwGCG4RhGyOsocS+Z8NUV/zjnU+TbFBTd5CtBpKIpgd4CP902wslxIEveE5T8IalJ7Cd
	 v8PGwjYt+sKJb3AsaggV2IAVaTOkEWjxp3921UqxrpZuXRMiaeqQ3i0uWYAFxZ8ne+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nKobARkBm3jckAeWzRLINPL374n1cjc6XoeTqsHKNiU=;
	b=HmtedzXsZkeOZ1KD7bQACcWLHK5OBq5p2oao4Z2Jg7R5K+aKJFbFgxtSskHZqy+YsoeU
	 soN0/JbzL7Yd7fl7UwjL1LM/xh4CX01vvZQTDcljiZ4Pb7J4rBzojLe6ElX/lS9mphWva
	 0/9rAja6/b7kue48eMs73jykUebgNan/AoTc2V58W87tV6RjqHpbFwvm3DUCR2wgH8TLf
	 v0a8KwWh8Um14WbBgcGi/e0bwWvwqS9mW0y4ijpf5rW8UTs7R0oXrZ93K8OA+tigBkgqg
	 hbwMk0HKhZ1twxPnLuX7lEkHnRRBN7GpDOr12dJK+0z3AoZdbmr48sfcBW2TEAWxcmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xx3XOrHT;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA26606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA26606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xx3XOrHT
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so493136b3a.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:03:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361382; x=1797966182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nKobARkBm3jckAeWzRLINPL374n1cjc6XoeTqsHKNiU=;
        b=xx3XOrHTKeX/+Hi23Gt/DxX699whVp4HlA3iIgLsNDEHok8oBenN2ax2pc9Iqo4Ff5
         sWXDCQ77tAVxq2E3VpK9qlTjnpIL8m2Egpt2oLUINwdHaTenhlFPC3EgHpG40Jk8ljia
         mOoyxq61Q0KtiAtJwoeZpgSM86nRdzsRPZGxGxA7Skp7Ff/9035jXD1rveBwG0vnTvr0
         CHaeaN0wo2Zhh7GRP0VYjnIkXLEDVDJ+PdjnqRuKFqP8+wWdyWH6gdgHku2yP2nSZnUu
         DZ5/eLTSuZAOfCId3vJQ+ziQXxTbDO3JV0lkUGobeayu3Nh6JevtZ8qhdLIALXUxJM2h
         /FHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361382; x=1797966182;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nKobARkBm3jckAeWzRLINPL374n1cjc6XoeTqsHKNiU=;
        b=27r6Zl01CNcZLu1dIX9yHesDO04R1POT/4YnOtZCyuvDoSWI7XAwO6JqcljM6lkoLo
         b7l8C+mEN9TaoR16IdeaOa4+8gy56zHMfhhuUpMDUbrVNDHAEd4c/Cq0VZtS1h+5/3u8
         cJkAiaBVX50dSjEgc4Qab4AWPR5qOKgal1QdG3/Ph4mgv7hCl1+79Js1DrNA2x2EOvQ7
         GiDSI+ez4xj8s/bIfE1P3CjAHoka8y+UZJZ4gu0K1NjXGcsqE3txb7z1zvMjtRB69/q3
         VfErW/8kEbPWm7rZtY7LusXw0Z4oqU2MY22LAKyopMxRNJdIMj86ZP1kYUWL1XxwMjQP
         ELDw==
X-Gm-Message-State: AB4q+uEpAlNiYhU5BEVuYHJoStzVblxyNVFNS+O3suaQz9oWy+Suy6/T
	vCjPaknYO9wrsOxTgTPqJ27xBwpFmZS5uHrhWJBcM/fwpc0W2JrnDh9lAPaeTX4M
X-Gm-Gg: AZFdTZcGqMK74/5ZTjA1fSNtyRS8oWdSOFHig3aLILwsf8uOGWgkcvFXgar/nmHJK9M
	oMOZoP+nFU9sHIc6Ptuh/jkNpWDrPoWtOF9TO/ENS4lRQt7yePPDTXqF9Ml+FE3ysMvgt2GXu0G
	aDbKxMOT0tDMGsIagyRnwKB782tcWveqfhXE+Afv+8Njw/jGZcl/BbDXe+X/EYeM0jr6jLTwH8X
	+AIC1pXCTiSqnhh/n9DkjpZx+Ng1xjibQWh5gaMB/x+7XiyS9dbatC2a1EeVjj89kDigtBbumsk
	xu8BrBnlA+awWtKQptKd6T/Fmq7EGtlUpncIBj12p45nfMR2x1VfFP6zESNexWng0Qx+r3cPc+Z
	fzoHJhCNLa22+BKc++SidGmiM3QiCNnTGhNM3WNjC7NkQbNj19Rqb2zJ0TAaKAQDz09H+UC4Tec
	ahK6NuEAwOeGFlytNCT5fPEt9K2Vuk63kHHnpeM1EnmqB1Kg2b7TjEGmHq9bOFymJxtoWd/TC20
	WSl5MExuGbGm5DPX1E7KDgV1tY2J3Cho380wy2s8P8yGd37Qmgcd/s3PNGnEphaVjvJ5bd6h+iS
	Bj6QkKt+NoSOzysUlQoTzz9+3CcFtQYM4LFI0x97i7MiFDbvaQDXpEP016y2WaKD5SHLn63tnmM
	XuEDwF1p5xe/IP62QcFFPt1uhwDA=
X-Received: by 2002:a17:90b:2704:b0:3b4:916d:a141 with SMTP id 98e67ed59e1d1-3b9461e6f76mr317133a91.67.1797361382211;
        Tue, 15 Dec 2026 11:03:02 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:d2:60ce:e9d8:8ac8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm5599847a91.13.2026.12.15.11.02.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:03:01 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: jiri@resnulli.us,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH iproute2-next v11 1/2] tc: fq_pie: add support for printing per-flow PIE statistics
Date: Wed, 16 Dec 2026 00:32:42 +0530
Message-Id: <20261215190243.408192-2-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215190243.408192-1-hemendranaik@gmail.com>
References: <20261215190243.408192-1-hemendranaik@gmail.com>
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

`tc -s class show` for an fq_pie qdisc now prints the following
per-flow PIE statistics:

 prob           drop probability for the flow
 delay          per-flow queue sojourn time (microseconds)
 deficit        remaining DRR byte credits (signed integer)
 avg_dq_rate    dequeue rate estimate in bytes/second
                (dq_rate_estimator mode only)

avg_dq_rate is formatted using tc_print_rate(), which converts the
kernel's bytes/second value to a human-readable bits/second string
(e.g. 3906Kbit), consistent with how other tc schedulers display
rate fields.

Add `tc -s class show` examples to tc-fq_pie(8) demonstrating the new
per-flow statistics with and without dq_rate_estimator enabled.

Signed-off-by: Hemendra M. Naik <hemendranaik@gmail.com>
Signed-off-by: Vishal Kamath <vishy0777@gmail.com>
Signed-off-by: Mohit P. Tahiliani <tahiliani@nitk.edu.in>
---
 man/man8/tc-fq_pie.8 | 18 ++++++++++++++
 tc/q_fq_pie.c        | 59 ++++++++++++++++++++++++++++++--------------
 2 files changed, 58 insertions(+), 19 deletions(-)

diff --git a/man/man8/tc-fq_pie.8 b/man/man8/tc-fq_pie.8
index 457a56bb..8027783c 100644
--- a/man/man8/tc-fq_pie.8
+++ b/man/man8/tc-fq_pie.8
@@ -153,6 +153,24 @@ dq_rate_estimator
   pkts_in 6082 overlimit 0 overmemory 0 dropped 4 ecn_mark 0
   new_flow_count 94 new_flows_len 0 old_flows_len 8 memory_used 1157632
 
+# tc qdisc add dev eth0 parent 100:1 handle 200: fq_pie target 2ms flows 3
+.br
+# tc -s class show dev eth0
+.br
+class fq_pie 200:2 parent 200:
+ Sent 0 bytes 0 pkt (dropped 0, overlimits 0 requeues 0)
+ backlog 22800b 2p requeues 0
+  prob 0.57679 delay 2.38ms deficit -52
+
+# tc qdisc add dev eth0 parent 100:1 handle 200: fq_pie target 2ms flows 3 dq_rate_estimator
+.br
+# tc -s class show dev eth0
+.br
+class fq_pie 200:2 parent 200:
+ Sent 0 bytes 0 pkt (dropped 0, overlimits 0 requeues 0)
+ backlog 22800b 2p requeues 0
+  prob 0.57679 delay 2.38ms deficit -52 avg_dq_rate 10742Kbit
+
 .SH SEE ALSO
 .BR tc (8),
 .BR tc-pie (8),
diff --git a/tc/q_fq_pie.c b/tc/q_fq_pie.c
index dc2710cd..0c85e17f 100644
--- a/tc/q_fq_pie.c
+++ b/tc/q_fq_pie.c
@@ -274,6 +274,8 @@ static int fq_pie_print_xstats(const struct qdisc_util *qu, FILE *f,
 {
 	struct tc_fq_pie_xstats _st = {}, *st;
 
+	SPRINT_BUF(b1);
+
 	if (xstats == NULL)
 		return 0;
 
@@ -283,25 +285,44 @@ static int fq_pie_print_xstats(const struct qdisc_util *qu, FILE *f,
 		st = &_st;
 	}
 
-	print_uint(PRINT_ANY, "pkts_in", "  pkts_in %u",
-		   st->packets_in);
-	print_uint(PRINT_ANY, "overlimit", " overlimit %u",
-		   st->overlimit);
-	print_uint(PRINT_ANY, "overmemory", " overmemory %u",
-		   st->overmemory);
-	print_uint(PRINT_ANY, "dropped", " dropped %u",
-		   st->dropped);
-	print_uint(PRINT_ANY, "ecn_mark", " ecn_mark %u",
-		   st->ecn_mark);
-	print_nl();
-	print_uint(PRINT_ANY, "new_flow_count", "  new_flow_count %u",
-		   st->new_flow_count);
-	print_uint(PRINT_ANY, "new_flows_len", " new_flows_len %u",
-		   st->new_flows_len);
-	print_uint(PRINT_ANY, "old_flows_len", " old_flows_len %u",
-		   st->old_flows_len);
-	print_uint(PRINT_ANY, "memory_used", " memory_used %u",
-		   st->memory_usage);
+	if (!st->type || st->type == TCA_FQ_PIE_XSTATS_QDISC) {
+		print_uint(PRINT_ANY, "pkts_in", "  pkts_in %u",
+			   st->packets_in);
+		print_uint(PRINT_ANY, "overlimit", " overlimit %u",
+			   st->overlimit);
+		print_uint(PRINT_ANY, "overmemory", " overmemory %u",
+			   st->overmemory);
+		print_uint(PRINT_ANY, "dropped", " dropped %u",
+			   st->dropped);
+		print_uint(PRINT_ANY, "ecn_mark", " ecn_mark %u",
+			   st->ecn_mark);
+		print_nl();
+		print_uint(PRINT_ANY, "new_flow_count", "  new_flow_count %u",
+			   st->new_flow_count);
+		print_uint(PRINT_ANY, "new_flows_len", " new_flows_len %u",
+			   st->new_flows_len);
+		print_uint(PRINT_ANY, "old_flows_len", " old_flows_len %u",
+			   st->old_flows_len);
+		print_uint(PRINT_ANY, "memory_used", " memory_used %u",
+			   st->memory_usage);
+		print_nl();
+	}
+
+	if (st->type == TCA_FQ_PIE_XSTATS_CLASS) {
+		print_float(PRINT_ANY, "prob", " prob %lg",
+			    (double)st->class_stats.prob / (double)UINT64_MAX);
+		print_uint(PRINT_JSON, "delay", NULL, st->class_stats.delay);
+		print_string(PRINT_FP, NULL, " delay %s",
+			     sprint_time(st->class_stats.delay, b1));
+		print_int(PRINT_ANY, "deficit", " deficit %d",
+			  st->class_stats.deficit);
+
+		if (st->class_stats.dq_rate_estimating) {
+			tc_print_rate(PRINT_ANY, "avg_dq_rate", " avg_dq_rate %s",
+				      st->class_stats.avg_dq_rate);
+		}
+		print_nl();
+	}
 
 	return 0;
 
-- 
2.34.1

