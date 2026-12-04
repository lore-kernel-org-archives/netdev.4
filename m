Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342745;
	b=5TJVdNklWtyGJ7k5fUjZbwohe0xBADBfeYZhfJU9j8KtHVV7kbYQrGh5Pmn/7+t5gW6o
	 Nk765e+cmrjKPchQmQAZPsfopY3MjsXgku+1ca2lp5yue8Uqa8VOIx3NWfeqGJ0g0/7o3
	 JxSoBdyrI60gaS2c355Icv1JaxtXvv8bzQN8TdVlwwRP9dainHgP+Uv6V802z7WeiBgUu
	 sGhCxxQ8bUy598fwC4FN/GriOnzERp+n/ea6pfQHm+e8SWpaeml97A2vln4e50rbFh+cd
	 bpjyHkA4rSh6ncfbL1xnqgunZXyq+AJhgslwxfsZt0zT4NoA8c3M/vS98nErgNEq3LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=57K3OZ7UZxgtwYVtBZIqxB9eAWoqDQWyb4tO+TPNbQk=;
	b=pgvPPWwl654fEKorK2qVi7QzrK3f2Qcq2INsK7Lh/ThwZSEJpMkaMhxdrzoe4LI3Tcoh
	 v1sRYpd2Fbwne109zK1C4nF7VY474ZmDXj18Ab/8e5S8IG2Mdr4Nj9/lIKhwsdVPMV0SP
	 DCR9WtQjwoQzPyrQvLebQgL9hgqLTa9FNNFGB0D33Enr9z+4BMxDkJpfDcxnsfhIPq4vs
	 IfOIwigi1YvTDMzHxLRYaDOh/Q49HFwqH6bnKbxK9Snm8Bh5mnyz9TcfiEadapT3bK1p4
	 ZqXsqbIu1/isKhTXLIQ4/EwZgUpoIDMFTo/CEFJk0on8LJKww/1LkD5L8jDRphFtdSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qo2XdQUZ;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D17606A334
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 00:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D17606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qo2XdQUZ
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so2449015e9.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 16:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342744; x=1796947544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=57K3OZ7UZxgtwYVtBZIqxB9eAWoqDQWyb4tO+TPNbQk=;
        b=qo2XdQUZwUc9+MqFKLHHA6eTnMTmvezOXW3KYPLupMuLTzdUVPW0vvw4HSUpyIsRGP
         A51y45Kc923dhd7a7b3/CSWDml5a1ZQy68RlaKpPUGPbbRIPJycCxsTauIRCPrFCn56Z
         AHO90W0/lRGifNDhG3jkAu0NK1IBQqGc8jxTcZQzD85UswxBTsrLzkuX3GHQRGXzzmvo
         DjnfM6cSUnsI7N9Uaer7O0KIPc72wG0vaYDV/zIPg4dCl6XOL/BC0VRtsq6LRzE8iGDZ
         XSadWwF18KwgQmEZFxCPVNbuKOjBeSPQlVto3EjfScbp5uqWo5R+91+i0RIwyZT9vP6x
         lzRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342744; x=1796947544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=57K3OZ7UZxgtwYVtBZIqxB9eAWoqDQWyb4tO+TPNbQk=;
        b=tHL4NjIIme/Fr0t5W3y/0e6dG7cdrn5tT+/oTy9CNmayjKSEv5fI6EyziPdWyFsP2D
         ttZItlNsf2sckPQUvbaSO2CCwleXKXQJ+R/XzJABvCPsTEhurLz155flxrTEjzXeybSw
         r4M7wwb+5RJbzo2YsYBMuW0N5mlD3SxILbsMuM3oecppZR8FYdij3182VQAYjcKdbcCM
         r54SdE6RlUYJgV5PZAsfQqikNkxx5DGcmv8vyIRRpDpjxWaZvR777En1QNvAbw5AtGO4
         nsciWgR3xFv1LAyInGf4+wwojEVqV3jG0AenEK5EZMIhZPk+t6h8HOag8bH0XwN9FzDJ
         ftTg==
X-Gm-Message-State: APuU4Z+jUAo/Th8gjHHWQxFdTa3/zdBDokIZ9mXB1M7BbY9DSueas882
	IbTxzGjI1euBRZKvwTF//qylxL17PnfoyPSjD28C+aUm1stJCe02yvuzW3E7A3ae
X-Gm-Gg: AZFdTZeJtBj0/3RCXMVPsZWrEKekZcLtqQTIwQKj5bO2dSqSAYC5HuK9VvuEO5v59iX
	Y4OkcyIYpO+R3O0rR4h62PBP2Jg7oIuL5myKt1kbl+lv/+rDBCZnTJGYYLHC+GlGUOc/bvro4gW
	4yJdic69/sghHaGO74uezneh6S0pXlvVxVNqlfJ7mCH+p2kKXfNwVa82hCBz5MDNnCfz8UM2WPq
	V6RwuIGAYNrER/CDEIyqPNR//UADA1bCsM0y+pe926n0a1szpgPvb6Ha+Vt1F8/gn3Ps6kS8zHa
	C6zOSyIjYvLIAmMLIRTGhNXsvO05gK7qYX3UzkkATUPye2zocEWFEimBPhIG5fzyXfi5AWHWt2U
	Z5XhAW/iZrxVR2vzv+LVvL89kXSMre/57n1Ei34/NF6xoLWy3aRnQDXDhHJ0bK41G3iiRh2jAfe
	aQ/a6Mi+FtdqdtaY+NNZJsb46eMslzE98K+ke1TiaBvNKGxsRztllRCDOmGZcn3Q1wjOpr+Rwxv
	e2I6MJODGZlBQb0hGoP61FWgzLte1+pLF0XU5k582gV1OiMTWpXScmkKu15z4xYuI3+Woa+JXDJ
	Zex2yLFRnPpKBBeJVV+gPqGdh+XeP7m/DPVFnSnx0OQ7JCnS
X-Received: by 2002:a05:600c:1d05:b0:4bb:53e4:a7cc with SMTP id 5b1f17b1804b1-4bbeb8d1ffbmr4029825e9.30.1796342743733;
        Thu, 03 Dec 2026 16:05:43 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:27::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm122761625e9.14.2026.12.03.16.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:05:43 -0800 (PST)
From: Mohsin Bashir <mohsin.bashr@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next 08/11] selftests: drv-net: tc_flower_police: Test rule removal
Date: Thu,  3 Dec 2026 16:05:18 -0800
Message-ID: <20261204000521.3396802-9-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261204000521.3396802-1-mohsin.bashr@gmail.com>
References: <20261204000521.3396802-1-mohsin.bashr@gmail.com>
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

From: Mohsin Bashir <hmohsin@meta.com>

Removing a policing rule must also remove the rate limit in hardware.
Add police_delete to verify that a flow is no longer limited once its
rule is deleted.

Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py         | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index bca1e324e69a..73162c31bd59 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -480,6 +480,21 @@ def police_priority(cfg, slow_pref, fast_pref, expect):
     _check_rate(got, expect, "rule with the lower pref")
 
 
+def police_delete(cfg):
+    """
+    Check that deleting a rule removes the limit in hardware.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
+
+    tc(f"filter del dev {cfg.ifname} ingress pref 10")
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_unpoliced(got, RATE_MBIT, "after delete")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, nsim_test=False) as cfg:
@@ -493,7 +508,8 @@ def main() -> None:
                   police_params,
                   police_independent,
                   police_shared_action,
-                  police_priority],
+                  police_priority,
+                  police_delete],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

