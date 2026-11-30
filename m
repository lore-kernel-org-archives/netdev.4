Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043186;
	b=Xzz4PfVd/25uVTf3XUo40dmPn6a4S7cAJUZrkEmUj+RSbTIMTCscoswL7iirDYnzwv/B
	 Kw4dq1r3OS575qzCFWqB1EgCR8XquVdaY2Bfm51P7u5FAmkmA/Gba6e0fRZt9BHTU1TzR
	 Fihf5/91BPSJaSxX/0fYGiGUIcAnk8CHz4+s9k0KaVLsusUGCKGjTMngrHQoolJTz1UhB
	 Y/I90zLIWOpDy9kcu4ad7Hq+vYTT9BMZhCBjbIBCnu8fj7T/pigGUg9Cggsqkp9O5q3C4
	 vSHwXMft5IaR8e1jWvWWzIhhxzz0dsHysVq1dHkAQvyUd6dza03GCBcog0adEwQutnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043186;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WLL7HTl7DlYSwzyQU3Xjf2+o2AaPgWhMSBzZMIm0GLU=;
	b=NW5FLnsEJ48GdbKq9D7U9NpbZJBRKjdZa+zVX39cwrg9bk++S6EU2wJgcCzbHWzOKmTe
	 wb68Z8JfkrywXV26XjOwXUBa5lArlMw0FZrQE5ziynLerqgjVVAtiU9f2IucykGiZM0Iv
	 HV9AtKG0mzKhyxhaNsIVUBRKQI2heXOyIUmnaVoNkH1ClQHjE1MLPg4FOHC31CkdnkVRb
	 1GXRlaKmMfxTgPRVEbcBUhsFyAESnvuWljazedxJWY0HHMZwpm3IePVyiKsurDT8mGm3a
	 aPtayz1RUdfKF/HyU3FlK5YJLnECqCsXh7OY6gdrfnbTnuesYCoOmdCcomy7dYIruuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hMjk9vqM;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAC2606A68B
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 12:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAAC2606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hMjk9vqM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796043186; x=1827579186;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=WLL7HTl7DlYSwzyQU3Xjf2+o2AaPgWhMSBzZMIm0GLU=;
  b=hMjk9vqM89+wP+6bwf7CNo8kwODpS1xGPB9dpXHY1TEshGIxwD+GHWkQ
   LqQAdw/2djv+PPI0dbTrNhFoHikOSQqHGqILFvNP1oAr4SiU1IkWwp4UZ
   PyMcK1uxL8rbzkrWc1X0ORTlA/su0gdMUH0SPusaeMwSvRzN00vGQWr0F
   lsDERpRbPYen6Cv9WdZ1/bKPL3B2/5Jtt+pz2mQWMsFHUQI5KroXWoEyS
   regvXEbz3AiCTUFuAVIES/uF8VjaFd1ja23czZtX9zOiFcy0LnraQPyeG
   2DIG1VxMlO+KKDlRoeFBmsCc1NyFdaebum7VJKANDXdtOqFEoddGhU+v7
   w==;
X-CSE-ConnectionGUID: Aj53RUAzS+ip3YRwFVct2g==
X-CSE-MsgGUID: vJAm3GxwR/26LqzD7+/8tA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4778637"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4778637"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:53:06 -0800
X-CSE-ConnectionGUID: 0pmqmz4mTtmyvr+SyAHQaw==
X-CSE-MsgGUID: Be37x4GJQcOlTEOV8vkldQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12957253"
Received: from os-delivery.igk.intel.com ([10.102.18.218])
  by orviesa002.jf.intel.com with ESMTP; 30 Nov 2026 04:53:04 -0800
From: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
To: netdev@vger.kernel.org
Cc: anthony.l.nguyen@intel.com,
	kuba@kernel.org,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	edumazet@google.com,
	Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Subject: [PATCH net v3 5/5] selftests: tc-testing: add u32 skip_sw test
Date: Mon, 30 Nov 2026 13:30:28 +0100
Message-Id: <20261130123028.516696-6-jedrzej.jagielski@intel.com>
X-Mailer: git-send-email 2.31.1
In-Reply-To: <20261130123028.516696-1-jedrzej.jagielski@intel.com>
References: <20261130123028.516696-1-jedrzej.jagielski@intel.com>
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

