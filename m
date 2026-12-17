Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521224;
	b=nxZ4dXxZKP+JILcVbAGYXDxfVwDJLHzM1aHvTKG4+KuReoAJ7sFy8R0ODfR2b1+YNEMH
	 XTn4nVjXkUNsguwOEw3fslCE9cFnmuve95sa25K6TkRLuoniCdCMubFRLyas0pf8vcQ/m
	 EydnpT+9KfjiGpdufJuE0BmJYw50f22WGvG1Qw/8m9lFdsfW/xfzYza3UBnqMnCyHe3Ax
	 lb6rGTl57lQf5SnBxtjWc+G5tmWNKW8bFt9AxuyepwU8qiN/QsjrvAOfIyUpHwyUUp9Vp
	 +f5DRemUYY/xzVv5vCAuyj5wnEMB/SKGd3Z92afPIgNqx9C/U8FqMtbdxDS10V8YMsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521224;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=mKVkkjKmzY1C2s2nYjLUJ7ZxzaihSbeoxjw8joD5b4k=;
	b=yYqICM/cJ/Ykd9huL+tjjhzEDQAnzd83eIc7hDRyWOtQ6HXXyY+JbJcjaKobulif24iW
	 qXP2cO/6qZJMjhlddoYUFb5Jm7/E8US0PmeWdPqzkuy+2pOajflW2GRT9QbNNP8byuSPQ
	 wbO5sUL/0UHmpRtYPoel+18CUTzdJ2gaLWUcssX5lRWShe8jTNZ2ohH5069n8PXIgt2Xf
	 IZFh54DdNyn4Tpz1HjkPrBYnlMJwKNLU4iGx64wXFP42fAVetF2CUbID6+TaSmhtipJDL
	 EicB3ybvqK3qSl8THri52i4qzay+8KheuBf6oaQGhAITzKhLYrjvNyDLzj1b+AJry9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=NTtCLdns;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0971606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0971606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=NTtCLdns
Received: from PC-202605011814.localdomain (unknown [221.228.238.82])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71523fe39;
	Thu, 17 Dec 2026 23:26:54 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Jiri Pirko <jiri@resnulli.us>
Cc: Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Kery Qi <qikeyu2017@gmail.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	Ziwen Wang <ziwenwang@seu.edu.cn>
Subject: [PATCH net 0/2] rocker: Fix OF-DPA FDB timer and port lifecycle issues
Date: Fri, 18 Dec 2026 00:26:44 +0900
Message-Id: <cover.1797520957.git.runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa2849d0adb03a1kunmb079372c28c6
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGR9MVksfTElOGBgZQkpCQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUpVSUlDVUlIQ1VDSVlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=NTtCLdnsbtJlaA0X4uDcw9sCuYm4ZVOizhru0PvJJ8jx6QjNFc/DRT3TvcMjw5reiDnZgq8FbDCitdjELJPlRA6wvsQBqgA6fG1f649jM2PsfJD+2VAduDJlKjVLJvYK1T2/pysVD+8FyhNaCF6E8n+Ra8jJs2mCTBieJtAfmAU=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=mKVkkjKmzY1C2s2nYjLUJ7ZxzaihSbeoxjw8joD5b4k=;
	h=date:mime-version:subject:message-id:from;

KASAN reported a use-after-free in ofdpa_fdb_cleanup() during PCI
removal on a QEMU Rocker device. Patch 1 drains FDB users before freeing
a port. Patch 2 initializes ageing_time before arming the FDB cleanup
timer.

A QEMU test completed five PCI removal and rescan cycles on a six-port
Rocker device without KASAN reports. It used an earlier candidate that
included both series fixes and a separate ageing-access annotation, so
it did not isolate either series patch. No physical hardware was tested.

The two-patch series was built on net/main at
41c6ccdec670217047a390d35c2c86289a7cb470 with x86_64 allyesconfig and
allmodconfig using W=1. CONFIG_WERROR was disabled because GCC 15.2.0
reported unrelated warnings in the baseline. Kernel selftests were not
run.

Runyu Xiao (2):
  rocker: Drain OF-DPA FDB users before freeing a port
  rocker: Initialize ageing_time before arming the FDB timer

 drivers/net/ethernet/rocker/rocker_ofdpa.c | 34 ++++++++++++++++++----
 1 file changed, 29 insertions(+), 5 deletions(-)

base-commit: 41c6ccdec670217047a390d35c2c86289a7cb470

-- 
2.53.0

