Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378106;
	b=oAnibGeoSMWLopSl0GjZXvye3NG6WZUGDRDm06o2jDbx3qzzv6EK1lx6o2Kc117NHXwp
	 PwSrdF8UHayLsmJuC58rnqtyyf+60OOX5+Cubxueq2aD+QtAsnJK51bgxDgrkC9stdgAZ
	 lBQHitZeF9dQV5vpVU5/BXTHEpK24q8RZroRoc650pa93r9Aa/9GXWtVpNzoQ+3F/23i7
	 BpiACxGxGHU4+KrDW+T/VnoToJr0hPGUElaBSsjgEkL+pnXX9Hkr93bPyqe/CjSeZaPne
	 YfSk/tDvhyBnqwNlMTxgR+Fz1T/ZJYbW0e54iy1wu57ewsQy4zJkpuhE5MrTm42kSvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xpv1fUNioX9P4MISRPJ24pfcnED5xGh5+ewRP1krh4E=;
	b=yGLxNbYQYs3O7tG86QCelJ1Z1KyYTetXr7yOsnmZ112C5e8Up9ovPmg/EsBH+PmWS0s6
	 zr1cZmoT1oIVFawtGKnkrsU3/rya5h8SCLkAFKt0dM7Cke2UWahS3k4d891pYjYQV1Bup
	 oxQNoK+CmeVALe5g8ElZy8LNEOPsI2w5p4u+FFFrXS44N+hevne6jKqbhPydgWuwAlDvL
	 Lt/tPgsySRwXScHaHCpTp+6AdcMcgXnWHq1TUwhyzoUlkfwNGIcUuaLRh/y1T45O7lu/4
	 GfxsGkHs56YoxAVRwnAzmQ6FnocoAWeU4d+Sir2mDdDcWVC5l/hMLDXflHppwcKkAtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVgmSka9;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BC6606A33B
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31BC6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVgmSka9
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9215934a14cso12034916d6.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378105; x=1797982905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xpv1fUNioX9P4MISRPJ24pfcnED5xGh5+ewRP1krh4E=;
        b=RVgmSka950YkEGQ6mCUg6sCSccOvSUo3TPaxjivK4h2Jo6/S04oMOYUpnA5cb6z6rs
         hibmprgkb8kmTYPABWt/dhjKDbclYNH7rcqvM8iGlTp4+/pBPqBsCIk+mP/aiUALjxfW
         Ov2z58dVjywxOV4yx2EPd063scFUQYtawD0/FnWftiz9bA2FMY0cZcpJCCgZbDLx68cP
         qqMk3HiJQL4wsBhD31Yp4Y6x4cavCkIFKBa77Zbdu1FLlyO08tvQk+R9WEtZOzmTTS0R
         uW3yDH7A6evvmyL++zsvdQ+9U7keAjy+cRf51v+F522klFqbJm/jmI7bmGaddcVZriGv
         JShw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378105; x=1797982905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xpv1fUNioX9P4MISRPJ24pfcnED5xGh5+ewRP1krh4E=;
        b=BMhBZuy5gH84GCG+5aYSdxkjD8rT3upERCJTIUNhiqSXJivLDiVbv/XNbIyfq9n/la
         qSt/gY1kYWVKU5TUJk8rJY8fl5coRG22cHWTQ46OPph964mLlaTjvSXXBzQcPFCnLTo0
         IWP0HJgDiNbITJaFNg4mcSHmKat5QpXpDbkU5rKIaQ3IO88MI0ZOu7yqzfiQIGFuz4ye
         qa6zigPq8ZHIpUFegA5WIurMyV/KSYuD2GywB1ucwewtG1fVOJhbkIEEPSWJ3i//KgBu
         mTwmF488QisMqjw9ExIrgFy2VCJ8ZHbCkRTUYbxnurmKUSOjX51SWxAc2LK165/dMvKE
         x38g==
X-Gm-Message-State: AB4q+uFtSYAGtRPecbOdsslliLQCJHVkI1vjWtIVglG+iLXD4DbChqOq
	hKhKIMAfK+jCmfiQMQ+H2dnSDdpRvNoaZ8i0ckzE37E8gFqrqb3c1XvkH2EeYLaH
X-Gm-Gg: AZFdTZeOC+7xClD4Z/NN5OvPsGhVVqDB5t4DdVejDiHCL9psJyCPKrNXS5rT90SRs1f
	FmKb+YXYyLFA7KH3pgJyn8yQZAjsO4fb3Lr9D92wArSHFYODVDJTz69n/Q23nKiymGanA9EEInN
	a/R2Vxx1OdxsI8bUGJ/E33GtD+kWkuYR2EvcAVBTYMBxlXsIbGqm3L7huZmH6spmDxjF+og/hVr
	PbOaV26SEJJ4iR0dywRKm6olsNbNQfDgiXuLNHc4SZ4li1FZBY9GdxXdZBHEh1HMawQrPUBP13G
	u9vh9Rsb6QU03x5zdUWjKBekpC0exZyHPUMetoRhAJXNlK1rzFk19kLUqJW8ZVx1jKPovE2TcNA
	8GbVwCVMSi9v4B9OgINePfNU+xfZPM2thRYAfFtcXpjYTGntj8d0zks36vp1ACAbAh7tjR2NLNh
	mXua0B8Wn0BlebDeeZAbUkB+mxVnFl46VHG3MywroMWC+QMTEFJDAnLRucK2avIAoqG12vQmsxh
	hM7PqkhB36db4hbuiObo0jnUXI+7TjPAgpeilSS/Ln6Vffp+O8ky8MmBNVdfL2oeqppZY2y9mmN
	ZmAxUQunAUwQ7k2/wSnyJehLgHU=
X-Received: by 2002:a05:6214:240f:b0:921:e1d5:9e51 with SMTP id 6a1803df08f44-92436843562mr12677636d6.55.1797378104953;
        Tue, 15 Dec 2026 15:41:44 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:10::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358475bfsm5768976d6.40.2026.12.15.15.41.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:44 -0800 (PST)
From: Mohsin Bashir <mohsin.bashr@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	juanlu@fastmail.com,
	bobbyeshleman@meta.com,
	dw@davidwei.uk,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 03/11] selftests: drv-net: tc_flower_police: Test that rules do not leak
Date: Tue, 15 Dec 2026 15:41:28 -0800
Message-ID: <20261215234136.574254-4-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261215234136.574254-1-mohsin.bashr@gmail.com>
References: <20261215234136.574254-1-mohsin.bashr@gmail.com>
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

Add police_no_leak to catch drivers that leak resources when rules are
removed. The test fills the device with police rules to find how many it
takes, flushes the rules and fills it again. A leak lowers that number, so
the refill installs fewer rules. The test only catches a leak in the
bottleneck resource, the one that limits how many rules can be installed. A
leak in any other resource is not visible from userspace.

Devices have different limits, so the test adds at most 1025 rules and
skips if the device takes all of them. Each rule uses its own address
from LOCAL_PREFIX_V6, and the test skips if the prefix is too small. Some
devices release a policer only once the kernel has freed the police
action of a deleted rule, so before each fill the test waits up to 5
seconds for those actions to be freed. It skips if they remain before the
first fill and fails if they remain after the flush.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 68 ++++++++++++++++++-
 1 file changed, 66 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index fb4fe2ec6901..25839a713170 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -3,7 +3,9 @@
 """Test HW offload of tc-flower rules with a police action on ingress."""
 
 import ipaddress
-from lib.py import ksft_run, ksft_exit
+import tempfile
+import time
+from lib.py import ksft_run, ksft_exit, ksft_pr
 from lib.py import ksft_eq
 from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx
 from lib.py import NetDrvEpEnv
@@ -92,10 +94,72 @@ def offload_flags(cfg):
     _check_in_hw(cfg, 11, expect=False)
 
 
+def _count_filters(cfg):
+    data = tc(f"filter show dev {cfg.ifname} ingress", json=True)
+    return sum(1 for entry in data if "options" in entry)
+
+
+def _scale_fill(cfg, count):
+    with tempfile.NamedTemporaryFile("w") as tmp:
+        for i in range(count):
+            tmp.write(f"filter add dev {cfg.ifname} ingress pref 100 "
+                      f"handle {i + 1} {_ctrl_rule(cfg, i)} skip_sw "
+                      f"{_police(100)}\n")
+        tmp.flush()
+        res = cmd(f"tc -batch {tmp.name}", fail=False)
+    if res.ret and "Command failed" not in res.stderr:
+        raise KsftFailEx(f"tc -batch failed: {res.stderr.strip()}")
+    if res.ret:
+        ksft_pr(res.stderr.strip())
+    return _count_filters(cfg)
+
+
+def _wait_police_freed():
+    for _ in range(50):
+        if not tc("actions list action police", json=True):
+            return True
+        time.sleep(0.1)
+    return False
+
+
+def police_no_leak(cfg):
+    """
+    Fill the device with police rules, flush them, and check that it then
+    takes exactly as many rules again.
+    """
+    _setup_clsact(cfg)
+
+    # One more than a 1024-entry rule table holds
+    limit = 1025
+    # Each rule uses its own address, starting with the second one
+    if _local_prefix(cfg).num_addresses <= limit:
+        raise KsftSkipEx(f"LOCAL_PREFIX_V6 too small, need {limit + 1} "
+                         "addresses")
+    defer(cmd, f"tc filter del dev {cfg.ifname} ingress", fail=False)
+    if not _wait_police_freed():
+        raise KsftSkipEx("Police actions present before the test")
+    full = _scale_fill(cfg, limit)
+    if not full:
+        raise KsftXfailEx("Rule not offloaded")
+    if full == limit:
+        raise KsftSkipEx(f"Device accepted all {limit} rules, cannot fill it")
+    ksft_pr(f"Device full after {full} rules")
+
+    tc(f"filter del dev {cfg.ifname} ingress")
+    left = _count_filters(cfg)
+    if left:
+        raise KsftFailEx(f"{left} rules left after the flush")
+    if not _wait_police_freed():
+        raise KsftFailEx("Police actions still present after 5 s")
+    refill = _scale_fill(cfg, full + 1)
+    ksft_eq(refill, full, "Rules taken after the flush")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
-        ksft_run([offload_flags],
+        ksft_run([offload_flags,
+                  police_no_leak],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

