Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031952;
	b=LjJjRIDL26bEvT2eR37/Sbm9fAkRcOwe/FObhBgI2yTTTzMk5FNfHJD7qCJyQumTDHrw
	 gYMaRUMY3t303H+N6T+kkPkVP83RO1+ml5d1KsMVEVNkGjefczmlaNk3WikXF5o9FNc0q
	 d6w+V3YxJhj9QglcTbIigG3sViyNhExk5hxIjrNJHAulWbI3lTcsm7jZImIaa3pFD38/0
	 sKKpgJDi6Yg8voX+Y/BxcyRZRPVQfVljac50DLMESpWuZXwpDh9vvkotEIJVuTmDbb/tQ
	 tUYn+mbMNCzvnbMLyUosPrlOUYVPt8s5FxLTyHMPetxnHsMqW+EWp3kR+Oti8ZW0xVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031952;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pdqZhCveBKwOn8qbz7qlWSqvqKUKP+/WnbWCw51cGf4=;
	b=gWO/7p07u2Fb3H48VjyePP7sAryy0+OZKpxk7a5+nz1aStVkwMHJLXdulKLhIXIsC0lB
	 d5Jh2FNiUvmjk0ID1OOppEvLUpZU/0LdvM73132Z2J9T6rT2ZZnWsl8qZNpSOzVWmDLGB
	 2ifkKuxH8n9ttTKSvWa5N900Kwl32n+fVb1twxnGdUwA8Hf7YkVLQxBZux3F2IB/4ZvDG
	 yZfsF65Z4H5iGgliK3S4qeqbLkhkisE8idyQXQAoWDz+BD3lqs0myI9a9pDarLnmPZg4/
	 OJ2zXDY7TmU57H4zHXkk061sX41zeu+G/NdhSV9aU4EqHAg2p6ogLJYfbI73+4e+ywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ASC81szV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bl5sjHXN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B0A606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 13:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B0A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ASC81szV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bl5sjHXN
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCaaVC2740662
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 13:19:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=pdqZhCveBKwOn8qbz7qlWS
	qvqKUKP+/WnbWCw51cGf4=; b=ASC81szVVRii/NisJqayYvWp3WNHN2LHzKNJfp
	D4ZNF8OFXzubqNQaVm7BQhk/rIMXcfnkIXGynjL0de7W5Qms4lrXYDKrpmE8Uj9C
	Yx0wKgV/u5qgzR5g1/NosT3NRSqShHI5+zKp3/idqgKNZxw3RTrC77cSuCyTKdBF
	EoZ81gE7VRVMis12reelAYK+zcySiqYmXQG/zMIQO1Y3yuNAtWErF5Pg4Fc1zssd
	rvzCzxKVvQqS5qB+XbDvOSQ89lgcQizcZvSPEj5SrIIKL6gwURSUOAg8jHDtWZQ/
	Ksd+LxPx0srdCa6ETTy/kdbSUTehzzhXvb5B9S6WhsFFH5gA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwacbrf7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 13:19:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9541f7a9888so267380685a.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 05:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798031949; x=1798636749; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pdqZhCveBKwOn8qbz7qlWSqvqKUKP+/WnbWCw51cGf4=;
        b=bl5sjHXN4YAvrm3GYHlrL7C6VjT+FkbKAU/slpUrx2fI4a3y1r5vtuB8kIkE6zV9lm
         SlY9LFMp0CW1auOe04r5T29uhp27avXbN7/MF99Z4VUh+7ehsVc+sFQzI8TX38iTU++B
         dH0OvFKbhmImwGXOrKTcWJjOzjhAO5uF3iO7rKMV+2KUBl/4rAP+1A5DqzEirFR945ia
         slzK3jHA6bAl0xTkfWSlxprI9hY6dbBoHk0SB3mw32fIFGOy8ZzuPbmxAmzhcEKhXi3M
         jTLt/GYKTRk7WqD7SFdTKjw11x9x7BmvhumWN/6LFMKCtVjCF7PgxYEvrAB5bFZx2737
         WxqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031949; x=1798636749;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pdqZhCveBKwOn8qbz7qlWSqvqKUKP+/WnbWCw51cGf4=;
        b=g7iFhhTKjKfoFmItQ2vHoERKOYG4UwNRkRkpXYhyrhp1F+c+WmCVypK0J8gdN0hwLv
         0GkzPpQVfgPmja3mlZLmQz8aTeNYteBq/fwDTzAcjrGpTpBFjZIacIaAN2fYc6qfMpVt
         cXKIh6wo3OUBbOaiymTfBEessoeGJ60MXps6wHr1R2XojGpLMbCjcl7/r1pDmFubeZqJ
         s6YzO4eJT6ak+LTJvaRuG1LW9JNt8zgCXb5NNDlbODDcVR/W7qHE6OcwZq194vAXydgj
         doEugDUPejckskF+kwL7iveAi9XyYmYEihniU+rf8nV770Ml8z6JGfpq5aIAv0E/erGE
         FSfQ==
X-Gm-Message-State: AB4q+uHNRpE5tI1YfXFxEZWA2ZQHR3klkKG4buVlukITXGV4TlN/xfiE
	juZqObMhrVMxVWO3dgrGT+WtVM4XjE6iGZBQfFwo/LU8FLIQpp5a9H5Ugpt9sy/A4yrftvFndlm
	oAh9LET0PpW032700Al7XTqwhN5u9DPCFlhg55pNR96U8mHUPDe2iLRjPwqs=
X-Gm-Gg: AZFdTZcq8V7MNGL+Yi1jnvoP23Wf6KdAVpGnEweY+ZiWjk5KJ7CzAR1edSPbuETaJIS
	FOMKbPZ37XdxcjrBkKpylIG37NDoQF1MC9DspCJK9JfM+jTwEKWueix/bxEn1qbqERUdu6cWt46
	VW4TOVA9Mjfv4jSK46/KfPjro225+uQ5YlxxqLk62Lexw17V1nkmBdCC1ZQN9+tgCT+l74waScA
	0YxFL7CsRoGrLhslo0meoV9cqWgyouUXv2IqzKAelBvlH8f96+5T3vyPnChDmhXlsiNEhxIl+sn
	8Kxf0JMSLRabON/3kRawyd4DICd5qjzfmcxub+cy2Nf8a36SQYPYGbLdGyTZj7zrGAbzbcBNeuR
	D/GO6idQ7YFOT5rs8nhlg8QK0tg6xTSDDmGfCuV7UOD8fe79fPSI1jGOuNCeE3KujMWspYeC02C
	8=
X-Received: by 2002:a05:620a:450b:b0:94d:5ad3:f737 with SMTP id af79cd13be357-9562d1841bamr969558285a.25.1798031949089;
        Wed, 23 Dec 2026 05:19:09 -0800 (PST)
X-Received: by 2002:a05:620a:450b:b0:94d:5ad3:f737 with SMTP id af79cd13be357-9562d1841bamr969552785a.25.1798031948541;
        Wed, 23 Dec 2026 05:19:08 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm8215406f8f.52.2026.12.23.05.19.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:19:07 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 14:18:46 +0100
Subject: [PATCH net] net: stmmac: restore xmac RX checksum depth limit for
 DWXLGMAC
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
Message-Id: <20261223-stmmac-fix-vlan-coe-dwxlgmac-v1-1-f02b13b92346@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MTQqDMBAG0KuEb+2ATouUXKV0kZ+JDmgsidiAe
 PfSbt/inahSVCqsOVHk0KpbhjVDZxBmlychjbAG3PM4MN+o7uvqAiVtdCwuU9iE4qct00/5nvr
 ovXtw8ugM3kWStn//RJYdr+v6Ak7lmVRzAAAA
X-Change-ID: 20261223-stmmac-fix-vlan-coe-dwxlgmac-24f0dbba82fb
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Peilin He <he.peilin@zte.com.cn>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: _AVDPn6qj_rFwRzLtf46o3U4dBDjxTqn
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2bca4e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=fXESOCN4lWBVtjTX2VEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1MCBTYWx0ZWRfX+PpZOwYsD+JM
 xnde9jVOC4rpC88j66l0fjPClkjL1r2uh4l3F7/TvNgF6ISpsmnaSTM6lW5WEf1WIOvpjl/Ilu8
 +991Lc4aqH8iZ16tob2kuDTzqrgMQp+8IjRaB6HQ3ElT73UwG+IjG2FSs3V1KhsDO26y+X5npNy
 FMhfYn5Sq5phFLOuk4qelL75xTZR3WiABpZl0UjVN7S6p64NqXrPE6kxvy1azLGkCM9JbJzCE6B
 AFBQzf1bY7LtmhMe5x/OcEMH3qumte3vpDikq1WSIQKNYCIeC28btk2CMdXtqQGWB/BqkVO2xLs
 C6gM6LPC0X6P6/7bDG4l1SVSlq4f0vo59ZT92O9B55PrdzTEifuRW0q4Z2k1pn1iyPRmIWihfD6
 mkDbYr0Sk41gYHQz3FLXz99ukEPC1cgsuS8Bwcv03bn0l+Ec901xGTod6WLGHGsate+pVpL1vKH
 ewa/vgXEsIdbsOWLwvg==
X-Proofpoint-ORIG-GUID: _AVDPn6qj_rFwRzLtf46o3U4dBDjxTqn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1MCBTYWx0ZWRfX+CuVLqbofCbp
 JEK3wouPUVpg5c9qO6pxQe6OxosnZ0Ds6XVHyX4Wx+NqSDM42Vyot1tPJpFqZl3lJCdwuqr+bSG
 LPKbfHLxFr4pgBsF2NwqPvM50JLtZX4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230050

Commit 5fdf704fbde9 ("net: stmmac: remove software VLAN tag stripping")
made stmmac_has_ip_ethertype() trust the RX checksum engine for a single
in-payload C-tag (VLAN_ETH_HLEN) on every core without RX VLAN offload,
as reported by stmmac_rx_8021q_offload(). The intent was to keep the
previous behaviour, where only MAC100/GMAC, which used to strip the
C-tag in software before this check, accepted such frames.

The two conditions are not equivalent on DWXLGMAC. It is an xmac core
(DWMAC_CORE_XGMAC), but dwxlgmac2_vlan_ops has no .rx_hw_vlan, so
stmmac_rx_8021q_offload() returns false. The tag is never stripped and
is always in the payload, so C-tagged IPv4/IPv6 frames are now reported
as CHECKSUM_UNNECESSARY. The XGMAC RX descriptor status cannot report
that the checksum engine skipped a frame (dwxgmac2_get_rx_status()
never returns csum_none), so nothing catches a frame whose checksum was
not verified. Before that commit these frames fell back to software
checksum.

Base the RX limit on dwmac_is_xmac() again, so xmac cores keep the
ETH_HLEN limit and only MAC100/GMAC trust a single in-payload C-tag.
GMAC4 and DWXGMAC provide RX VLAN offload, so nothing changes for them,
nor for MAC100/GMAC or the TX path.

Fixes: 5fdf704fbde9 ("net: stmmac: remove software VLAN tag stripping")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index c311f4e5d2d5..1deb94d9daa0 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -4915,8 +4915,8 @@ static bool stmmac_has_ip_ethertype(struct stmmac_priv *priv,
 	proto = vlan_get_protocol_offset_inline(skb, h_proto,
 						skb_mac_offset(skb), &depth);
 
-	max_l2_hlen = xmit || stmmac_rx_8021q_offload(priv) ? ETH_HLEN
-							    : VLAN_ETH_HLEN;
+	max_l2_hlen = xmit || dwmac_is_xmac(priv->plat->core_type)
+		      ? ETH_HLEN : VLAN_ETH_HLEN;
 	return depth <= max_l2_hlen &&
 	       (proto == htons(ETH_P_IP) || proto == htons(ETH_P_IPV6));
 }

---
base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
change-id: 20261223-stmmac-fix-vlan-coe-dwxlgmac-24f0dbba82fb

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

