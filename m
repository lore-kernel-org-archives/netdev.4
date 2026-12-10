Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868263;
	b=mEvCtvsaoVaPEpd53A78G4C3hVjainomi4a7+eRwLA20jThI55+qlfpJl7zxGc8+M9fw
	 tKpgiawTTWqRIOf18QHpZM2a40CsHlZNymqsRgKIMchmqra26uhHpWFlGxFNbnb1D88sp
	 CDQpW7HUbE6430Xe9MnrgJL72Fx2svPjlU4swqp8qpWzyKliR7d4KAPhQgDCA2PhB8uoj
	 9H6+x2PhHtFWkY0ji4W1FhbNATq9L1Nu82T4Ki7W5ifjvWdc+0QaqUWKsTaPBsHKpHA15
	 4bzHHkfyqSCAoROU16YGp3jB8KNLoiDRbXH4utbus6ePeErxMOm/ji417hG+eqgLSiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868263;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=CB1NBqF2KAYQLD9Sao+b7u77uRI24LO4wRGD7t+wtG8=;
	b=TMSIinQ5mjRVODtm9B9FSXP2dX5Qb0dg13+2Bm9HPcHVODELFCdYReTJhvXtWQ6k4wsg
	 bwQws5XlBYYWFKZCOVrmemIvrWgO3CR7+zBE43g7dTsYqg1j9/7QdwL7Gx/IBiXfV4yRj
	 qXhEXotz05lnWGtSqlbawwTBxV0XdweDjNPZSlXAokuo6Pi5vesR+V7qNWtnlA96Z9wVj
	 H+X0l4+sx2VfE7JJYW8AN+8l7mTM0pJumVWsm2p0c/YE8m50ah9kPffFOFUB5iVEBSFr6
	 yqsxfl1l1upMtJx8j44o5X50e3ddt79UiGMCfDn0j89dwjcTfFnOX/tlqa06rhClHsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FYUXpmkf;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D7E606A31D;
	Thu, 10 Dec 2026 02:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69D7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FYUXpmkf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=CB
	1NBqF2KAYQLD9Sao+b7u77uRI24LO4wRGD7t+wtG8=; b=FYUXpmkfgZ7xy7cSwU
	MsPE1SVgnGVI5soHE6Q8PcYVOeO3BgmPcomeCIRm8hMNWeU+Jad7tto4g+1l5A6I
	sZb8yBk40pJiJmtM4ZLcoBJLb9PlWbGJUGDpV3s/HxOt9SCrDHdzhet2EAqnR5qC
	aFtgYZLyud4kgPg/z2M3pvaCE=
Received: from GHT-5854251031.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3H+53CBprjvK+Og--.49129S4;
	Thu, 10 Dec 2026 10:03:41 +0800 (CST)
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
Subject: [PATCH v9 2/2] net: wwan: mhi_wwan_ctrl: add ADB channel support
Date: Thu, 10 Dec 2026 10:03:34 +0800
Message-ID: <e314218dd6adc78440267847ca3e65e440b8157e.1796868087.git.zwq2226404116@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796868087.git.zwq2226404116@163.com>
References: <cover.1796868087.git.zwq2226404116@163.com>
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
X-CM-TRANSID:_____wD3H+53CBprjvK+Og--.49129S4
X-Coremail-Antispam: 1Uf129KBjvdXoW7JFWkXF4fur1xKr4kCw45KFg_yoWfCFbEg3
	4kXF9rJrW3Ja40kr42gF43uryftw10qF4kXFn3trZavry7XFy7W3WkZr4Dtr90yrnruF9r
	WrnrWa4Fyw1fJjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sR_2Nt7UUUUU==
X-CM-SenderInfo: h2ztjjaswuikqrrwqiywtou0bp/xtbC0R2C2WsaCH16KgAA3D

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

