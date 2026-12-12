Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049624;
	b=thAp1hbVREBpU84XUNYf6IWcy8664L7MuC/qwRdNbRnr8QDIW29ck2SFrKUjVa/z4JsX
	 Akd5pfxmzDQaYisM3VguDvM39aM27TtcjoSiqCSIA6670Kh9pWxQwozH8dnLhYoNddUS1
	 xVCFTp1efUNf5bs/qUATfFRV37W2aLUFPKqzJaCSgg6Nbr2YCFov+IzVJ3UcAfpW+z3zR
	 iyg9z0tuzmRuLfLhtoHgYV3Ij7nZaWkVzninw2Qg5dwWlSLOachzpJtTHHeja0Ao7LauC
	 TxD4VItXwEKzMOf8ub8IleYlHVmbDNa8pIelKskxct1XCPF4UFr1dHcSpLwa/tzkjPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049624;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=xv92+WSFWMYk+VZcF6PqEH1VbLNTrOh3zi2xcEjsgY8=;
	b=xH1JuBsLBA5Cz7TN+KGqaFnZRyeFBP0007gibdszIdxRUOkEPdlrkdrPoR7uYrv256KG
	 5Lb3VMKRA61UuX9Wcjqq5On8me9euMASKUX9xSO78RdEdlpSs41LL825E/U22qAGpTBOw
	 DVShNy1j5UlEAyMw2Yf+qi7v/x7gFw70jVto4ARnp6deKvXjzkePwwBk6RNQ2loqIn3V4
	 DrCJsICaHJ6dIHHSWEI2oo28F0VwEWANhqDlkoLYAgfrSINaGVH4Yd5EUF8HtSAwoAdeD
	 tjqTbjuWvQjnPZSWxhr6+H5JIfbMtn90kKTN9ajja4qBcHwXaXzCjp0lcQFJEZOhjRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=N2pdMbm5;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 4FAFE606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 04:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FAFE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=N2pdMbm5
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Anirudh
 Venkataramanan <anirudh.venkataramanan@intel.com>, Bruce Allan
	<bruce.w.allan@intel.com>, <intel-wired-lan@lists.osuosl.org>,
	<netdev@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH net] ice: Reject short IEEE App TLV before the length subtraction
Date: Sat, 12 Dec 2026 12:26:40 +0800
Message-ID: <20261212042640.1706-1-lirongqing@baidu.com>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: bjhj-exc2.internal.baidu.com (172.31.3.12) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1797049619;
	bh=xv92+WSFWMYk+VZcF6PqEH1VbLNTrOh3zi2xcEjsgY8=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=N2pdMbm580hyMuuRVUx4d3PcK37c9HFPPVT2J4qTLf15PeNAujnQAiMGAr0c/EC+D
	 54N2HdwWDRM8hkc0YhDEtyltGyZ3SB7uitDAGxNzmIJyrU1zkzkVG5wf4CAexthUzI
	 N5pl5ikNuwSXZfUvW7t8MFOhnvkUBiU7CA1t3XDkFBIkw9Puz1KjbgxOcbsNICIc/7
	 9OapUhSHgBWFj8YOpLorKsOGHb0CriSBG1Kfl0L7nWwpnY1jbTawzg5vnIe0SFhkUg
	 2LTOaDP3Sq5bU5F2taLlzRUCjpGFk5vobLbRVKSX7yaR4ItQQzKysKLe4kK1lOkVFw
	 pXmf3dxAIM9Sw==

From: Li RongQing <lirongqing@baidu.com>

ice_parse_ieee_app_tlv() subtracts the OUI subtype and reserved byte
from the u16 TLV length without checking it first. A malformed APP TLV
shorter than 5 bytes underflows len to almost 65535, and the parse loop
then reads buf[offset + 2] far beyond the LLDP MIB buffer.

Return with no apps parsed when the TLV is too short.  Found by code
inspection and only compile-tested.

Fixes: 0ebd3ff13cca ("ice: Add code for DCB initialization part 2/4")
Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 drivers/net/ethernet/intel/ice/ice_dcb.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_dcb.c b/drivers/net/ethernet/intel/ice/ice_dcb.c
index abea84f..e13527b 100644
--- a/drivers/net/ethernet/intel/ice/ice_dcb.c
+++ b/drivers/net/ethernet/intel/ice/ice_dcb.c
@@ -292,6 +292,11 @@ ice_parse_ieee_app_tlv(struct ice_lldp_org_tlv *tlv,
 	/* Removing sizeof(ouisubtype) and reserved byte from len.
 	 * Remaining len div 3 is number of APP TLVs.
 	 */
+	if (len < sizeof(tlv->ouisubtype) + 1) {
+		dcbcfg->numapps = 0;
+		return;
+	}
+
 	len -= (sizeof(tlv->ouisubtype) + 1);
 
 	/* Move offset to App Priority Table */
-- 
2.9.4

