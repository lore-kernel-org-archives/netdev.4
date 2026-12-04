Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381108;
	b=ePT7zy9Ll9jjvNQO0xmDHDPiECj5LcB6in8HL7UXtMTg/YPh0GtPsFvjxxQLQdVQYAco
	 Bz30gJQ+qQR19DsYQG/R3QmKUYA6D6mIfM8HeS9jz1l9gfO4d0YmwKbwdRWASKkO3hCoY
	 HJ6+hPRYV31n0DJdB+qp9Sc58tykNsTZHdv42/ogXY3yHPUvq8jsBgWX7XBBIRjGxFzKx
	 pLg6AGlC8saGuDBZ9L4cvNRYqFSqz7OIXK38KFTjY9BYUL2yvVlL9GVL0q2pPSxXPEvG3
	 LkUbD6a9eMxce4WerhbLxRRcxgxPumevNmj3DlFfgb8jTAXbJCHU5CrEHa+uUx00Bdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381108;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lhO3ie7MyS5IbnfBQG50mZt1o4BzJsfDN7FBCdEFYtk=;
	b=xByaZ55ad0D4+x1GlYIqbr9dCY8rK9l+tEiyH637m5oxCltivtDLTP9j56hlzp7TYcj+
	 UXriG8mB7um2pd33jd05zxjqgIrEB1uYoqHCS/uxDIb0uqHpnwbcqQ0P4rF26FEhkCF8H
	 3Rv663YtD6flNAZ5H3Xcci2DxzGyCv+Gqrf97HBOq2UpbUxE4nEoZVFfBMSEsw/bhCmWE
	 y+pjChNeb9DCFIv4hsGw553MH/F5aQEtSQ+Z96RynIK2Jj8Nm65DITLY2wuV3Xm/Mrbg+
	 PvLEg1euds9xEYvLr4ymc2SwjVRPXZgSD3i4EnJvcBxblU4KxAf1DuOKdfWkFO93U2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KKjx+pGc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aiDUcVo+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC49606A682
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 10:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC49606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KKjx+pGc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aiDUcVo+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GnQl1060690
	for <netdev@vger.kernel.org>; Fri, 4 Dec 2026 10:45:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lhO3ie7MyS5IbnfBQG50mZt1o4BzJsfDN7FBCdEFYtk=; b=KKjx+pGcEFB0Olix
	VWubBTTZ+U1FKwW6MsphglQ8826RQPUENzmRoBGp6wkGVKXWJ2B1ycs2CrDd93yj
	LBlt+Zf+5m++Ou7lz92U5CPKqtRdpXd/AtGwnaMu1VmnHSAucQDpgNG6TPwUPRDk
	t348I5pqN8WW7WE6ipIGMGKh9C5uQesoTsghlJnkfpxIEe4pI2rqohwK7Vlztlu5
	HQ4iOc3x3ucqNqJxYDON0X//hDGWp5b5fzu0stWvgM0sl8FVpUyQA9BBKMjmFpQD
	8fCwHZAIUQg7cj1sUmZlHXtIeJsxrP8g5JJzsGMNtbXaT1WgEvz1rKktqI0UWMfI
	Nk+DLg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7q0xva-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:45:06 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a37bdbae0so104518185a.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 02:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796381106; x=1796985906; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lhO3ie7MyS5IbnfBQG50mZt1o4BzJsfDN7FBCdEFYtk=;
        b=aiDUcVo+jtsC9ZizI+Yt3SThURTRdi4qMXpplAucbJotskXSgjeHrP1n9CVx3hbriP
         YYOIjQB1qYOwtyvgq04S8/YiCZL34IJ79UpSoFO1xQ9rHYJC6RVTcg3hxkm6nwBBughV
         M8PdAwcBpCaEm97dysJCUzLHVtumpUB/d9xlt4CVDpWohZSrILGV0dzmIOFr1240Cvym
         OA1FGJBCL9v65ShZmRp4bvd2UZYwWGk0ubbdXsYPNZG4bPTPpAHv+yF/Tmy5GJFhYydv
         /y50QDQfOq/qI2oa7Wls6fwTWsD2pjeOXqi+KK3DtkAHhGLPVKmFnAPZaCp5IMncHCYz
         8EWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381106; x=1796985906;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lhO3ie7MyS5IbnfBQG50mZt1o4BzJsfDN7FBCdEFYtk=;
        b=V63wS0FuY8xh4wacbP+9lDx9eQrhCh1r6sC8z/u3maImKMacw0jSCbTtsCRSsQDb8r
         zqj1/SmijmBO6TDuSYYQosDVvEZz9JiFZphwo5MnFQmSBHZO+u1LNS0+r4adk/B+/bB5
         VYN52L0SmNiTAm24oVdK9kiAEIUUhYs4JNy+1LPotVSOVQSZWZ5VMxj9qMm2sJCMOkS+
         vnTszhJICPMe7KXQKzOuoaiD1gz8Y73OOBZAYJIUw2PyAWuTwJoe4Gt26y3BA+WSswcX
         2TIA6i5aKmrHTLPD83QgaKFL7RlnPjZyY5TYD/9Xq9qOXPsVGuZYzHhPxBGwCqcnn5ls
         ybVg==
X-Gm-Message-State: APuU4Z9DktY+VOL+7GPbj1kPIdiLRF2S+EuCr6+Jxzee5yvJLCfiZS1N
	szx2Rn5Yuic/r5OEXWnvz2IHGDh9lDcUL+PVbyFt2sKbqgiafi0xhoZz/SXUjTKSWh9Tb5+Ltjz
	q/iLtb9v/UPVqQP2dcOz6/dn7st/i19sJbPwEpD6oLG60o4rUw1Ek5gG1b1E=
X-Gm-Gg: AZFdTZfYsdMHOfHiNZxmN/pv/KROvynHqL576ZJa9YT0bvNgCMu2U165oVehpOUWEMe
	tnVOSYSSsVEWqZ2IQCw8zscw7ZdXTPYNumNrCMpmlD3zlA5isZCazgAEnQPYx0rnltuBf5igqXP
	slGH0K+PZlkZvr9+CcGMjc/CT9NI4LeX81MZ4SOu8mK0mrG3G6HTAsDAtdcuyB6FfwIL3KZEEsh
	c7uhSInivpdrD41rE36R+ZsueSf+6jy/XjZOFps54GzyoKrilb+gww1m8/B2s+a0Rijgm4ZSS3Z
	HQeviJg+xUEWi8v0kYUJPs3DMoz50hk9V5IVRH9EQf7fwJq7jHtakpZzWAP43br9lBv/lvIu0OE
	0TIybjgAgLnXdVbsmpyIbdoqVR9rSydRzH921KtDbm3LWuFPxgF+FZNqrAOZY9Tk=
X-Received: by 2002:a05:620a:19a7:b0:93f:5ac:14a0 with SMTP id af79cd13be357-94a82f35fe4mr205394285a.67.1796381105847;
        Fri, 04 Dec 2026 02:45:05 -0800 (PST)
X-Received: by 2002:a05:620a:19a7:b0:93f:5ac:14a0 with SMTP id af79cd13be357-94a82f35fe4mr205388585a.67.1796381105271;
        Fri, 04 Dec 2026 02:45:05 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm85189065e9.1.2026.12.04.02.45.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:45:04 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:44:44 +0100
Subject: [PATCH net-next v14 1/5] net: stmmac: selftests: Prevent RXC from
 being disabled in LPI
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-stmmac-rx-mb-v14-1-5506796fd39e@oss.qualcomm.com>
References: <20261204-stmmac-rx-mb-v14-0-5506796fd39e@oss.qualcomm.com>
In-Reply-To: <20261204-stmmac-rx-mb-v14-0-5506796fd39e@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Ong Boon Leong <boon.leong.ong@intel.com>,
        Simon Horman <horms@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
        Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>,
        Matthew Gerlach <matthew.gerlach@altera.com>,
        Boon Khai Ng <boon.khai.ng@altera.com>,
        Russell King <linux@armlinux.org.uk>,
        Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        bpf@vger.kernel.org, Peilin He <he.peilin@zte.com.cn>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfX59D5UlTn5YCL
 fidmsBt4d7sypw5BplITbMAPdBwoMDHyDMilCjFJsnLkiLKbGUlbX5vruWl75uqDCdj5/0dgb+w
 b/Uj2xscpMBtXGUBiR43ApPFHbistNKp5Grlc/h7WZFi8piR3J+R65H5+m5J/wF/gBpNRIhoSNz
 51iVTZdBVTPKMiM0EircKwFPz6KcEV+UP2uPDgeNkbocFYa6TuuToqcd6Cd0zlxQ8G0suzcEx/W
 r1jOQqr1fj3dLJU7OvUbDFktLgA0A3KmJZFXm0YDtWn0obr4JD+QMDoQGBaPR912SHMivjkhnkI
 t1ibu9RUOzAXOVrH8d5pNwtAbqPK5DvArllZYfVmOvmaqbR8EOQdZusWNezd8YkCJlMJiY6wQYI
 H/rdSmK/+JYnO0MPxbEzqeM3ea6Z4S+rYJ0aHAFA4hIXXgl+Bl9Zbbw10UlAH6d7DWu9rLQUey6
 33j/5ScE3CdyZh+4ocQ==
X-Proofpoint-ORIG-GUID: JvHER2_y5spUAYj1l1DmlnU-IsWzSTEM
X-Authority-Analysis: v=2.4 cv=HOtWhYtv c=1 sm=1 tr=0 ts=6b1299b2 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=P-IC7800AAAA:8 a=1RTuLK3dAAAA:8 a=6E56evKkPzl37l_feFUA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=d3PnA9EDa4IxuAV0gXij:22 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfX1RO1Y8t7YuEG
 u5n79s3TG/Fz81AWmy9vC2PyKanZfdjo4HGyP9zYgbEHI4qzhAQEoJdfq3YJwmre+blnx5dbw7z
 KDfcThAZRlEh/U2jiCcF1DJbqWijYu4=
X-Proofpoint-GUID: JvHER2_y5spUAYj1l1DmlnU-IsWzSTEM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 phishscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040042

From: Maxime Chevallier <maxime.chevallier@bootlin.com>

RXC is critical to the RX path and some register banks in stmmac, so
it is blocked from being disabled in LPI when we know we're going
to need that clock.

During selftests, we're in MAC loopback so the PHY may enter LPI and
stop its RXC. This will prevent the RX path from properly receiving
the looped-back packets, hence failing the selftests.

As NETIF_F_VLAN_FEATURES may be empty on some platforms once the
software VLAN stripping is removed, the phylink config attribute
'eee_rx_clk_stop_enable' may no longer be unconditionally set to
false, hence allowing RXC to be disabled during LPI on platforms
that don't have any VLAN features. This is already the case for
CONFIG_VLAN_8021Q=n builds.

Fixes: 091810dbded9 ("net: stmmac: Introduce selftests support")
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Peilin He <he.peilin@zte.com.cn>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
index df696e2c1528..41a8493cf9dd 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
@@ -1940,12 +1940,14 @@ void stmmac_selftest_run(struct net_device *dev,
 		return;
 	}
 
+	phylink_rx_clk_stop_block(priv->phylink);
 	for (i = 0; i < count; i++) {
 		ret = stmmac_selftests[i].fn(priv);
 		if (ret && (ret != -EOPNOTSUPP))
 			etest->flags |= ETH_TEST_FL_FAILED;
 		buf[i] = ret;
 	}
+	phylink_rx_clk_stop_unblock(priv->phylink);
 
 	stmmac_set_mac_loopback(priv, priv->ioaddr, false);
 }

-- 
2.56.1

