Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195232;
	b=am7bXHPtWNVMNwxPT6M56jL16MFT8k3TbhN0KlqRgM2JzRNmYj7tG/babGz7qMqxcC7H
	 xbrH2AkOpNXeW6M/2LPqJW/T1D7vE/CazA60RQBbjvA9wkLVbjCIdV6Pf00hfhNLYy9En
	 pIz5tZZLpERxXDbR5R4vYa1Q0YQ9oxKdEohUxwPT20/atFV910sSLIyuNtzovaoSa3gor
	 7r6+Z3JYsiVfJkhrKYroDXlCPmTiC3L1FnxOKSmjwZlV+i5WZ31xOyxiNgBKlBAVCsdto
	 HeJ4N/22LX58cI9RGNNiHdLXRNpMPRTwJxpCO6uGq0h8sRysX8tQbe+SybuB7fXaGBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195232;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jXH8g/Cxzu2KWxnS8+md4MMsmW9sJtpjQqmVA0bN3T0=;
	b=pVeAetsqOXoLnwpqPyMt9GulliUWv0jKpeS5nOyUoU0ILMymGU/rCZZ5idUwDtli/HSi
	 /w6/hbouA2DcJXfbhpxJFoSjOCsZMhNM1WBfkkWESyP7C9razwn+YjwAcq43aYEIR1sYk
	 cjXImPTyAMoLPPBX90E6oSL91fMi0HcbaZkVs8P8mO6RlNJgNL8Ko9l2qg8NIjZzR2lI1
	 o4wpP9lmGtrdBBhbAtxq0PckLRxf/CL8fjkBkM6js75yRn5x52hu/i4b/dTBLcYsmTtix
	 sxdUECztZjZQzQMxn1ueNznEYazfbMKako9YETzHY0DSKLXMIMjnMIUllOx6KEoUn9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jTszlA+7;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC76606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 10:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jTszlA+7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=jX
	H8g/Cxzu2KWxnS8+md4MMsmW9sJtpjQqmVA0bN3T0=; b=jTszlA+7DisJJ+YCPs
	dvSyNPe6gGFCMAEC7szDw5aFRqJ7zpik5QWEedP+EPZ8emADIuLSzXKy7YKpm4qN
	LQn25SuHICCY9bMawAupJBQ/P0YqU2G5qxhdE6x0YjIHWMhJAGs/y0eqP0GwOoiV
	fZD5ee2ct3/Wsgjsabxc8gOJ4=
Received: from shaos.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDnd67SRy5rJN5UNw--.46989S2;
	Fri, 25 Dec 2026 18:39:15 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: netdev@vger.kernel.org
Cc: chunjie.zhu@citrix.com,
	xuanqiang.luo@linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	xen-devel@lists.xenproject.org,
	daniel@iogearbox.net,
	idosch@nvidia.com,
	justin.iurman@gmail.com,
	almasrymina@google.com
Subject: [PATCH net v4 0/2] net: bound IPv6 checksum extension-header walks
Date: Fri, 25 Dec 2026 10:39:14 +0000
Message-Id: <20261225103914.2552772-1-shawnq1@163.com>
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
X-CM-TRANSID:QCgvCgDnd67SRy5rJN5UNw--.46989S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Wr4DGw18KrWrZF1fur4rXwb_yoWxKrbEvr
	yjqrs7X3W8AFW7W3WUWrs0k39rGry5CF9Ykr48Jw1qvayfXr48XFyxAryqvF4kGFZIvr95
	urWUAayav34j9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU15rcDUUUUU==
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0BNsemsuR9NXqwAA34

Bound skb_checksum_setup_ipv6() to IP6_MAX_EXT_HDRS_CNT and cover the
boundary with KUnit. Patch 1 keeps the done check in the bottom-of-loop
guard, so a packet with no extension headers does not increment the count.
Patch 2 removes the CONFIG_IPV6 guards and checks that a long nonlinear skb
is rejected without being fully linearized.

The long test uses a 65,534-byte Ethernet frame: 14 bytes of Ethernet header,
40 bytes of IPv6 header, 8,184 eight-byte extension headers, and an 8-byte UDP
header. The checksum helper sees the network-layer skb after Ethernet
processing.

Tested: UML net_core KUnit passed all 33 tests, including the exact-limit,
one-over-limit, and long-nonlinear cases.

