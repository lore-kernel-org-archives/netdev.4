Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976760;
	b=NsuizeHJ4B/sXz+0cPv7BuDWXzpKpXJpKCquyHSaDy4/rK2rqU3xf5ulV0ySVp5SLjJn
	 cXlNFBy+Q9KvyKxAYN4KoOlXP7XypZVXQ8h+gRPoh9K+OPZVel8s9IxuqXBTBIepr9vqZ
	 tElLm7lokqVbf8I/Eq3kj99OHBtI0XX3+mNpF0qFmx1FzmN16I/6YO7flfNLXdksr4cQT
	 9VmeT+TrdWeWp9ZG5THRjGWGXNUh3fpaPVB6QWy5lR8g4WHvsr33BpAaV2R+fedJwk0pt
	 MV6j3/DkUOcF6SHjltvOqm52CgkbP7PMoOD3axlKibO1AEu1t6jyCQl4giA1BhvUoJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976760;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=LaLz8/qbU07XZAwbMeISmPo3z9sNtk5TMLSbMdHsm3A=;
	b=IjdV1oYOeK7fPBwOr7DQbJPOYUOXiZfDXOirNMcURGNtRLwOyIndqhbkSaSAnPFfiX0y
	 kTKgSXT1ub8c+5JQfV/El7WLhkvE0eP6YyON9TUmtCt75e1pdARCEHydKkq/gxXO43GFh
	 036sttG5Ou2jGkDxTexcBRwGu/VDYvYZ+oDMghRrH381pTCRQUzeuDnnvByLzs/MfhkEJ
	 DiSxWCITDl9Cdr+F6vec8aeFCQ4nfE+ytQnFg4fB1uw8tu2FozNzVUTKjkeChOu3XKHvV
	 HZWVmZS6v/1dCBjAeM6QEpEF71KxqfdILSlpyEdJIj2Cfc2mAvAaEWfD6+Jy3gAz/oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=net-swift.com;
	spf=pass smtp.mailfrom=net-swift.com;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643B0606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 643B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=net-swift.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=net-swift.com
X-QQ-mid: zesmtpsz7t1796976719t6f10cf7c
X-QQ-Originating-IP: t+NyjAvO8woWoQTCHRcRmLngu1VPr+58+7PU4ciguPM=
Received: from localhost.localdomain ( [115.204.248.63])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 16:11:58 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15654198923580525611
EX-QQ-RecipientCnt: 11
From: Mengyuan Lou <mengyuanlou@net-swift.com>
To: netdev@vger.kernel.org
Cc: Jiawen Wu <jiawenwu@trustnetic.com>,
	Mengyuan Lou <mengyuanlou@net-swift.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	duanqiangwen@net-swift.com,
	linglingzhang@net-swift.com
Subject: [PATCH net-next v3 3/3] net: wangxun: expose VF stats through ndo_get_stats64
Date: Fri, 11 Dec 2026 16:11:29 +0800
Message-Id: <20261211081129.31638-4-mengyuanlou@net-swift.com>
X-Mailer: git-send-email 2.30.1
In-Reply-To: <20261211081129.31638-1-mengyuanlou@net-swift.com>
References: <20261211081129.31638-1-mengyuanlou@net-swift.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:net-swift.com:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: OPDztuBmyej7Ypn2y/jP/YlEa6tYk2vwJKsIP1kdX6ttZ5nL40jizIxL
	x5/vF9mU6qFScQYgFKzfTXbNBaIa7+qklXeiFxFUHCR6Rm50OjQcbXWbqJ1oGYBTecgDU6G
	EHXEKjnp32HrEFvmgZe/K6zW9yhbbYeiIvKZ/9ylzpCYXpNh6nvyZ1J3/SFJOfuc+Pv/H0K
	+Y9+B0sX0a9hZgGXA7zOyPHN+tc8TuUd1nQCz9N1R207D2XDSH2mxY8bH2sTIYb+0wi3YoX
	D28hX6RQ8Sya1/boWy+mYn0iv9gHCKdPTFOG++r5+VhR5OndlvagoqRKFe1ynjZXajHp7Jo
	CiPifzZP7XjnJZxbcmwSU+ycs6EdWUKlLxkx7Z7TR+RBRIPHdtneNhiqo2g4PZRb536ynYK
	Ex4sxzX6mFOO4YLsD9BwI9HUr3JOX68x7cM4IEF4fQj9BILfX2PRGoAtyH+A9CriHc5gCMZ
	9HCUcmaWrbvv12zdQCePObVZ504ec+5WfNu6Dalbe4sygmAP0hwy/tyEUmZFn9RJlfBlmsR
	kkk/SeGrafW19NX2rVlGegnQ1FGaSsYaoERtHD/+rD4VpX8pyA/uTJPKK8aQm5Z03n/PVMp
	VOYQHzaFPplptZP/AGeTd1WwpmlMAAJd5G0t6UYxgb3MAn37qdKJGSAV/e35I/Kt3p6grdt
	aQAU14+lK0+a4KE4+NVnyyicvzgPwAr73Xb5DZVNb7KwGhcz0l+06W/ojNnjKU6AYqc9uzf
	CSpE3fnmJJ9GddBk/JErbhXaDQuBTiadvRNcUS8t2rvq+7JUgSOvhFOBbcb1+Hqs7vjen/n
	lkOO3QBpj9DvJ3Vo0/FFlk677qKa/nc+3HT8Pzow79v3GqWFa4yVkII3+j7fBSqsBM7OFH9
	uFkkQEXD1lLcNBCIanf2a6zytsqTeEfv0eGGAORiIlK/LuO5mFxESll5Fd/LLmdgfVQQGBi
	JDy6icBlqeKJDaGh4sB4iZWDvsE4kEaXKHfZKRvQVA4hp4uMSrcm7sZPFJlf1EzoeRMs2c0
	SsJpySO2kZSqsHGmeSRNqKpo3hljeLpShMg6yOMPfw/uZ5vYy36dA8yF/xTzmDLZUTb3lKK
	/1Dn+MEaMnEdg+e7sFXDaxaaKgXbnvacKATYLaM7WdNg6o6frN8fwSGoRj9ovh7+LeT3KhY
	v5YQuHcPGGBUNAYtUz+W21xc+Q==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

Register wx_get_stats64() as ndo_get_stats64 for ngbevf and txgbevf, so
their standard network statistics include aggregate RX/TX packet and
byte totals summed from the queue rings, including values retained
across queue-vector reconfiguration.

wx_update_stats() must not touch the PF-only statistics registers when it
runs on a VF: they sit in the PF register block where an access from a VF
hangs the system, as commit 694de316f607 ("net: libwx: fix VF illegal
register access") records for WX_CFG_PORT_ST. The role comes from the
wx::is_vf field that commit cfb957f31984 ("net: libwx: determine the
device role without pci_dev::is_virtfn") added; on a VF,
wx_update_stats() leaves the hardware counters alone and only refreshes
the software aggregates.

Signed-off-by: Mengyuan Lou <mengyuanlou@net-swift.com>
---
 drivers/net/ethernet/wangxun/libwx/wx_hw.c          | 2 +-
 drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c   | 1 +
 drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c | 1 +
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/wangxun/libwx/wx_hw.c b/drivers/net/ethernet/wangxun/libwx/wx_hw.c
index ee2a6ad8b801..5463ca426fc3 100644
--- a/drivers/net/ethernet/wangxun/libwx/wx_hw.c
+++ b/drivers/net/ethernet/wangxun/libwx/wx_hw.c
@@ -2981,7 +2981,7 @@ void wx_update_stats(struct wx *wx)
 	wx->restart_queue = wx->qstats_base_tx_stats.wake + restart_queue;
 	wx->tx_busy = wx->qstats_base_tx_stats.tx_busy + tx_busy;
 
-	if (!update_hw_stats)
+	if (!update_hw_stats || wx->is_vf)
 		goto skip_hw_stats;
 
 	wx_update_xoff_rx_lfc(wx);
diff --git a/drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c b/drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c
index 6ef1a51683b6..131d2f042dc9 100644
--- a/drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c
+++ b/drivers/net/ethernet/wangxun/ngbevf/ngbevf_main.c
@@ -48,6 +48,7 @@ static const struct net_device_ops ngbevf_netdev_ops = {
 	.ndo_start_xmit         = wx_xmit_frame,
 	.ndo_validate_addr      = eth_validate_addr,
 	.ndo_set_mac_address    = wx_set_mac_vf,
+	.ndo_get_stats64        = wx_get_stats64,
 };
 
 static void ngbevf_set_num_queues(struct wx *wx)
diff --git a/drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c b/drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c
index 600ada5d07e3..b6eb37f5d1bf 100644
--- a/drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c
+++ b/drivers/net/ethernet/wangxun/txgbevf/txgbevf_main.c
@@ -44,6 +44,7 @@ static const struct net_device_ops txgbevf_netdev_ops = {
 	.ndo_start_xmit         = wx_xmit_frame,
 	.ndo_validate_addr      = eth_validate_addr,
 	.ndo_set_mac_address    = wx_set_mac_vf,
+	.ndo_get_stats64        = wx_get_stats64,
 };
 
 static void txgbevf_set_num_queues(struct wx *wx)
-- 
2.56.1

