Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411421;
	b=iuM6P5oNKiFVl6U69QyqAOE3T/8ON/kk4nquq8Th/csYIIn9GwBE2P5JXnVyajJ0cor4
	 ZApHqhk2AwqS5ya0MFWp7rDjLKAngfeyFkiDY2pXigzCy09aOo2kmHhQbDF0r9A0XpNil
	 n0+/higtuovtU791lURmv22xSWf19Z4S0QhTNXfXbKMHxoh2kR4692FkCnZR/ordOKway
	 +JrmCLdw+//UmGMmbfD2KlvWvHjLn6ezikvIlHknYTnpacWS9mhoo8peQImP662QXun9i
	 c5sPPLvkvvqnRF+Bh8f8TM07TmuMM9Cjqh2os+wMlFDATQgFmJcNIWDqZ1IeYxdG8EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411421;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=CB1NBqF2KAYQLD9Sao+b7u77uRI24LO4wRGD7t+wtG8=;
	b=Z1RZN91MXIQ+IemeaoTQ58S54WwMNmbAAj4z5BSg8ZWHbtr28uTdK6uqtdSTK6xJ5oke
	 uXcAi3Xku31SDaFCjNZ53eLjFifooHogMG6C4qHD5gfN16anb3iROlngflS3bqNvQbFlx
	 SeQkpj5ZIuZWQovEGk5ZwQLH5YNj2NvxHifipkvXbyASTRjMeOfZqk7Zo7APqjKle2+wc
	 UNQ5FETRUb8uVt3ZWenk6JCqWBwMNit4hDnxEiiKE6CakDHn3lCwMYVwaygLBPrPIPTy0
	 cYG9hX9KJKKJDntdF6q0MtQK5rJyxiIO1kDJN4HuVgHi/JiuW7Ob7GiNfokswdeHZ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jKGbWvIV;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AFD606A320;
	Wed, 16 Dec 2026 08:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0AFD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jKGbWvIV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=CB
	1NBqF2KAYQLD9Sao+b7u77uRI24LO4wRGD7t+wtG8=; b=jKGbWvIVVYJmM0LRL8
	uMbhOrl9Y59wsjaPmMY8oU3dFVW4DiqFtKG9CkXyxcIkf3yYsIWPtM5mdXyCCJTi
	itNBgpIZEUCddV9ytzVsgGqiLnDgZ+YTVJeBkhrgUs8tab0UDb83uWFfYPOadhT5
	12TEFnpF14IZqIpLD0cFvBy2E=
Received: from GHT-5854251031.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3P9MsUiJr1CNnOw--.57435S4;
	Wed, 16 Dec 2026 16:56:24 +0800 (CST)
From: Wanquan Zhong <zwq2226404116@163.com>
To: mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org
Cc: Wanquan Zhong <zwq2226404116@163.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH v10 2/2] net: wwan: mhi_wwan_ctrl: add ADB channel support
Date: Wed, 16 Dec 2026 16:56:05 +0800
Message-ID: <c012e36daebdff47e0b5affeaa76172c05682e2d.1797411130.git.zwq2226404116@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797411130.git.zwq2226404116@163.com>
References: <cover.1797411130.git.zwq2226404116@163.com>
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
X-CM-TRANSID:_____wD3P9MsUiJr1CNnOw--.57435S4
X-Coremail-Antispam: 1Uf129KBjvdXoW7JFWkXF4fur1xKr4kCw45KFg_yoWfCFbEg3
	4kXF9rJrW3Ja40kr42gF43uryftw10qF4kXFn3trZavry7XFy7W3WkZr4Dtr90yrnruF9r
	WrnrWa4Fyw1fJjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sR_2Nt7UUUUU==
X-CM-SenderInfo: h2ztjjaswuikqrrwqiywtou0bp/xtbC8xkGXWsiUjlSRgAA3H

Bind the MHI "ADB" channel to WWAN_PORT_ADB so userspace can access the
ADB port through the wwan subsystem.

Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
---
Unchanged from v7 2/2 (Reviewed-by: Loic Poulain).

 drivers/net/wwan/mhi_wwan_ctrl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wwan/mhi_wwan_ctrl.c b/drivers/net/wwan/mhi_wwan_ctrl.c
index a31d8540fbb8..50a3a940357b 100644
--- a/drivers/net/wwan/mhi_wwan_ctrl.c
+++ b/drivers/net/wwan/mhi_wwan_ctrl.c
@@ -263,6 +263,7 @@ static const struct mhi_device_id mhi_wwan_ctrl_match_table[] = {
 	{ .chan = "DIAG", .driver_data = WWAN_PORT_QCDM },
 	{ .chan = "FIREHOSE", .driver_data = WWAN_PORT_FIREHOSE },
 	{ .chan = "NMEA", .driver_data = WWAN_PORT_NMEA },
+	{ .chan = "ADB", .driver_data = WWAN_PORT_ADB },
 	{},
 };
 MODULE_DEVICE_TABLE(mhi, mhi_wwan_ctrl_match_table);
-- 
2.53.0

