Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410945;
	b=3zQbrd5srAon3/9s3gwirBxUtUStk1u7WYbBNap9iKH0/10os24AGAb4WlR7v3pnyz4C
	 UVtfld2TYbn40VAzGKOU9eKGFpTy0UXRS6yVPjnZjbs+/0UZJrgb0lYRzUC4dALmoR0eN
	 hE8f5N3pn9flcyA0L4q9FjblzhVdlUzcB4mP+imMc/x6Rdtx5OIn8KWXsOUB50SUaj5AX
	 V0ra9uxHWArQBSDCgT611jfzpxCFEdxF42jEF9yVy53uV3Zxks+LiHdbjw+GeNfWOdSO2
	 D+XYW1wYYcJIAYJQ/E/pVLZ5Vb0ZHO5xHXGA6OUvxCUWQ5MFe3yaCUE6U5fJeKQMBzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Td911GW/RuVeylqJZh+mg3PMQ4kx9/FZxzP7fXWcQL4=;
	b=ECHQnxkXuB+XfvrYyTPpjoV8pf5CJ2YObPWJAcW998CxYXHIL6gjk1/UvENWGP31FfWf
	 tgk4PsYVp+KZmFhothVeT1sU+OHz/rdtU/4XSOf6OOWe4hrwqMINuPK0gxOYSy2LWr+tc
	 9EoGdYpl6s0GgkpLsa7sfCL3aIseGvc449XazaqRrOEouC3s7lN0/j85xCzeumPwkRW+5
	 KTLasy1Og9XlPmyvCZObbRZLzQHQV0ev/QifYDa7PlfRxqAMAprrnc8FHCqweu1dffjUt
	 5PDTfa+gIzmGdzTb5BBteYhNMTsHj8xlXGjuB80sMDGK4GKzdcAHSqzEXnSVVNE1abQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uthccVQn;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F536606A684
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 19:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F536606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uthccVQn
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2af4c8d00so521400c88.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 11:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410944; x=1797015744; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Td911GW/RuVeylqJZh+mg3PMQ4kx9/FZxzP7fXWcQL4=;
        b=uthccVQn0hFqHh7LOoHGCpy+JAtevkZSZt6rx8gsV/FIp04xZdQ9CFMohUecVoKhIm
         y43eZtm0JEATp06zddfg3MCFhLn+FetMlJ+PFV90vFLb3O02nw+ajtUNnu0rzZo4gamu
         AxZ4G9gfwQ+6LjxqnjhiSj9o5OtVMD7o417oFbcAltWRv2+jlwNCfxXDQkUA+09rp6xv
         Q1I/XUVCMI6SLAgdo+aaaMtRoOqhpWdbsdi+u6JIkLiAWQEqzGlAaewN9svGbb0eM6eu
         bpazYpMQ7/FUY5q329RTiJftN4cbmlAJCDUpfeCZzV4l7OxZKaDFZK7litZ/RN0XUxKu
         H/Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410944; x=1797015744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Td911GW/RuVeylqJZh+mg3PMQ4kx9/FZxzP7fXWcQL4=;
        b=muUG3PBxzG8RCiO0bIDNP2sN00jI3RAbY6HJXlV3gjwWjyicQVtYgeZo+iT+KQTe5P
         pdIljiHgE7lZdYMhZd/O1xHfyTkihq66Kwg7f3XzvEZGKirCnV/7yFuAEX/OkmDWVls7
         i1UR0Il5S1Qmez9bms93k9PLhctYipTUPo6ROKhw54FXIccYXO01E3AkBfkFh7V+CwTG
         k6j/uApSaoDcHj7ppllxAUwqzppVH1eC82G/hjybZpYzf50LS3snGvcBV8JyuAI6/QJm
         uwHL3oLSRX+/JaR/ww/OBkXetyZuu9cmOw3wUS0Q9FxeP5QEIEeZ3yVynqK9+s2M4H6A
         YKmg==
X-Gm-Message-State: AB4q+uEJCQfX03nlYiD7ic03tXLzQ92ugp1AL0hYVDW1mz1yQKNXLDJu
	0ZGULskRmd5OenoxaWD4PauxpHDY2TZFSJ7v+V3l6jhzYV8koXl5Ka8okeg5OXIC
X-Gm-Gg: AZFdTZeSCk7gRSEBuC0KCTMu337yQxUNylLMRKvRR9UW7uxksfaWcv249o5m+Xu+NL2
	TGD2DFqD9jbSS1ptJcaUjb3RadUOERGH8y4gj4/8eULmv1rg3kyygjim05uTKdYCooDt+drWt0i
	kal4WzqX4NX1wJHxoezvCUSHmRtGb3+0f0MP50j6Q4PtU1wPOsxo173Aj1Cz16ecUwG27CdmJP8
	h5etkuqdPcIJul1Pd7qAxVk6LypWoXHb6ox4bTwvuqBMdmhE9VNRXYGWi1ULtd/jpwoEz5ZDAhQ
	kBe8FGfXarZ/E9dx7JLmYlo1useqnlxj5yWIgFnsFpA1h8BdUnkcq3t04JPVjKw3kCxk76BYx/m
	b7lT5mrvUQS5zchtZdN/AoHl39iqhG4EP2rWodTKDODz3Pm5ZXdzHPQOulRDYcznFhpxNhR2+ID
	9SGqNBBnp5hNVrLk4UxViTncLlksbZE+dIipHcxARl7+nTlBjaoRCbR1n3SQixwLavS9oZqoN31
	Arb+yvn+FKEc/ZyJurETX0AU4td2VyY4JUzB8Ywl3iF5bJH29B/JlTYA0e2F84Z3F57Xr+vj8fw
	PzqkQ0xsLP0ME1E+Y17BRBitBJ8tJ5R0hy2MIw1x3uaLdjvoH3doFK8HZxvyl/n0q8lyHMB9I4B
	2GmdJa+AAMqwF78xpZvJTAvWi0g2A
X-Received: by 2002:a05:7300:7c02:b0:387:4a97:57a7 with SMTP id 5a478bee46e88-3875214224dmr3815846eec.22.1796410943543;
        Fri, 04 Dec 2026 11:02:23 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:ac2:3b38:fcf4:51a7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm10616966eec.25.2026.12.04.11.02.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:02:23 -0800 (PST)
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
Subject: [PATCH net-next v11 2/4] selftests: tc-testing: add fq_pie per-flow class stats test
Date: Sat,  5 Dec 2026 00:31:41 +0530
Message-Id: <20261204190143.633361-3-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204190143.633361-1-hemendranaik@gmail.com>
References: <20261204190143.633361-1-hemendranaik@gmail.com>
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

