Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009466;
	b=cCcYY7lYLe+cNaNUQ3cTiTR7lRU3WupjT40QlAnmVRXYEpXHHrQ+ZIJN89GE79ecw8bE
	 9H4BrKWJGv7Y/a907jbbLXkjY+Vabte/4hcS17CsS3vcYDiNJkBu601yiKNwKQkSdjFmm
	 QwojsDEIWveg74EpmwSqVHoPWCNAOm3agSksZfMk+fDpTpfzk15E2Rc6ZGivnrZNtqWju
	 y8Mift9owO6TxjcHx8LR3u4cab37HBN5X0xmbgBDKJ6ZE9VKA8aX1cvJTO4q0gD74iteO
	 3wSNeRQup1KuIXKSU3G5XRDOpk5R30n2W/vgpkKaX2P2RiL9ECirY4BSQbnXHfZN0ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009466;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=k1FSxaTO1aKLmcmlq83m9/vrJm2N5FC1nzHO+ysGNig=;
	b=gerwK8o6GjnmXw3YsjNJkrOPtEzT+BPHjktWaHxxohzVudLg1GpX9nYTeMG3dUUH/p9s
	 8iiedUkZpkKySuskOKEVP/kwE7tidaDkdpqr3okUKXFgAYudEsly1fvlGS3xxIhePmftg
	 NOZSPnY5NafioioT+7xVXU+uS69Av+172RcuZqvrXmE9cTCDMgX8otf9JHK/eYXcWlvNN
	 taSL9szazNPSrhKuW+JxHiWelEpfLWaglodUHkW2+3vkmDOAleq1+pu4ul43DJrgd2K2g
	 9DQuCJDallb/2Raq7b5UIviL0a1LSHf+vWiESw2cO//bVwrXBYu66AUZQbp+CvIqVxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JMvKNa3Z;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E77F606A69A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E77F606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JMvKNa3Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=k1
	FSxaTO1aKLmcmlq83m9/vrJm2N5FC1nzHO+ysGNig=; b=JMvKNa3Z/Xt+5zol80
	x/VD/JQz7HOTipVIl26JjOxkiql4yMUhFMPRPajI+lDTTeeHlRlAYNGaloB+C+Ni
	fo6B7Ke6n0QEDU9xMC9flweY+I7Cbp5/nslXs4z5870luz2dyMpERa2hSo8EFJhY
	y9hFJwJ48ryovsHBNSTPyw4LY=
Received: from shaos.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgD39RxUcitrpF6xMg--.34063S2;
	Wed, 23 Dec 2026 15:03:49 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: netdev@vger.kernel.org
Cc: chunjie.zhu@citrix.com,
	luoxuanqiang@kylinos.cn,
	xen-devel@lists.xenproject.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net v3 0/2] net: bound IPv6 checksum extension-header walks
Date: Wed, 23 Dec 2026 07:03:48 +0000
Message-Id: <20261223070348.728093-1-shawnq1@163.com>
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
X-CM-TRANSID:PSgvCgD39RxUcitrpF6xMg--.34063S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Wr1rCF13JFyxGF1fWr17KFg_yoWxuwbEg3
	40grn3Ww18CF4Svw4vgFs3ZrZrGryjkFy5G34kZFsI9a48Aws7u3Z5t3s5ZF1kG392vFn3
	Ka4rWa1a9r1FvjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1QB_5UUUUU==
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RVXZWsrclXkswAA3m

A Xen guest TX packet with checksum setup reaches
skb_checksum_setup_ipv6() before receive-side IPv6 parsing applies its
extension-header limit. Bound this walk and add KUnit coverage for the exact
limit, one over the limit, and a long nonlinear packet.

Patch 1 keeps the existing -EPROTO failure path and removes the redundant
done || condition requested in review. Patch 2 retains the KUnit tests for
the 12/13-header boundary and the nonlinear case.

A code review identified the unbounded checksum walk. UML net_core KUnit
runs the production helper directly and passed all 22 cases.

Tested: UML net_core KUnit passed all 22 tests, including the new limit and nonlinear-skb cases.

