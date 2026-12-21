Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857744;
	b=LSMvJSJaGplZbUo42NpOHoKiWZs//q7AG4NroDsDCnO6jvmWc87T0xmmVH8cyjfgnhGn
	 z94P3kl/FM8Ngq8P9HhxEUf0IELk2V1dq+1QxC7hi/aDcez2AYhemgwCn1yGxZJjsfrH5
	 Fwn+db8fb7f+d7zISId2t8QpLeD1yl53R6WtzngLyy9Xoiv5nhpYmiyjZBzggo0JXtYSh
	 +8Nj5L+J0QKnuxvlsjAw3ZMW/6pH2PcYSxv1vihzqIz0PgNiE5ghvR+uv/wG+3VY/lamv
	 7ZjHzVEGW6zbjvCxdv7RmeFp/MfJMfL5cxdUKb+3EcXGf2Bd9d6NWXIiDiw2mCwhQ2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qk3mHqDijoCchK5ldv/5S6qL9VxI899R736Q2OOfk3M=;
	b=Fz/xe+sQPZlGPx/4rI9Y6iPjMeb6wcanp7p8M+hhzs4IzIhWTGC1+KLN4uAbNZ08drjp
	 sj9BHIcbrzlVS+Gw9KQlr/qX242eZpmQoOQ489AuTfEAN+zJGdccVf25n6yybRmXn0qrI
	 76J/mnmb8n5Vg0Ez9o7krS1FhJ4BoFlCYBu2CtZ+mShDWW/NIKHQESPNd6z/1KeOsTkvB
	 e5bSgqRneczPi0XKY3xuUoVbJLWskktbOWperZAFYy/tKsdwbnISfLtSKEcEvBU5OfZAa
	 wuPgppPFqz9zFxCCL22lodnENQfICpwBMoSwJpLCeW3lexWNLBZ3uF34qzb7GW8whVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=XrpwuJp3;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE5A606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CE5A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=XrpwuJp3
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b7839816d1so6671368c88.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 04:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797857744; x=1798462544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qk3mHqDijoCchK5ldv/5S6qL9VxI899R736Q2OOfk3M=;
        b=XrpwuJp3phmL38P5NbArKoRMLWfzwQeBsMOCi/XbPX/m0zYCKHjZOtvSOA/0yjdvh4
         VcFZzWQamLkmRvYBtoJtQgspIYR/zbac1CNdOWNXAX1VWqodd2FHiJvBDakqycrZUWk1
         YwGrdjFO2LUTrgBW18rGLzPUtDrdbueyzoCn4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857744; x=1798462544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qk3mHqDijoCchK5ldv/5S6qL9VxI899R736Q2OOfk3M=;
        b=F6Stx9t6Na2tGyEIuw/BpycaT1s+1VbOsDSLCworsVJkcHEwjJUHxtE8h58htQtn/+
         YgkvPtyZV800DP38jHBNeqy0Bcocg6dyeiO6sShtgtTojPJRYcq+UTCEYg6zglqVHchA
         swIlz3GmEhnadh4NlUUQExCpHRfYfl6Enk/jZR/ue8GUT1REXoOeVWnJxGgK/Eaeu7YR
         +lpPhrPXOA1TriiZpRy9LeAGLeHsg7CZmXGBxUqN5LepCkRZ7NRhnLp/8GLpFmTlN+D5
         T7Hpq2pKNJe6W90iky3ES7H8MQ2t138liP72Ap3UMhjC+Oh9pfnnbiVCm/ja/5AFeC4q
         mCHw==
X-Gm-Message-State: AB4q+uEAFodX0EXrwVOwOF+vUMCGdv7t9rqqRQrl+mhG2ooh8uL1oXaO
	gA7HeoInY3d6NgTASqd1Dx9LBuAOMbja32HKKsNFkSGL4+PV2sp5oqOItkPRoq0HJExA75Wc1W2
	aLAs=
X-Gm-Gg: AZFdTZeiaDa93a5+camlr+AN5K1iVaknCi1gaJH5CFDeYb9KBaa3fa+tEqaUHaa9+Mv
	+MR+O6zX5X8420Qvj0PpRGyHZCbI0WoXPNRbzcpeGP/fwLQFBd3RLiR8JfKmZkf08hWwYB3hFd1
	iiQHn9NiQ7oYgFZTd3RSTcvmjJ8z5RAjEflBPx9TgDgEa6jKroyXwDlWuGRIb3fkieOSdcAPupj
	z9br2zzQVp3D2W9d3sXNL+taiZZ4gmapTLVRHwCo2LgU5O10wSOot2LCDDeJdw4ImqwCMHdMh+e
	TVg/7sbDEXKeKR+BKhK/QABRK5WNrGVSw98vTk0Ph5C/R2qLhhVCu6EVbtFAIWaBOEbos3Vpoy+
	MmZ0tRCHvuGPrRI6jR28qLUIwVriWbgrsXOZ58hKv2HZD9gw/i1FFMxoz7OoukXJyNu8eK5jp1p
	FNtqwrWfrBj5BcqnCWQdDPW7uLJYALDFnItslVju1U0zyMQ8S60mQ7o131ise0IfI/s5NFtxySj
	+wZsH4VvsXbkh4pLHeRSuyM/Cr5N9NST/HCaW/PD1LN6SeWKd2PCSisU2BT8VdOByzdzhGIgjJh
	4HwVhh5sizpkxwixVaFFHpRAPa7CSux1FQd11rPKutS0Rmk0OsJrk25rf4rFtgRxkVgJhIeCNM6
	gmQ==
X-Received: by 2002:a05:701a:6953:20b0:1b7:7bb5:2d6 with SMTP id a92af1059eb24-1c1498d647dmr7605407c88.3.1797857743575;
        Mon, 21 Dec 2026 04:55:43 -0800 (PST)
Received: from exu-caveira.tail33bf8.ts.net ([2804:14d:5c54:4d67::2000])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm28870792c88.11.2026.12.21.04.55.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:55:43 -0800 (PST)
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
	sashiko-bot <sashiko-bot@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v5 6/6] selftests: tc-testing: pin the DRR deficit refill semantics
Date: Mon, 21 Dec 2026 09:55:16 -0300
Message-ID: <QDISC-TIAE.v5.r0.20261218103652-6@mojatatu.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <QDISC-TIAE.v5.r0.20261218103652@mojatatu.com>
References: <QDISC-TIAE.v5.r0.20261218103652@mojatatu.com>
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
loop can't silently alter the result.

The cases:
- 3f3e: one class sends a 1514-byte packet at quantum 256; the deficit
  ends at 22.
- 57a1: two DRR classes with 1514- and 514-byte packets at quantum 256;
  the 514-byte packet goes first, and the deficits end at 1024 and 254.
  The case also pins the NULL-peek stop in drr_dequeue(): class 1:2
  stays at the head with its second packet and the class behind it is
  not served.
- 6b1d: the same as 3f3e under a size table that inflates the packet to
  the 1 MiB clamp (QDISC_PKT_LEN_MAX); at quantum 300 the refill takes
  3495 one-quantum refills and the deficit ends at 224. The result
  depends on the clamp from commit 8f735d64382d ("net/sched: bound
  qdisc_pkt_len to prevent qdisc soft lockup"); without it the deficit
  would end at 210.
- d8e1: two active classes with quanta 300 and 500 both hold a 1 MiB
  packet; the bulk scan must use the smallest per-class round count, so
  class 1:2 is served with deficit 424 while class 1:1 stays at 629700.

The cases wait for the first packet to be served instead of racing a
fixed sleep, and assert backlog, qlen and the per-class deficits from the
text stats. Each takes a netem child, which peeks NULL until its delay
expires, so they log the usual "non-work-conserving?" warning. They all
pass with and without the previous patches.

Link: https://lore.kernel.org/netdev/CAL4Wiir0Gev+Uh6+S9oMkKnb6Keq=84PZWj81zTEySbv0zqOvQ@mail.gmail.com/
Signed-off-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v4 -> v5:
- wait for the first packet with a bounded poll instead of a fixed sleep;
  assert backlog/qlen and the per-class deficits from the text stats.
- 6b1d uses quantum 300 (deficit 224) and states the 1 MiB clamp
  dependency (3495 refills); 57a1 asserts deficits 1024 and 254 and the
  NULL-peek stop; add d8e1 for two classes with different quanta.
- Sashiko v4 reviews: gemini
  https://sashiko.dev/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com
  and nipa
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com

 .../tc-testing/tc-tests/qdiscs/drr.json       | 122 ++++++++++++++++++
 1 file changed, 122 insertions(+)

diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/drr.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/drr.json
index 2b61d8d79bde..367a9643bf42 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/drr.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/drr.json
@@ -86,5 +86,127 @@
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
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 10: netem delay 3s limit 10",
+            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match u32 0 0 flowid 1:1",
+            "ping -c 1 -s 1472 10.10.11.11 -I $DUMMY -W 0.01 >/dev/null 2>&1 || true",
+            "sleep 2",
+            "ping -c 1 -s 1472 10.10.11.11 -I $DUMMY -W 0.01 >/dev/null 2>&1 || true"
+        ],
+        "cmdUnderTest": "timeout 15 sh -c 'until $TC -s class show dev $DUMMY 2>/dev/null | grep -q \"deficit 22b\"; do sleep 0.1; done'",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -s class show dev $DUMMY | grep -E 'backlog|deficit'",
+        "matchPattern": "backlog 1514b 1p requeues 0\\s+deficit 22b",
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
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 10: netem delay 4s limit 10",
+            "$TC qdisc add dev $DUMMY parent 1:2 handle 20: netem delay 4s limit 10",
+            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match ip dport 1111 0xffff flowid 1:1",
+            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match ip dport 2222 0xffff flowid 1:2",
+            "python3 -c \"import socket; a=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); b=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); a.sendto(b'A'*1472,('10.10.11.11',1111)); b.sendto(b'B'*472,('10.10.11.11',2222))\" >/dev/null 2>&1",
+            "sleep 2",
+            "python3 -c \"import socket; a=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); b=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); a.sendto(b'A'*1472,('10.10.11.11',1111)); b.sendto(b'B'*472,('10.10.11.11',2222))\" >/dev/null 2>&1"
+        ],
+        "cmdUnderTest": "timeout 15 sh -c 'until $TC -s class show dev $DUMMY 2>/dev/null | grep -q \"deficit 254b\"; do sleep 0.1; done'",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -s class show dev $DUMMY | grep -E 'class drr|backlog|deficit'",
+        "matchPattern": "class drr 1:1 root leaf 10: quantum 256b\\s+backlog 3028b 2p requeues 0\\s+deficit 1Kb\\s+class drr 1:2 root leaf 20: quantum 256b\\s+backlog 514b 1p requeues 0\\s+deficit 254b",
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
+            "$TC class add dev $DUMMY parent 1: classid 1:1 drr quantum 300",
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 10: netem delay 3s limit 10",
+            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match u32 0 0 flowid 1:1",
+            "ping -c 1 -s 1472 10.10.11.11 -I $DUMMY -W 0.01 >/dev/null 2>&1 || true",
+            "sleep 2",
+            "ping -c 1 -s 1472 10.10.11.11 -I $DUMMY -W 0.01 >/dev/null 2>&1 || true"
+        ],
+        "cmdUnderTest": "timeout 15 sh -c 'until $TC -s class show dev $DUMMY 2>/dev/null | grep -q \"deficit 224b\"; do sleep 0.1; done'",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -s class show dev $DUMMY | grep -E 'backlog|deficit'",
+        "matchPattern": "backlog 1Mb 1p requeues 0\\s+deficit 224b",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY root"
+        ]
+    },
+    {
+        "id": "d8e1",
+        "name": "DRR bulk refill uses the smallest per-class quantum rounds",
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
+            "$TC class add dev $DUMMY parent 1: classid 1:1 drr quantum 300",
+            "$TC class add dev $DUMMY parent 1: classid 1:2 drr quantum 500",
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 10: netem delay 4s limit 10",
+            "$TC qdisc add dev $DUMMY parent 1:2 handle 20: netem delay 4s limit 10",
+            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match ip dport 1111 0xffff flowid 1:1",
+            "$TC filter add dev $DUMMY parent 1: protocol ip prio 1 u32 match ip dport 2222 0xffff flowid 1:2",
+            "python3 -c \"import socket; a=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); b=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); a.sendto(b'A'*1472,('10.10.11.11',1111)); b.sendto(b'B'*1472,('10.10.11.11',2222))\" >/dev/null 2>&1",
+            "sleep 2",
+            "python3 -c \"import socket; a=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); b=socket.socket(socket.AF_INET,socket.SOCK_DGRAM); a.sendto(b'A'*1472,('10.10.11.11',1111)); b.sendto(b'B'*1472,('10.10.11.11',2222))\" >/dev/null 2>&1"
+        ],
+        "cmdUnderTest": "timeout 15 sh -c 'until $TC -s class show dev $DUMMY 2>/dev/null | grep -q \"deficit 424b\"; do sleep 0.1; done'",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -s class show dev $DUMMY | grep -E 'class drr|backlog|deficit'",
+        "matchPattern": "class drr 1:1 root leaf 10: quantum 300b\\s+backlog 2Mb 2p requeues 0\\s+deficit 629700b\\s+class drr 1:2 root leaf 20: quantum 500b\\s+backlog 1Mb 1p requeues 0\\s+deficit 424b",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY root"
+        ]
     }
 ]
-- 
2.43.0

