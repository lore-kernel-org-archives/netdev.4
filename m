Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836862;
	b=xoNqfBaQ3f0kp6P8qIljicmSsgOSwEO4PxiYdvWanEnzQrSLZlrAhaiCelY3IuE2s4ee
	 488QVauQDgTntZNat08UxGdKA3kAw8k8QW40JnNslX/SgM0fYG9me0kHsGgvtrDahf6GE
	 Vc4DgVfCcCmISmJ51XaevTtFlgMhHagaMheBuvs9mtYUSYsWO2SVN7C6cY7/XdXYbYdDZ
	 wnb0aB4ww2BnQOiGIehhQV0Dykrk9j6kE9Na/zTrUYnaZ3m278dYzq/MILYjJqag1Se21
	 AewqDAFAAP0+MfodjwQKNwXRnPmVlM0j1sOXC7N/bCRBsVArWR8fIXpUt89UhnWt6Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=hk4xrbB5Z2KbXNFoNrNf4+rMuJ/y7rWGLkNWWFU7fuw=;
	b=TRVCg72lkC+Kf70fOc7G5wShxev8rUSYA02gwUW2LkmcnvodeKOjHMdV9fQTtbBMPXO+
	 mM4UcEpfqm2AgrAK0e6s8waT2IXlrhOlmQwJAR+E1XTKo1fvMeLCKHfxlMNw3XIPq46e5
	 MIEeXo8uhUPqXc1Ss51cIqRl2q4SDlrt4LMUoQUqfn14h93K9aPKv83lf8M7IeWeCBwae
	 VGkBAg7HLgki9YpWpakg7mA5R7+VnHzu+OPBUQBpYyCmas9R0g/IO+nWyWx5BU0vQ6UZp
	 yczNpQMe5gU8PyQLmV0Z8jAdyNrMq/69Ijj+qPAfPTmOVIjyd1V2ovyKLO0zU5+ETIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTsUGx5K;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318B1606A338
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 17:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 318B1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTsUGx5K
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389b4de3b08so511519eec.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 09:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836860; x=1797441660; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hk4xrbB5Z2KbXNFoNrNf4+rMuJ/y7rWGLkNWWFU7fuw=;
        b=hTsUGx5K3Wp7+MI33fVrTKWhsxTshyLrsHgyDIqIxhXyNPvf2Z15POVhIAmKVnb8RL
         DUMUW2DfbE05Jx0OcIXCfoUW+1JxkY+5qmeLiNX9jYhHnxRy/+DXRs3jO/iJO0LluKML
         vShHvOu697LQIsYXorjA4paoqXZQq2w+viMfwFsvSGvLzBdGkvzdzWD1ZUB0T9QtY/hM
         0HZ5hQtqjPvhHxAFUHtHoWSyUbvWnvsSr+6+SOXxbLYeKjwnK5F6euVJGeE2V6VVGXb7
         H9jC33IGaEQT+X1nVYBTcQMirineSai6ymjdR+poWkJznyX7+HMytscB8u5JNUkVCOpT
         dvzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836860; x=1797441660;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hk4xrbB5Z2KbXNFoNrNf4+rMuJ/y7rWGLkNWWFU7fuw=;
        b=XREYM1EIwnEbonDsMYej+NT0fmRKJitHfmPgtX9IQoBRP1qJasWzeMVwZqe18JeSKW
         Hy3EXDzEv5yCcdHrmJrQV+03oxkLt0wjpAGXQ7lg9BgW+u4nVcoTjBm64aWRcXAB06fh
         OtVoGVpLMhTgPMnpXENQt2w1BSsnGKUPUsY8vfMlEVCID+Q8pahuS17FEGh3TrxERMmF
         /l1sCiNO8+AlBA2P7rXxYo6cXPIOwk5kxBva0s8T8rhMkO9DQxIGY9d1XPfPrbIo+TrL
         sCtACzsrQfsia7Y0ydnCUMG1J1HEDnCIsWk0Quj2fXDmBd6ovo87olp7pVcj9rlEa1lW
         Fjtw==
X-Gm-Message-State: AB4q+uFAkVRjBPJp/CpLtCkoV9Id/Qcltv3MFP9ZeLHfcJLbkep/blSE
	sBb89QBWKmS9Ua4LuV82kL3U3DobFJjoHDR/6F1ZoR7T+h9mFAjCS5RKXh3nIPjQ
X-Gm-Gg: AZFdTZe6G+3f9/6/jngtT/qoWQ1uIqVTQKFjZ5rkwGKORe4lv9kIpErAtlsadVYXUzc
	/dEUJlmx6axrzYYs2hN70sD6TUj5Zu/Cw8xYGzCbiI8jWuOXz/zNjY+3ofcMeXnkfO+PPGawhcH
	A+E3DMW0Cw4yrBd6jL5FaNuLqPDHNS0qHDIlGEIIqFANRysWC8zG9rfHv6rfBDwguGDm+5beqJV
	9vNwfCO8/bxEdGW+pj+cwLDEXqg0258FrLtxfFHLDewlGDzpOdAGqKe01x6D16HKObwbCWQfo9S
	u/krvlfDk2neC3Wn0i0SNOO6Kd4uYKm/lgVnJ6SlntCylHEbJybXlccrdjVon7NSvD5U7sIXTyt
	1kHi9QfrPHzzPwNzQpf5pOrOFE62gT7snMNCB+7siMQOrRWX5djeyhqOrrXH8xnaaenHwrwpE2T
	KkQjYDV7KEQqucxG5sjMYq7w0AlkOH8UoFDXOc5SBfrofc4xmw2cBxxcU8SXgG7OTGbxJGam67I
	VOnwfdLnwnj3UtG7dWykvNJfaxXW2dmM7yDhmfTMrIAT/SlP/haE13pdXTOgA+Nu+AVdvfYJE6J
	ptHSn9qmHRIaETrX
X-Received: by 2002:a05:7301:2092:b0:386:aaac:7017 with SMTP id 5a478bee46e88-389bc5fd2f5mr3394492eec.26.1796836860202;
        Wed, 09 Dec 2026 09:21:00 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:6b::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm10600715eec.21.2026.12.09.09.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:20:59 -0800 (PST)
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	edumazet@kernel.org,
	shuah@kernel.org,
	bjorn@kernel.org,
	sdf@fomichev.me,
	maciej.fijalkowski@intel.com,
	willemb@google.com,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v3 4/4] selftests: drv-net: remove the iperf performance test
Date: Wed,  9 Dec 2026 09:20:45 -0800
Message-ID: <20261209172046.715934-5-sdf.kernel@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209172046.715934-1-sdf.kernel@gmail.com>
References: <20261209172046.715934-1-sdf.kernel@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Stanislav Fomichev <sdf@fomichev.me>

The throughput of one iperf3 stream changes by about 10% between
back-to-back runs on the same hosts, e.g. from 90.7 to 99.6 Gbps over
four runs, as much as a regression would. stream.py measures one TCP
connection with kperf instead, remove iperf.py.

Reviewed-by: Björn Töpel <bjorn@kernel.org>
Signed-off-by: Stanislav Fomichev <sdf@fomichev.me>
---
 .../selftests/drivers/net/perf/Makefile       |  1 -
 .../selftests/drivers/net/perf/iperf.py       | 23 -------------------
 2 files changed, 24 deletions(-)
 delete mode 100755 tools/testing/selftests/drivers/net/perf/iperf.py

diff --git a/tools/testing/selftests/drivers/net/perf/Makefile b/tools/testing/selftests/drivers/net/perf/Makefile
index b3f9dcac700b..898236833c42 100644
--- a/tools/testing/selftests/drivers/net/perf/Makefile
+++ b/tools/testing/selftests/drivers/net/perf/Makefile
@@ -2,7 +2,6 @@
 
 TEST_PROGS := \
 	devmem.py \
-	iperf.py \
 	rr.py \
 	stream.py \
 # end of TEST_PROGS
diff --git a/tools/testing/selftests/drivers/net/perf/iperf.py b/tools/testing/selftests/drivers/net/perf/iperf.py
deleted file mode 100755
index 53afe0e70851..000000000000
--- a/tools/testing/selftests/drivers/net/perf/iperf.py
+++ /dev/null
@@ -1,23 +0,0 @@
-#!/usr/bin/env python3
-# SPDX-License-Identifier: GPL-2.0
-
-"""Measure TCP throughput with iperf3."""
-
-from lib.py import Iperf3Runner, NetDrvEpEnv, ksft_exit, ksft_metric, ksft_run
-
-
-def tcp(cfg):
-    """Measure TCP throughput."""
-    result = Iperf3Runner(cfg).measure()
-    ksft_metric("throughput", result.throughput, goal="higher")
-
-
-def main():
-    """Run the iperf performance test."""
-    with NetDrvEpEnv(__file__, sw_test=False) as cfg:
-        ksft_run([tcp], args=(cfg,))
-    ksft_exit()
-
-
-if __name__ == "__main__":
-    main()
-- 
2.53.1-Meta

