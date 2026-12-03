Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303020;
	b=T5FE+x9JySVZQjz38t50i5aoxJBQUWnNDAgrGX8HA2Hzqev6efjErQKlQmF/QAZDOJit
	 vYcMVV6KIYA5UD9B61pHiTgk5BZ0mHelNOQeLPmlPqHpssbPno6wK6gCIfQW/GfT7gDRO
	 u80Y95DPDmUIKdh7+Nwf8Ksn3QKDxNLjRGqNdgJgq4SXw9vFtMj+yxWS9V+4FtquLtvTP
	 6hQ6Vcnsf1ev3YbaONkZE0QAwqQpGqI9yO0JVdlP8FcGHKqDdYuSbemUCTY3SEZEVGqsT
	 P80CFF+/5NRhk9ownHTEXDNQqQ+5wu+jASmb8IA7UqvkCCGnfU4Y0PuBDin9gIuw1hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303020;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WLL7HTl7DlYSwzyQU3Xjf2+o2AaPgWhMSBzZMIm0GLU=;
	b=RnMdV12zh03hq0bHLTqZ3a3EKs7KDLWq/9o3ANs/Izq7blOBe19LONvUErfoh9Do/iUD
	 ddPk9hyhCPkzBchEmXaCUuQNuwxSkqHjbAZykxeGyyCm0ZqLFfjI7OH/RImfCvWBRyILI
	 HuOXhBVd8Mk0m7Fp+bpNoKWyulopzQt/rKAH35Mp+ZXj2JOvzrzRkpTILuo5t/Qafzlca
	 is45WmZm5XlLYgvikoTDJ6SgnJ8s5kL+e6O0nDazsVWlfhSa9BLoIPEuSkJJuhav47H/5
	 2sRKgbuV3q2Ns+ZaurBkzPAOKgdqTSn85SwC176x/jSdvDEU59EEtBnB9F2ckWwM+Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="JL8HEZO/";
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391AF606A330
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 13:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 391AF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JL8HEZO/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796303020; x=1827839020;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=WLL7HTl7DlYSwzyQU3Xjf2+o2AaPgWhMSBzZMIm0GLU=;
  b=JL8HEZO/y5jT4S4tEKIyQ+qWO9QX7Ebddg66Bw3U0rhXEeNfR0EbavAz
   M4bIRGgZgv/jGP/r/+oZx3Nvvhnn8GXjRVScXfKfewQMgNUhNSKr60VWl
   7zYQo3+FEGuc2WUEZYMA7JIHwzwLqTrCp1xFEcXrcYf8IodbqpwE98Gw1
   1JIsJaN9BJbM06DYUYJVBKNx89/mTCR2ffIASN/gT2kBDVAlIvyyv1qF8
   JXc0ZL3E94eFfoTPTH8kQP58gN4oROJ/eOkrSxsqx1MfLe+GlJScEOwYK
   jIni3HonaNw69tW3J2zo5Ruqy2iJUiv57hKTBieFy8UyUtsOe0khBIFe8
   g==;
X-CSE-ConnectionGUID: 3bDlvukKQMmy4tv72vUWtg==
X-CSE-MsgGUID: m3CUGjC2Q9C76FxGxs8zfA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5366955"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5366955"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:03:24 -0800
X-CSE-ConnectionGUID: PHKG16vaQDetYUPoejxqbQ==
X-CSE-MsgGUID: 1alstw2hRx6fNcc4MOoHWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14195752"
Received: from os-delivery.igk.intel.com ([10.102.18.218])
  by orviesa009.jf.intel.com with ESMTP; 03 Dec 2026 05:03:22 -0800
From: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
To: netdev@vger.kernel.org
Cc: anthony.l.nguyen@intel.com,
	kuba@kernel.org,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	edumazet@google.com,
	Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Subject: [PATCH net v4 5/5] selftests: tc-testing: add u32 skip_sw test
Date: Thu,  3 Dec 2026 13:40:56 +0100
Message-Id: <20261203124056.547555-6-jedrzej.jagielski@intel.com>
X-Mailer: git-send-email 2.31.1
In-Reply-To: <20261203124056.547555-1-jedrzej.jagielski@intel.com>
References: <20261203124056.547555-1-jedrzej.jagielski@intel.com>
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

Add a tdc test case checking that cls_u32 honors skip_sw. The dummy
device has no tc offload, so the block bound to its ingress qdisc
counts a non offload-capable device and a skip_sw filter cannot be
offloaded anywhere.

The filter add is expected to fail with EOPNOTSUPP (exit 2) and leave
no u32 filter behind. Before the fix, skip_sw was ignored for u32
knodes, the add silently succeeded and the filter matched neither in
software nor in hardware.

Signed-off-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
---
 .../tc-testing/tc-tests/filters/u32.json      | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/tools/testing/selftests/tc-testing/tc-tests/filters/u32.json b/tools/testing/selftests/tc-testing/tc-tests/filters/u32.json
index edc5148a8d97..a97caf9ff85d 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/filters/u32.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/filters/u32.json
@@ -424,5 +424,27 @@
         "teardown": [
             "$TC qdisc del dev $DEV1 ingress"
         ]
+    },
+    {
+        "id": "a6e9",
+        "name": "Reject u32 with skip_sw on device without offload support",
+        "category": [
+            "filter",
+            "u32"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$TC qdisc add dev $DUMMY ingress"
+        ],
+        "cmdUnderTest": "$TC filter add dev $DUMMY ingress u32 match u32 0 0 skip_sw",
+        "expExitCode": "2",
+        "verifyCmd": "$TC filter show dev $DUMMY ingress",
+        "matchPattern": "u32",
+        "matchCount": "0",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY ingress"
+        ]
     }
 ]
-- 
2.31.1

