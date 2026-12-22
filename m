Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938199;
	b=bruaWKvT3s2aefgqd9h2phKzVM0Ek7OmTFqsddfjKm8dMAfdDfrRnu/vq4tWWh2FCG/g
	 uHgacxiSKt290QvnVuWMKn0S0ybaTjjuyQp3plkXa96S8LMdAvli2I6kQCVgKoOQCJm0t
	 WK6p6GCuWedGFbUFT30M3QmW9D7wZSUK8+ipUt2Vqs9lT5lNappURqvETN7pyYDhrgcwO
	 WBxWdIrA2FhUClrnWc0P/sNpNJHR4ft8TFxZU2XYCIIf67EQtw812Dplri8e+Ut5Ev14x
	 EoaNqZeCK9lNMp8bJomwWHitBmtH+dveTbzEb1T9ZAk+bkt6p2gSrm/e0KL4Vy0BMHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938199;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=+rwsbPlEY1mMXmcu1MRaxo9s8YJtU3EINhyz4aml6Zk=;
	b=WMRogDJNBcR++Nj97/qClJXY9BEsI2kONTS+uuvpYuCE0YqTdOClC7lSV/1c5AEBEPS3
	 zIcz4oszCrrTdlJkgZCNkMg6oGvQEaf4JT+sMT3dmS4BwvAEGaFLblqTWFgyRt54SW15i
	 vjhKjB5q357CDb9BnSocBzr6GuGxKeH01cjwfLh6pzRbAQ7Ps1Lz3WwGdFtlSOWD6H9t0
	 Zu0Cre6ERySJcDUmYZorVOTOEv0760P3kDUrAoCRXPHUvmU5IZUvsrYr4/s8Ziiln1aW7
	 fPuwKJyNE3CzFbjNzGKc6on9KzxmuoXr+mfYAc8LN5F5HioWRpAlwhWBoSI24mL04MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qKNLJKGE;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324D0606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 11:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 324D0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qKNLJKGE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=+r
	wsbPlEY1mMXmcu1MRaxo9s8YJtU3EINhyz4aml6Zk=; b=qKNLJKGEIeT9LlONjn
	t3P5iXhWSQbNu+H0M4MQyIqephdFGUCsi3U0Y3mfoB1lfAdlwido32JGRgAbk2hK
	42iCN8ZakpAYbknyjIeYWi+K8KM0e9Nm3wg3agAjTgIUCFpVF+yxQgeGd59DRje5
	bm34r9DgpVH18Xka2ZiD38iQ0=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnr2fpWyprT+JuQw--.59870S2;
	Tue, 22 Dec 2026 19:15:54 +0800 (CST)
From: shaos <shawnq1@163.com>
To: netdev@vger.kernel.org
Cc: Shawn Shao <shawnq1@163.com>,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Wei Liu <wei.liu@kernel.org>,
	Paul Durrant <paul@xen.org>,
	xen-devel@lists.xenproject.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net v2 0/2] net: bound IPv6 checksum extension-header walks
Date: Tue, 22 Dec 2026 11:15:52 +0000
Message-Id: <20261222111553.216693-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wDnr2fpWyprT+JuQw--.59870S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrur4xWw13uF15ZF4fJry3CFg_yoWfuFb_Kr
	y0grn5Gw1UAF4I9F47trsxAFy8GryUuFyfCan5XFZxA3WrAr4DZws5tw1FvF1kG392qF93
	KF95J3yavw12vjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUUVMKPUUUUU==
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8Qp2hGsqW+pViwAA3n

From: Shawn Shao <shawnq1@163.com>

A Xen guest TX packet marked for checksum setup reaches
skb_checksum_setup_ipv6() in netback before the receive-side IPv6 parser
applies its extension-header limit. Bound the checksum helper's walk and
add KUnit coverage for the exact limit, one over the limit, and a long
nonlinear chain. On netback's nonlinear skb, the unbounded walk can also
trigger thousands of __pskb_pull_tail() calls.

The maximum test packet is 65,534 bytes including its Ethernet header,
within Xen's 65,535-byte TX limit.

Xuanqiang, I corrected the frame length and split the regression coverage
into a second patch as requested.

Patch 1 bounds the production parser.
Patch 2 adds KUnit tests to net/core/net_test.c.

Tested: Full x86_64 KUnit-enabled bzImage build. UML net_core KUnit passed
all 22 cases, including the 12-header boundary, 13-header rejection, and
8,184-header nonlinear skb.

