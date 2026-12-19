Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674488;
	b=MCmjhpll2BdFdWgvLuPOsHlFc4dK29wL48Pt4e9NlDjQiJFjTDyMyp+AJI6zCxCanCzu
	 ma8tsFcpKK3DOrsnuRcjmU+9x606uy+k6tuDzt9t7WU4J3ogftYoifV0EfXfrHr1CMaxS
	 kFZcql286GnGdhdQhfWbXw9YLJzLfdrs0fkUHKOvgvfzGY2CSX6K7W1qi1whqPm7qEMQw
	 VmN2Jxo/RYB3T9eQlqelKWArMZsS+qa9wIcfF8DMIGQAYmmdmTVJtrIp4qqVt0DOEQ+9K
	 HRyBK84jEED3u3oukMK77IPUB2LQ1unRElcQM+4+QyxnsR2YGa8ZwPPazkRHj9BJtJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VeSC+egPZjziEF2ghTptLCQE3zhA4v2qP2kg0/YgBUU=;
	b=oHBuFPLgkWWpHGIvZweaql07AolwbG82jbvZV1bTy6IAWCCsPuZevZop6qJy2LtdH5f2
	 yI8zVrWE5P1hzsuc3hwY8vrHA/9llBTsRtsQV01crbYESukusvnXjBrnb0fRI1SiTSYUq
	 W9WF3c2svP5037X2Gikg2RpTTfCNNXdOLzRTov9sjGsElF0f19aKg4mSgTfzskYL3KiWP
	 YIzdSx4M48QuvsSRbPimysTWKKthx2FsR1/PMfuhezL9xz9oplwWOmp/AhMksRgG5dX6U
	 883CB3b5AuZY6SozIcvYbg6HtkY2WAAk8LOKEyDBV7ns4jASbXOf8AoXO/5965iOzcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h9gLBOCf;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91DAD606A331
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 10:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91DAD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h9gLBOCf
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1525052a1so1140463a12.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 02:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797674487; x=1798279287; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VeSC+egPZjziEF2ghTptLCQE3zhA4v2qP2kg0/YgBUU=;
        b=h9gLBOCfujLw6GKVKuE76MMgoIbGX4X/6mwCSEKfMNOuSSxauS0sPOPmp2NEeZnwaT
         thGCsa78pBswKP3IHVmU2SsBTvpWqKbQnQRmFdYTtLLy+wKE4w1D/PRlP+LYuFUJLrMC
         /EJJsVYmwvtYnHhLeJSDb93XsSI9yfLpSvGUFAf7DoLTerj0L4VEkr6sAXFBR97L5pzP
         nDASw4T87/wU+zubXwtYoe9Vx2oXw+1xofcSFPoSY9TcD3/DVR35tt3XA5CfmMHuru/O
         g3tmNx6iZ7bCxdst3pFr6NV4ATNCoza7V8bhUGnAch63qXjRpc5YJmPvKWFHUKndpX5Y
         Upcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797674487; x=1798279287;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VeSC+egPZjziEF2ghTptLCQE3zhA4v2qP2kg0/YgBUU=;
        b=vk8OwSOsX1nyk8Gsz8yj6EwLiy9ry+jREbOrnwQWIOCofM2wsz43nA8boeX3zRN02p
         Nd69AiZRCpKSKYmjkA0NDKymuIgl2ZYhfU8kwzawgcymdQccDXQ8RU/Jk70mKqZ+pb2G
         vu8NXpTKZXs1EnHHyFZmaf8OAhYmqqADB/mjt1NQz8PT/AnQVXEgqVUA8agZsrTCGhr+
         glmT93JUEZavEvP1F4jT7GW9OLDluc+YXc9zXH3h5H8yTG2GkPe26n4edcSWT2H/kX/a
         VOhs3MoJ8NH6JUjr1sKbokeOgv7K9YMUkNULpkpZNx9TIIUYx3oBGJEzW+yUHYY5uBIT
         pNmA==
X-Gm-Message-State: AB4q+uF5vLAnfUqEPRte0CWI3Kk1x4DpCsqycRSGORKzxDUJsxHJ3IzL
	dxnSkSDLea4ZsNmeXnu+1N8rRZuO+7vrd4C6Wy5O2DjOZ97be/iU5qrtiGsL44gyKgVr/ocb
X-Gm-Gg: AZFdTZc+YjkqG6ngd97GjAsPZHX5b/uxCReC0l5yfeT8mm/7e4X/L3UUwAAVimc7jdv
	+ktJ29ODkNgX9ChHpEjF7oBRpwaKxmTst9JduPV7B+ofih7To31uDti8SdXgw5GyUndB35LbBPp
	zbsuQGIaElenJySY82yHJDdAaqxfRB+H6JQrB4pVaD9Ma0GVGWsd8Mi6T/dL3iIWwi6dRaimvox
	w62x9kRkOblt2M7YdYdZrx8cETdiKYnNeR2btodK/1w4EKCiVn0JoZfL+8x4yW1i0rNY4lUVKae
	Afszz3P+BZjkCYminG1kYl8URYVa0Hvfb69cKOdFbidz0llnIpeI3menz288L/eNBp5TPzAnRch
	yJfm7NzG+tQl90WvWmRwC3xf+uKeaeYGX6SrMoKWDuDBXJ04MplCKkjxHhrUoAbG53iCo1tykvf
	4rrrv6lFdHmIIWmNIaeLMO30w6Jf5o85rArdaFQecANkG3bxm1Yvlz3IQt0j+zE9++2w+a1+LCD
	W8eTKJxTa4EHY7bsX924Ktpizxgc2oatPJTJPYd4TweGN5oDWA5nbPNDsFHPjcMPCZMfbSg2e57
	Hk4+sd9Hy2xd6V3XV5bIS7AKbs3fJRn4kacUrMF65hRsSCwm/cqptZ0mbbYZxOV+Yu+Os6IZTyq
	Zhm7JcQOhErqLOaWpgwXl/xt6fBINXa32TMHc5pFhzz1tG3vwCAxwSlPa9IgrqkoubmuX6AQu6w
	==
X-Received: by 2002:a05:6a20:c904:b0:41a:e1d6:7f0f with SMTP id adf61e73a8af0-42cb7d85ba7mr1222693637.87.1797674486634;
        Sat, 19 Dec 2026 02:01:26 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([210.79.151.26])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1456f6sm1146714a12.15.2026.12.19.02.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:01:26 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew@lunn.ch,
	kuba@kernel.org,
	willemb@google.com,
	kory.maincent@bootlin.com,
	corbet@lwn.net,
	linux-doc@vger.kernel.org
Subject: [PATCH net v2] docs: networking: ethtool: Fix the C33 PSE substate list
Date: Sat, 19 Dec 2026 19:01:14 +0900
Message-ID: <20261219100114.532-1-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

The kernel-doc directive for ETHTOOL_A_C33_PSE_EXT_SUBSTATE names
two substate enums that do not exist, class_num_events and
pd_dll_power_type. It omits mr_mps_valid, so the generated page
does not document the underload and open connection values.

List the eight substate enums in header order and remove the repeated
introduction. Leave the PD_DLL_POWER_TYPE state unchanged.

A comparison with the UAPI enums indexed by Coevon, assisted by Codex,
revealed the mismatch. Running kernel-doc -Werror on the UAPI header
with -function for each identifier in the directive produced seven
substate enums before the change and all eight afterwards. No kernel
selftests were run for this documentation-only change.

Fixes: e46296002113 ("net: ethtool: pse-pd: Expand C33 PSE status with class, power and extended state")
Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
v2:
  - Regenerate the patch against the latest net tree to preserve the
    diff headers and tabs damaged by line wrapping and whitespace
    conversion in v1. No change to the intended RST edit.
  - Restore the single-line Fixes tag and add Kory's Reviewed-by.
v1: https://lore.kernel.org/netdev/CAMrKeeFe7BYfWAecjC+adkWZtB=S=N0Mvc1b_n7gerVH2Uk6zw@mail.gmail.com/

Codex assisted with the comparison, edit and commit message. AI tools
also helped check the v1 mail, regenerate v2 and test application.

 Documentation/networking/ethtool-netlink.rst | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/Documentation/networking/ethtool-netlink.rst b/Documentation/networking/ethtool-netlink.rst
index eba226c79..81e746a84 100644
--- a/Documentation/networking/ethtool-netlink.rst
+++ b/Documentation/networking/ethtool-netlink.rst
@@ -1875,17 +1875,16 @@ the extended error state of the C33 PSE. Possible values are:
     :identifiers: ethtool_c33_pse_ext_state
 
 When set, the optional ``ETHTOOL_A_C33_PSE_EXT_SUBSTATE`` attribute identifies
-the extended error state of the C33 PSE. Possible values are:
+the extended error substate of the C33 PSE.
 Possible values are:
 
 .. kernel-doc:: include/uapi/linux/ethtool.h
-    :identifiers: ethtool_c33_pse_ext_substate_class_num_events
+    :identifiers: ethtool_c33_pse_ext_substate_mr_mps_valid
 		  ethtool_c33_pse_ext_substate_error_condition
 		  ethtool_c33_pse_ext_substate_mr_pse_enable
 		  ethtool_c33_pse_ext_substate_option_detect_ted
 		  ethtool_c33_pse_ext_substate_option_vport_lim
 		  ethtool_c33_pse_ext_substate_ovld_detected
-		  ethtool_c33_pse_ext_substate_pd_dll_power_type
 		  ethtool_c33_pse_ext_substate_power_not_available
 		  ethtool_c33_pse_ext_substate_short_detected
 

base-commit: 48a871a505d87c116a7b9d88d74b9b0cf4e9280a
