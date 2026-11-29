Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795994483;
	b=44P9+4nkUHRowMf6Yy31bRAOUAjh9/QkehYm9QHRoBXaxVMfv3h6qzV5JHkUrRQK61GH
	 3dOBsJBc8ztuMsHSvRFDY0mALCq0YVYwIjPmGEstJ2kwokACMTViHAVAsYVH6uNdnrmOa
	 XmYpmjEe4uyDEOf1IaaQVHAuo/3WK+HYaCkqbNapPJOcPfzflrLi39oGxQlKVtksG+dxi
	 7eg1KiiGs+1DrxHaaeaXsePRwhWDkVCGIpxdzfGQHWA58GHuYrzcKKcqHmwhlFMBNcI/6
	 4LGfM9OrUsamIUUqkiOOuERlvi9amtnjL2W2bvPMjYfUcrgNU2bN/ITN5IHbxvmYPrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ka/94zgrUIKOfM9KF4/YnVKZlA0bz94MF6opYJau4sw=;
	b=jw7h5Vh/0OS3yJ86pvyNpGrh8NASPCC+M7Zbh8hkjJbwJKYDLmHJoON6e0SMGxKK1CpZ
	 rYYivOCr3WPt1LGZ1zymKgvEruAmfXwn8PiOFn1EmtP04en9mMM0HYWRLt9Y2JK6lTKpZ
	 xiNmLytbSBf3vc8v1vOS7uSvBvLNCJ7WOQQCs4hpScGF1Rsf/cOyXyjPgANm3wRWD3/HM
	 Qv8EH6Rh36ch292k5PkzsNM8amrBwbeQ3yNHqLojHnBMb0sq7czo5akGwSMe9Ln/A+ZoN
	 fYWWLd7Z5HgTWELVp0Nbnd9uRI5i7OVuzkx3Cf4QsWcoospo9bn8ows9BwX1tpqWzPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdXvyHDx;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6A1606A68F
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 23:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB6A1606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdXvyHDx
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385d8a00598so16767331eec.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 15:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795994482; x=1796599282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ka/94zgrUIKOfM9KF4/YnVKZlA0bz94MF6opYJau4sw=;
        b=VdXvyHDxCSzRBBxsU5RDCoQhKmvUFk6BQ1qmuwR6bdNjZK51jwXItaot8b/q16OIWw
         gReekih7jPWyujcjBNEjzztEp+pqSOvspZRRXgVaMJPp1AlBgs5n+n+4vo6u5yGsJjT8
         NZ/be3HMkpSIYqvpwP24HB7+U7+qtMOOqvTwb4qrA6ZPRcIB15aRceK89ipYvQbwvM4H
         zqFF+dTXysjXaXsKUqOj+YACsOYhjmVVJLW828vT356ZjfnLNeY42L5beNvTWP8sk6Cp
         DCj3SqwJX5O8xmdSd7LZHA2Tz0UMImNRvOzn4XqCJKGJ8MAY9KqLSksxB8CFL9HfkXI1
         2PAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795994482; x=1796599282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ka/94zgrUIKOfM9KF4/YnVKZlA0bz94MF6opYJau4sw=;
        b=AgURAQznIK2jhLuy1ySIdnnmLQaexqZIi4Ijqy/BzdycuryIghmnCyXDajTebwmMo3
         iwlZYoE2fxqU3aExOHsmOW6wf9yxoK5zIn75vcBVCgHVeyshFBnEYnqnS9auxX+oag1V
         CZMrb4plozporuYIVAFLXq6OYjPhzNTPXtimsFr3HmlfTi9aMUw232eY8jTz8/IxValJ
         W1nQYo52bjzGYODv+IWwr4qIzPYt1jiIEmS83llEYL0JxBMGKAWJ5dsIhIlf0lcVM4mE
         hdI2+JxjLBZntyqavP6Rgvkotx4ZN1S5JdyzF9bf71tZ3cJkHHsyS1QynIBEFwJQBT4G
         e1TA==
X-Gm-Message-State: APuU4Z8BalKxalLS7DI5EjPTVPP3wq5g5+X5nxb/ZmrQM2e4B8VISzgm
	HI76j304JzVCDiaiRRt65KAQhvMW3uGB4NhYpw9/KxUuHU5wu2EJCmgt0K2pVg==
X-Gm-Gg: AZFdTZcoHAqRSI1U0Bs2GkfG/u1pYwssmyfjuTbiJVhzvA6Qf+IrZQeQ0jq1yESRk1Y
	fWr1fTeefxgQmkZJMpGR+DajC14Bol/eSRgJf737byqWe8VohilcgnJwQDWaSRIfY1LuByE/CM0
	PqXcb0BJjloK4opo9uAveK+ZD0JeQMtxxGk05rMuiTFHT5v0VDi5q1PAxax7KZDRcO+gysi8MAM
	WYKHF5AmX9G0igiOr+1J1odSw6c2Qc1MsCVtCrklCF0dTkP9PxM77vX8wazfZdU4i2LDLl43CQo
	fE3umGlxCMrllaetfqeKWuqE1q4C97P0hGoCWnq8CcL9yPAnSESR0av8hI4BGSeBJCzzbr/ujiH
	WNbh/i9AK4i+gAUxbxt17Y6MyeRZTL+czSXdG9wKrg69PhZYL09z8AwtoCCWZZmugNTHn4yJBwe
	Qhc2QCMXokJYyZZLFUmWMBiRWlWtK11eTQ5UPZ8OC0UDLEtoxchZNbZ4Muv/C+SJqXxYZiIMbce
	lvtK14rVWpLVEM2MUXSjvNhPMU43ebVG+v5ES1OgZq6kmHE4KiVa5+0ZA8juSx+Po7Fvbje+jbU
	Yw1MWk4sdCwX+1Wgk8+PZYn0qYSP1F3WFHySkfD3I4oYJCBmX/PPYPw8CPDa097Dotfv4q63ozL
	3Uwz7R/9wLPspMaAaSKFu24ZoBxhnDDsL5AWJrkvlLPvbyw==
X-Received: by 2002:a05:693c:87d6:20b0:386:b05f:2192 with SMTP id 5a478bee46e88-386b05f23e6mr23304996eec.21.1795994481746;
        Sun, 29 Nov 2026 15:21:21 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:acfc:b097:c948:cd8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm84846061eec.29.2026.11.29.15.21.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:21:21 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2 4/4] tc: return after usage() for help
Date: Sun, 29 Nov 2026 15:21:16 -0800
Message-ID: <20261129232116.3399352-5-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129232116.3399352-1-dave.seddon.ca@gmail.com>
References: <20261129232116.3399352-1-dave.seddon.ca@gmail.com>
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

Return after usage() for "help" in the qdisc and class add paths and in
the qdisc, class and filter show paths, as tc_filter_modify() does. Today

  # tc qdisc add dev lo root handle 1: help pfifo

prints the usage and then adds the pfifo, and

  # tc qdisc show dev lo help

prints the usage and then the qdiscs.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 tc/tc_class.c  | 2 ++
 tc/tc_filter.c | 1 +
 tc/tc_qdisc.c  | 2 ++
 3 files changed, 5 insertions(+)

diff --git a/tc/tc_class.c b/tc/tc_class.c
index 82f0f85e..7f9c961d 100644
--- a/tc/tc_class.c
+++ b/tc/tc_class.c
@@ -104,6 +104,7 @@ static int tc_class_modify(int cmd, unsigned int flags, int argc, char **argv)
 				return -1;
 		} else if (matches(*argv, "help") == 0) {
 			usage();
+			return 0;
 		} else {
 			strncpy(k, *argv, sizeof(k)-1);
 
@@ -435,6 +436,7 @@ static int tc_class_list(int argc, char **argv)
 			req.t.tcm_parent = handle;
 		} else if (matches(*argv, "help") == 0) {
 			usage();
+			return 0;
 		} else {
 			fprintf(stderr, "What is \"%s\"? Try \"tc class help\".\n", *argv);
 			return -1;
diff --git a/tc/tc_filter.c b/tc/tc_filter.c
index 7b504029..a67288e4 100644
--- a/tc/tc_filter.c
+++ b/tc/tc_filter.c
@@ -690,6 +690,7 @@ static int tc_filter_list(int cmd, int argc, char **argv)
 			filter_chain_index = chain_index;
 		} else if (matches(*argv, "help") == 0) {
 			usage();
+			return 0;
 		} else {
 			fprintf(stderr,
 				" What is \"%s\"? Try \"tc filter help\"\n",
diff --git a/tc/tc_qdisc.c b/tc/tc_qdisc.c
index 7c3e7cb3..18818fbf 100644
--- a/tc/tc_qdisc.c
+++ b/tc/tc_qdisc.c
@@ -132,6 +132,7 @@ static int tc_qdisc_modify(int cmd, unsigned int flags, int argc, char **argv)
 				invarg("invalid egress block index value", *argv);
 		} else if (matches(*argv, "help") == 0) {
 			usage();
+			return 0;
 		} else {
 			strncpy(k, *argv, sizeof(k)-1);
 
@@ -398,6 +399,7 @@ static int tc_qdisc_list(int argc, char **argv)
 			filter_handle = handle;
 		} else if (matches(*argv, "help") == 0) {
 			usage();
+			return 0;
 		} else if (strcmp(*argv, "invisible") == 0) {
 			dump_invisible = true;
 		} else {
-- 
2.56.0

