Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588352;
	b=FaXgEsrCKq94ASEnJA1jYxIM3QPS5eJr8YXV5QFsF5oh3M0fBsm6mo8TnJ32LkqLUySA
	 5jW6oYSTP17tcLroXNK5E1Y8F2Y8DsnA2gLiYCc6quYpoinA49+Q6igkIT70aBbR0k+lN
	 wQuHsO+V7IVPdLx3y7/2Dp3LHChIugpUm3MhVCN9QTkzgYByIheHZCP2J6hD8BPZ//WyA
	 Z/NSKSETjM2vC6ByTD0/xipnecGBOX6y+yGE++O2OPVBdqM5oWNXt3T3A2VE0fw0BC5xZ
	 uQIdDy03Uis/VQkwfRN03yr+R/h/v4znnOAIhI0zKz30JPR5GS5p8Iam0Gp4nnR5MiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588352;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4CpUWDIh7BEamSWZhGLyGGlM9+ZmMHruJSpaxQ8mbAI=;
	b=iag6i/GEunjrRGK4NUPV+ymMGGtY6O4Ts6u9sQWAm3XHdH1k8AYiWZZKmgoK1ZLPGsAg
	 MUWcsMLxegNF1KV1e1K17oNiZC7LKa0OWLPXheQo36c8TPZ7MaUv5hK7qWaVMf2LD4Fxv
	 bqPNxyOV7HfdFqS607DdA8iX/Lc1drG3NPAUN5lJNp9QWiQbE8K2XOXP4rieOjitK1tsE
	 8ucX+9dxm6R4XLRYky2Zet4YkaJ6OB0lhMqM8eNadoZ3JU88o/MKe/zrdv967KiJUuzBu
	 mVhC8sVLLh3xujqZ1d7OEHAksN6uWU+tMlxU+8rX0IZ5nt9cJrr1Nb/QZmKb8fma+LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VMWqEV6Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DY44wmmk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2A6606A337
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D2A6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VMWqEV6Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DY44wmmk
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PscO2852072
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:05:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4CpUWDIh7BEamSWZhGLyGGlM9+ZmMHruJSpaxQ8mbAI=; b=VMWqEV6ZwrXO6u+Y
	uQ0kROTxo3h85leIoPsOrWGYLIPIF/S8Du8gYL3hiWUzyDxyN39KVniSWnIlY+Vc
	Ga4ieAod6PIz/F9L1aZdb9iHWeho9iBD/B1kb2sdwj2GfNC0EoFsZpBlpq0ClOu+
	3GW4/Ye/dxbvRpmrq6N1i/iT0w7Sj5meDJsfX8xyTwbf9ENN6ssVfWJTsw/3yQRK
	m7YumJpA3+zmm6KR1XPrl977edCKbqiVrR3wIkhcyzVabLHYT5FT3dRKBGl/hA94
	IbjUEKQmeeIAeOB9TWFdJAhXh6GQaDPaQGFhqdM00iY0V/5h0PAXNFcrkB4O/afa
	Q+Vo2g==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8vff-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:05:50 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a184677cadso1229111241.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588349; x=1798193149; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4CpUWDIh7BEamSWZhGLyGGlM9+ZmMHruJSpaxQ8mbAI=;
        b=DY44wmmklinmetRmTzyv3AqQdlM0yUO7XehwLqfPKCvbtR965r2/nM6UDDU8pWl/Og
         hm0VbzaTDfR7Vjx5IXin6ztjw/QLxTGhENCykJ0S0IGLa4QOpSpEftF0Y0JNawITv0h/
         sMG8CFpVsP0HnPS21Or4k4NMS9td781utiNLKbGS23G6rV1Mh8H0QVVxJCBde6KljLqa
         AC4t/Tt2lJ628/q4ZwHopSeimvc0B/AQgXdHmNVCLUrF2dconsSzo7Ci6MIqnN+6P1pB
         qHHiGPC0jWB71wlWZzAA6n1wqdaYCar598DKK4THwRvKgqqgusHYpiMbwVlqETP4uEKj
         giJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588349; x=1798193149;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4CpUWDIh7BEamSWZhGLyGGlM9+ZmMHruJSpaxQ8mbAI=;
        b=TvxThSp7SdDMfNSYCYaVt+3G4Qfn5HGYz4H0Dz0LtekqCq5RE9nxnR7xbNjUOWj9PT
         IBVvM4q9WgGXgc5h8Tbq5WZM3IrFpqIwUGN/+eFwuPDU4ZXt2V/s8B1nH1pHvtSvdAlh
         w9+knfRGgv/x69fG8qIiCsUR8crdYYEnGYHI47uhfuutwCADbUn+6S+zF8tr0P40qTZx
         J9SZjp1Y/dc6+EkrcW2T6WKGrW3v2Ggz9WL1igC8Nqct962bbGHImcQDLctoJ3ccbxkP
         XKHYbJ7irheqVcnqd5QxrEjxAWvxMLO0sSk55HyY8xLOfbHuQeHOlAAmeaa9Tn4X7rqq
         c3Fw==
X-Gm-Message-State: AB4q+uHcdXR0vl04V6GiA3px0ORS7K/iec7fCrltiPyvH6ZJ1Jd7aUSq
	GT5AM7MFenz+yiOSl/OKnmWDIZMJpuBvySysY/6X4GWnRiuONgHW0q2OnqNxVkIwheIXawOghDE
	MwVRp5q5jvTZqYhDxQhg5kZSnc2ghW71nBdvPdA+EvYMJjtt6uc/mVuGCqKI=
X-Gm-Gg: AZFdTZfBjcNsdvl7+B+SIWuVnWMWIa5/BjyzmlUpvqmFhHRrUgZsi32dPFOIS6HxEc2
	CPrnEhu+W5DzxDGsyGw4Q0bv8YmG+yXBBMHlbFLYBtaMKp+VOzspepi++cOL10VOLKdlGxMALgj
	jZZc7Pp+5Z9lfJlrapCxSLfLvX/YuuiCMcsgT7N/NCsoTOQOQpWjk++NjDJPSqbTKjzgn5X1SPl
	xVh+Oxk2r09TgiXhM7CnWNumIJMc9P8fw9hqNug6mpYWAB+ZB0PsIK5PWYwuhHFw9t+n6ltCzb2
	BsPL6JOhZRIvwFeKbhtxXPxTqLtUFWmvX+4rrLGLa2HnOI/2u7NXpyd6OBMyx+txSy5DdSO7AfR
	ln2JYVOdrbrUYHN6GxBipOddTF9yu2kpw0mo8lg/IRAPuenkpQusXvI6x4UEq5Jb+YyxjbitEbd
	k=
X-Received: by 2002:a05:6102:8644:10b0:7db:806c:39de with SMTP id ada2fe7eead31-7dd7d0fe6a4mr408461137.25.1797588349231;
        Fri, 18 Dec 2026 02:05:49 -0800 (PST)
X-Received: by 2002:a05:6102:8644:10b0:7db:806c:39de with SMTP id ada2fe7eead31-7dd7d0fe6a4mr408452137.25.1797588348705;
        Fri, 18 Dec 2026 02:05:48 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm10452962f8f.55.2026.12.18.02.05.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:05:47 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:05:38 +0100
Subject: [PATCH net-next v16 2/5] net: stmmac: remove software VLAN tag
 stripping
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
Message-Id: <20261218-stmmac-rx-mb-v16-2-7b4c8bcc18c3@oss.qualcomm.com>
References: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
In-Reply-To: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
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
        bpf@vger.kernel.org, Peilin He <he.peilin@zte.com.cn>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: ySSKe5uI4_qgl74-ehqY8q9tFBi_TVZY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXwZ3QI4c5fp9V
 tXZyVj7ESgIUt/oNc8O8fRMU6B3KjEgRdJUzmUyTKDB/Q1tCZMRky4Tk8zUYNhzuSjKAHh2BjFt
 yNE4EHz2O+E/jqskehkSI5xMr1Qb2Xk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX8CMXNM70ivf1
 4pc+4VtZi+rY2opXn2nvGoZXc/7BR0CH/Z5veusB1AQY+Qq8YPTDOfOxuZsqjtsX+xLZb/NKIFt
 jygqR/K+h3tK2b7G97VyCPouvYj51vL8Nwbq8NRip2JuQaBvL89b276TLW5dj5bQnFbKV2WbMkS
 JvZWSUy7VEr5bl+TFk54+TdOQTvduEvoWxoJB+eWJgkcfXI36JsDBFpFo0+g1hfUkrGO8r+xeVb
 NZ9KOdXmAbUHhcOopYmP0yVhKhBpbw1K4UjGijwwpn0df/bBy3ab+x65UHxraSCzc+V0BPsKzmy
 X5vXuyN9QXIxkD24eeEtxHteiWCvBpqTu7r3KekLzI5cYau6WkChSE85FqJEbPxomTqPFd4oF0H
 EEwUMY+BKJ2JDqrVVbSlHegUTHP2XdeUlZ+TVXnJxuRYuOBHj6M2I43UYprDriC5H955dL6F6yZ
 9k0ZwKhQ8wcnvJ14s9w==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25057e cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=P-IC7800AAAA:8 a=1RTuLK3dAAAA:8 a=EUspDBNiAAAA:8 a=AA4CLL-RMoXmXhCD7T8A:9
 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-ORIG-GUID: ySSKe5uI4_qgl74-ehqY8q9tFBi_TVZY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

The software VLAN stripping logic in stmmac_rx_vlan() was originally
introduced in 2014 by 'commit b93819854d6e ("stmmac: Add vlan rx for
better GRO performance.")' as a workaround to improve GRO performance,
since at that time GRO could not handle frames with VLAN tags. However,
this limitation was resolved in 2015 by 'commit 66e5133f19e9 ("vlan: Add
GRO support for non hardware accelerated vlan")', which added GRO support
for non-hardware-accelerated VLAN frames. Keeping a software fallback
path for VLAN stripping is no longer necessary and only adds complexity.

After removing it, VLAN tags remain in the packet, so
stmmac_has_ip_ethertype() has to keep recognising IPv4/IPv6 behind a
single in-payload VLAN tag. On RX the helper runs after eth_type_trans(),
which has already pulled the Ethernet header, so walk the tag chain with
skb_mac_offset() instead of __vlan_get_protocol(), which assumes the MAC
header still sits at skb->data. On TX the helper still runs before the
header is pulled.

Base the RX checksum decision on the core's RX VLAN offload capability
using stmmac_rx_8021q_offload() rather than on the runtime-mutable
hw_vlan_en, and make the tolerated L2 depth explicit:
- on RX, trust the checksum engine to have parsed a single in-payload
  C-tag only on cores that cannot strip VLAN tags in hardware
  (VLAN_ETH_HLEN). Cores with RX VLAN offload always keep the ETH_HLEN
  limit, so a tag still present is rejected; when rxvlan offload is
  disabled on such a core, tagged frames fall back to software checksum;
- in-payload S-tags are always rejected, as only an S-tag that the
  hardware stripped (and whose type is reported through
  get_rx_vlan_proto) is known to have been parsed by the checksum engine;
- on TX keep the old ETH_HLEN limit, so DSA-tagged frames that the
  checksum engine ignores (see commit c2945c435c99 ("net: stmmac:
  Prevent DSA tags from breaking COE")) remain excluded from hardware
  checksum and TSO.

This intentionally changes the advertised features:
- dwmac100/dwmac1000 no longer advertise NETIF_F_HW_VLAN_CTAG_RX;
  they have no hardware VLAN stripping.
- On xmac cores NETIF_F_HW_VLAN_CTAG_RX is advertised only when the
  VLAN ops provide .set_hw_vlan_mode and .rx_hw_vlan, so DWXLGMAC no
  longer falsely advertises RX VLAN offload.
- NETIF_F_HW_VLAN_STAG_RX is advertised only on cores that provide
  hardware RX VLAN offload and whose descriptor ops report the stripped
  tag protocol (get_rx_vlan_proto), i.e. DWXGMAC. DWXLGMAC loses it
  because it has no RX VLAN offload, while cores without
  get_rx_vlan_proto report stripped S-tags as C-tags.

The DWXLGMAC mis-advertisement was introduced by 'commit 534df0c1724b
("net: stmmac: dwxgmac2: Add support for HW-accelerated VLAN stripping"),
which widened the RX VLAN offload gate from GMAC4 to all xmac cores but
only added .rx_hw_vlan to dwxgmac210_vlan_ops. DWXLGMAC is also
DWMAC_CORE_XGMAC, and dwxlgmac2_vlan_ops has no .rx_hw_vlan, so it ended
up advertising RX VLAN offload while neither hardware nor software
stripped the tag. Tag the fix accordingly.

stmmac_phylink_setup() used to enable EEE RX clock stop only when no
VLAN feature was advertised. Since NETIF_F_HW_VLAN_CTAG_RX was set
unconditionally whenever CONFIG_VLAN_8021Q is enabled, that check
effectively meant !IS_ENABLED(CONFIG_VLAN_8021Q). With this patch
dwmac1000 and DWXLGMAC without vlhash/vlins may advertise no VLAN
feature at all, which would allow the PHY to stop RXC in LPI. The MAC
needs RXC for some register accesses, e.g. the address and filter
registers written by stmmac_set_rx_mode(), which runs with bottom halves
disabled and cannot use phylink_rx_clk_stop_block(). Test
CONFIG_VLAN_8021Q directly instead, so the EEE RX clock-stop policy is
unchanged by this patch.

Fixes: 534df0c1724b ("net: stmmac: dwxgmac2: Add support for HW-accelerated VLAN stripping")
Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Co-developed-by: Peilin He <he.peilin@zte.com.cn>
Signed-off-by: Peilin He <he.peilin@zte.com.cn>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac.h      | 12 +++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 94 +++++++++--------------
 2 files changed, 47 insertions(+), 59 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index db5d144adbc9..34add81e8b5a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -477,4 +477,16 @@ static inline int stmmac_selftest_get_count(struct stmmac_priv *priv)
 }
 #endif /* CONFIG_STMMAC_SELFTESTS */
 
+static inline bool stmmac_rx_8021q_offload(struct stmmac_priv *priv)
+{
+	return priv->hw->vlan && priv->hw->vlan->set_hw_vlan_mode &&
+	       priv->hw->vlan->rx_hw_vlan;
+}
+
+static inline bool stmmac_rx_8021ad_offload(struct stmmac_priv *priv)
+{
+	return stmmac_rx_8021q_offload(priv) &&
+	       priv->hw->desc->get_rx_vlan_proto;
+}
+
 #endif /* __STMMAC_H__ */
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 889e3975fe1c..602fbc6e3e57 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -1418,10 +1418,12 @@ static int stmmac_phylink_setup(struct stmmac_priv *priv)
 	config->mac_requires_rxc = true;
 
 	/* Disable EEE RX clock stop to ensure VLAN register access works
-	 * correctly.
+	 * correctly. Some register accesses, e.g. from ndo_set_rx_mode(),
+	 * need RXC and cannot block clock stop, so keep the RX clock running
+	 * whenever VLAN support is enabled.
 	 */
 	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
-	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
+	    !IS_ENABLED(CONFIG_VLAN_8021Q))
 		config->eee_rx_clk_stop_enable = true;
 
 	/* Set the default transmit clock stop bit based on the platform glue */
@@ -4887,7 +4889,9 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
 
 /**
  * stmmac_has_ip_ethertype() - Check if packet has IP ethertype
+ * @priv: driver private structure
  * @skb: socket buffer to check
+ * @xmit: transmit path
  *
  * Check if a packet has an ethertype that will trigger the IP header checks
  * and IP/TCP checksum engine of the stmmac core.
@@ -4895,16 +4899,26 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
  * Return: true if the ethertype can trigger the checksum engine, false
  * otherwise
  */
-static bool stmmac_has_ip_ethertype(struct sk_buff *skb)
+static bool stmmac_has_ip_ethertype(struct stmmac_priv *priv,
+				    struct sk_buff *skb, bool xmit)
 {
-	int depth = 0;
-	__be16 proto;
+	__be16 proto, h_proto = eth_header_parse_protocol(skb);
+	int max_l2_hlen, depth = 0;
+
+	/* An S-tag still in the payload may not have been parsed by the
+	 * checksum engine; only trust it when the hardware stripped it, in
+	 * which case h_proto is no longer ETH_P_8021AD.
+	 */
+	if (h_proto == htons(ETH_P_8021AD))
+		return false;
 
-	proto = __vlan_get_protocol(skb, eth_header_parse_protocol(skb),
-				    &depth);
+	proto = vlan_get_protocol_offset_inline(skb, h_proto,
+						skb_mac_offset(skb), &depth);
 
-	return (depth <= ETH_HLEN) &&
-		(proto == htons(ETH_P_IP) || proto == htons(ETH_P_IPV6));
+	max_l2_hlen = xmit || stmmac_rx_8021q_offload(priv) ? ETH_HLEN
+							    : VLAN_ETH_HLEN;
+	return depth <= max_l2_hlen &&
+	       (proto == htons(ETH_P_IP) || proto == htons(ETH_P_IPV6));
 }
 
 /**
@@ -5161,7 +5175,7 @@ static netdev_features_t stmmac_features_check(struct sk_buff *skb,
 	 * harmonize_features() in net/core/dev.c
 	 */
 	if (priv->plat->tx_queues_cfg[queue].coe_unsupported ||
-	    !stmmac_has_ip_ethertype(skb))
+	    !stmmac_has_ip_ethertype(priv, skb, true))
 		features &= ~(NETIF_F_IP_CSUM | NETIF_F_IPV6_CSUM);
 
 	if (skb_is_gso(skb)) {
@@ -5183,37 +5197,6 @@ static netdev_features_t stmmac_features_check(struct sk_buff *skb,
 	return vlan_features_check(skb, features);
 }
 
-static int stmmac_rx_vlan(struct net_device *dev, struct sk_buff *skb)
-{
-	struct vlan_ethhdr *veth;
-
-	if (!pskb_may_pull(skb, ETH_HLEN))
-		return -EINVAL;
-
-	veth = skb_vlan_eth_hdr(skb);
-	if ((veth->h_vlan_proto == htons(ETH_P_8021Q) &&
-	     dev->features & NETIF_F_HW_VLAN_CTAG_RX) ||
-	    (veth->h_vlan_proto == htons(ETH_P_8021AD) &&
-	     dev->features & NETIF_F_HW_VLAN_STAG_RX)) {
-		__be16 vlan_proto = veth->h_vlan_proto;
-		u8 meta_len = skb_metadata_len(skb);
-		u16 vlanid;
-
-		/* pop the vlan tag */
-		if (!pskb_may_pull(skb, VLAN_ETH_HLEN))
-			return -EINVAL;
-
-		veth = skb_vlan_eth_hdr(skb);
-		vlanid = ntohs(veth->h_vlan_TCI);
-		memmove(skb->data - meta_len + VLAN_HLEN,
-			skb->data - meta_len, meta_len + ETH_ALEN * 2);
-		skb_pull(skb, VLAN_HLEN);
-		__vlan_hwaccel_put_tag(skb, vlan_proto, vlanid);
-	}
-
-	return 0;
-}
-
 static bool stmmac_rx_need_ic(struct stmmac_priv *priv,
 			      struct stmmac_rx_queue *rx_q, u32 queue)
 {
@@ -5634,15 +5617,11 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
 	if (priv->hw->hw_vlan_en) {
 		/* MAC level stripping. */
 		stmmac_rx_hw_vlan(priv, priv->hw, p, skb);
-	} else if (stmmac_rx_vlan(priv->dev, skb)) {
-		dev_kfree_skb_any(skb);
-		priv->xstats.rx_dropped++;
-		return;
 	}
 
 	skb->protocol = eth_type_trans(skb, priv->dev);
 
-	if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
+	if (unlikely(!coe) || !stmmac_has_ip_ethertype(priv, skb, false) ||
 	    (status & csum_none))
 		skb_checksum_none_assert(skb);
 	else
@@ -6150,15 +6129,12 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		if (priv->hw->hw_vlan_en) {
 			/* MAC level stripping. */
 			stmmac_rx_hw_vlan(priv, priv->hw, p, skb);
-		} else if (stmmac_rx_vlan(priv->dev, skb)) {
-			dev_kfree_skb_any(skb);
-			rx_dropped++;
-			goto next;
 		}
 
 		skb->protocol = eth_type_trans(skb, priv->dev);
 
-		if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
+		if (unlikely(!coe) ||
+		    !stmmac_has_ip_ethertype(priv, skb, false) ||
 		    (status & csum_none))
 			skb_checksum_none_assert(skb);
 		else
@@ -6446,7 +6422,7 @@ static netdev_features_t stmmac_fix_features(struct net_device *dev,
 	if (priv->plat->bugged_jumbo && (dev->mtu > ETH_DATA_LEN))
 		features &= ~NETIF_F_CSUM_MASK;
 
-	if (priv->plat->core_type == DWMAC_CORE_XGMAC) {
+	if (stmmac_rx_8021ad_offload(priv)) {
 		if (features & NETIF_F_HW_VLAN_CTAG_RX)
 			features |= NETIF_F_HW_VLAN_STAG_RX;
 		else
@@ -6479,7 +6455,7 @@ static int stmmac_set_features(struct net_device *netdev,
 			stmmac_enable_sph(priv, priv->ioaddr, sph_en, chan);
 	}
 
-	if (features & NETIF_F_HW_VLAN_CTAG_RX)
+	if (features & (NETIF_F_HW_VLAN_CTAG_RX | NETIF_F_HW_VLAN_STAG_RX))
 		priv->hw->hw_vlan_en = true;
 	else
 		priv->hw->hw_vlan_en = false;
@@ -8269,15 +8245,15 @@ static int __stmmac_dvr_probe(struct device *device,
 	ndev->features |= ndev->hw_features | NETIF_F_HIGHDMA;
 	ndev->watchdog_timeo = msecs_to_jiffies(watchdog);
 #ifdef STMMAC_VLAN_TAG_USED
-	/* Both mac100 and gmac support receive VLAN tag detection */
-	ndev->features |= NETIF_F_HW_VLAN_CTAG_RX;
-	if (priv->plat->core_type == DWMAC_CORE_XGMAC)
-		ndev->features |= NETIF_F_HW_VLAN_STAG_RX;
-
-	if (dwmac_is_xmac(priv->plat->core_type)) {
+	if (stmmac_rx_8021q_offload(priv)) {
+		ndev->features |= NETIF_F_HW_VLAN_CTAG_RX;
 		ndev->hw_features |= NETIF_F_HW_VLAN_CTAG_RX;
 		priv->hw->hw_vlan_en = true;
 	}
+
+	if (stmmac_rx_8021ad_offload(priv))
+		ndev->features |= NETIF_F_HW_VLAN_STAG_RX;
+
 	if (priv->dma_cap.vlhash) {
 		ndev->features |= NETIF_F_HW_VLAN_CTAG_FILTER;
 		if (priv->plat->core_type == DWMAC_CORE_XGMAC)

-- 
2.56.1

