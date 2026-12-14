Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263983;
	b=qufimZRVFCm6mu4o4982Itb5CzRLL2uk3UDfuiXFePPsgm4N4R5lSpF98CnKS3pV/m7N
	 cwgG53G3FlM1tTY3BYfZ7+eEDAjM15eKapc1QP04+S+Qvt4DVcl2jdb93nlGM5sDlKbAO
	 nFtS7JmPbWG73fl4ml7YV9ImIYoyXcjhATdvhB/lOQ6vnQ9R4MtxLLme4bdblTdc8EVZK
	 q43fgOf5Pybc8KjzVLQQ9dDZYLN9xEqQidsQUXiNOl2cQ9dQbPQY52Bwo5McIpHiQBSyz
	 TfmWylolWwocY2t8fxUYjWmaM12XdBRjNPfkyh26Jxngry3KoZ4o+DiNgs0BQXNyArw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KW8YDDUBAbPGzv+5KxsqXYcMfBjtj36w/KU/3c0R43M=;
	b=DEZWXLYq4tIqMBx8t4tOJKVvf5auRDKE8rp1ihsKzO2dBlI/qXEhw62QDyPIvrRCu6+t
	 VKhs6+DricniMFVi3TWx4CTub1DD48ZZGMgBnNgGVVvb+LbXC1woRnKAATRq7xaGbBwAq
	 BMxkMwyNUJuZ4XkoXxUVXQK0RiKw8NEp9m/75mwDsl9Bo/lq1CdxvyGAv/t+VSeta130P
	 0k+TwxV1jaTKw8oOWu2zhvRs+oX7CTOZB9ahFfOa0b4/aNpRqMsizdKpWHG6ffMD3MkqI
	 irViEYF7Iv2VQu+QEiS64HxoVa0p7nBjNKty3G+zKGP1L3yF2/2TvfDC0qSI02kvFug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=poJPJDxJ;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E455606A329
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E455606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=poJPJDxJ
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a3c08d6928so4960462c88.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 07:59:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797263983; x=1797868783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KW8YDDUBAbPGzv+5KxsqXYcMfBjtj36w/KU/3c0R43M=;
        b=poJPJDxJHTOgcMA+aFlkNxsh00clQL6vnCK5YOKyk+6/w1C/eOSANDKkHp16XRvPGg
         nL6JSQJXWED3vB6qAOlaYOa8Xmr6P6GVd//qr4IBLvutJ30HbMKQEd/afkKtsCYM+OpR
         WJHtMLqf6B48VWMT83rwqhSLufNWDy8TyV4qw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263983; x=1797868783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KW8YDDUBAbPGzv+5KxsqXYcMfBjtj36w/KU/3c0R43M=;
        b=tz8WekhGimhNtNxRYFrCL3MFJZ/1cd09XGzHIpstst/Tlo6AFUuD8eEP9fabCHo1lH
         T+aYJk/ApkxMmH0JVm7Lg45MEgG+oUkTnkBi3RIbuCNhG6swFCsdfPSiD/iuve9sroZ2
         NIi4nfwhZ7PxZTVTVclV29GGgbQnWN9YFO/TXK2oc79paEK3vm3iLmQgnmse+E6BH4Ez
         J0y+5zP97iOQwiFAtBL15BDFzCSGzt/JD1BaUpACt97/B2Tlzr6MYLFPXM+gP8HqJp9l
         JcbdaGIWtHjRQciTxB848nf8U49fKYfHTzNlL8sclZZhyrX1dI5+mRU5OC2UjGslwi3z
         BMQg==
X-Gm-Message-State: APuU4Z/9wbe5OAGeNgMSlYf83g6BK9opE12aogmWqKDalbdigVuoW1v9
	Y2Kru13ra5V/Wa7FBrlewY3FhErp0wSKia16WqKKb7WNlkPcZqpdEI6dfnOhrXnChuuHGWhdGy+
	t8NFtPQ==
X-Gm-Gg: AZFdTZckhtt5+BilJqucF/tncuv+0X7pxnfrVlcS6m0GQyDcGAwKhzSLuHdXThD1PYf
	aLG2xq2/95TeVEQT16c7NYKQGBUxlgbAiytCVAI3vRCTwmw08ybYlbRPQ/wLIhUHChYLeNzPpuW
	XngHTOmOwxlGIVfor5BL+oTG3A67mti5MA1PWiwMgtiVM20UTIYGgutdnmVvBQwGDoxw/Nv2gqp
	RHZx8+Hzh359RieFcyUrtgkuFrF8eWQNsvVpCApeG9vMSMZMu3WVC6CbpyYF5QhdXciB7csQ2Xw
	rAjn4iqWlZoa4dOEuQbzmQWHEmqRSu918J03hJwmMOB+ScwOoFAQAzk5a31/7b+zxgO1ffETFlp
	wWhXF43U7MzzjwdPAl6JgRZSVgqg96D2Z6Qix/yLyD6ape2fLrPyC4f4mAnu2mQLt+yAQFsAa8F
	KXunIZhyVnF/sf7RrdRUIMF8iFr8xGiyBfo2UFdR4G9/5FjVCDFp53vdNCypa7zD0HGLLB7qXht
	bPpz21rVuz9iYn4oHWj4I8mWCePegv3fMtBPKVe1gTyhuybcmRWbtH2KJW1GFEu8TNXi0IaZvaR
	muonm+0OvykGOIJS2AhSMwNy0HTBhuUitnmEbJ/LxvS8ZMYz1EgGty/HPOzON1MdCUVVrNot76l
	oaw==
X-Received: by 2002:a05:701a:cc1e:20b0:1b5:bcec:8fa8 with SMTP id a92af1059eb24-1b621b772f2mr5457100c88.23.1797263981970;
        Mon, 14 Dec 2026 07:59:41 -0800 (PST)
Received: from exu-caveira.tail33bf8.ts.net ([2804:14d:5c54:4d67::1c9d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm22276067c88.15.2026.12.14.07.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:59:41 -0800 (PST)
From: Victor Nogueira <victor@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v4 6/6] selftests: tc-testing: pin the DRR deficit refill semantics
Date: Mon, 14 Dec 2026 12:59:17 -0300
Message-ID: <QDISC-TIAE.v4.r0.20261214094809-6@mojatatu.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <QDISC-TIAE.v4.r0.20261214094809@mojatatu.com>
References: <QDISC-TIAE.v4.r0.20261214094809@mojatatu.com>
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

Add tests that check the DRR deficit refill, so a change to the refill
loop can't silently alter the result. All three run on a DRR class
quantum of 256.

The cases:
- 3f3e: one class sends a 1514-byte packet; the deficit ends at 22.
- 57a1: two DRR classes with 1514- and 514-byte packets; the 514-byte
  packet goes first.
- 6b1d: the same as 3f3e under a size table that inflates the packet to
  1 MiB, so the refill takes 4096 rounds; the deficit ends at 0, which
  is where both the one-quantum loop and the bulk pass land.

All three take a netem child, which peeks NULL until its delay expires,
so they log the usual "non-work-conserving?" warning. They all pass with
and without the previous patches.

Link: https://lore.kernel.org/netdev/CAL4Wiir0Gev+Uh6+S9oMkKnb6Keq=84PZWj81zTEySbv0zqOvQ@mail.gmail.com/
Signed-off-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v3 -> v4:
- the drr cases 3f3e and 57a1 are kept as they were; the ets cases go
  with the ets change.
- new case 6b1d: the 3f3e arithmetic under a size table that inflates the
  packet to 1 MiB, so the refill needs 4096 rounds; the deficit ends at
  0 for the one-quantum loop and the bulk pass alike.

 .../tc-testing/tc-tests/qdiscs/drr.json       | 109 ++++++++++++++++++
 1 file changed, 109 insertions(+)

diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/drr.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/drr.json
index 2b61d8d79bde..215baa86fdcf 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/drr.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/drr.json
@@ -86,5 +86,114 @@
         "teardown": [
             "$TC qdisc del dev $DUMMY root"
         ]
+    },
+    {
+        "id": "3f3e",
+        "name": "DRR deficit after refilling a 1514-byte packet at quantum 256",
+        "category": [
+            "qdisc",
+            "drr"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$IP addr add 10.10.11.10/24 dev $DUMMY",
+            "$TC qdisc add dev $DUMMY root handle 1: drr",
+            "$TC class add dev $DUMMY parent 1: classid 1:1 drr quantum 256",
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 10: netem delay 2s limit 10",
+            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match u32 0 0 flowid 1:1",
+            "ping -c 2 -s 1472 -i 1 10.10.11.11 -I $DUMMY -W 0.01 >/dev/null 2>&1 &"
+        ],
+        "cmdUnderTest": "sleep 2.5",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -s class show dev $DUMMY",
+        "matchPattern": "deficit 22b",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY root"
+        ]
+    },
+    {
+        "id": "57a1",
+        "name": "DRR serves the class that fits its deficit first",
+        "category": [
+            "qdisc",
+            "drr"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$IP addr add 10.10.11.10/24 dev $DUMMY",
+            "$TC qdisc add dev $DUMMY root handle 1: drr",
+            "$TC class add dev $DUMMY parent 1: classid 1:1 drr quantum 256",
+            "$TC class add dev $DUMMY parent 1: classid 1:2 drr quantum 256",
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 10: netem delay 3s limit 10",
+            "$TC qdisc add dev $DUMMY parent 1:2 handle 20: netem delay 3s limit 10",
+            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match ip dport 1111 0xffff flowid 1:1",
+            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match ip dport 2222 0xffff flowid 1:2",
+            "python3 -c \"import socket; a=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); b=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); a.sendto(b'A'*1472,('10.10.11.11',1111)); b.sendto(b'B'*472,('10.10.11.11',2222))\" >/dev/null 2>&1 &",
+            "sleep 1",
+            "python3 -c \"import socket; a=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); b=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); a.sendto(b'A'*1472,('10.10.11.11',1111)); b.sendto(b'B'*472,('10.10.11.11',2222))\" >/dev/null 2>&1 &"
+        ],
+        "cmdUnderTest": "sleep 2.5",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -j -s class show dev $DUMMY",
+        "matchJSON": [
+            {
+                "class": "drr",
+                "handle": "1:1",
+                "root": true,
+                "stats": {
+                    "bytes": 0,
+                    "packets": 0,
+                    "backlog": 3028,
+                    "qlen": 2
+                }
+            },
+            {
+                "class": "drr",
+                "handle": "1:2",
+                "root": true,
+                "stats": {
+                    "bytes": 514,
+                    "packets": 1,
+                    "backlog": 514,
+                    "qlen": 1
+                }
+            }
+        ],
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY root"
+        ]
+    },
+    {
+        "id": "6b1d",
+        "name": "DRR bulk refill keeps the deficit of a stab-inflated packet",
+        "category": [
+            "qdisc",
+            "drr"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$IP addr add 10.10.11.10/24 dev $DUMMY",
+            "$TC qdisc add dev $DUMMY root handle 1: stab mtu 2048 tsize 0 overhead 1048576 drr",
+            "$TC class add dev $DUMMY parent 1: classid 1:1 drr quantum 256",
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 10: netem delay 2s limit 10",
+            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match u32 0 0 flowid 1:1",
+            "ping -c 2 -s 1472 -i 1 10.10.11.11 -I $DUMMY -W 0.01 >/dev/null 2>&1 &"
+        ],
+        "cmdUnderTest": "sleep 2.5",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -s class show dev $DUMMY",
+        "matchPattern": "deficit 0b",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY root"
+        ]
     }
 ]
-- 
2.43.0

