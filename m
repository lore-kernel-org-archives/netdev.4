Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360918;
	b=Q2zNfYy4OpMZdXGNqejD76DlL7YJX01mO5cdYILfNjg3Rzrz91P11XdHa4/8sDDRuUmL
	 e3X/elTzS/V5veiayC0pbAuQAgDitFjDkS12VupmXA+XVNHXN0j8GGlD4va+WuYngnaO5
	 /OQ3xA9V7qSPRYrKHwjhb76BB5hkbzhiSY6OdTexpZDgRdi79R7zJjq/F4I5ifFwVOmD8
	 quhapFNpcIZJxmQtJgGXA7B4BFtO7Yeff7wQU6tz8MLQpD5xP59UqxpE/t3q+ucpHYRax
	 OM6MDVunSiYxjt2qV2O11FhcTEAm6jszbiIKItvm3nnzy2JV3zVNof+LzgQnr2atJCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Td911GW/RuVeylqJZh+mg3PMQ4kx9/FZxzP7fXWcQL4=;
	b=J1dPgLW9zxGeWs66j+kEtUlbyasMbt2IKLlR1mAjXgDgxLiIj+EYOARxnADnRRYMNDcq
	 UNaRIVkKRMGge3ykDYcVribdpCX1thgAcZ2WgCU+rw1SfdW8is61zRbgw8fpdny1VBnq8
	 UDsJT+jFyH5uYgaheM7degfdgLkjy0gFF+dIEWkd435c+znDTI5dfLB0Nmdrt212Rm9nT
	 F2McxSg86eEZiWZ/ncYPMB4E0O/kCz3edpLeQf4/Hw4q5UYhiEZtJjY/gbg+W9PAZmkqa
	 1FU8dbUag3iKEVO/ojWZZ9aSrvrSf2GhAxKui13dWxfB0DhNMK2ekFSWyG6802ejVcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgOJ3DHW;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BA4606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 18:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3BA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgOJ3DHW
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so664153b3a.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797360917; x=1797965717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Td911GW/RuVeylqJZh+mg3PMQ4kx9/FZxzP7fXWcQL4=;
        b=TgOJ3DHWnhLRwoq1cJT8f0vWivXv/QoulAAo0SrlkX0y/rRw1AO5xBPvYrNaLSm+kN
         nt9umLKKMu4gLOI1JN8HLtOtt4nOaHHoSQyq4MRQFofTw4w4yWX9N/wMixfxyNgtTPIz
         2HRjABd+gzVm9W3PYzN5P9sDWeG7HgrAdJOzWwU773zPHoGs7lOfd9MBcjWIPhA2s4Wg
         5390rXdqBhMqjV3LPQ2eJ+9Kb+FmN9w6FncopRPPKv5jcB3pRHG1RKpy6z61ks9Kg9sv
         MPP5TC/J647iVCHBjwBZy5LxT2T674EwUrzJ7GWixwDQT19WVFa6N+B8lKOSLx80siUO
         vzKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360917; x=1797965717;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Td911GW/RuVeylqJZh+mg3PMQ4kx9/FZxzP7fXWcQL4=;
        b=wORm8cHRczwKR1rlAsBv13YlG5dtKS/0Ii62KlQrBeuW1GFvnuC5d/hKSa8eK/YeI0
         6qVHnEokiFydKQZ112/MbwDWOdwLHpFbaYCobqyu6FO4SOocG7eO6By7YlL8Lx6GC5FZ
         4RkHuvR43B402U/RAOJHN1qHifDvpxb+LB1WRY3UcSh7DKr0Bx6CoPs2sAzkYve5OVKY
         KWEygBJvt7FsbFH4F6Quy9ddyParqPsaH91MoYHHcrbnKIu9xgWNmuXZYLLtuDemQL/b
         02dTKGo4Kgy1OEI7ItSsbkcTZ0TMhpz/HZ+nDY1vsfOhycfM6YB7qGh4aS18EeEgkyto
         /M0w==
X-Gm-Message-State: AB4q+uFATpuQogXBIOsAvBEA7S3EvDtMOlrcIYCPOFgV9tDsbngdrI/N
	Mnnu+gt42tKiKLmWqh5gKGjJTQD5A7yA1Ytma/RBQG9ecArH2ozWPDacIyYUkY7J
X-Gm-Gg: AZFdTZeJuukokDWP60ifehqFqlypTvClJbRr5DRwV+VfhXF607UsrvFzVaj3Zn3IBEf
	HHULDSei3+ztE1zS9CvD3SPWhVIyjBoAf4y15VxDWJ1F7Lag9M34plH45KrSvNWNb/l0lPWy4SH
	qHw4JkJUYh2iIsSrFSwQZaOsx5S76aCqrxeiEYKIzSRTtaEp6rojrW5xDEUe7ipb956HRFdXork
	tO7qXWARHxe7OsS29/ugAO5H1S2NnLhQ/vSyuWy3J4x6jqbn0SMB8velKFvcc9D6L/jancdJHYV
	jSfCkx+uinM+fL+poK8va27ollQ4G3ZJarjX2IQlnk447+yILWRds69LHeq9pUqIRK0v/mGM9Xo
	h1ZqANl/LCAHNi653z3cnPANx3Fc9j9OglYZm9vDSsDdK2ys7WEgcfLUnLHhKJBPaab6etMwLWb
	3I4IdBjFNVzkfZLN3Op/OBAbdyAJnckR+NYFuP4eAI+L9Hej/0DzaakAVb0Mr9URH3H4bDH02yg
	ee0etAUFJNgnvKUQBkLmBC1Hjf9oGcxR9OzIz+7NfSuMlm2H9vtputc8aqzO0bh43xaBxxlo29J
	/9xy0Kz3ANHNSM/+ofFon7ZOyuitpPnaXeTvoi4rwkGuwZUQSP3nqAJ9q7VRGYNyR4UzMXUHFgG
	yGpoKgrpWnWCKynYtdMWDJSUNe7W7KtQafOniFDLT6DbuQXRnHw==
X-Received: by 2002:a05:6a00:124f:b0:8e2:b9b3:594c with SMTP id d2e1a72fcca58-8e9eaea5571mr8654326b3a.44.1797360916971;
        Tue, 15 Dec 2026 10:55:16 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:d2:60ce:e9d8:8ac8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c3a3sm2874556b3a.5.2026.12.15.10.55.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:55:16 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	jiri@resnulli.us,
	jhs@mojatatu.com,
	shuah@kernel.org,
	donald.hunter@gmail.com,
	ast@fiberby.net,
	toke@redhat.com,
	liuhangbin@kylinos.cn,
	j.koeppeler@tu-berlin.de,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH net-next v12 2/4] selftests: tc-testing: add fq_pie per-flow class stats test
Date: Wed, 16 Dec 2026 00:24:32 +0530
Message-Id: <20261215185434.389210-3-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215185434.389210-1-hemendranaik@gmail.com>
References: <20261215185434.389210-1-hemendranaik@gmail.com>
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

Add tc-testing case 83c0: build a TBF + fq_pie hierarchy on $DUMMY, push
traffic through it with ping, and verify that 'tc -s class show' reports
an fq_pie class.

The per-flow counters themselves (prob, delay, deficit) are printed with
the companion iproute2 change, "tc: fq_pie: add support for printing
per-flow PIE statistics"

Signed-off-by: Hemendra M. Naik <hemendranaik@gmail.com>
Signed-off-by: Vishal Kamath <vishy0777@gmail.com>
Signed-off-by: Mohit P. Tahiliani <tahiliani@nitk.edu.in>
---
 .../tc-testing/tc-tests/qdiscs/fq_pie.json    | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
index 229fe1bf4a90..15b2667285eb 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
@@ -40,5 +40,32 @@
         "matchPattern": "qdisc fq_pie 1: root refcnt [0-9]+ limit 1p",
         "matchCount": "1",
         "teardown": ["$TC qdisc del dev $DEV1 handle 1: root"]
+    },
+    {
+        "id": "83c0",
+        "name": "FQ-PIE class stats accessible via tc class show",
+        "category": [
+            "qdisc",
+            "fq_pie"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$IP link set dev $DUMMY up || true",
+            "$IP addr add 10.10.11.10/24 dev $DUMMY || true",
+            "$TC qdisc add dev $DUMMY root handle 1: tbf rate 8bit burst 100b latency 100ms",
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 2: fq_pie limit 100 flows 1",
+            "ping -c 50 -i 0.001 -W 0.01 -s 56 10.10.11.11 -I $DUMMY > /dev/null 2>&1 || true"
+        ],
+        "cmdUnderTest": "$TC -s class show dev $DUMMY",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -s class show dev $DUMMY",
+        "matchPattern": "class fq_pie 2:[0-9]+ .*prob .*delay .*deficit",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY handle 1: root",
+            "$IP addr del 10.10.11.10/24 dev $DUMMY || true"
+        ]
     }
 ]
-- 
2.34.1

