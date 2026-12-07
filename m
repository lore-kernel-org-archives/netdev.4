Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645426;
	b=XJHzLE1pWXeCphvfYttB6co6JFsmQBA0r28ykaOxYde1m8lCasXNCHrz+Dw8zHJnrfuG
	 n4mnAATBxGtirCjx41mHppXtbhVfAcTO+8d9tu+DKiruxV7G/l0ozrVAdsn37KQ1Iv2Xp
	 8mfC006mhLWPxjRCmZhpeCFMah1PM258J3NCiaDbBnD6f6JyjGNCgkfmohl+bwfDK5csM
	 z6gut0DgxZ/hv+c7rz/pxmmmy4K4uWBQCd92pQ1didhqwihh7+fWn1uFdEC/KaTF/q3PJ
	 d5vfI3oRsgJUwVZ1xm64Ne9U9qLLMnXSmZT2UqqlpLh58W9tsHIkGLYYcL3odD4RwGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ne3pw+nNIDgriSlKbz43eDs6EoH04/TZe+IyDgcMSic=;
	b=rq96SQnuQxQsFfv7Lw+IJcNKNjdaEOEVTgEqcsskUPk/6B7tHsq6Oz7rESeFlq5YeKaf
	 0lxNgLvKl+gv5IeMJdxj2eP1TYkw/SDPInhfk/cI4wkDY+3a1cLCK7xaRwU89TFrVbk3A
	 phjcaoSTDLkp8yG9dEtD5/8xQqO7f40NTiPmSuk6cxb28O0NBrSNTuMAjBz+HKepzS/j4
	 y+Vv5fy4UhXOvcl/1/R/W5mmxjsW8aDprOcgHyGotRCyCAeed1Hjt7B73BpAE8831oFYM
	 91BD0qOJ+/Hb5Q+9yKOluH+rLG0NRmO2+tDFhgjbTs0rkXXayGt0XGASKsrL1ruAumw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjt4iUMl;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDB9606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FDB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjt4iUMl
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso4975986eec.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 04:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796645424; x=1797250224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ne3pw+nNIDgriSlKbz43eDs6EoH04/TZe+IyDgcMSic=;
        b=tjt4iUMl/iNSSneB40Qgp8/BS6kLj/mFdMkQKTJw1oJ+XQqRllDAL5kNKrodXynFgu
         FPs0soIGYy7Ui0iBPc+8xBULoUem/liu0BLByMWuLxP/G6nbbBFh3tLIlEz2rE29Pqek
         Emo2Ios4KMFu4H+IL0opEpz8dSQh81OK5H4EaAwoPOj77mtCQSydJCIXX+xMRse57+NH
         UFVIYv0xPW0juLnSY7JtAVLAK2JDBTp6+R/n5/cbhv+VxFdB06bkjykL2Upl8i0rl7Q9
         pt34UPpRAkagnvFZoDS7rNxp/cKbZY5J1BMjsupQQjCdg34T2B2pEKqg9IyUU/FkLWPi
         33Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645424; x=1797250224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ne3pw+nNIDgriSlKbz43eDs6EoH04/TZe+IyDgcMSic=;
        b=onzvdYtKQgA4vQBi3p22DXHsjzgvpTrp2pUTK4cO0vNMF6LpuP85wjnNWo0WIUFHdi
         aRx8HqQreZ99CHnwZxbihUtJjg9N3YjYowcX1d/Jx/LwibFotvhI5fpLdge7m69owclx
         rnH4T/LVZOtmHmMyx0RSpR/SEfX3PzeE8bpMqx8Rj4073z8a6RW2daEP8Ezmfy4HSHbm
         AuI6mmBq1fdXOxyuqWeOs6XU/riRuBAmZcNHrtMBcBxpnPaUNQIjJE5HPtRSiSI9cwWg
         Mrnf8unW5lSVZkh3DTCHchil2yCo5ysdRZaQ+0L5m3Jd1DInlcdkpH68qWHXgK8oIoCr
         KfdQ==
X-Gm-Message-State: AB4q+uErXssDE3Ia6WTqdEU5rG1UVmVW01EHBqvKOTSLRt7EEyP+0YkB
	tVA6z+e9VOtKZNOjuE0AIx3JwwgUh2w1l2vEnJvxcZjyc05I+VGa6pi/UKIL/n71
X-Gm-Gg: AZFdTZfx3KlRN7N9bkNF1mNshkf3rc8K9bxOEgBZALwpGR186U/dinPIhEDrXoWkMqd
	G/rcHRPNiDwv64WCZEOOwTp4iH1rEUWtDf8ABBuIRQd3GC5WZ8PIsOvqIZzf5UNmfkMRlnj41sU
	+GwMVCXRt8bsyBHNwLIDORqwPM8gklROOqbiVSafGYavY5XYQVdpA4bRgG0b4PrFWkjOzSRO1ht
	+H+pKvg/jdPQ8NSvB+kuMkKJJIQx3CGeAfsUv/B1hiSFmntSxsuYp4p4HTIo1sfn4xb67VOln/Q
	EEmmNQ//3lat41/zJa0fSoG5M/0yhb7meodaTfXgGbkKxeR3ZGR040cxtEKTdkPPiU8Ajo8fbj1
	4c+cksQWxSquV/CCPQPxjL2hVgrK0YlKt9YbRAjmdOmUlK/wf6fGroYrUOdJ0FXczlLx8/+wgPY
	NfnpsXIzJxx/d9cMLVnqFoT9urF0ar0sL955K/1tb369aCkHfeFxqdaju31mZuUPP95lpbZLjqc
	k8DR1pxQ6NolMi579PC/XIF7/BROwsuhhLS2ce3SOhpxx0JjOksPzwY0sJ18P3mbIAWAcZsBYci
	zKu332/CWIg=
X-Received: by 2002:a05:693c:8959:20b0:386:a193:7eeb with SMTP id 5a478bee46e88-3875217eccamr8834685eec.30.1796645423531;
        Mon, 07 Dec 2026 04:10:23 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm38093781eec.16.2026.12.07.04.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:10:23 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: netdev@vger.kernel.org
Cc: lorenzo@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com,
	Chris Scott <gilroyscott1970@gmail.com>
Subject: [PATCH net-next 1/3] dt-bindings: net: airoha: npu: add DMA pool memory region
Date: Mon,  7 Dec 2026 22:09:53 +1000
Message-ID: <20261207120955.88611-2-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207120955.88611-1-gilroyscott1970@gmail.com>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com>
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

From: Daniel Pawlik <pawlik.dan@gmail.com>

The EN7581 NPU can only address host DRAM at 0x80000000-0xbfffffff;
higher addresses alias the lower 1 GiB. Allow an optional shared DMA
pool, after the firmware region or after the WLAN regions, so coherent
buffers shared with the NPU can be kept inside that window. The
firmware region stays first for existing users.

The original version of this patch was written with Codex; it was
rebased onto net-next and its commit message rewritten with Claude
(Anthropic).

Link: https://lore.kernel.org/r/atCRsquzA1UxSpCc@mediatek.com
Signed-off-by: Daniel Pawlik <pawlik.dan@gmail.com>
[chris: allow the dma region without the optional ba region in the
 WLAN layout]
Signed-off-by: Chris Scott <gilroyscott1970@gmail.com>
---
 .../bindings/net/airoha,en7581-npu.yaml       | 41 ++++++++++++-------
 1 file changed, 27 insertions(+), 14 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
index aefa19c5b4..85d1b2b58d 100644
--- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
+++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
@@ -42,22 +42,35 @@ properties:
       - description: wlan irq line5
 
   memory-region:
-    items:
-      - description: NPU firmware binary region
-      - description: NPU wlan offload RX buffers region
-      - description: NPU wlan offload TX buffers region
-      - description: NPU wlan offload TX packet identifiers region
-      - description: NPU wlan Block Ack buffers region
-    minItems: 1
+    oneOf:
+      - items:
+          - description: NPU firmware binary region
+          - description: Coherent DMA pool for buffers shared with the NPU
+        minItems: 1
+      - items:
+          - description: NPU firmware binary region
+          - description: NPU wlan offload RX buffers region
+          - description: NPU wlan offload TX buffers region
+          - description: NPU wlan offload TX packet identifiers region
+          - description: NPU wlan Block Ack buffers region or coherent DMA
+              pool for buffers shared with the NPU
+          - description: Coherent DMA pool for buffers shared with the NPU
+        minItems: 4
 
   memory-region-names:
-    items:
-      - const: firmware
-      - const: pkt
-      - const: tx-pkt
-      - const: tx-bufid
-      - const: ba
-    minItems: 1
+    oneOf:
+      - items:
+          - const: firmware
+          - const: dma
+        minItems: 1
+      - items:
+          - const: firmware
+          - const: pkt
+          - const: tx-pkt
+          - const: tx-bufid
+          - enum: [ ba, dma ]
+          - const: dma
+        minItems: 4
 
   firmware-name:
     items:
-- 
2.53.0

