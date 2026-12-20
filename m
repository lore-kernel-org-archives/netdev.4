Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786370;
	b=iF1F5PjJnej3JHeMEnDCSyxgrbeLiHgcMIX8R5BGto+hQ4Q98acWFin6Q81UxjXfJZ6G
	 4symJzEcw6R4f6GHGp8Bm1hFP2nJmuldRTystoqEn159JpDElBGpuLLjZ2ZzO9RGTfxsP
	 +0v2/kCJDKX5ToFaCyLbki4nISIoJPMQVfySmyF3E8iyKqAbS0gg+JmF+HP46LeUM/v3P
	 +lWHhkhaiCb6jHMajSOIE4z0waBdj0ISSJ6JXbRi9Tgz36ezRUtYYa9e/OzvHTxMrsjnV
	 5ZKzEBKVZX5jKYch4e1Azeu+p7Wfz0+bi0WUkvCUhlpIOXHswItjmvAmd4DBIqu+iiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gjipB1hDPOodvSeG9k3hMYHjLBkus+l2cbwnCaN/0B4=;
	b=PxeVOCibf+nK8z9QlBza7Cu5iLBxC5No8ZhHEUWEVp49nY/1QDVmtRJxS4RcUo/4oE2F
	 nxaLk8qdk6TroFOzVnnXe3DjA1Mqb1u+3AgIct5bzpkvl1XYQ49EuD1f8dV9v02HW//Hj
	 MM5+KqzVv2I0zHkHI3bDXjJLiGlBDG10b/gT+4Im4XBoJWByYehIoJ53OhrIcu8Zh/Um4
	 sSNQF7HGYhJLISpq8auTVQ51rYByufWPWUVO1Rek8DdRI9Hz951l1Dq268tgUSYbUaIeJ
	 kkCpSZuNtor0HXY6YyW+M07go6J/bERiRBssSGwdvRUWa/y80KcjvtS/CrBJSYO3zZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=VKYDR55v;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D99606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 17:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D99606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=VKYDR55v
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-952a565e2b2so33941785a.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 09:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797786369; x=1798391169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gjipB1hDPOodvSeG9k3hMYHjLBkus+l2cbwnCaN/0B4=;
        b=VKYDR55vKg2TcE9xPFC7FW8nO0CzcCnA1QcmJsan7VInKfaoT8oTwutffwsXZ0tFSO
         sUPBuKUNz+RgULlWo++9o1A2teRn+vPaDn1JhB6Ucn/KrUuJsi6MqgUCYAGjh3ny1cbm
         jKExGfI94RCKcyj1q+mF3yMkOXkl6Q9gF3HgU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786369; x=1798391169;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gjipB1hDPOodvSeG9k3hMYHjLBkus+l2cbwnCaN/0B4=;
        b=IMlYXs92mH78NAcxlh/FyYlQRsMveR7S8HEQgaLDnpFMzqnpXbQRUNzal6Bb728Fhl
         eZIQZP6RRTnoSH+WuVDpGTnRvZAaXi26nbGVAoxLQ9ocDEZsDBq0TMvnL4dKVwF+Se26
         YWxzIdczN/+q++WnKeL+RHAyU7itHCYGQOLFktDKwvg34C3zmfq//C2t4qxgZvx4Ebh8
         ZKWF6tzYkC9w1GBGWsPDGWiz5RYWnVCH1sNxdviZoDrA6toHSEscCmDzVjfD891o5GUr
         jq4JWMHJuTr8r5yKQ4kIT1XLjaTndMeyuybBDs0BAIQT1F+P6zHMtudy7eJaQTm4I9SN
         ZLSQ==
X-Gm-Message-State: AB4q+uEpa3coEqgrb7KbsnzWvJl9mQEWXQnLnYxdu/ahx7v5VcIFR3bn
	ZT90WpxwGDB68T4zn2/5hJlhj9nxIkrTtQMMhbOGSla33nXQnMlo24Sa4cyQg2EN4xnk4czUoWL
	T4VSehQ==
X-Gm-Gg: AZFdTZdQJC5YrA84/bUeSmHqTAhc96eEY9a3UiWAX2dnL8GSOJk7o3wI6ETVL5qNgTI
	MoTbw/I9dM9hPPuNmqBuKvJ5OEaDR7keMsijfsixIegj8hE5pZ2UhI9866R/YPRsP3k/qmCPuce
	MKNvWp3QVcC5hhtoe5CuzBlcWSzgVQdxDKvQ3+UIq9iGg3VEiGGfeGXDrKXrrsoVuTfRyig+nBk
	dDrucym4HJp4AHYoWURrDz/11CpqgcBEwwEzKtVaFHAODl0w8MMOLAT9hwcjVtzJqQczX48CXZs
	PNsY01wnIMNSb9UPY/tM2PKF6Z0ZhtlVBYdXd5KU+pw+43aetLMx+A7+1E6Nvv5DigJKm7L45fb
	UNMVQFObHgZmQ5BromdbHEBKDhKPpCJQ8657eMvSAw2gvtigoMpqx2tMqKKDv39Xg7wLKiAretl
	eFHthEhiFe0fJGCPenfYR2xcvBA2RvCWAtZR/VHMW8MVm99SXKUI1vZcHSmwa5tcb2L8QhJNv05
	lrE87fFTGJx+vxqd7sYw7ffQC62sIqX2uAlA/rY+qprM0xQ3HJUKhQN33W3eNTwXXv5I3W6WLjm
	TZFJttr1XF31fqFlb40UpQuhYfZbVVBKin2uPt2j7V+DBHFMwHZk32A/Xjjn19UobsdObd7qTom
	8KzFL0VBvNesxidNo3b2a9HQXjuFR0vWnfhUc1KdXdiR2CX53JLylnnkoyi7hRwVCbbzY9Cr+qR
	sFcI4eSony6cDVlT3o+AcfpEleEDjI/V1j5Y4ZxsTaKzHiEIRMeUYZJ0kGTvUuIPFGBfyn0PsA4
	ZYjcUSRUBRgtPIYLXrJzsgjJf79tW2b3tE=
X-Received: by 2002:a05:620a:a992:20b0:94a:ea8e:5379 with SMTP id af79cd13be357-951de3721bcmr613015785a.81.1797786368434;
        Sun, 20 Dec 2026 09:06:08 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9525408749csm309925785a.29.2026.12.20.09.06.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:06:07 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Victor Nogueira <victor@mojatatu.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Weiming Shi <bestswngs@gmail.com>
Subject: [PATCH net-next] selftests: tc-testing: cover failed changes that must not commit
Date: Sun, 20 Dec 2026 12:05:48 -0500
Message-ID: <SER-FTDC.v4.r0.20261220115540-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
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
The fq, fq_pie, htb and fw cases need CAP_NET_ADMIN in a network namespace
(unshare -Urn is enough). The taprio case needs root in the initial user
namespace and CONFIG_NETDEVSIM=y to create its netdevsim device. No traffic
is required.

Link: https://sashiko.dev/#/patchset/SER-FAOP.v2.r0.20261215052557-8%40mojatatu.com
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-FAOP.v2.r0.20261215052557-8%40mojatatu.com
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
Rebased standalone on current net-next after the series' fixes were merged;
the only change is resolving the fq_pie.json append conflict with the
per-flow class stats case (83c0): the 244e case now follows 83c0. The test
cases themselves are unchanged.

 .../tc-testing/tc-tests/filters/fw.json       | 23 ++++++++++++++++++
 .../tc-testing/tc-tests/qdiscs/fq.json        | 15 ++++++++++++
 .../tc-testing/tc-tests/qdiscs/fq_pie.json    | 15 ++++++++++++
 .../tc-testing/tc-tests/qdiscs/htb.json       | 18 ++++++++++++++
 .../tc-testing/tc-tests/qdiscs/taprio.json    | 24 +++++++++++++++++++
 5 files changed, 95 insertions(+)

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
index 15b2667285eb..9c51f9db0754 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
@@ -67,5 +67,20 @@
             "$TC qdisc del dev $DUMMY handle 1: root",
             "$IP addr del 10.10.11.10/24 dev $DUMMY || true"
         ]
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
index cd19d05925e4..10e31ba789f0 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/taprio.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/taprio.json
@@ -328,5 +328,29 @@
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
+        "dependsOn": "echo '' | jq",
+        "setup": [
+            "echo \"1 1 8\" > /sys/bus/netdevsim/new_device",
+            "$TC qdisc add dev $ETH root handle 1: taprio num_tc 3 map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2 queues 1@0 1@1 1@2 base-time 1000000000 sched-entry S 01 300000 clockid CLOCK_TAI"
+        ],
+        "cmdUnderTest": "$TC qdisc change dev $ETH root handle 1: taprio max-sdu 0 111 0",
+        "expExitCode": "2",
+        "verifyCmd": "bash -c \"$TC qdisc change dev $ETH root handle 1: taprio sched-entry S 01 300000 clockid CLOCK_TAI && ./scripts/taprio_wait_for_admin.sh $TC $ETH && $TC qdisc show dev $ETH\"",
+        "matchPattern": "tc 3 map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2.*max-sdu 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0\nfp E E E E E E E E E E E E E E E E",
+        "matchCount": "1",
+        "teardown": [
+            "echo \"1\" > /sys/bus/netdevsim/del_device"
+        ]
     }
 ]
-- 
2.43.0

