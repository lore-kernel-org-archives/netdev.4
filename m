Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952834;
	b=1t7B7R6x+tpQUgOGLN3lQk/NQppyHba+i93rTsvmnWqEBOaGHF/zf07n4H9wL8G/qbRT
	 t/MgWjv1ba2LlzX8NBMzDTzgIlLguiaL8XdLiz0/n639wmwqk8bZhvC8wCPh9L24wqr4E
	 97JyX5u35QyikiChNE5BraGjzdv9H7wr86eAYuqfm0OZciGPMHaxHCFo3W5gOjjxhyo41
	 YXP0IWqaZqQ0ZD8QCdztAIxELlfXYV+1GLaqBcfZCyl5fAJCsd1P8hdTK6xZAX2snPKMk
	 voq9ABUThdKJPENMyRHQRBgyDnxmHpKxbKF3DC6yH/+iMboc2bcswR7dnj/OHer+j1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A0fdAMKq1h/hDvYBbGi/4o1CzLWnLJDh8W8gB9lINds=;
	b=ye4Q6rRcsnvk4F+9pJbQwAZAlDygMeey7xlv5ORI98mCxfg9fmXoSK39269O8otFTFyi
	 gIlsHVLQyACO8RTO94zhdJFdD0gccCICR3/dJpqn+JmRbdtYDILZY8EzXpXwICPGdKv1q
	 +RGOdY/J+SoSZZcsZB3gzqYwsRTwFbx9vX9PghuGfQX4ifFUi7ni7olqP5UZKDaH7eKZU
	 LGkbpStkKy6uYBrS4it3CMinngvPl0gZiMZy3vz5dPylAZ33ccUHzufEaNFJiga0/3wVm
	 QK2WPulLabwYJpI5i3SR01CnsMRc5Mkw6VD2XYiOnlsBXPkjAIYvj3mGZZKLn3YHEEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aPtIFT4v;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39EE4606A69D
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 11:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39EE4606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aPtIFT4v
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c499b5be0f1so129952866b.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 03:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795952827; x=1796557627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A0fdAMKq1h/hDvYBbGi/4o1CzLWnLJDh8W8gB9lINds=;
        b=aPtIFT4v8EudMnsDAqsBZDz00f3WRODuQqHvSEzlFiYMolIK4DKZmeQrfxqpIWbgiy
         NcmkQAkOyA5lLTD67lpVzdUrh0I6l/ZpOaOAQWwE232pffOTXmYSQDiZ3ErEdzzqYrds
         +ucyH8DZm75DBWxty1Og14Qt5x6tnZz0DiBjQl/9BzGK4iZNY/sthkfpOGYWET+Yg/QI
         NTNuw6MXSLrQinGhCIOv+13jWc9aIhRjmBI2lXi2zh/6NbKRGepnN2F7gMJbTqADdtjf
         pd9WKtbjZlCnLtIDuLq3JlpLG8bukgh0Y+ualYRYjzh05YjUZHt2Y3G7rVC9rsEPTCWt
         d32g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952827; x=1796557627;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A0fdAMKq1h/hDvYBbGi/4o1CzLWnLJDh8W8gB9lINds=;
        b=VfUW+m8uOU6h2QJ1vVI5Ayt7ww8hZc54ZfAkMnuraKc3dfUk1eZtPbLrZzJT0tm2aM
         tnPT3D5V5RcSFNfDl/8tACIXdp5eSAuPGgNmU5usHx/ndLOwn0wiPhD/mJweQpMkAieX
         chHY+W9646skXRt2683ZdP9rPoF+IDjQXnF2WG2P6zPVLuK9oCU1Kdh7Hvsq9+9lduKy
         ckwh8YlKogEZ/iRXM7vUb6+5R6LM3prw3QaBVGjw5QRyAczTg25EcinzWiPTytBuG/fK
         YQsAQIyaYHUfR7G94V+C9U05DWa26GB+aY8OJ7XqeXSFmwYKcVAjNFxXY1x98glq8Giv
         qfwg==
X-Forwarded-Encrypted: i=1; AL+hErFblH3acLE5sQEZU0q0oVnH1iUlFi3kspzwCr7mjzFskPXi/PGYq3L+jqw5mhKuvbmcyEjVrO0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+oiAdSVyIbMGaQHISMllde4JlA+SCk5EA62MMcnT/NeLMxtVpu
	Cpv7B/DcHc//GwfGWAD6wuQvECuMTcMNqZflhCYQBnGT+xlXXsj9cFFY
X-Gm-Gg: AZFdTZdmOHT5cA4buw47XnUxNxWy2xqSciahHe4N4I8HQkQC0qhXPOBY8Dvy+neV+0Q
	iU1M+a9AXub4gFKGd6PpA+/kKa3PBU787FsamVAFp4Trb0KT3zjaT6oHtFW+J7B1aYPrW1Xhkay
	zIo+BkxsRbQYgdbp4R9SP30a9qNEqXIJXUWINw+V3kvjIh1m26J94TLCcfC0E0s1qs0AIwm2K5M
	j0C/Ecr7jnoLnNXkTerIKVcrDSPDGP6IfVtt0hZGhZEqwsOF6TbDSnyrFEu3wsABi9xiMO6XWko
	FqhDqfFaxyoCISjoy3kbXZcnqNuZkMzto2H3j1GWn71IKHsWNar6bH1p82TiZlXIpY7/EyuIkww
	cm3VlRRARRVyDalnM/Z4OzyobyrCoitcXB4G1Z8yX8nIQR2tY4nQkxy/qVN8B3XNRtzHWODYeL4
	qfPA9JpSR974e3wuGx7cmedC4lTGrG/A7mnp6YO6enKOokx2ANzBNHYyIpX3mAGmiioP1VabAI9
	u3m0jdCdWO0oLfnooFWZUe5Sn3dD3wb1GP6dmHBR6ruFt8a5+iM+gtp/vvoNcsibqJ/Ck0hfyjb
	KPKldvLXfrsCrT7h3Ys0xf3QtGPpn8nkCGT6HTDhMpOigD4xjLQRfyTE+bpZv3iLwfVAAgh41Lj
	hjWGlpXS8Q4Lhnpro
X-Received: by 2002:a17:906:26c5:b0:c51:3b84:6fb8 with SMTP id a640c23a62f3a-c513b84886cmr2144833166b.4.1795952827283;
        Sun, 29 Nov 2026 03:47:07 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.21.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1045424866b.64.2026.11.29.03.47.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:47:06 -0800 (PST)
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
Subject: [PATCH v3] docs: kdoc: fix struct_group_tagged() parsing regression
Date: Sun, 29 Nov 2026 12:46:57 +0100
Message-ID: <20261129114700.12614-1-emmaonana18@gmail.com>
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
Assisted-by: LLM
Tested-by: TAKANO Mitsuhiro <takano32@gmail.com>
Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>

---
 tools/lib/python/kdoc/kdoc_parser.py  |  4 ++-
 tools/lib/python/kdoc/xforms_lists.py |  2 +-
 tools/unittests/test_kdoc_parser.py   | 37 +++++++++++++++++++++++++++
 3 files changed, 41 insertions(+), 2 deletions(-)

diff --git a/tools/lib/python/kdoc/kdoc_parser.py b/tools/lib/python/kdoc/kdoc_parser.py
index 80d4245acd172..54b4b7bb32de4 100644
--- a/tools/lib/python/kdoc/kdoc_parser.py
+++ b/tools/lib/python/kdoc/kdoc_parser.py
@@ -635,7 +635,9 @@ class KernelDoc:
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
index db23fb650ea85..a4c5b111d191f 100644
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
index 4baa78ca02b3f..d31967262d639 100755
--- a/tools/unittests/test_kdoc_parser.py
+++ b/tools/unittests/test_kdoc_parser.py
@@ -444,6 +444,43 @@ class TestContextLockStruct(GenerateKdocItem):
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
 #
 # Class and logic to create dynamic tests from YAML
 #

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.43.0

