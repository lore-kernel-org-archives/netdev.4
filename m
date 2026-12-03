Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259052;
	b=sDIU3gALoPpQ3l+UdTANezSr/3cn+tnP7Bh5Y8kAYDo3yE29zHagdoX+1nDyQAqK47jW
	 zWBKaOoXrBHUyKCZ2Kj7KCA9yra9PPay3V6QOK9xAvqqNcmt1Cu0M4BYWz8+Qn+W2ZsSH
	 slnH1KBx2dgE1titUbFxSf9mkRlwD3BxWW5Ni88JUsgSjRRefxf2SV3AhBSNa8fwK6pAc
	 4aLL73tEXUknyLySTBaFPVRSrQMlvZ66o0FtHnSQSmurk0tBPu5TIiTuEmvxar3dLZEz7
	 B4UyDUOAQJ6JhG1ClNClgt8NPpVP1J8L8N1qJEfEHlHHVUHmSYSuT0V4EFYeLbRm54Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259052;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CoVeQHko8eFvrP/kDnxBMdazjSktEkMUseD+nPmeUaI=;
	b=vGDYnXUtsJQM55hDf8vUPzU/0u8gCT7TrnR+zmgp1gDvkXkxEi1mXdmvXTBWpe1jrl+K
	 QMi3+b51hmWXOjIIpMEa/6lwVCjB5YKqLDBnlFY1xcFT1F8HLc3PS650QkzTPVxc8Rr6Y
	 9iK875g3T7P2R7hqsqQQgoD1XEElP83OXGje3/tYm4sqHn7yKtAWp7UtUP85rWGsjdSbf
	 jdwDs99UIkSZ7ShEt3vSoM9/TOcOCmlquxplQewnn4uxi4tRXnq9sxaC/YBSSrFUZgn55
	 nLLMMyjvOAwzBJpgD+VNbNL/XuJdvNIURsH/JIOK45iWRbT+a+8CVyt0OL/ExQdz5ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y+opcy+K;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DD8606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 00:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45DD8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y+opcy+K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796259052; x=1827795052;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=CoVeQHko8eFvrP/kDnxBMdazjSktEkMUseD+nPmeUaI=;
  b=Y+opcy+KhAt+KzqyoRqsZ0CJtUgkDWbids2rC7ImT+mgJf3gqlj95SQi
   zFfBs88pm7/K+d4l+MQLcRBXVBK/C8wLTpSV64UJxg/yN/gUqaWRDginw
   cG/w4Ox3aSpJ2ktAIgGGpp2BKG3ft5xze/8BOrCOu4GQlZrNSTahJtBZ6
   YtYqEk0iUmTr8R7BVLB2KoUihVgdcX2KmXbjN8Nx90VIlTUnGiILN8M0n
   R76jm+AN9hj8oFRLQ+jkkW1+chk1mg7UOla6ojFUkUQS9oiP4pwajy+4N
   NGi9cAKs1VOIZWzVbnv0l2fphLePlsGRuJ/R0P8nOL4IokCCxI3ZAaNrQ
   w==;
X-CSE-ConnectionGUID: qEpItAp1RYagHuCZJ9q1qg==
X-CSE-MsgGUID: sUNqaHHER6GVyhfzkysdaA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5206727"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5206727"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:50:51 -0800
X-CSE-ConnectionGUID: 4vg/Rdk7QZ+r/4U7pmshEA==
X-CSE-MsgGUID: BfteZxDQQQOFTomZvo6wSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="14191987"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by fmviesa001.fm.intel.com with ESMTP; 02 Dec 2026 16:50:50 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Dima Ruinskiy <dima.ruinskiy@intel.com>,
	anthony.l.nguyen@intel.com,
	paweldembicki@gmail.com,
	pavankumaryalagada@gmail.com,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	Narpat Mali <narpat.mali@dell.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>
Subject: [PATCH net-next 1/4] igc: Support ACPI-based MAC passthrough
Date: Wed,  2 Dec 2026 16:50:36 -0800
Message-ID: <20261203005042.348952-2-anthony.l.nguyen@intel.com>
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

From: Dima Ruinskiy <dima.ruinskiy@intel.com>

Some systems implement a system MAC address object in the ACPI table,
using either \\_SB.AMAC or \\MACA object names. This system MAC address,
when enabled, is intended to override the permanent MAC address of the
any network controller attached via a docking station. The purpose is to
allow the host PC retain its network identity in a corporate environment,
regardless of the specific docking station it is connected to. The
expectation is that only one docking station is attached at a time, or
that only a single network controller is plugged in at a time.

Implement seamless passthrough of the system MAC address to the
I225/I226 network controller, by looking up the relevant ACPI object names
and using them to initialize the MAC address. Limit the lookup only to
controllers that are Thunderbolt-attached, as these are the only docking
stations that can pass through an I225/I226 controller to the host.

On systems where the feature is disabled or unsupported, the ACPI objects
do not exist or do not contain a valid Ethernet MAC, the default MAC
address of the device is used.

Signed-off-by: Dima Ruinskiy <dima.ruinskiy@intel.com>
Tested-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
Tested-by: Narpat Mali <narpat.mali@dell.com>
Reviewed-by: Jose Ignacio Tornos Martinez <jtornosm@redhat.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 drivers/net/ethernet/intel/igc/igc_main.c | 70 +++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index 1fb5f3cbe93c..1c7fb61f1041 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -1,6 +1,8 @@
 // SPDX-License-Identifier: GPL-2.0
 /* Copyright (c)  2018 Intel Corporation */
 
+#include <linux/acpi.h>
+#include <linux/hex.h>
 #include <linux/module.h>
 #include <linux/types.h>
 #include <linux/if_vlan.h>
@@ -7106,6 +7108,58 @@ static enum hrtimer_restart igc_qbv_scheduling_timer(struct hrtimer *timer)
 	return HRTIMER_NORESTART;
 }
 
+static bool igc_get_acpi_mac_passthru(u8 *mac)
+{
+	static const struct {
+		const char *name;
+		acpi_object_type type;
+		u32 length;
+	} sources[] = {
+		{ "\\_SB.AMAC", ACPI_TYPE_BUFFER, 23 },
+		{ "\\MACA",     ACPI_TYPE_STRING, 22 },
+	};
+	struct acpi_buffer buffer;
+	union acpi_object *obj;
+	bool mac_found = false;
+	acpi_status status;
+	u8 buf[ETH_ALEN] __aligned(2);
+	int i;
+
+	if (!IS_ENABLED(CONFIG_ACPI))
+		return false;
+
+	for (i = 0; i < ARRAY_SIZE(sources) && !mac_found; i++) {
+		buffer.length = ACPI_ALLOCATE_BUFFER;
+		buffer.pointer = NULL;
+
+		status = acpi_evaluate_object(NULL, (char *)sources[i].name,
+					      NULL, &buffer);
+		if (ACPI_FAILURE(status))
+			continue;
+
+		obj = buffer.pointer;
+		if (!obj || obj->type != sources[i].type ||
+		    obj->string.length != sources[i].length ||
+		    !obj->string.pointer)
+			goto free_obj;
+
+		if (strncmp(obj->string.pointer, "_AUXMAC_#", 9) ||
+		    obj->string.pointer[21] != '#')
+			goto free_obj;
+
+		if (hex2bin(buf, obj->string.pointer + 9, ETH_ALEN) ||
+		    !is_valid_ether_addr(buf))
+			goto free_obj;
+
+		ether_addr_copy(mac, buf);
+		mac_found = true;
+free_obj:
+		ACPI_FREE(obj);
+	}
+
+	return mac_found;
+}
+
 /**
  * igc_probe - Device Initialization Routine
  * @pdev: PCI device information struct
@@ -7272,6 +7326,22 @@ static int igc_probe(struct pci_dev *pdev,
 		/* copy the MAC address out of the NVM */
 		if (hw->mac.ops.read_mac_addr(hw))
 			dev_err(&pdev->dev, "NVM Read Error\n");
+
+		/* For devices behind a Thunderbolt/USB4 dock, look for a
+		 * system-provided MAC in the ACPI table
+		 */
+		if (pci_is_thunderbolt_attached(pdev) &&
+		    igc_get_acpi_mac_passthru(hw->mac.addr)) {
+			/* Set the permanent MAC address. Leave blank if invalid
+			 * to reflect there is something wrong with the NVM MAC.
+			 */
+			if (is_valid_ether_addr(hw->mac.perm_addr))
+				ether_addr_copy(netdev->perm_addr, hw->mac.perm_addr);
+			netdev->addr_assign_type = NET_ADDR_STOLEN;
+			dev_info(&pdev->dev,
+				 "Using ACPI pass-thru MAC addr %pM\n",
+				 hw->mac.addr);
+		}
 	}
 
 	eth_hw_addr_set(netdev, hw->mac.addr);
-- 
2.47.1

