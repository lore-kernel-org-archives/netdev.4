Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097360;
	b=S4uR8z3b9jFDogptpQEjLje7YRW8f9tCXJC9FdkLls8mDAhAlPxsjkhThpUxdzN7TNgL
	 kxOLETJy5cRDYYemB4EUpIdEglo/Iflm3LuwlA3kJJFltj/6pH/xbjC67yp1KPrqWcHlQ
	 ER9NTMKl2vZp6Xd2PiaMFc6sDOSZF0w7Y8+2ZLIQye6ejxTjxoSno0mBaOu6m98HWRokv
	 bxo+cPhAT0sNDgfH5o9k+hsKj6TItH+EeRLkXz9bFUh1RiO9rh7Ucf5DlA0ioz8wd2TI9
	 wHrA7T+oviAj1FAyUXRoVpqWMpJnkoCCt5CzvAGJT1Nl79KjRg/w+K/4bt2IUGIMBSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:To:Cc:Date:Subject:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bkzV1J9bgekf+DO3ow6NUqTAWkOIFumeYoVjyvxOn/o=;
	b=gLPC/qtwKrIrWsqroXqR8BdwWeNjD2Zbtx3BTmnfCMMw81UOfDa3M2Cs0mdx4vYmCi/n
	 K6tP+eZ8eKLfenh+bFhO8kpx3IpRm4vXEy2dCOdL/E1iZPgPqNHR2JeJHoSd4xo2eLGKN
	 hXMHeMbwsTwqjMqodhAl/HNJe2uwbLzm3h1s87Mv7Ng06jg+RFlul//OCaSMzNbwjkgJM
	 zpOx3fj+Tdb1ACk03NnfSnC3XasqlaN84Bk+fz2Eug7a20xEQLdSqGqdyiOgXzAqqadhw
	 i05tkpJgOBkB5eVXXhXgg7ryc7Gjy4IqjodSCLaT3zxzgFnyhNgc0cplOQAxX2eI2sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQza7Eh9;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F1F606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQza7Eh9
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso1614273a12.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 23:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097359; x=1798702159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:subject:date:cc:to:from
         :references:in-reply-to:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bkzV1J9bgekf+DO3ow6NUqTAWkOIFumeYoVjyvxOn/o=;
        b=CQza7Eh9MACdb/xGjouWPlrBNHEs9GyCeTLUqTrUQtgIw4bIzGiUyHi5W16Aoslb/b
         Bd0XDsD96aivwaBOG5wN0U1GR9MLJcebKhvT6T3K1OgXxVP8DCEk1TYYXO2Mh0KmCg0Z
         q86HzR+XkbcNakMWuMvwKyT7i3f2/rwfn4o704lnnBGyTnG1gSqh+Z0yIlk1izulw9XU
         P0Uibm1xQXegTLao2aNaWgBGvvyp9dvnLE/APQgO6zii2tdhgb2tKI0eXKgM7yl6M2f2
         ZdcZsAQiwYKyG+k4D5D+3KDS/SY0UEYIapJ1ZmJ0GB6zhIKxQcZEWxsBhrkGNOqUBbYW
         vFAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097359; x=1798702159;
        h=content-transfer-encoding:mime-version:subject:date:cc:to:from
         :references:in-reply-to:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bkzV1J9bgekf+DO3ow6NUqTAWkOIFumeYoVjyvxOn/o=;
        b=PSnjlGPsQBHy8aH0V/g4cDMcL59KX94ArDp9Wm+atqTLIIDqk2X7THqQJSRSqYNh/L
         bOnEJiKx3DSFRjwIKxzHtyDAVZiECZBbs+dHUQWRoOu/mDoLmk1flT2yv15y6MavkeSQ
         uPr4l7U+q1F4KtjNzExqOQe/ykazzM2QFchvoSGPH12VR/ZXTFrI+STHuTT3bVA6sTQm
         Ai71J6+xzNkwkd4H6ZqLxkGpl4ICGw7SFIuT4BARaKVo9i5bgrP5ZAi44y8aWOg4TKYi
         cm6AIOnkmI95I+/wVGVFW9KEjVdo03vwj3d2merGtYeErJzyxz/qwI+vZ7B4k6QzlEnc
         M3EQ==
X-Forwarded-Encrypted: i=1; AL+hErGIuYEkBl4IXC4t0NapwpWGqC0FVu9VSwoqMj+RixedoNgKeL/Dg4FQpmUNquriDLRwgyue/80=@vger.kernel.org
X-Gm-Message-State: AB4q+uGn2JjoLxTOpN2xJE+Nv9el/GF6bElvaNRUn7TaIDwGq2fIIA2L
	0QGlwXBhuqng72cZtfn9SeQUhADfA79DV+g1QNEwtCaD5G+MMl5jiGZR
X-Gm-Gg: AZFdTZcDKL2lhU20kygwaXzMcrznE+KbmppTD8tV+JzIogrtY/k3nPgyjUqJo1PM+XF
	s7jGZydJnzpqaaaC7q8G7lEYbm7Znw3QsyWSzeuzD5Kx2wD2/mw8pFuc2RTQXsKkr9YyTH7Dv91
	ILKikKZQw0XQweNUZTbB+8u9Pjj/qt4yyzs/x8BGama6IQ1mfnV2GvNWLbTpXRyQuihshpyUcjh
	+++2RE4OWqGgTDa5N6z5ptsRZQwQbaZh9G3XR7YlWGjVR5kdde2M/CxPzSbNZK+rT8eKfzvlK1w
	55BLeKiMj9WVEUKZpF1ysjmik+uARBLvM/QoegyYkbYgWVt1a0hC1QnAZMFGFUHhj5ciqOBrBXk
	ObWXucQ9lJiFbz4chmC7L3PEAUKM9t7Q6GLNjwpeQT2/c6Y7MTtP76N2D23C1zv5xcrPOCly9vi
	wNrAEByWd5dr1mar2BC4NWtWcGgsSOwej+qu5a2UEAZoLJyMQ5yL8a7M6nhRo+IUbrrxDvYtFji
	cdJS/FhSeBwcEccIvAmTL0Hm+S+FG78USq86drz0BfSaP32SAQfEi4N59y3dVVxdYPVPzuON+Bw
	lxywFZmvkfXM0wHnMgaVVz/uYvWbOm3U317JcPaQ3b6A3w7zRwtTs0heftTxzn7TOR1qGMJ22hB
	ufyO2SJR+MRp9RpbPHtbFzLp/pDJH3VKIjNpfvbOXdQ==
X-Received: by 2002:a05:6a20:10d4:b0:3e1:8890:8400 with SMTP id adf61e73a8af0-430dcc3fa13mr8815379637.15.1798097359210;
        Wed, 23 Dec 2026 23:29:19 -0800 (PST)
Received: from localhost ([2a09:bac1:76a0:450::57b:76])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce42ba555c7sm10820000a12.3.2026.12.23.23.29.15
        (version=TLS1_2 cipher=ECDHE-ECDSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 23 Dec 2026 23:29:18 -0800 (PST)
Message-ID: <cover.1798096720.git.zhiqizhangg@gmail.com>
In-Reply-To: <20261223044948.5912-1-zhiqizhangg@gmail.com>
References: <20261223044948.5912-1-zhiqizhangg@gmail.com>
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	netdev@vger.kernel.org
Cc: xuanqiang.luo@linux.dev,
	victor@mojatatu.com,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Date: Thu, 24 Dec 2026 15:29:11 +0800
Subject: [PATCH net v2 0/2] net/sched: cbs: update all instances on link changes
X-Mailer: git-send-email 2.54.0 (Apple Git-157)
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

cbs_dev_notifier() currently refreshes only the first CBS instance it
finds on a notified device, leaving older instances with a stale cached
port_rate after NETDEV_UP or NETDEV_CHANGE.

Patch 1 fixes the notifier by walking all matching instances under RTNL.
It also drops cbs_list_lock, following the taprio list pattern, and keeps
cbs_set_port_rate() as the per-instance setter while adding a getter for
the notifier path that needs one link-speed query reused across several
instances.

Patch 2 adds a kselftest version of the standalone TAP reproducer. It
checks NETDEV_UP, NETDEV_CHANGE, and an unrelated-device control.

v2:
- Drop cbs_list_lock; cbs_init(), cbs_destroy(), and cbs_dev_notifier()
  all run under RTNL.
- Keep cbs_set_port_rate() and add cbs_get_port_rate(), so cbs_change()
  continues to use the setter and the notifier can query the rate once.
- Use a 12-character Fixes hash and remove the unnecessary s64 cast in
  the debug print.
- Add the CBS notifier selftest as a second patch.

Testing:
- Built tools/testing/selftests/net/cbs_notifier in a Linux/aarch64 Lima
  VM.
- Built net/sched/sch_cbs.o with the saved arm64 allmodconfig and W=1 in
  a fresh O= directory.
- Ran cbs_notifier on the unfixed Ubuntu 6.8.0-149 kernel in that VM; both
  NETDEV_UP and NETDEV_CHANGE subtests failed while the unrelated-device
  controls passed, matching the regression signature.

---

I used OpenAI Codex to help prepare this v2, including updating the CBS
notifier change, adding the selftest, and running the reproduction and
build checks. I reviewed the resulting code, tests, and patch emails.

Zhiqi Zhang (2):
  net/sched: cbs: update all instances on link changes
  selftests: net: add CBS link change notifier test

 net/sched/sch_cbs.c                        |  44 ++-
 tools/testing/selftests/net/Makefile       |   2 +
 tools/testing/selftests/net/cbs_notifier.c | 414 +++++++++++++++++++++
 tools/testing/selftests/net/config         |   1 +
 4 files changed, 442 insertions(+), 19 deletions(-)
 create mode 100644 tools/testing/selftests/net/cbs_notifier.c


base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.54.0 (Apple Git-157)


