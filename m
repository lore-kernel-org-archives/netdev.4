Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259053;
	b=XEmi/Q2jH0uqrD+5GxFROvsNScJz7/KpGCpx7l/UZgJnL5R5Kv9UXrcud1JPwnEm/fPU
	 2h8oDI8/ZC5Om09Ms6vszWPLiGUrTL8F4tFuNUZCWwTtvwapS0XKMR9dYvyxOBUkpsFD2
	 YUFImZvROTadAtId/EFzI5goXT2s5rbfA7z4y/m4Xpc6UkZRt1UpJhTkTQwWBCXf9rte0
	 m3AC0gjI8G1EcOthXs2QjcHufzb/fWO97UkH5L29zMHIKvFBrN6GqNCU+mUA+SIBsWcIh
	 2DXjW095OXhaYyIBP8GjmtYfOzKiXoEr0D3WE229wHU8OuyKFFjilmCob9Pp3n2uddg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259053;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ENP4mDdyFzjGsjfqhaa244raC8ZvEw2UMyslF5bEkOU=;
	b=4eI9/e6PMXTqsgEBD47MZ68JeI5Iu2wiA7CSIiIiC8O6ob8zGzpBgKYMky6O61+XruEF
	 36XJwVTLg1omWuK32NHgWEDZwgcQmcIW60TKNvuZFKL2qDRVFT/pGU7cqB+ru7ratKn7X
	 rbylhpfOw2PpozsyrA/Lz/hqgFMYbcqjfdW7MZWVf7HrWEdw6WF1UlVdQekuXroo1Wz7L
	 r3A53cSIC6cJaY0VNo5cWUnIdUtedzO9kCkvxFjgjdosY4AIlfOkdiCopiB57cvqX34iD
	 KrcDyBcdh19zLt6IrJCV+D4EFXthXiHr8QiZepo5ULp48QC5iuVQCpnxyt445BXN5rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LiAWk5Ca;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 165FA606A685
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 00:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 165FA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LiAWk5Ca
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796259053; x=1827795053;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ENP4mDdyFzjGsjfqhaa244raC8ZvEw2UMyslF5bEkOU=;
  b=LiAWk5CaJZzDMOZjlcd9orm1eMteNf5C2PuoS0KaHuIIES0UR9eaoqu6
   VJ3B2q09arAwigfJbb5W1kBWHXLCPxqpJARu6Fx2468B2iLaPf/68MGtp
   ntQyoGLAv2RBAAWo9QIcfjlBk1tHgN6Zh6zxUuCDfnAlU8s55J+meflTS
   AVhHodSo/QMlWqJOIp2BSgrEO37ZioXbays6Gr+hZEl67TxYxYinvfpBt
   1yxUW7d5loFMBqoWCeshWC1Rqfo8XJpaQTexB54v4z89OXEeRRvWWtcOa
   BZhJZhGxlvrm53vZ0YnLuw40lqTrBRidpBMHcA1Wnk1JH52ChEIg4V3TY
   w==;
X-CSE-ConnectionGUID: DwG9dMPyRVGR6+vyD7HbdQ==
X-CSE-MsgGUID: dwaMEXVRSGmGsd1AXaffeg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5206754"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5206754"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:50:52 -0800
X-CSE-ConnectionGUID: Huce3ScCSnOiwdkKMheXRw==
X-CSE-MsgGUID: Ao4vXiMwQ/qllkGw23q/AA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="14192001"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by fmviesa001.fm.intel.com with ESMTP; 02 Dec 2026 16:50:51 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>,
	anthony.l.nguyen@intel.com,
	dima.ruinskiy@intel.com,
	paweldembicki@gmail.com,
	syzbot+e0abb1d45ac291ebebeb@syzkaller.appspotmail.com,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH net-next 4/4] e100: prevent shift-out-of-bounds in EEPROM access
Date: Wed,  2 Dec 2026 16:50:39 -0800
Message-ID: <20261203005042.348952-5-anthony.l.nguyen@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261203005042.348952-1-anthony.l.nguyen@intel.com>
References: <20261203005042.348952-1-anthony.l.nguyen@intel.com>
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

From: Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>

When reading the EEPROM address length, e100_eeprom_read() can return
an invalid length. This value is then used as a shift count when
calculating eeprom_wc, resulting in a shift-out-of-bounds UBSAN warning.

Stop EEPROM address probing if the detected address length exceeds
the initial address length to prevent addr_len from underflowing.

Validate addr_len after reading it from the EEPROM in both
e100_eeprom_load() and e100_eeprom_save(), and return -EIO
if the value is zero or greater than 8.

Reported-by: syzbot+e0abb1d45ac291ebebeb@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e0abb1d45ac291ebebeb
Signed-off-by: Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
---
 drivers/net/ethernet/intel/e100.c | 29 ++++++++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/e100.c b/drivers/net/ethernet/intel/e100.c
index 29960762e64a..cd8190386652 100644
--- a/drivers/net/ethernet/intel/e100.c
+++ b/drivers/net/ethernet/intel/e100.c
@@ -744,7 +744,14 @@ static __le16 e100_eeprom_read(struct nic *nic, u16 *addr_len, u16 addr)
 		 * complete address.  Use this to adjust addr_len. */
 		ctrl = ioread8(&nic->csr->eeprom_ctrl_lo);
 		if (!(ctrl & eedo) && i > 16) {
-			*addr_len -= (i - 16);
+			u16 len = i - 16;
+
+			if (len > *addr_len) {
+				*addr_len = 0;
+				break;
+			}
+
+			*addr_len -= len;
 			i = 17;
 		}
 
@@ -765,7 +772,15 @@ static int e100_eeprom_load(struct nic *nic)
 
 	/* Try reading with an 8-bit addr len to discover actual addr len */
 	e100_eeprom_read(nic, &addr_len, 0);
-	nic->eeprom_wc = 1 << addr_len;
+
+	if (!addr_len || addr_len > 8) {
+		netif_err(nic, probe, nic->netdev,
+			  "Invalid EEPROM address length %u\n",
+			  addr_len);
+		return -EIO;
+	}
+
+	nic->eeprom_wc = (u16)BIT(addr_len);
 
 	for (addr = 0; addr < nic->eeprom_wc; addr++) {
 		nic->eeprom[addr] = e100_eeprom_read(nic, &addr_len, addr);
@@ -791,7 +806,15 @@ static int e100_eeprom_save(struct nic *nic, u16 start, u16 count)
 
 	/* Try reading with an 8-bit addr len to discover actual addr len */
 	e100_eeprom_read(nic, &addr_len, 0);
-	nic->eeprom_wc = 1 << addr_len;
+
+	if (!addr_len || addr_len > 8) {
+		netif_err(nic, probe, nic->netdev,
+			  "Invalid EEPROM address length %u\n",
+			  addr_len);
+		return -EIO;
+	}
+
+	nic->eeprom_wc = (u16)BIT(addr_len);
 
 	if (start + count >= nic->eeprom_wc)
 		return -EINVAL;
-- 
2.47.1

