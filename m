Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798800500;
	b=TTkn/YEHnUa/R56xSHihk9ZrSl80d/RoXC4GWlW02UzJGqoaSURiEYRHw0AElAXKuHDo
	 sr8gwD3K+UU6AvOEU3nxklZmgA2/5Ef4TEwcbK7wXhYym9EWAMGsjksQKycRTUTzEof6x
	 q+XUINdnrkJYZm0yiI+mc5hasMgbFDroIAPDWsWxi0HbravZfpDhKoUUDzt6IRd1538z2
	 zRPDfCph6WJKIl77Kam2KtB17+jMGdxGxZGMCM+VNuoYha+/Mfb5tFriGeOl3YfzbKeMK
	 Vi7ak0Yh+ohd4kjyX9TTWSiGV7B93Tr8jTHwPvtco5Yw/Gnrc3OS+6srDCEyonj5Ymg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798800500;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=Pn62VifXGrX4/fMbDv08p7Gq5XyvvXDfcGEyAKLwx6Y=;
	b=CNnBfGFWHS4f4lTZXKf0RvxlKswTAcyu2RObjzBgYo0K1rDfpLuZJAtawqX1koyeJPxb
	 Peq+tzWX6Jw7D0OLCasFzA9dfEZ/kMxih0N31zjcOmQCJP8GJmYGWy+R6uJNO3cwNEX3A
	 B4U8sOZp+qnGjwG1yZLOcRm5xpHHfWO9ajyy8MB59WAaSdPQCAkKAAVsxoMo1zQlQJq2j
	 TtdKhsdKjz9i7o6YtMMiRzoCXGUWnGjzs8DHvwaUGeAovj11w2gakjs/Igs+YzfUXjzDS
	 WIhPdyeOs6tnaKp7+YCpgj9l2qQGkn/638dG3wkuIVQTRebwUqxoNbVXqVB1WGD++8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=HEQZ96Sj;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D74606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 10:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D74606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=HEQZ96Sj
Received: from pps.filterd (m0045851.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7017mdeo1778547;
	Fri, 1 Jan 2027 02:47:45 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pfpt0220; bh=Pn62VifXGrX4/fMbDv08p7G
	q5XyvvXDfcGEyAKLwx6Y=; b=HEQZ96SjbI13WhFIp++TeMcNIZAW5rhPyMXHGmr
	S5fD3HPcHxhnTbZX2/ldZsVbbgbBVH3bGQxZGp18W3TfW/0NDKQOcL6oxfDE0RQT
	joRKsfQ+KLfkHTyAQWM5DTDjjc22GKiF+/5fPp2TYFs+dIWd4y5E0neKUbK7HLCP
	DmiVcEhAWZz78SmDHAVZVA3LKGunf123rgF0f1/tyrRQAsoZUB5K60yuYR2mO9Xh
	qcq3YThdQuDW1RPJbfuUrcuSnshd+3B+LNdDjM6ybiXyUdK0OT/ERPLmLBqaVoUH
	9IN81DSXLPoCvubvTEgvfNCFnTW9zp0k9HE+aAWaBR6fxWw==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jtdyjp8dy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 02:47:45 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Fri, 1 Jan 2027 02:47:44 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Fri, 1 Jan 2027 02:47:44 -0800
Received: from sjc4ccscust-vm03.sclab.marvell.com (unknown [10.110.24.73])
	by maili.marvell.com (Postfix) with ESMTP id DCE433F705D;
	Fri,  1 Jan 2027 02:47:43 -0800 (PST)
From: Harshal Chaudhari <hchaudhari@marvell.com>
To: <netdev@vger.kernel.org>, <davem@davemloft.net>, <kuba@kernel.org>,
        <pabeni@redhat.com>, <edumazet@kernel.org>
CC: <marcin.s.wojtas@gmail.com>, <linux@armlinux.org.uk>,
        <andrew+netdev@lunn.ch>, <maxime.chevallier@bootlin.com>,
        Harshal Chaudhari
	<hchaudhari@marvell.com>
Subject: [PATCH net] net: mvpp2: cls: refuse a VLAN rule that names the tag type
Date: Fri, 1 Jan 2027 10:47:35 +0000
Message-ID: <20270101104735.2028342-1-hchaudhari@marvell.com>
X-Mailer: git-send-email 2.25.1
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
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA0MiBTYWx0ZWRfX7NcRZR00XsSs
 1n9Ji/VybyJpRGz9tp2MFIP6acaDgw9MXH5Cop/fUjwBp775JK24fY/z1qwpSuVIyqHabVZf7uA
 9u+UsAoCTvtk9P0jfc2YqFb+YjHnUP0=
X-Authority-Analysis: v=2.4 cv=Yp6a1IYX c=1 sm=1 tr=0 ts=6b378451 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=QXcCYyLzdtTjyudCfB6f:22 a=M5GUcnROAAAA:8
 a=yXr5ZAat-H0_gLcozoAA:9 a=OBjm3rFKGHvpk9ecZwUJ:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: PtIZGRnyAMpupq_M_xLlt2l2Vx-B3k_t
X-Proofpoint-ORIG-GUID: PtIZGRnyAMpupq_M_xLlt2l2Vx-B3k_t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA0MiBTYWx0ZWRfX+4R+81OuGisH
 2vff0CSGAVptNzgNkTETpK+iXmUoFImUPh+00Te6Er8Xnj/LSdG0pI/Oz5BSV9GaS+lxqaAe1pf
 2jsdSyVmDmZIBSrzERWqDpcS3BKSeqF8QHTCMcI+Si9vXSRJs9NwEeOofUTdoBt6/quyWIw/zDB
 soDX7CakTWtGlhOlQ7vEf2YVRR8t5yzbaaXe2Rsk2jzZPssgvqKDo/TkbhgbZ1tSqO+jiN+KN9c
 LcOd4M6ti5Q/C4BCD9ZGm6x17FJ/eotKQRJMh5f1Zllvp6ChQ0lgrKPFDeOGLn6lnkEBSCqR3A8
 n2iXlSNuuZIH1OKwnPogNNQoLM+ABvW0JNhJwTSASWZuTUO3p/LalQIXhsigBpjagXnCutc15dP
 aKFmDZmgqG0FcUC+69KaUUuTRri0fgPWIdn6/K1Iw1hLlQTmG90+qAKyeoX2edh6P9UFUVzeCPb
 VW3G1S0uyOUBDN1Q1Ow==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_02,2026-12-30_02,2025-10-01_01

ethtool_rx_flow_rule_create() stores the "vlan-etype" field of a flow
spec in the vlan_tpid member of the VLAN key. mvpp2_cls_c2_build_match()
never looks at it, so the field is accepted and ignored.

The classifier cannot match the tag type: the parser gives the same
result for an 802.1Q (0x8100) and an 802.1ad (0x88a8) tag, and the C2
key has no field for it. A rule that names a tag type therefore also
matches the frames of the other type.

On a CN9130 board, 1000 frames of VLAN 100 tagged with 0x8100 were sent
to eth1 with this rule installed:

  ethtool -N eth1 flow-type udp4 dst-port 5001 \
          vlan-etype 0x88a8 vlan 0x64 m 0xf000 action -1

The classifier dropped all of them, although the rule names 0x88a8. The
same rule with vlan-etype 0x8100 did the same, and with "action 1" the
frames were steered to queue 1 in both cases.

Refuse a rule that sets vlan-etype, like the DEI bit. A rule without it
does not name a tag type, so it is not affected.

Fixes: 1274daede3ef ("net: mvpp2: cls: Add steering based on vlan Id and priority.")
Signed-off-by: Harshal Chaudhari <hchaudhari@marvell.com>
---
 drivers/net/ethernet/marvell/mvpp2/mvpp2_cls.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/marvell/mvpp2/mvpp2_cls.c b/drivers/net/ethernet/marvell/mvpp2/mvpp2_cls.c
index 8ec94387cb57..c062f8b62c74 100644
--- a/drivers/net/ethernet/marvell/mvpp2/mvpp2_cls.c
+++ b/drivers/net/ethernet/marvell/mvpp2/mvpp2_cls.c
@@ -1276,6 +1276,13 @@ static int mvpp2_cls_c2_build_match(struct mvpp2_rfs_rule *rule)
 		if (match.mask->vlan_dei)
 			return -EOPNOTSUPP;
 
+		/* The classifier cannot tell an 802.1Q tag from an 802.1ad
+		 * tag, so a rule that names the tag type would also match
+		 * the other one.
+		 */
+		if (match.mask->vlan_tpid)
+			return -EOPNOTSUPP;
+
 		/* vlan id and prio always seem to take a full 16-bit slot in
 		 * the Header Extracted Key.
 		 */
-- 
2.25.1

