Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576444;
	b=YWgmwyq6ICfRzFmqQzgVWMDn9Tv/YUgKpG33KDhTxAUUVpH+hwaCFfxUPMFsfSUUcqqa
	 BzpfFxvyE0dkw47/LSz7aJ9qvQvPuc+/jgcr5YLkZR6N+Ev0QwG4X0+fX1Hj77ATLJdJS
	 GQppkzysEgtn0OBbwep9QXFGaj5aMqbN9x5QmGtHBB+udTaAjn3+e3wiOfN1HkM35GZrH
	 8RyvftICDG/cvBDSl8PpCZTP0TneiG7eyp2HtJFzfeYKSsPyQoeDLEf1cs5fXDxnCG644
	 f9y0x5cWZ+jr9CWg1y25YyOm/SD69GZ9hHN/9Nn8zrTyxqryB49wYtsZrrFjjltSIGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576444;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=bY6YT34eooBORRY12AznFISQpKaYVai9ziQiGhtOGX4=;
	b=sa6wJPR7Ri5GhW2Syu7Fr2GD9Jsd69NcDh3nrqkt5xNw5u5qqsBdFlZW4Sjkpwv06+oe
	 65bjfCPzRFeGCcqHmV0t1LYarWVTOqTYDhkij8R9EUy+9QnNl0cPdygd2OLVlIQ9p8Vz2
	 BWz5dNUymwbvy11+dj7y2wttECd5OWLa4ZKAt6+WHGoBqlSQk/ObwKgBcUz39poG+K1vR
	 yf2yB6hLLlKE6IRwuqClXqctsBH51TXCwR+AJQocv7I/aaW1fDJlvVq21izX3PdQ2pt3k
	 IxdirR0hceB1uCro89vV8+qAsRZZSRHt2as8++N6pJ6/rSqN7s9eBoU9Y5pNK0Fs01w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=net-swift.com;
	spf=pass smtp.mailfrom=net-swift.com;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D482606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 06:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D482606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=net-swift.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=net-swift.com
X-QQ-mid: esmtpsz10t1797576400tf51a38b0
X-QQ-Originating-IP: oOYCEsDn1O6n0CqvUwTroO8IFEwLPWoCkii7Q/ywo2U=
Received: from localhost.localdomain ( [115.194.178.82])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 18 Dec 2026 14:46:38 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 17172364781794107505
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
Subject: [PATCH net-next v4 3/3] net: wangxun: expose VF stats through ndo_get_stats64
Date: Fri, 18 Dec 2026 14:46:23 +0800
Message-Id: <20261218064623.7307-4-mengyuanlou@net-swift.com>
X-Mailer: git-send-email 2.30.1
In-Reply-To: <20261218064623.7307-1-mengyuanlou@net-swift.com>
References: <20261218064623.7307-1-mengyuanlou@net-swift.com>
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
Feedback-ID: esmtpsz:net-swift.com:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: NwZEY09ZZGEZhvZUkaNfdIk9KLbLTtKdM9ukSjeH5gQNxPvHLRuo7/F3
	wBvo6vJe92q7T/vZygHjgUfrIV/7WpxNOO4hA0syYxozITYazlUMX7EgyczD2iURekraAF7
	mUi3ma0B0nXYv6RZFqihn8pJF8pocWbwL3nWZGIju6wxSIVz9ss+lmQ2t8j0YGxYBo5WPmE
	NcryICICTGRMm1JQPMi/YKDbB6QvXPB+zGW5LXk4lv++YrCpSXY772A57s9viiFxnVPK5Mw
	44Mvp2LPwQXyKGz60bglNfrQfAwN8or6CQb1G06jn8o2UTVYKr6/uwRWzhDby0N88GzaUYl
	xQlNtUZRK9HyzaYSIgYzyakPgpDVZ0pX8RTv08uJyGRZbgNOSc8plDl2UW892JDAR+LIUbm
	hhmaOdPFGefLA1esWcU+TDIy2U92EOv6vla2KIH/KTtpoKwSi3stbTAd4il+PDaIzYsu5LW
	ODYyeWCNX/XI7mwbWh1rfz+Zapz7mbsPXAghJj5MWBtKzzd5T4om03LFPaZP9GqGuBwsq8M
	f199pehPA53LpkC/P91bOWm0CfejWq8xgRkjTsbPWJ+gSqWxQQXLd/XmMbthvw4HFRbCJGH
	6vtX6WWBcIw8rbsnoXU+KbaDfDBlcOkKf8VU772D+1ANrwE18kAajQ56kQQjgnxYN+Js3Zo
	GDs9a7GDgrOY/9lTz+9ipi7T69rWIw/lFpLJiEQvegZ4SI6XjRFIQyjTMob4rrAX5VMuzZS
	yXZAF177xSv9HzOCzMeb8wGUlg2Yy0cHvFxBxc5O3CgK2KJhyjWWixjbpVz+mLMkGBQuZuz
	HX4JJLW1hxjOaVJXKZmLrVkZMwyeOrT16tCUW4gbabNVG0c+vUwZaGQJkvuE/wdgJTwRonQ
	mkGLBuj/2Y40Z7jdlssJh73aZcPx+bc6B0Kfj2eOrc2+xzAhp6LRTW8a4n6mWjNjvXQZ4jE
	ANlVTL6YrqhiNawEAOdH5a9YnnxsGAUr8CyKNEGtS4wVpg1QC1T0t+DWLXvTHN1gOtXIBEJ
	O9UhmOAt7RhAAWIEYZLwAjYNzr8PgMTCwmsvf7lbia6ywdpLfetnSYEd9gy8A6BqmaJeMCn
	Q==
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
index 9618ea3f8a4a..dd36fbd0f28e 100644
--- a/drivers/net/ethernet/wangxun/libwx/wx_hw.c
+++ b/drivers/net/ethernet/wangxun/libwx/wx_hw.c
@@ -2987,7 +2987,7 @@ void wx_update_stats(struct wx *wx)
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
