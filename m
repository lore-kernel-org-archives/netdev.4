Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814936;
	b=U/hGR0Y0vC1X4rXZyEzsHpAJnc7szPyFa+fQtmxWymxf38B/boi8z3X8PA9nc8lhWW5P
	 gYDYAB42nKp/bcePv1tDr7rwJbwWTQOaZ9Z9VC35hwDeF5OSG2mmf1X9ZGhym6BcEB++X
	 Nrmh3kFlcI1ab/KllVVGXBLHtWumPdqxB1y+31PXuDAjHBt8ib6i5c5KSJZPEse7kVt5L
	 lkXGyMAreHKjJDi66QehA0figuRME50pVbikUYWvOaRrkn9169mGcn1JMHFSscY04/Pq3
	 9gaDjTFcH1Rv2eqqyfy1f4pLBq3ly4xS81oUsXqaXG1flwryrlZ9wYCAn6sL6Awd/Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814936;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QD98brnA0q25Wmxty1po77UOByprOk2OSK7HPNhhfdg=;
	b=L+WA1e78CjlfwAPVFZ1lggUnv63NoqfpxRXIwWGxtgYqweNaOs5/d18kl9t3VYfwNwKe
	 6yfyF2orECM9abzf5R9RywbAmKQ9E6OWMoSkaDw7TfA9b6GcVqT9km3KFbdxMn6OWdi4A
	 x6gBYu1CBSZxilWzYRuIahEfwju/A8kcSR/X7v0ddHiOzIDL7yz2nUMSEw8kCFrHCloYu
	 raYje1OdFDKV3LXIQTcLp+IZfcV9zS4iwo5vr8x81lx8XYjPF+WYxCuGO9ED1vJlH3KyP
	 SzYYJcXS9JyjVbCCNZ/czdv2JQTmA5mzXSa/QJHMrACtwc+Vj1b6OHJxnD0mIHFS3Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="R6ota/a0";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB3F606A339;
	Wed,  9 Dec 2026 11:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CB3F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R6ota/a0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=QD
	98brnA0q25Wmxty1po77UOByprOk2OSK7HPNhhfdg=; b=R6ota/a0sRFZnZklff
	whXe23HRHs07vIP4nHA21FkxMyE7GeZ03JrWIV1KH5OPzePmxrrWi3oEAlm0vHoj
	iaM5yMeojE7lr1smFvcyZUwsl0nULZoucWkvY23wu82yt9x6crlhktnrIyaRu2D6
	Q/RnhAIav9SwDbN1YLg5y9y9I=
Received: from GHT-5854251031.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDXP0kiOBlrJ5jVNg--.4755S2;
	Wed, 09 Dec 2026 19:14:43 +0800 (CST)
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
Subject: [PATCH v8 0/2] add Rolling Wireless RW135R-GL and RW151 MHI support
Date: Wed,  9 Dec 2026 19:14:38 +0800
Message-ID: <cover.1796814618.git.zwq2226404116@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:_____wDXP0kiOBlrJ5jVNg--.4755S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar17Ar13ZrWUZF43Jr1UJrb_yoW8Gr13pa
	yYk39Yqr4kZry3CF4fZ3yUAryrXan7GrZ0qrWa9w10ga98Jr1UA3yjgw1j9F12ganFyr1U
	twnakrWkW3WUA37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pREoGPUUUUU=
X-CM-SenderInfo: h2ztjjaswuikqrrwqiywtou0bp/xtbC8wQ4j2sZOCSUIgAA3Y

Follow-up to v7 after review on lore. Patch 1/2 deduplicates the
identical RW135R/RW151 channel and event tables, simplifies PCI IDs
(0x2099 and HP sub-vendor wildcards with 2099:1502 listed first for the
QMI SP SKU), keeps separate SP channel/event configs for 1502, and adds
PCI_VENDOR_ID_ROLLING_WIRELESS in pci_ids.h (pci_generic ID table uses
0x2099). Patch 2/2 is unchanged from v7 (Loic's Reviewed-by still applies).

Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>

---
Changes in v8:
- Share mhi_rolling_generic_{channels,events} for RW135R-GL and RW151 MBIM
- PCI: 0x2099 + PCI_ANY_ID; 1502 before wildcard; HP + PCI_ANY_ID
- SP (1502): separate channel/event tables for future SKU-specific tuning
- pci_ids.h: PCI_VENDOR_ID_ROLLING_WIRELESS (0x2099); pci_generic uses 0x2099

Changes in v7:
- RW151 SP 2099:1502 QMI 14/15; standalone 2-patch series

v7: https://lore.kernel.org/mhi/cover.1794905977.git.zwq2226404116@163.com/

Wanquan Zhong (2):
  bus: mhi: pci_generic: add Rolling Wireless RW135R-GL and RW151
    support
  net: wwan: mhi_wwan_ctrl: add ADB channel support

 drivers/bus/mhi/host/pci_generic.c | 127 +++++++++++++++++++++++++++++
 drivers/net/wwan/mhi_wwan_ctrl.c   |   1 +
 include/linux/pci_ids.h            |   2 +
 3 files changed, 130 insertions(+)

-- 
2.53.0

