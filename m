Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890300;
	b=pqnqoaVau88JBBZqHPYhOECV000Wa49iUC0+sZUDVuRcrgtxfxXW1Jh3JVduqKjPyRKA
	 4XhlasIjQDc/QtzDBpJcD/5ZglnZNNlWTDaqr4Q03hcu70HXIfwozBgG9nV1oxSw/KfEi
	 y/onYh1rSggOwlCsfU2NWzzmomfeJveYffFh8RCw/C90vnQX6fy7UpSM88WgC7NyNUsKC
	 4/cbq5J2r3U1tNT9GYrS40p5+4xP2H8eV+6Yj5Ui+ya1F1srCx6JbiMwUlygTgKCXjrQI
	 RGvPqxB9rzArpt+gco7VNYvofjX9nKxlWMP8wdNkOQ6j44tEMHXTSsNMOywCAZXfgNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tSrjigK9KzpU209c8XLtsawwxYOpzmX3WEzKbWuBvMg=;
	b=GPOmR2K7+0P/yTPO9Lqttxte56mZJLf9GsyqQW/iKKtTwy1PXdbiAHCCjRg3GZtvL3Rx
	 HQoRXXhLJ/QiHDXTMh9He2P7F83ozeVLdNFt/h/rdSHis4ky7FfgYaiqaeR8mlGZJwzAC
	 Fv/xt05xvsjQct89k5rZJ3+dIIlhVeAmpLPmEuJW2fmH/Hi0db0qpCcABCIA9g2pDdtAp
	 dUgW77U4hU0raYkIememMyA1jydakwf31QkGgTunfiB7aR5RFWsxRMy6KTgmNpjPVFyxy
	 HeXhJJPKRVbGo1sex8OSQ/24kB4DPVcVztxlpb4a1d0vEeahbj/VNdyD0W/MXjyoozA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="el/4CRZd";
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92344606A33E
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92344606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=el/4CRZd
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-9905d61449cso516900241.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796890299; x=1797495099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSrjigK9KzpU209c8XLtsawwxYOpzmX3WEzKbWuBvMg=;
        b=el/4CRZdr7sfeQlGv8p8SwiuUcKH/T+PihziglOlfUi3wDlKUMZtNKMRgexob/CNOg
         lfIfckwyGpb75oBmjnmQ4IeYHwqIlv6vJu4vvc4yyBqrTTIO4yGQ8hvNkw6vBD64Dv6r
         3C2sSj1QlbpN7bORutZEvMa/fuY7chDw581MY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890299; x=1797495099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSrjigK9KzpU209c8XLtsawwxYOpzmX3WEzKbWuBvMg=;
        b=Ir58ZKmourElKmeFRl+yB26Lpk35MoR6FRpLcW8Yu/Nu5eOSAwNrC0DR20XtAoyE7u
         //Ujr1oS+EZ/Ou/WMIQZ9d6FqiM3VhHnRZXjoNILTTlQu5Jv2lxve3VFrQ8yoIHTL4Ww
         CgeNBho4ROrpp1Fc6sK34jFeIebeeR2bvkVPuQf+b3BNfuVSxOaOXlecSL4Wfw3bkjMb
         /kqGjiJlf6iij/UxQKihGyxlnEGotfu+U5h+jm96lRhh1TzZ+f7T/YWsHhiA5gQVOl+a
         H74vWxKGRomUZOnOfqaz2MSIGZSqVzZF5klJeIx3fcbe3gdPQr09QpzXsmAuxJdyUS20
         58lw==
X-Gm-Message-State: AB4q+uH15WZNI55gnwiNlJacmgi4F2EKMoE1sNx/pUbQ9cY/e1/c6vrS
	PD8viPxlmJCk+d4wwd2tLasE1hypqTNjBmdZrJbodv4g/x5lUzFPPAdsWV8TnHnbp9bn7mWBCh+
	y9NKU9A==
X-Gm-Gg: AZFdTZe/XgfifKg0iYZzfb5jsE0J8b7b3dGslEG68VMIJiUfNF9c46qMiyGLPzsZjIF
	FJP7Y5/kNHkbKSsJ7272/37CrduSm3WuK9+YZbYAZTKw3RI4b0eO7Luy4NEC3JK3HNacEYJYatB
	sCN5qPVklf1G2a3SbNDqR9Sk74S/6q2i4Ik5TOvm6yqAlzOvQJQg5Uw5ICxVMZs/jBtT0tG3p/R
	oL0ufUdsS+7XYIuE6TYTvR1BzvgTK7tQ4M9a+2A0K+9eaBhRYQn6Ek/vVnX9lceuTX8DB8omNwu
	PPub+t5bLk/ByJHOmWuZDS5fb3ejG9R6QL/Nc4fzAn3bzMg4EKwtRAodHC8blzChEAHReFsbxol
	U+JQdPipwQDL9O8wfXMspm9o+RaHS4VYK4xnc0tATJKXfBU17jBmqMzjYlTTB7UMVaUlXh64WD0
	+RJBRV3OKGloPF9glycopmLYaAFU4U0jGcnHuU5n5svL5MRgqu8jnNSmrEKgwEHo0fmQNDiCNjB
	DXwVN5ga3vm4WhjJpo4RDlXNxDtSvGUZuba8Qczz6v8+HzurexR8VhJEs8vkosqgK7Jzs3IDtRA
	egIF9lokjAq8XPESnpjO29/qeGp97jWbu4FB3zT979qEHh2J/y6hbnM69S1+CRwp5iMwCfeW70h
	rXR4/E8X3GXIDt535x7w3XsEBgxwqwCFdzpU8m+6ym1h7pgeaOtwazb37vxlnxRsdv3gN+VRUUJ
	97oSnhDSquv5ZwYJEkTpy16rjyi0+da36LWj9HCHsFUcsYIw11dGBOuIFF7vx3WaI=
X-Received: by 2002:a05:6123:132:b0:5f0:3894:f59d with SMTP id 71dfb90a1353d-5f0532f21e9mr2381185e0c.21.1796890299504;
        Thu, 10 Dec 2026 00:11:39 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f05304addfsm1762188e0c.8.2026.12.10.00.11.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:11:38 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	jiri@resnulli.us,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	victor@mojatatu.com
Subject: [PATCH net-next 8/8] selftests: tc-testing: cover failed changes that must not commit
Date: Thu, 10 Dec 2026 03:11:03 -0500
Message-ID: <SER-FAOP.v1.r0.20261209135118-8@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v1.r0.20261209135118@mojatatu.com>
References: <SER-FAOP.v1.r0.20261209135118@mojatatu.com>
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

