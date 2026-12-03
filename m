Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332589;
	b=perCjRuiNe3jn7BxDyyBo5CYsGtIN4piJnmui/mU8bDQW/Rf5pi9JwIV7CFWzC23xyvF
	 a3kHjFdGEKZ8p7y2brulJJwGWVKQSC/uP6TCWTIgP7Yi8YUGm/op1+OcTwJ541I143HWq
	 Ezb27Fpom5D8uBTQT1uVSUFlv5v1djF+isAYWKJvO7sRbrpXTFROquqrmWvTe9+/Jtabo
	 j5eKngb6tdr+PohjZ6rwQA6pqEUpPKUn89FkBkmFWPFsoXFTVVzMQktzXe8uXkpqlpC1d
	 6ofuXbsLmnaRhwD5hUQSOoMwhXH4Y6aQyP4o2XD2IyYE2OZZSXmZ07l5jLvWNh9Ncbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sZSOzmYvglqwEIwSCRx/gkw/IALY3brDcrNNa/fm4NU=;
	b=ejHNKelCgTUpqYGBdBqF8bOCoctmBpbux/jTuT24SJc3fsEbSnJPRbFWE3UJ3YfOHoGV
	 sVSmEFOdTNzsb46VWAoR8pqzunSnGuwVmOA94iaE83OW4bpDx4bMdl+w4CPP1aIxZh3DJ
	 NIMCahfRFv5UPP1pXC9QnWJcVaG2mjBRguhmypb498dvfSZy8Bg8gKvbMnFkN0GM1Uw8T
	 y0d01GPcrx6WBmBSDwFdcYd6W002XJAqFARch8LZo44aEun+B5Hsm6sZjIKOl9UGjF3Oq
	 MDzBaHxdW9E+clvAXvrg2kLIolsxMk/1cdOJoh1okNcUlr6A3EIBDz3BWv6u5wwuzsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=doffa1V0;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C34A4606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 21:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C34A4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=doffa1V0
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a440c9e13aso40673f8f.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 13:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796332587; x=1796937387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sZSOzmYvglqwEIwSCRx/gkw/IALY3brDcrNNa/fm4NU=;
        b=doffa1V0qEhozZky5JJCzplPm5Rqwhh6+p4hxAEmxJoFs7u94iiYN/yxyyq8SdjV1+
         UgohSVDGoTcdzi0k6okYZmR5T7MnDwiv1cxh2+UZnKrLHboFPtUuPyg+eQmHxOkAJk9T
         NLMxjXAjp7aq4bRJ0+Yov8zLfx3xK7AsVF4k2PSZ1Vz3CMNzfIdCY0E6TnRlcb1Gdybe
         lBs2GM44hmFtcJF665cWKuyqFORN1fk8VoZtqVCy7Ho1ANyHoPxzG7q78EpAgY7nEAGx
         wd5KId+VzXLLZe4RlovXg5jBaZHYy0lxIDsi9w2akvFnhmxZkVULBzTbbvqmzQ6LhFKg
         uSuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332587; x=1796937387;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZSOzmYvglqwEIwSCRx/gkw/IALY3brDcrNNa/fm4NU=;
        b=HbwlTusBXEMglxpgTBjAEHA5n4oCny/OSk2wo+3UQ+f8M6MC3Ii1m3vS1WISN6E6Xs
         4bZjEXKQJ4TtKRhGJglaz7VSFqt4+9SmC0OYFHNR3PjBsjAK0Xi4LZp+7LEQhOB0cBxT
         KBLtfTuP2n328jpUV1eLGs/gt7+SC0hafJXXWcuwCWi759rWtQCCUgYujRMcxwOyvHFh
         8+ZCjft/BLHxcNJhSD2H3bUMWQpNSzJcGl2lVClUJVqUfu4nC3UGi7zG55DfTSY2n2GC
         d8NmPl+4300ue7g26yP+mK8YGfXu1kbVzhFozD3+6GrkMcT0vJaCh9/RTcP0yeAi56ao
         VCvg==
X-Forwarded-Encrypted: i=1; AL+hErEAWSb9uV7MM2nYKzlCgzVee8OxingwcsWCZ3vahDL4/8px9a4YhXNVpPwcXrDCA18RnK+wcB4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+82z0gN5TfclDKaxU/KshIo+KJxKGWwudYAds4QA9o9C3DJ4pn
	JkAoIfr8QoRVjVPXt4bIGjJ6A762qc3KbQi2vvXUOW9t9aFNKF+uyOwQ
X-Gm-Gg: AZFdTZetAXQxCJRwspKlOz1l4abPpnBqXHGFYqjHJ/qp0mNFqEpUNd8QrosTto+FPg0
	e6YQ+Ijn3StIyNFwhdDKqIDC2wMflKRWR7lPXX240ae9h3CpM/d6v28kmdasS5FaiWvwbOZ7wcZ
	5SQ6mkka70R11oDeqou0rgL0KJsFHF3GBKS2VxVGAjyCnZGowmRnjIg/YbTEnV5PwM3dQ0LTn5T
	TI+sa+atiShMdgk0ctSI1TZS1o7xt5zaIC28Ysh9so4ntgOd04UL4g3LhA0B4oEryX8kqp5JRZu
	PAxFHMY3fVyi3p2vvc4SX1AzYCAh1u1e/6bLT+XXXUsvRi9pm/5LqURJSxMNrEcZ9Linsg+CFOr
	lKx2TBedPceybVO+x7P0i2okfCocvCLrnox8xLlbRqRJLciKK2Nds9o2eTeGWDN/x1Epz/kNhKQ
	jUEZLThXniuKtbU9i8jVd/AuQnVcDUv5FbpWN8+O2u7EsFXIZbnPg9TRBEdDRQWUqZBiomA9hgJ
	43o3CMmzkstHbW40E82DlOPXlhhk2VGaFJ9csbv2bPqsTaIOg9dfdE34zoOqEqsJAr8v3zfBmDg
	8EmSY67UCoQnL841hz9lM6nf6gfZuJovz7sPKKfNOiCn7qoHICkUrEvMOBm/JLwRKljiPoH+5w=
	=
X-Received: by 2002:a05:6000:460c:b0:48d:f1b3:7e82 with SMTP id ffacd0b85a97d-4d1dcfd4ebcmr306878f8f.0.1796332587004;
        Thu, 03 Dec 2026 13:16:27 -0800 (PST)
Received: from Nuel20.localdomain ([105.112.213.213])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm1302412f8f.14.2026.12.03.13.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 13:16:26 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org
Cc: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	mchehab@kernel.org,
	aleksander.lobakin@intel.com,
	aleksandr.loktionov@intel.com,
	tudor.ambarus@linaro.org,
	bvanassche@acm.org,
	takano32@gmail.com,
	Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
Subject: [PATCH v4] docs: kdoc: fix struct_group_tagged() parsing regression
Date: Thu,  3 Dec 2026 22:16:16 +0100
Message-ID: <20261203211616.10272-1-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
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

kernel-doc reports struct_group_tagged() members as excess because
the macro transformation rewrites it to an anonymous struct and drops their
member names.

Keep the tag and member name when transforming struct_group_tagged(). The
nested members are then recorded as names such as fast.order; accept the
existing unqualified @order documentation tag during validation.

Add a regression test based on struct page_pool_params.

Reported-by: Randy Dunlap <rdunlap@infradead.org>
Link: https://lore.kernel.org/all/0cf8ea5f-418f-45f0-907c-3d1ed4f03e9f@infradead.org/
Fixes: 2f07ddbd5793 ("docs: xforms_lists: better evaluate struct_group macros")
Tested-by: TAKANO Mitsuhiro <takano32@gmail.com>
Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
---
v4:
  - Rebase onto docs-next; drop the Assisted-by tag.
v3: https://lore.kernel.org/all/20261129114700.12614-1-emmaonana18@gmail.com/
  - Previous posting.
 tools/lib/python/kdoc/kdoc_parser.py  |  4 ++-
 tools/lib/python/kdoc/xforms_lists.py |  2 +-
 tools/unittests/test_kdoc_parser.py   | 37 +++++++++++++++++++++++++++
 3 files changed, 41 insertions(+), 2 deletions(-)

diff --git a/tools/lib/python/kdoc/kdoc_parser.py b/tools/lib/python/kdoc/kdoc_parser.py
index ef5879b05308b..4bc36fba5fa8a 100644
--- a/tools/lib/python/kdoc/kdoc_parser.py
+++ b/tools/lib/python/kdoc/kdoc_parser.py
@@ -637,7 +637,9 @@ class KernelDoc:
                 continue
             if param_name.startswith("{unnamed_"):
                 continue
-            if param_name in self.entry.parameterlist:
+            if param_name in self.entry.parameterlist or \
+               any(actual.endswith('.' + param_name)
+                   for actual in self.entry.parameterlist):
                 continue
 
             hint = self.get_suggestions_hint(param_name, self.entry.parameterlist)
diff --git a/tools/lib/python/kdoc/xforms_lists.py b/tools/lib/python/kdoc/xforms_lists.py
index fa380055191c5..52415ef211538 100644
--- a/tools/lib/python/kdoc/xforms_lists.py
+++ b/tools/lib/python/kdoc/xforms_lists.py
@@ -62,7 +62,7 @@ class CTransforms:
         #
         (CMatch("struct_group"), r"struct { \2+ };"),
         (CMatch("struct_group_attr"), r"struct { \3+ };"),
-        (CMatch("struct_group_tagged"), r"struct { \3+ };"),
+        (CMatch("struct_group_tagged"), r"struct \1 { \3+ } \2;"),
         (CMatch("__struct_group"), r"struct { \4+ };"),
         (CMatch("context_lock_struct"), r"struct \1"),
     ]
diff --git a/tools/unittests/test_kdoc_parser.py b/tools/unittests/test_kdoc_parser.py
index 709455a4b39c7..21462a1c391b6 100755
--- a/tools/unittests/test_kdoc_parser.py
+++ b/tools/unittests/test_kdoc_parser.py
@@ -567,6 +567,43 @@ class TestContextLockStruct(GenerateKdocItem):
         self.assertEqual(entries[0].name, "debugfs_cancellation")
         self.assertEqual(entries[0].warnings, [])
 
+
+class TestStructGroupTagged(GenerateKdocItem):
+    def test_nested_struct_group_tagged_members(self):
+        source = """
+            /**
+             * struct page_pool_params - page pool parameters
+             * @fast: Fast path parameters.
+             * @order: Order of pages.
+             * @pool_size: Number of pages.
+             * @slow: Slow path parameters.
+             * @netdev: Net device pointer.
+             * @queue_idx: Queue index.
+             * @flags: Flags.
+             */
+            struct page_pool_params {
+                struct_group_tagged(page_pool_params_fast, fast,
+                                    unsigned int order;
+                                    unsigned int pool_size;
+                );
+                struct_group_tagged(page_pool_params_slow, slow,
+                                    struct net_device *netdev;
+                                    unsigned int queue_idx;
+                                    unsigned int flags;
+                );
+            };
+        """
+
+        kernel_doc = KernelDoc(self.config, "test.c", self.xforms)
+        patcher = patch('builtins.open', new_callable=mock_open,
+                        read_data=dedent(source))
+        with patcher:
+            _, entries = kernel_doc.parse_kdoc()
+
+        self.assertEqual(len(entries), 1)
+        self.assertEqual(entries[0].warnings, [])
+
+
 class TestUnusedWarnings(GenerateKdocItem):
     """
     Test that the parser itself only emits warnings of discarded entries.
-- 
2.43.0

