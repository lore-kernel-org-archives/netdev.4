Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330678;
	b=DQ2ROTUvTaKfSZhFMTAsJFft7SmxRC1JGTpbi1HK72AP0HbZbei1SkiZAI3p0eOB6Ik2
	 2HFgsupTGI5qsJN0WaVn6pAPejo2gt2kW7lfoKPDVFw8v0665BQM1UKqpVKAGZvFBRod/
	 5mqZNV/jFtKlLZElbM+K18lj4WLgA2F6V18ZMpkgEyby7FhNbz9RTfKqeNhC/dTmiFTBE
	 fAnTC19jwmhhH96+bMxiG7ngpir0wrs8lGi3W9VnUjtQQY2Q8hz5OdBfMVZKTJk7M6p0s
	 /zgRKNBnbovQmW2kHTaTa5W4MrPr1ZgrkrhG+SR+peR8Irhemo4peF0gribd52JXikg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+qVIqlQ5gJL7Frerw8zmfsKfh3XI3gLBeDbs9sge6s4=;
	b=N5rYPg1ERtDi5lcLzag3v37EvWVJejZ25gtKEAbfUdsrTvqW8O8GB8JTPeyvxeImNqKH
	 3xc/ofFz2+QapXg5GJHhyFv9283AlbrVL0XCq3ZeZI50YCwuwZTmBIxdVL7dsIwpoAk1j
	 wfs/m/yx6kC9buXfHM5z4Rm/dyJf4S9kspc6+D1vSp+D/WhcwdEsgrABp2zkjpYFi4gKG
	 6E1fwJ0xuCgeYRt2jmecWhwe5aXwscqP1G/jWrStWb5DU/4pxgx2wd1X9X9aATXEAFd4R
	 WYLx9a18NdBMxWQSAMxKzROEUgxKFnzyIRmuVv9XaaLsl+0CU8iBABzxWJmGrPel7mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Eqe9y9tf;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 129E6606A337
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 129E6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Eqe9y9tf
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93f22a8515eso51039385a.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797330677; x=1797935477; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+qVIqlQ5gJL7Frerw8zmfsKfh3XI3gLBeDbs9sge6s4=;
        b=Eqe9y9tfIi+0w5OhAgd9Oef3naFnLwRSKHjK5Oh1dV5KVKimx/Zu5sIIKI1kjxksWh
         5fwQstc/niavC0x9cP7tAWfiu4/rNCO2UWjS0srf0NWYfovBcYKdS1c/cWlMyuxuKSWw
         7tYV3Bw9X3NRlE9ka+VU4QacojfZSo2ddW5l4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330677; x=1797935477;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+qVIqlQ5gJL7Frerw8zmfsKfh3XI3gLBeDbs9sge6s4=;
        b=jmbU2CKPD8PZ7DiS9aQpeSlnWbsF+nK06XytDH++bqe4PeYx4xWo24VldLQ7RuQd56
         j3bElbKHGouetKtq/LyUKiI9/9/fcek7OJ9cNbyJ8SvAUC5/n6Q25jes2zEUdbFColot
         nIVAWf6iXW8mCu6GISOA9nAEv1pGAVtgWENm2XyfJ9oF2d1CrORrcT46jwiHakPXjNjf
         vyP+sH5+UfYIuFwCMdOEBhTZrTFaO7XiTaDFNE2AHf8ThScCMcJquJnQFyALKNT8yfDv
         2/EmRI2MHMePMtpBccSaXUkwYATYclSl73p352vH1QRBPB60iLey/vbPHqyyE7KYs/rW
         xDLA==
X-Gm-Message-State: AB4q+uGIMWF+xyxkE/KXADgnRpu6P81Ek/eh9eEUpfNkVNVu1ERDt4ro
	1XR4ZNXXgr5MclDwXX6DpSNScempJBIxYpoefSE71A6SQU2xFWZonTM6ttNZFsLXn5MYebkJAsy
	6P/GJqA==
X-Gm-Gg: AZFdTZdZgDhlPNAhWl+IRM8uVoDhyTCpZ2kKGFSsvqUKBfaO0oscLaIDg6ZmbNvsGR1
	dT5UeeFDQx0GRbWkIQijqwg8PQF8Q/9cgbzVJm16JalKr6J6Sp4cNDeTnNkektXQt7KSHLmqFGL
	nPHRMwkS/mktUMDb3L7L/CntpXBHvEQJpTCrHGZ/jykwX4mFKhF40FZdhHVnCq0RCOrYPRNMRc3
	H0mfmIF92a47rRPBAaWFaHzC1c9A2tFXpnndmhyU26778P3qF6MUtIiFA5f/7tYNH93E+Wk6kUS
	zQEbUs3snnjKO4HIhJv8gPSyr1TjXMbn1lpGnRReXLoZnHsg8KVcAXGXIFx7J4DL9cQ+goLwCfl
	S+A9vts+/yV1ts2CRUr+i03Myu95RVCTsYNLJrdpwjqZu4WYwFT4CUr44Xi3iab7rRdY+6WZtZP
	quLHZfhbR+wuLbgYoj2RkyNzKmC0tkrBowvJkHuQoyaFnZ70OSC4lxBolkTpdIS7Du1YoP/sCQp
	v/BWZOEXXTbY856tXbhmyFFShiFg4J4QCGUjBWutS0F6sL67IAgYeQaptIJrgbwJEpt+OhJjs1S
	8c0VCoi0wYxpQR/i+Am3unAoEiuR4ezWr17eT4wfyBIcJefCPtzBM0dtPTfF/QdzKOdoZfCfiDm
	Asbu41Fo7IOkRc2KZcW8yeX5yocQpiyRpnbhuxqiPg97373YWr1Is0Y4vrNHERTHEadE/NuEISY
	w=
X-Received: by 2002:a05:620a:4082:b0:949:8b84:289c with SMTP id af79cd13be357-94caec7b7c0mr300760685a.81.1797330676848;
        Tue, 15 Dec 2026 02:31:16 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2f21fdbsm84361185a.33.2026.12.15.02.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:31:16 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Victor Nogueira <victor@mojatatu.com>
Subject: [PATCH net-next v2 8/8] selftests: tc-testing: cover failed changes that must not commit
Date: Tue, 15 Dec 2026 05:30:28 -0500
Message-ID: <SER-FAOP.v2.r0.20261215052557-8@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v2.r0.20261215052557@mojatatu.com>
References: <SER-FAOP.v2.r0.20261215052557@mojatatu.com>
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

Add cases for the fq, fq-pie, htb, fw and taprio change paths. Each sends
a request that the kernel must reject and asserts that the live state is
unchanged: an out-of-range bucket log, an immutable flow count, a class
delete that is still referenced by a filter, a failed fw add that must
not install its mask, and a rejected per-TC max-sdu that the next
schedule must not inherit. They fail on an unpatched kernel and pass with
the series' fixes.

The remaining members need a raw netlink request rather than a tc
command (a malformed size table and a gred vq count that iproute2
rejects), so they are covered by the series' reproducers.

Conditions to recreate the bug:
Run the new cases against an unpatched kernel: 9c28 and 244e report the
limit changed after the rejected request, 08bb reports the retry
succeeding, the fw case reports the mask installed, and the taprio case
reports the next schedule inheriting the max-sdu of the rejected change.
Each case needs CAP_NET_ADMIN in a network namespace (unshare -Urn is
enough); no traffic is required.

Link: https://sashiko.dev/#/patchset/SER-FAOP.v1.r1.20261210035509-8@mojatatu.com
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-FAOP.v1.r1.20261210035509-8@mojatatu.com
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v1 -> v2:
- 9c28: match `flow_limit 100p` as well as `limit 10000p`, so the case
  also catches a change that commits flow_plimit before rejecting the
  invalid bucket log (Sashiko review of the v1 posting).
- 244e: rename to say the flow count is immutable, which is the branch
  the case actually exercises because flows 1 is in range (Sashiko review
  of the v1 posting).
- add a taprio case for the rejected per-TC max-sdu: the failed change
  must not leave the value behind for the next schedule to inherit.

 .../tc-testing/tc-tests/filters/fw.json       | 23 +++++++++++++++++++
 .../tc-testing/tc-tests/qdiscs/fq.json        | 15 ++++++++++++
 .../tc-testing/tc-tests/qdiscs/fq_pie.json    | 15 ++++++++++++
 .../tc-testing/tc-tests/qdiscs/htb.json       | 18 +++++++++++++++
 .../tc-testing/tc-tests/qdiscs/taprio.json    | 23 +++++++++++++++++++
 5 files changed, 94 insertions(+)

diff --git a/tools/testing/selftests/tc-testing/tc-tests/filters/fw.json b/tools/testing/selftests/tc-testing/tc-tests/filters/fw.json
index a9b071e1354b..f96ae95f9d72 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/filters/fw.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/filters/fw.json
@@ -1392,5 +1392,28 @@
         "teardown": [
             "$TC qdisc del dev $DEV1 parent root drr"
         ]
+    },
+    {
+        "id": "a1f7",
+        "name": "Failed fw add with a mask must not install the mask",
+        "category": [
+            "filter",
+            "fw"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$TC qdisc add dev $DEV1 handle 1: root prio",
+            "$TC filter add dev $DEV1 parent 1: protocol ip prio 1 fw"
+        ],
+        "cmdUnderTest": "sh -c '$TC filter add dev $DEV1 parent 1: protocol ip prio 1 handle 5/0xff fw indev nonexist0; $TC filter add dev $DEV1 parent 1: protocol ip prio 1 handle 6 fw classid 1:2'",
+        "expExitCode": "0",
+        "verifyCmd": "$TC filter show dev $DEV1 parent 1:",
+        "matchPattern": "handle 0x6 classid 1:2",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DEV1 handle 1: root"
+        ]
     }
 ]
diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq.json
index 24faf4e12dfa..b2497dcf018a 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq.json
@@ -399,5 +399,20 @@
         "matchPattern": "qdisc fq 1: root refcnt [0-9]+ limit 1p",
         "matchCount": "1",
         "teardown": ["$TC qdisc del dev $DEV1 handle 1: root"]
+    },
+    {
+        "id": "9c28",
+        "name": "Change FQ with an invalid bucket log keeps the limits unchanged",
+        "category": ["qdisc", "fq"],
+        "plugins": {"requires": "nsPlugin"},
+        "setup": [
+            "$TC qdisc add dev $DUMMY handle 1: root fq limit 10000 flow_limit 100"
+        ],
+        "cmdUnderTest": "$TC qdisc change dev $DUMMY handle 1: root fq limit 5555 flow_limit 6666 buckets 1",
+        "expExitCode": "2",
+        "verifyCmd": "$TC qdisc show dev $DUMMY",
+        "matchPattern": "qdisc fq 1: root refcnt [0-9]+ limit 10000p flow_limit 100p",
+        "matchCount": "1",
+        "teardown": ["$TC qdisc del dev $DUMMY handle 1: root"]
     }
 ]
diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
index 229fe1bf4a90..dcecaaa22e5d 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
@@ -40,5 +40,20 @@
         "matchPattern": "qdisc fq_pie 1: root refcnt [0-9]+ limit 1p",
         "matchCount": "1",
         "teardown": ["$TC qdisc del dev $DEV1 handle 1: root"]
+    },
+    {
+        "id": "244e",
+        "name": "Change FQ-PIE with an immutable flow count keeps the limit unchanged",
+        "category": ["qdisc", "fq_pie"],
+        "plugins": {"requires": "nsPlugin"},
+        "setup": [
+            "$TC qdisc add dev $DUMMY handle 1: root fq_pie limit 10240 flows 1024"
+        ],
+        "cmdUnderTest": "$TC qdisc change dev $DUMMY handle 1: root fq_pie limit 123 flows 1",
+        "expExitCode": "2",
+        "verifyCmd": "$TC qdisc show dev $DUMMY",
+        "matchPattern": "qdisc fq_pie 1: root refcnt [0-9]+ limit 10240p",
+        "matchCount": "1",
+        "teardown": ["$TC qdisc del dev $DUMMY handle 1: root"]
     }
 ]
diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/htb.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/htb.json
index cab745f9a83c..aadbb1a00add 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/htb.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/htb.json
@@ -257,5 +257,23 @@
         "matchCount": "0",
         "teardown": [
         ]
+    },
+
+    {
+        "id": "08bb",
+        "name": "Failed deletion of a class referenced by a class-block filter keeps the class",
+        "category": ["qdisc", "htb"],
+        "plugins": {"requires": "nsPlugin"},
+        "setup": [
+            "$TC qdisc add dev $DUMMY handle 1: root htb",
+            "$TC class add dev $DUMMY parent 1: classid 1:1 htb rate 1mbit",
+            "$TC filter add dev $DUMMY parent 1:1 protocol ip basic classid 1:1"
+        ],
+        "cmdUnderTest": "sh -c '$TC class del dev $DUMMY classid 1:1; $TC class del dev $DUMMY classid 1:1'",
+        "expExitCode": "2",
+        "verifyCmd": "$TC class show dev $DUMMY",
+        "matchPattern": "class htb 1:1",
+        "matchCount": "1",
+        "teardown": ["$TC qdisc del dev $DUMMY handle 1: root"]
     }
 ]
diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/taprio.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/taprio.json
index cd19d05925e4..a30e158802c7 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/taprio.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/taprio.json
@@ -328,5 +328,28 @@
             "$TC qdisc del dev $ETH root",
             "echo \"1\" > /sys/bus/netdevsim/del_device"
         ]
+    },
+    {
+        "id": "85b3",
+        "name": "Change taprio with an empty schedule and max-sdu keeps max-sdu unchanged",
+        "category": [
+            "qdisc",
+            "taprio"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "echo \"1 1 8\" > /sys/bus/netdevsim/new_device",
+            "$TC qdisc add dev $ETH root handle 1: taprio num_tc 3 map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2 queues 1@0 1@1 1@2 base-time 1000000000 sched-entry S 01 300000 clockid CLOCK_TAI"
+        ],
+        "cmdUnderTest": "$TC qdisc change dev $ETH root handle 1: taprio max-sdu 0 111 0",
+        "expExitCode": "2",
+        "verifyCmd": "sh -c '$TC qdisc change dev $ETH root handle 1: taprio sched-entry S 01 300000 clockid CLOCK_TAI && $TC qdisc show dev $ETH'",
+        "matchPattern": "tc 3 map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2.*max-sdu 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0\nfp E E E E E E E E E E E E E E E E",
+        "matchCount": "1",
+        "teardown": [
+            "echo \"1\" > /sys/bus/netdevsim/del_device"
+        ]
     }
 ]
-- 
2.43.0

