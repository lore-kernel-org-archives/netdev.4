Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.202.188.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796559598;
	b=bxMP7TpAqPMPHn4yGHXl9iz5rY+0hPqffaC2EZ5tKfUnBFjJOTPhP6rhVjImRqo4GZQe
	 mlrF/SsIIuL0CfrnCF2Hu4D0+HPnHjZn+mInB5GJ+0EhQp1eJKRpN61ONdFiNbMHQmMom
	 9IjjepLlgUPPV3AM5m4+1x1nANjufQU5W0JVHxCIv6zlHK/4uK0nbxqQL/6CdW17ZjXH8
	 BU12mQfQeHHhhwOfK2Kjrbz0wJSGZ5d1YGve5gKnGoy7cIjC1ln/mTZPvwIXy0HAE/+YD
	 gTuLUPZcONYcPkJg23G7oMa3Zd+jnBOAQJG7/yrSgWyaont527VzwARxku+T5c4uyOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559598;
	h=DMARC-Filter:Message-ID:DKIM-Signature:Date:MIME-Version:From:
	 Content-Language:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=j84jwQ9N1TxH6qHImIt6CCUcfpJ/LozgNR5/AUM7bMM=;
	b=ABELLbvf6S+1koEen9Ty7+HDauCG5QlUVd+DkGNLQA2JbYIo8jB7eGo7BAaDuf1wX4a1
	 b0Aclgu+eRAJLfylkNkzZb05WT/YcBHnSLuimTP3GIDEkEEzjMMD0I2L4xh4HCMH6OfQs
	 hzkE2nDzO5QhMNDtHTsduZsfGtNcavs9GhhykPcr1RiXr33RbugbILBGyw5Gs+YYnnbgp
	 0MRBJ8Df6kqlYzzIlI6RIm9sILhtO4koelu/jovrl/y7UXdOs8GVbJGP99laeyTMNMYTi
	 zuFYM0usgzi0sFJ8lhaihuR9/sRhdlND+lJL6ZZXc8W0zsbgkF9Z5CZWSXitOH8PC0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nh2.me;
	spf=pass smtp.mailfrom=nh2.me;
	dkim=pass header.d=nh2.me header.i=@nh2.me header.a=rsa-sha256 header.s=mail header.b=VlOSRdOU;
	arc=none smtp.remote-ip=116.202.188.98
Received: from mail.nh2.me (mail.nh2.me [116.202.188.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E84B606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 12:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E84B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nh2.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nh2.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nh2.me header.i=@nh2.me header.a=rsa-sha256 header.s=mail header.b=VlOSRdOU
Message-ID: <e51759a6-0ce3-42f4-a7ce-cef961cb83bd@nh2.me>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nh2.me; s=mail;
	t=1796559589;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=j84jwQ9N1TxH6qHImIt6CCUcfpJ/LozgNR5/AUM7bMM=;
	b=VlOSRdOU9CWnlemDuOqh0pVrtfx6KcqLHkmL3GgbdBwWnJkpH0n2uIkijZ/ZrAIe4VdFRF
	Ahv2thB+KWlDFCAFVDgu7JxJhqJhDu4eD0xgat3vfMN/ZhEci7b/7+kOtZd0CcG4UNQklt
	e2kRs3hfRS2G1KpsKOHd1rt0UBmbOcVQM2G4txuWiqKxmzQQ5fwXSOlb+KxyHPhT19zpWU
	K5wqsDr+dF4Mq2RFq1nBqNgJoh1o3+XS12yVQ5nYrnHvJpbjfrSSPr9AS60Kv++J5DsZcH
	7BGKjUPZly5Uf7aBxZ7Gs3Xe2D8vmYEMdZbDP/KDFAllsyfHY9+7m1YkNYx2HQ==
Date: Sun, 6 Dec 2026 13:19:48 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
Content-Language: en-US
To: netdev@vger.kernel.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2] ip route: show locked metrics in JSON output
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The text output marks a locked route metric with "lock", e.g.
"rto_min lock 10ms", but the JSON output omits the lock flag, so a
locked and an unlocked metric print the same JSON:

    # ip route add 198.51.100.2/32 dev dummy0 rto_min 10ms

    # ip route show 198.51.100.2/32 dev dummy0
    198.51.100.2 scope link rto_min lock 10ms

    # ip -j route show 198.51.100.2/32 dev dummy0
    [{"dst":"198.51.100.2","scope":"link","flags":[],"metrics":[{"rto_min":10}]}]

The lock flag matters: for example, the kernel uses a route's rto_min
only if it is locked (tcp_rto_min()).

Add a "lock" array listing the locked metrics to the metrics object:

    "metrics":[{"rto_min":10,"lock":["rto_min"]}]

Found with AI coding agent Claude Code while fiddling around with 
routes, noticing the JSON output lacks info.

Tested in a QEMU VM with an unmodified 6.18.60 kernel, with one locked
route (from "ip route add ... rto_min 10ms") and one unlocked route
(from systemd-networkd). Without this patch, both print
"metrics":[{"rto_min":10}]; with it, only the locked one additionally
has "lock":["rto_min"]. The text output is unchanged.
The iproute2 testsuite passes, but no test covers route metrics.

Note this is a 100% LLM drive-by contribution.
I have currently no clue about the iproute code.
Nor am I currently using it; it just seemed wrong not to report
this JSON vs text output mismatch I found by accident.
Originally I just wanted to file a bug, but netdev doesn't seem to
have a real bug tracker and only a patch mailing list,
so consider this my bug report with some added line noise.
If you want the LLM code, go for it, otherwise ignore it
and take only the report.
I don't currently have time for iterating on this patch and so on,
so feel free to e.g. change this patch to your liking
without my involvement.

Fixes: 663c3cb23103 ("iproute: implement JSON and color output")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Niklas Hambüchen <mail@nh2.me>
---
 ip/iproute.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/ip/iproute.c b/ip/iproute.c
index 067569c2..5ca57c75 100644
--- a/ip/iproute.c
+++ b/ip/iproute.c
@@ -687,6 +687,21 @@ static void print_rta_metrics(FILE *fp, const struct rtattr *rta)
 		}
 	}
 
+	/* The text output marks locked metrics with "lock" above. */
+	if (is_json_context() && mxlock) {
+		open_json_array(PRINT_JSON, "lock");
+		for (i = 2; i <= RTAX_MAX; i++) {
+			if (!(mxlock & (1 << i)))
+				continue;
+
+			if (i < ARRAY_SIZE(mx_names) && mx_names[i])
+				print_string(PRINT_JSON, NULL, NULL, mx_names[i]);
+			else
+				print_uint(PRINT_JSON, NULL, NULL, i);
+		}
+		close_json_array(PRINT_JSON, NULL);
+	}
+
 	close_json_object();
 	close_json_array(PRINT_JSON, NULL);
 }
-- 
2.54.0

