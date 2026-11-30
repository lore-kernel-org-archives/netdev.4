Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065879;
	b=veRVoyA/MAUKwPz2jBhEgrmUMHjxyLUUSRwdGNDyudY6TsK+Z7kFewQglT8WvKT5UPdt
	 kxFaCykFDHox6zXeNJv5tYBSAzHAD3E/rgTPoYiohQy5NcorLf3GHf6u+fR6sc4p0k6BP
	 qslHQ1WRJyPrs07COoH1S/NMnh/0Q40jQDQ/J5gNyzeggouq3k75Z76b5cr60fDMlKqtr
	 +z/VPdxUhgHPAfzF2dWE5hoDYYj7Vmu0qeecaj5RWsSyqb9+2wwXUGLaqYEyc9K9dnFZ8
	 2eJMhxWOOsuN8g7HpXd1jCoWHIn/zhuPb95TVX4osOOszteExhisIIBW8iK/DJpIWEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/Bc3eV3RGIOVqFmf7Ym1qPJK1P6n6/dj6bKPMkXCbn8=;
	b=lV5gzQrEIu4kmqb42qbK8M8bF/QwcfF4FcB02qRi2SW3ahI2X44sxrkf33Cg0iYnHOLS
	 BVAvElCbiBKG2yu7yfTryw1ef/K1UYB7Zx62DTYgysZ2ti2OnWUHvUP6liQOX4dGzib0A
	 1wBbrw+sfpVifJ8UztmbCaFm8NfkUvFG4kRJ50Pm+b112P3DSSdz5BF1ZBww7BH/8QKEw
	 drP6Y9vGGxNYD77rXfvbFq/HOGvAd971dMHLjVOQNAJFqcU5S5d/VkC7BNJ8ET9jgsfbm
	 USuh1pcwqVYE6QWChkJ0HthwsnN/CneCjyTTMGkMKGjuw0CD2QzNDiz2C6Sg5YHXEjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GvTo7yS1;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595A6606A32D
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 595A6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GvTo7yS1
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so122875a91.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796065879; x=1796670679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Bc3eV3RGIOVqFmf7Ym1qPJK1P6n6/dj6bKPMkXCbn8=;
        b=GvTo7yS1q0M7NnJwb6bEAtdngcSGu30KfZGgRRO0d74IwOsLt/FXsCkAu/yHYwo1DX
         R8dI9kcoZK0acOTytb+ZLLCyX+EooH/7mTnQHclhYwn2xEREAGl6SHDxh7a399QD7c6Q
         GVPw1nHHysgpK5ijkybSUsgRKfPmgx5lvICrWHe2SKrEDT6/vb0tuutwUsISlzXaFT8L
         823bhX5t6MBedm5ATfay+NLZ3X0+K3ikoc36bXaBTNezh2gwWBNAYDPt3fNuogsl7WaV
         wIzy80uU+uCQ1cX+tpVKz8oArBVfK5lQ5MxF51VeGPHYWq+iSfIPcfMKNvVyB9q7hAaf
         x/Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065879; x=1796670679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Bc3eV3RGIOVqFmf7Ym1qPJK1P6n6/dj6bKPMkXCbn8=;
        b=uK4B63XrgknUKbZ2FzcDdgAMcdTy2jWicKJzO3QH8EvZZ60Azkvmvx8oet/5UNR5no
         42P4MWujSSipAhiNGkHZMyve8p57caSAPfxISS9hPduo5DatBQgN9lpqcLPKgPR5PIi2
         uN0/xjjtKIUtODbbyKhsV6IAVuRcA7UF30DihWbRKdkSPm7E0TFWaEK57lL24JpApFQc
         7B0EPwNnUq0ViIlu4JsZ5yPef26euTEn2rF7iUrdsNUITaPyUeewiPpr/zS4KoiuGpNr
         EtsVs1RuC44/F1FAQsIUyJ/5A98h6indbeemUZI2Q6GFIdHUzUCMT78e40HZl/e14b8f
         Hhqg==
X-Gm-Message-State: APuU4Z9Hi2Pqx+5CGjSp+fmlPsRAPkj/uAneJVtLAHDwlGjGKVgLLP8D
	mo2SLuBwyhKsG6FQdib0+Ei5g0wxcA554nhRhyJYe+RabnSTM0qpWbOrXa1AIaKLYvP9E56Pqj5
	gmi+k
X-Gm-Gg: AZFdTZfrwNyy24i8GQC3cs+rMNcc6qAkkrtWyG2GHrT4r2Erzq31Sl97nlvIAJTXWRJ
	5Pr4zR70mnJM+4ewqOie686so7Mryo7OnX4PI1vjYZZluxP1zmn29AgHpLeE0+o2nGk2FpzOfTQ
	L+8dat86/UaRqoQj9L6ZNcI9tVIq/P4k8TcXszG0IiiJL3euVR3JZ5UdgzwRNWuVIhJ2gmuT7si
	rCf1yjjtAhj4qDJC6HMvwCzVSEnE10Mnvv9xHqB8c8no3+YBcKB2axJfWnb49WO//y7imq/Yjf/
	lZpFqoCgCTuidAv2XLEJdAxjmtoBHq4eBGpJuh+odZ7CsDZtsUSD82IhgapO5JCjZseSKW6/SOS
	gApOXEdGum3lYFKAkP8QSlz7x/HOlnw45oaQs8CnbuBiQOjMcCi3S9clZcSTF4Uz7iubo8O52UB
	f8PB44wew9H/fylYl/X3TNKUJVPLYRDdglYbfjZmCFbQqRtbKFsw7tSFfqYg88hoOXCLubBRAvs
	BcFImjloRh47GWW9fnBZFsnBemetUtrMw7DfiCTR6+EACOiEYhrsRQ0tBDhtuNt2bkdZAdXo43L
	x/3etUNJ0RIUb8UXIvLFfBNbN+thSMFUiqNATSHffA/7bAeitec7z7fVgT91lFXH6HHot2/yDH9
	YHmvi5yHWx6p8kw==
X-Received: by 2002:a17:90b:2e8c:b0:3ac:a6a5:5757 with SMTP id 98e67ed59e1d1-3b41c8df55amr23450092a91.11.1796065878592;
        Mon, 30 Nov 2026 11:11:18 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm55591195a91.3.2026.11.30.11.11.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:11:18 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2-next 05/10] tc: rename and drop shadowing locals
Date: Mon, 30 Nov 2026 10:47:06 -0800
Message-ID: <20261130184752.545119-6-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130184752.545119-1-stephen@networkplumber.org>
References: <20261130184752.545119-1-stephen@networkplumber.org>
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

do_tcmonitor() opens its own handle in a local named rth, shadowing the
global declared in tc_common.h; rename it to mrth.

route_print_opt() invokes SPRINT_BUF(b1) twice in the same function and
print_pedit() redeclares int err while the enclosing one is not yet
live; drop the inner declarations.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 tc/f_route.c    |  1 -
 tc/m_pedit.c    |  2 --
 tc/tc_monitor.c | 12 ++++++------
 3 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/tc/f_route.c b/tc/f_route.c
index c234ddf0..be313784 100644
--- a/tc/f_route.c
+++ b/tc/f_route.c
@@ -150,7 +150,6 @@ static int route_print_opt(const struct filter_util *qu, FILE *f, struct rtattr
 		print_uint(PRINT_ANY, "order", "order %d ", (handle >> 8) & 0x7F);
 
 	if (tb[TCA_ROUTE4_CLASSID]) {
-		SPRINT_BUF(b1);
 		print_string(PRINT_ANY, "flowid", "flowid %s ",
 			     sprint_tc_classid(rta_getattr_u32(tb[TCA_ROUTE4_CLASSID]), b1));
 	}
diff --git a/tc/m_pedit.c b/tc/m_pedit.c
index 040d6168..07360c04 100644
--- a/tc/m_pedit.c
+++ b/tc/m_pedit.c
@@ -766,8 +766,6 @@ static int print_pedit(const struct action_util *au, FILE *f, struct rtattr *arg
 	if (tb[TCA_PEDIT_PARMS]) {
 		sel = RTA_DATA(tb[TCA_PEDIT_PARMS]);
 	} else {
-		int err;
-
 		sel = RTA_DATA(tb[TCA_PEDIT_PARMS_EX]);
 
 		if (!tb[TCA_PEDIT_KEYS_EX]) {
diff --git a/tc/tc_monitor.c b/tc/tc_monitor.c
index 5b9bccbe..fdbe6e4e 100644
--- a/tc/tc_monitor.c
+++ b/tc/tc_monitor.c
@@ -67,7 +67,7 @@ static int accept_tcmsg(struct rtnl_ctrl_data *ctrl,
 
 int do_tcmonitor(int argc, char **argv)
 {
-	struct rtnl_handle rth;
+	struct rtnl_handle mrth;
 	char *file = NULL;
 	unsigned int groups = nl_mgrp(RTNLGRP_TC);
 
@@ -100,16 +100,16 @@ int do_tcmonitor(int argc, char **argv)
 		return ret;
 	}
 
-	if (rtnl_open(&rth, groups) < 0)
+	if (rtnl_open(&mrth, groups) < 0)
 		exit(1);
 
-	ll_init_map(&rth);
+	ll_init_map(&mrth);
 
-	if (rtnl_listen(&rth, accept_tcmsg, (void *)stdout) < 0) {
-		rtnl_close(&rth);
+	if (rtnl_listen(&mrth, accept_tcmsg, (void *)stdout) < 0) {
+		rtnl_close(&mrth);
 		exit(2);
 	}
 
-	rtnl_close(&rth);
+	rtnl_close(&mrth);
 	exit(0);
 }
-- 
2.53.0

