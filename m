Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183995;
	b=X0+41W06aSR5s3Ty2v8TXDmQkJkmK2a6P7t0Bf1uxZxQ+JmhijYKVYXdOTcvXuWwThiD
	 4u5lmVac+AqHsup1QyOYfk5xzlM6eUmG6FlSouKdbbj/cFxvf2TpgR/cPJ+Y0A9QdWyNH
	 EQ1l5UcXzXYIjWU4pJSb57Q3Kn/+waIccnA9LCh5b0UFdwx+mocA1BREAjs27kAeFLZUg
	 NeulqVc8R0tFXfJVdK9kE2hwW+yhEW5kEgRJAmQXrfwbde23GlbQaCqbHDkTAihuvEnDx
	 KdaZ8sPFVHwH8GWvk63/nKNxT+hG0S50ixnS6TFcxEkFER1S8qhgSVtXBWS1Y9xosdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7oLnzRtRPIgcw/SPPla/VUgQalp53fBL5ra6tYP6rZ0=;
	b=ZHc/hjqAxKzw/fQfuuM5p4NNIn6xVh5XGtY7GyXmcHSFdfpnoPzqD67XiGq0emiDpqgC
	 eyTmM4TEjo0ZPbZgC2CRi9hV78PXh5IaI0xfscv7gAvxqHSNt0f39If1PZyjPWeAi+iNG
	 lHNwzl6c2wnRB9PVjExeqTqKBVHLVr3BykUxHOKrITUsn9sLPA4RSQ90Qo1TI9uRPirhD
	 pPWqs7EkAFwXS44IJVbUixhrm+QLBEcFY2CcytgC6AEw8tfs27UBV7irONe4b1EpZCCog
	 Eu4JNMg5l637Ws+rbyvVAeZ8o9EpW8vqxkyhKmRv/yMs/6+BRplHT+GIVu59cGRXTqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kdegt4eq;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD22606A31F
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 07:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBD22606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kdegt4eq
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso1268771a91.3
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 23:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798183994; x=1798788794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7oLnzRtRPIgcw/SPPla/VUgQalp53fBL5ra6tYP6rZ0=;
        b=Kdegt4eqvd/zn9P41AyF4WbiSjowD8Cw207NRN54FvjCdCce955CnJP7c5WnfzibIl
         qtfIewlFFhMpihOW20HeDqRwfiQk4SFjg6/NQC5Mo78P0KMVJgoG/W0uBcv9nrA8gJMC
         csh+Hv8SpNJFFhdXLXzz7jZzd6gQ1BxrXlC7UUEissK+07OoHs2tVx9EwjAn6qSI0FIQ
         DPkLg3p/o+NWFNf+vnTMpyCi3hm/WR9pU9zkCpf0PcZCucAxoPxyvaks3mhONXLG+L0T
         /Tjy/ewmfJ8Y+HRNpQokNbO5P8QUj25jcp21/VD3Y7Pie/bCItlOBL+Z/TX//88kS/iz
         2ypA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798183994; x=1798788794;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7oLnzRtRPIgcw/SPPla/VUgQalp53fBL5ra6tYP6rZ0=;
        b=fGIP5h9GysR94OI14As92AhA0Jw+X7ZDTB5XLKw7xR8w7gZsQ6DbkfLt4ikCEVZ1UI
         0ceCfOEmiMrfzhQzVPLKcC71QVqk85MMVNKYFUYV31qamOxtMZUjqekuerA3StNEFKik
         eoyg9y/pvkGGp5BNe8SasHa63kqiZn6a5ZHEZuOnm8fRicDm1H3GjLvPd5+Vs4zXNwCE
         1KJ+QA2Qt40QuPPhBwo/ANUIXOI9K/+E09Beh8tNQlPHkZv8bBU/LBNJU+2zuCFC5dNK
         bKqFOmzISkwSgOdoK7A/zCpEbYffu8Nr/w1gwimDVv2lRA9W6mWh8TRmPFnHKMwfiwbq
         S+1A==
X-Gm-Message-State: AB4q+uFn4Q1ldQ24Q7UyoyYvULWPoZGeL64u3CB+qV3gTeEHi2R60BFX
	F2I1zs40bnn5nS0gCthDfeSw83heagyPhfOgAFNgiasSJrk0R/W9XpHdhSOoAsuX0gUzuA==
X-Gm-Gg: AZFdTZeoJH60dEgsh+a9KyJNGH1Fvi7rHBlp6vOFLFiJrQMPNHZ23O5xA5snurYrSk6
	U15J2dHegPIkbApwgEx1VMPe9pH/WJ+qmnpGgufv1+SNayoiXN1sUTrA01ZuSjMHYPuYqenYoN1
	YF7QW8PpI394juWe+KAw+/eEabC/e1/UeD7ktooq2EQ6W9rnhL10v8GWRs467Y0kzRisxum+GFF
	32Jct/ZXMWe6VM9IcbuxdNekgHrpdUEJ70hXmlxmXZd6NROOGOZ0DVFPoyrafWazvrYX5Qxsak6
	17MzRfuUIqCdzEd2qsqHoUkr1oL4PA5u/U9FHDoYZpFmnmSLeouHBQ92+q4NKjGG1bNZY8J0LXs
	1+VvarANwa7aikYd+5QtVILXkB1BelZJFSI71F4aRXsP72m6xjY6PV5SWvpbBixMm6Ux2rbu5l8
	uj8QWtoIomikZ4/kWzM8MNXxgix9dPgecQawN6Ugdouno7pjPKiB5pHN2KRO1of/f3TeVaZjBo4
	7vzl55zTrcrmqCdsEfZK8ful+3irqC/nFesDAapzmqebaC4Xdt7kAa23UXULurQ0i9JLOkDN9bb
	iMW5cq61cgVQW0saFpWwF+nsonVWqsAUVLEvh89rzPnr7ESU00bYcLHUQDTZ+suV4iTytSFl0/D
	gNMKLYMUiFBW97JTFf1Zyr8SLR8hPCnwLgWDIqKA5vSumcasdv93hNm0eetwI2oA4IkgtKrwjyi
	PvSEgJnzE6Cp86Q1YGofKs+K4o/dRf4/iIK2Mym+PhC1ECYjjp6zf1JnEm65eOESio
X-Received: by 2002:a17:90b:3f8d:b0:3bb:fd77:b9ed with SMTP id 98e67ed59e1d1-3bbfd77bd97mr5154708a91.0.1798183994040;
        Thu, 24 Dec 2026 23:33:14 -0800 (PST)
Received: from DESKTOP-4GB49L2 ([124.70.231.58])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm15504645a91.4.2026.12.24.23.33.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:33:13 -0800 (PST)
From: Qipeng Ding <goodmandqp@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	fmancera@suse.de,
	kuniyu@google.com,
	hangbin.liu@linux.dev
Subject: [PATCH net-next] selftests: net: fib_tests: preserve failures within route count groups
Date: Fri, 25 Dec 2026 15:31:56 +0800
Message-ID: <20261225073156.968-1-goodmandqp@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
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

check_rt_num() resets RET to zero each time a count matches. Some
callers perform multiple checks before logging a single result. A
successful final check can therefore hide an earlier failure and
make the entire script exit successfully despite a failure message.

Commit 4841fb8f557d ("selftests: fib_tests: use per-test return value
in subtests") separated the global exit code ret from the per-test
status RET, but it still resets RET inside check_rt_num().

Initialize RET before each independently logged group of checks.
Do not reset it on a subsequent successful count, so that any earlier
failure within the same group is retained. Independent groups still
start with a clean per-test status.

The original comparison and logging helpers were run with synthetic
integer count fixtures covering all 38 match/mismatch combinations
of the eight groups. The fix corrects all 11 mistaken group verdicts.
An additional sequence with each of the 14 checks individually
failing, plus an all-pass sequence, improves the final status from
9/15 to 15/15 correct. The full networking selftests were not run.

Found during data-driven white-box reconciliation of structured
protocol data with open-source code using AI. ChatGPT assisted with
source review, the minimal fix, the changelog and the offline tests.

Fixes: d7dbda878920 ("selftests: fib_tests: add fib6 from ra to static test")
Fixes: fdd973148a11 ("selftests: net: add ipv6 RA route to ECMP merge test")
Fixes: 3e9e84e92c9c ("selftest: net: Add GC test for temporary routes with exceptions.")
Signed-off-by: Qipeng Ding <goodmandqp@gmail.com>
---
 tools/testing/selftests/net/fib_tests.sh | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/fib_tests.sh b/tools/testing/selftests/net/fib_tests.sh
index 84d7b5c..c4239bb 100755
--- a/tools/testing/selftests/net/fib_tests.sh
+++ b/tools/testing/selftests/net/fib_tests.sh
@@ -772,6 +772,7 @@ reset_dummy_10()
 	$IP -6 address add 2001:10::1/64 dev dummy_10
 }
 
+# RET accumulates failures within a group. Callers reset it before each group.
 check_rt_num()
 {
     local expected=$1
@@ -780,8 +781,6 @@ check_rt_num()
     if [ $num -ne $expected ]; then
 	echo "FAIL: Expected $expected routes, got $num"
 	RET=1
-    else
-	RET=0
     fi
 }
 
@@ -827,6 +826,7 @@ fib6_gc_test()
 	done
 	sleep $GC_WAIT_TIME
 	$NS_EXEC sysctl -wq net.ipv6.route.flush=1
+	RET=0
 	check_rt_num 0 $($IP -6 route list |grep expires|wc -l)
 	log_test "$RET" 0 "ipv6 route garbage collection"
 
@@ -845,6 +845,7 @@ fib6_gc_test()
 	done
 	# Wait for GC
 	sleep $GC_WAIT_TIME
+	RET=0
 	check_rt_num 0 $($IP -6 route list |grep expires|wc -l)
 	log_test "$RET" 0 "ipv6 route garbage collection (with permanent routes)"
 
@@ -863,6 +864,7 @@ fib6_gc_test()
 	done
 	# Wait for GC
 	sleep $GC_WAIT_TIME
+	RET=0
 	check_rt_num 0 $($IP -6 route list |grep expires|wc -l)
 	log_test "$RET" 0 "ipv6 route garbage collection (replace with expires)"
 
@@ -883,6 +885,7 @@ fib6_gc_test()
 
 	# Wait for GC
 	sleep $GC_WAIT_TIME
+	RET=0
 	check_rt_num 5 $($IP -6 route list |grep -v expires|grep 2001:20::|wc -l)
 	log_test "$RET" 0 "ipv6 route garbage collection (replace with permanent)"
 
@@ -923,6 +926,7 @@ fib6_gc_test()
 		-r 2001:10::$i -t fe80:dead::3 -p ICMP6
 	done
 
+	RET=0
 	check_rt_num 5 $($IP -6 route list | grep expires | grep 2001:10:: | wc -l)
 
 	# Promote to permanent routes by "prepend" (w/o NLM_F_EXCL and NLM_F_REPLACE)
@@ -975,6 +979,7 @@ fib6_gc_test()
 
 	# Wait for GC
 	sleep $GC_WAIT_TIME
+	RET=0
 	check_rt_num 0 $($IP -6 route list |grep expires|wc -l)
 	log_test "$RET" 0 "ipv6 route garbage collection (RA message)"
 
@@ -1591,6 +1596,7 @@ fib6_ra_to_static()
 	$IP -6 address add 2001:12::dead/64 dev veth1 nodad
 
 	# On-link route won't expire anymore, default route still owned by RA
+	RET=0
 	check_rt_num 1 $($IP -6 route list |grep expires|wc -l)
 
 	# Send a second RA message with a prefix from veth2.
@@ -1616,6 +1622,7 @@ fib6_ra_to_static()
 	$NS_EXEC ra6 -i veth2 -d 2001:10::1 -R 2001:12::/64#1#120
 
 	# Routes are not merged as RA routes are not elegible for ECMP
+	RET=0
 	check_rt_num 2 "$($IP -6 route list | grep -c "2001:12::/64 via")"
 
 	$IP -6 route append 2001:12::/64 via fe80::dead:feeb dev veth1
-- 
2.55.0.windows.3

