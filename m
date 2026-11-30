Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795999368;
	b=liLwZ/W1TxKqB4YiTyTYX/Ogy9HfBJX1XEmAE2ZMpQRRH0l3B9yvjpzExKAoPzH1BiHl
	 DncIKuefHhTkbrIWuU2K8tDuOlMf6GWS+xpekPdsnnZV3CEfwFQe2FLhYrARSRBNhASQX
	 zA8Epo49FRIVywVFY5warP4oZpLsSSEhd0GpTUEWtm6J4YZYnahlLeshxbY65IiDRjh05
	 Huj5Ha4NZ73+YHHjcr2Luch5jFzPcVIdApvCvnPOU3heXz6XukBvHiroxsgtzmcEVFE8P
	 QJAjIDjJ1ViOvKVvv4k5sHTOd3l+G6Jp474alm7WdhLhNL1vH165xtRDxpTXzlF1qVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fwBNSeSxrNpwDwyY7Q+BDe+qQJwn+G5oY2444MO13hE=;
	b=KWDOfhqwEdNZKhMdA0IcrSXdz5JAnPlIbVUnYg8IIGlPaAeeZfNCMDBzxKyKfzQxxD1A
	 pH69/s5k0cP6a92BG3F04FcJURVKmFQ5QHXtXgLUp3o6Xb/yNIbhHWZqM1JAZmMxmLjIA
	 V75xoVadAfXuS6BKcI9wMFB9COPpTpULHxsl01CRkO6YoaN7fhdd1rF0gFlsdePIgokLi
	 0JMlK0Ez0fNPSZT6tqftt7EwKSkfkPZXoPypPQ5Se18IrQtowT2qimbJFRSs+RnAyBMSr
	 rH6BVysjLp1zCxA+ZNaMSbqwa7n+YO8ZuK95ifd++oSQSif6+/7/e7XYFB36hdfOnxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXX4xgnB;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17E6606A683
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 00:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D17E6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXX4xgnB
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15dd124bbe7so16068380c88.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 16:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795999367; x=1796604167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fwBNSeSxrNpwDwyY7Q+BDe+qQJwn+G5oY2444MO13hE=;
        b=jXX4xgnBgaBeorHl0okM5XlRa/hpKumKFggsSuh3I+0WRvSdSd8lO836COBNoKX1ym
         aE3MGX8gFMQ44lZfTK/h2YFj3OINbF50D9opbHXiQZFr/ovW29386VbzEkodUzTjPxSA
         hv5VxRTViBKIHkS1TNrdi6EUFcLSpKYwtzRv+tY8jhdHDBWJ1YB/Kozx67OSgy4WTgR2
         giSDp2fvvYuWrzRoJQhQH4sYMwTqBtv279j4Tn//rZJ2YtkH7e+Vqv1UxBUfjDWrQowO
         kS+xhhH8PTPtukutIHMRo6iDbipbmEgg4mE5hG4rzg1h5UhnPL0RjkYWJBOj5wTbK2Xv
         8rcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795999367; x=1796604167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fwBNSeSxrNpwDwyY7Q+BDe+qQJwn+G5oY2444MO13hE=;
        b=NTt+OcoPheHrE8llTaczuQUPITyuaw921/f+lwk0freepVgRPNB09m4Qr+xrrWO6UP
         1NUDHIX8SE95y+UaUDXciMp+QMqaHH67QMteWgxVfe3j/6U6UT1GG7JnDgpUy+GtsHzk
         JtnlagQtzbD/UCWv1amiV3/qoJxwR1oQCsvF9a2t+Hvd5ExXxpeyyjPmcCS7sXv9Z7mT
         vp+qwhx7OqfayFPBBFRIPAUPcsHafAzhH6aFr4R7rVgq+uyhaqugyFylk/0nYaKBFaDz
         nMahS1+80j7nPFhDmkIK+JecyEsvl81xpPi6mWlaR0hw74dQl+17vFtM5JE0S4e8fX3y
         D4mQ==
X-Gm-Message-State: APuU4Z/F2B7Aex1Oqk7SbeU+vFuV59z5zGdv/JMnSa9Ifeaplaf5g2l2
	0aNwqn8J1Ijnz7hMB8jeyJnHMFuvVs4zXlK/AVyeUam++EEsxKrE1VgBuf+D+/pL
X-Gm-Gg: AZFdTZeLkTBOOgB59ORywLeTBsAewgKVvUFvSRHpEhyZg0801uD2kWHtAQaW9zW9BNv
	rCBswAwYd+lnn28dmocMLqEeZnglzAynzGuQUUTyxdKSwLuueQHmejVoiTIloY+3R1UyX54YTjh
	14sWDEelhWQpXWNPo+ZvdbYGKAUWgGqI3aUQMoTYmtleHfyDWrPjaWp0F7hOp8G21mEZZdalHca
	wN76d7NQkokKi1Ty/PNfgZ2/LdP9Thgk6AfWUPD5ngq22m3bf20Me0sqt0pYXa4ahP00B63dVRy
	CN+eOcWJmaEAe0x7+mz8cCP6WaaVx54q4Um9930ub6uJfgOwR0g32itBIXDVrsp4q0SUAZpbcDi
	zn/xuCTxNUa3HSdG9BXcW1hHOFIgebBb1XAUlsANEMNF/hcPBX9cP7mToGxtcXDwxxwFzDNTlqF
	ZPk5ztCDPTBQhKhGyMmliwf1+REHKgPzzFr3ZpKkIFWWnF8iQsMj5A3xu7DBUPtIIiRsYhvuRB2
	wPotpCm7iBba1LNSTmBnIGqe35/6hp1Ed+G5f5tVMaemkpOqwk9cj2NpN9sf1MldDVXN+LvfitR
	N4zJH5+EB93DkFdDnBW2Ynk24J4dRg7YutMtZecKPVLtL5SPkDsg0/7NIPGpSB5WrUHt7L4p2fa
	x/Qyj46tZpSMgySdxutDiAqMSOOon42KCfRvQpNbQG3Q3bQ==
X-Received: by 2002:a05:7300:f0c2:b0:386:688:7f25 with SMTP id 5a478bee46e88-386068880f5mr33028046eec.18.1795999366887;
        Sun, 29 Nov 2026 16:42:46 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:acfc:b097:c948:cd8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm88014290eec.7.2026.11.29.16.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:42:46 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Yotam Gigi <yotamg@mellanox.com>,
	Thomas Graf <tgraf@suug.ch>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net 3/3] selftests: tc-testing: check the echoed matchall and cgroup add
Date: Sun, 29 Nov 2026 16:42:41 -0800
Message-ID: <20261130004241.4025907-4-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130004241.4025907-1-dave.seddon.ca@gmail.com>
References: <20261130004241.4025907-1-dave.seddon.ca@gmail.com>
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

Add a matchall and a cgroup filter with "tc -echo" and check that the
echoed notification carries the filter handle. Both tests fail without
the previous two patches.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 .../tc-testing/tc-tests/filters/cgroup.json   | 22 +++++++++++++++++++
 .../tc-testing/tc-tests/filters/matchall.json | 22 +++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/tools/testing/selftests/tc-testing/tc-tests/filters/cgroup.json b/tools/testing/selftests/tc-testing/tc-tests/filters/cgroup.json
index 35c9a7dbe1c4..9bbbb6b08e2d 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/filters/cgroup.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/filters/cgroup.json
@@ -1232,5 +1232,27 @@
         "teardown": [
             "$TC qdisc del dev $DEV1 ingress"
         ]
+    },
+    {
+        "id": "b9d4",
+        "name": "Add cgroup filter and check the echoed notification",
+        "category": [
+            "filter",
+            "cgroup"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$TC qdisc add dev $DUMMY ingress"
+        ],
+        "cmdUnderTest": "bash -c '$TC -echo filter add dev $DUMMY parent ffff: handle 0x7 prio 1 protocol ip cgroup action ok | grep \"cgroup.*handle 0x7\"'",
+        "expExitCode": "0",
+        "verifyCmd": "$TC filter show dev $DUMMY ingress",
+        "matchPattern": "cgroup.*handle 0x7",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY ingress"
+        ]
     }
 ]
diff --git a/tools/testing/selftests/tc-testing/tc-tests/filters/matchall.json b/tools/testing/selftests/tc-testing/tc-tests/filters/matchall.json
index 6b3eea401fc8..c4689cb62f3e 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/filters/matchall.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/filters/matchall.json
@@ -574,5 +574,27 @@
         "teardown": [
             "$TC qdisc del dev $DEV1 clsact"
         ]
+    },
+    {
+        "id": "e3c7",
+        "name": "Add ingress matchall filter and check the echoed notification",
+        "category": [
+            "filter",
+            "matchall"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$TC qdisc add dev $DUMMY ingress"
+        ],
+        "cmdUnderTest": "bash -c '$TC -echo filter add dev $DUMMY parent ffff: handle 0x7 prio 1 protocol ip matchall action ok | grep \"matchall.*handle 0x7\"'",
+        "expExitCode": "0",
+        "verifyCmd": "$TC filter show dev $DUMMY ingress",
+        "matchPattern": "matchall.*handle 0x7",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY ingress"
+        ]
     }
 ]
-- 
2.56.0

