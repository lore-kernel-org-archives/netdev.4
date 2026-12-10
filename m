Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893180;
	b=LypefNoJx4axnCeyC/GGTD4RZjYuocIk1eOZIynBWzb80M5yehywUBDziYNXMpc8dNuv
	 CXO8lrvOn8yNm8sJBKZqAoQyybsZ8YLppPfznVDrxgSt8uCCFc0vxVPj7y3IHYYJuGL04
	 7KQjEODeu9C9wqqe3tpaRUB/bzpZVHj8zctkPoQlfQwAKgfo6liEbKLLDEehkBny9nycC
	 bUG5PQ7Py6DULHynsJZ6jacaowWfD3UgamYxPVgKsDdO/i3Q2ZbIPMq0zLQfRZkyEUvpw
	 FaqvTP7a84v234vac/fYmC61J/mHwgfXgaeXiC4UrBxKsKCE5XLOWC5EWS8rx6tX/5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tSrjigK9KzpU209c8XLtsawwxYOpzmX3WEzKbWuBvMg=;
	b=y8B+Eq3sCeb4aFxgNspnGtDqVjZMKAe7TzE139UP7bVNj4Z6Wv9o5mlsouU8nJ/i9NZ0
	 IId9GvCm+dp/hBXNplPkuhTQoJ40UVqzIIJvS1QeeeOxHFRGDOlmSkTNSiLE6H9NODI0L
	 ga0hZmWWl1Pom7L+bbgw5SpIXfYCb8bZKusoT0i+h/GueQ1wO2e8GvYJ23/U22TcSiL9R
	 ARbukCOP6tXP/yLe2hJpZ09kd7Mrs2d1Fbzuxn2UefixMJ15YgY8gc1LN1u7b9YlQwdpC
	 sZPOZpMbecDNUb5Wlja477TqztwJpzCbW2IjP/n7F2+Z0LkvruhgAiNx7UlqgU0Ej+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="ja/BdmW2";
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7457F60A2606
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7457F60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ja/BdmW2
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f037541aefso718071e0c.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796893178; x=1797497978; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSrjigK9KzpU209c8XLtsawwxYOpzmX3WEzKbWuBvMg=;
        b=ja/BdmW2TFCNSpnJQEvqhu3urHLR6jq1IHe/4PZBQoGGlMuwqtfSNTfbfr72rkX2XD
         5twvd0//8AUVhavIaWc5hu7mRKq3trCQTxDo4npLYVMm2QTm6Bd8qwrWd0WXhYH+2QTL
         qJMTYkh+CoRaF1TML8JSemfns5r1K0TXPdP00=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893178; x=1797497978;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSrjigK9KzpU209c8XLtsawwxYOpzmX3WEzKbWuBvMg=;
        b=wODbdtKk0K2hA1ldAn6EcauKxVqrX/Osxt2snW4RabGGAJzTOj/oswoo8dsXdcgGlU
         OJdairpCXvmvyGl31NvCffSiKls6+4Y+yRH86MOL6Sa5bPl6kdjV6y2SyhZ6fw2S8h/E
         2TDU+k0Xk8IzDnLoXke1zml4s4Ew/04I5DQ8SK7i/oTX6KZAStHpJmK5kfzkW8efwgo1
         sW6exxUW+hj1yzXWA3QVqn4epEqzpLI8fR+qNkARUlULAcelp8w5NoCQqL2fxtLwlFei
         dQxmu2C4L9Fruo9DdfQ0wOSFWFGRJx9Ue/t6ipwbsG+SjkdrzIaegADQeyXY74iInTbG
         jNcg==
X-Gm-Message-State: AB4q+uEBBL10hfItUn4ACJUQraaVfJ0pQB0i8HkAiGTpbCGnBJ+8kFH+
	KMskandfJngMDH9haJFKJdiO5enOX3oXM1pTysyVK96g4ab/hOntevQ+MYLf5GBaqqIH5mXBm3v
	IXVOGeg==
X-Gm-Gg: AZFdTZcAI/TmBxfMDKq384H0jFcrykdgiHHVVAwult4/emRZtzyhtu64w3kL1bDw/lt
	eY1tcVxIu2YkhMzqkODLLD7iJT5lganjZp+jse99ygtrgGp3HHp/XlmqsnQklHmuDvfYJtCnGZX
	NQwXQ2LwDgz/UUXxy/mWUTfdSwxV9wUn73RSE/jdOblmKjT5H0weAz6cdtv3xSkJECUuIdbAJwz
	bO8J1H0uAnNEFbEIl80MjW9H1YPAstD6WcRz/V7bAW4LJ6YyNaNHnoYes2U0AjVGtUSHtRwlOxM
	nZuhTriHT0V67lKQKVWHWXhOZEJbgI5AMwcXadgte2veKKUrem18c7e2qnF5TLsIs7RnAjTJLup
	mhllKRbJ1HA7k37Lt7BoD7WxU08AgWGvTEYQI25UCvnqE841lfR1ScgngcGPk6YTeRmKxgzwzKr
	2gEguCy0atZ5zRq8/eOBojT5e69EOmDDEdG8xVVhEPZZ5lH0Q2A7ODaiwRjmEFjBmbsgh44XBl3
	cv6i1dosiBNZEpqq/JNpecjED3GzYbn7DUFIfp6ld2sYamvnjtpZ5uIP23bvSF6woazMfyHO0Ec
	iLQ9O/IqrdTk94jm/dbHpvdHMEVcbMuwyVOY2wDugG96EzI+zJaAzZBr/1fWHMmrrijykG1smdD
	3ceX5O1FhcvXYagPx4wIF2VrEkKOHgWlHe7A3uxwMpmxpG2yEftI+gzEhD1CEcla2eR+pLGj6ms
	Ml68QRVoOHgd1teYVvf4/LgocUfxB0/sIL80E8wF9U0bvfKKYm11x0GQdrKcf31yw=
X-Received: by 2002:a05:6123:2eb:b0:5ec:2c33:f782 with SMTP id 71dfb90a1353d-5f0532f21demr2649096e0c.22.1796893178447;
        Thu, 10 Dec 2026 00:59:38 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f052e28b27sm1837441e0c.0.2026.12.10.00.59.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:59:38 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	jiri@resnulli.us,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	victor@mojatatu.com
Subject: [PATCH net-next 8/8 repost1] selftests: tc-testing: cover failed changes that must not commit
Date: Thu, 10 Dec 2026 03:58:43 -0500
Message-ID: <SER-FAOP.v1.r1.20261210035509-8@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v1.r1.20261210035509@mojatatu.com>
References: <SER-FAOP.v1.r1.20261210035509@mojatatu.com>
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

Add cases for the fq, fq-pie, htb and fw change paths. Each sends a
request that the kernel must reject and asserts that the live state is
unchanged: an out-of-range bucket log, an immutable flow count, a class
delete that is still referenced by a filter, and a failed fw add that
must not install its mask. They fail on an unpatched kernel and pass with
the series' fixes.

The remaining members need a raw netlink request rather than a tc
command (a malformed size table, a gred vq count that iproute2 rejects,
and a frame-pre-emption max-sdu that older iproute2 does not expose), so
they are covered by the series' reproducers.

Conditions to recreate the bug:
Run the new cases against an unpatched kernel: 9c28 and 244e report the
limit changed after the rejected request, 08bb reports the retry
succeeding, and the fw case reports the mask installed. Each case needs
CAP_NET_ADMIN in a network namespace (unshare -Urn is enough); no
traffic is required.

Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 .../tc-testing/tc-tests/filters/fw.json       | 23 +++++++++++++++++++
 .../tc-testing/tc-tests/qdiscs/fq.json        | 15 ++++++++++++
 .../tc-testing/tc-tests/qdiscs/fq_pie.json    | 15 ++++++++++++
 .../tc-testing/tc-tests/qdiscs/htb.json       | 18 +++++++++++++++
 4 files changed, 71 insertions(+)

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
index 24faf4e12dfa..9850915e8034 100644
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
+        "matchPattern": "qdisc fq 1: root refcnt [0-9]+ limit 10000p",
+        "matchCount": "1",
+        "teardown": ["$TC qdisc del dev $DUMMY handle 1: root"]
     }
 ]
diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
index 229fe1bf4a90..74462ee71603 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
@@ -40,5 +40,20 @@
         "matchPattern": "qdisc fq_pie 1: root refcnt [0-9]+ limit 1p",
         "matchCount": "1",
         "teardown": ["$TC qdisc del dev $DEV1 handle 1: root"]
+    },
+    {
+        "id": "244e",
+        "name": "Change FQ-PIE with an invalid flow count keeps the limit unchanged",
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
-- 
2.43.0

