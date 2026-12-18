Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588348;
	b=cNmBN80IgK5bl4cXnkNKs2c0XohtQHFbwpQSG95enfHBI6olm+d3HA6YbQySGMGFVEU+
	 313PYtrl21/PpmUW/DQ32KNoLHzlxVLobcotE98rR1A41Vft3X5NynQ6rdR5KEfeobT+I
	 9TJtiqMXGdqvNF9LU4d2DrLiQXGvJLTNsk7AZX3cbx5Ba9/4Y+WCm12x0sOnS5b6bVfYk
	 2CnkGK5PHRseUDXky6z9UgaqcdVUfxCU/WfjXAPxbi+ycSnD1BC48IPXANjlGMkZwUlZn
	 646hjlam7qKyUyen6ooLZXnDEO2gTNx4BvXjH6f+6cQP2Z1ruKqSTaGOTxeGwXaIkDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xOuTIPzKoFyh/BnFrGUfVXixiiqM23H52yLZVT17o58=;
	b=Us9UaXX5ZPyk5QHCM58TzPayyF9MAdNb9lrKawoczCDG4STsGdPtZ86PfTA7x8fqUN//
	 FHdt/Lnot/hTvOC64Yums7tl65Yw9tNWImQYBR8nHAQ8U4fXfHqDlilF47FIdkX06UOh1
	 v5V+QDS0wEoUlyzKl9kjag0eLWez6nZd08jVCNw1szrnFjRUArnvgjkzjKpzeiGQST97v
	 yc2ibQ9NJ7BS7nzWBu0qBnjEydwr8NN/lMzkQAnQ0FsLSChQfurljXgKIIlGW9bDDTpaX
	 L4JNhzGvFiFQ6EdK3+TiGjayOXPZDkmBkDlmic7wDYdpPe82QlwoeixdwxSLp1X8F1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ouZrgw7d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RR1oxXBO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E008606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E008606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ouZrgw7d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RR1oxXBO
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PwEH2852140
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:05:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xOuTIPzKoFyh/BnFrGUfVX
	ixiiqM23H52yLZVT17o58=; b=ouZrgw7dAz4cEmjWICGbXds1jSh+aw7eTd04nt
	t7xvw+79dzdiEF7y+Ex5eadMfKdcNLgmcfaflzpgVHTwCsJWkEAj4RcYgY/jIEq+
	4MG9pO0TVMbD6eaOJpqQTfnsAarPIQBSvvdcy2/HbPYNfTCDAOF3q7u88qB2z6gH
	DlbG6775kQmroYjSFvQtCZKg4ImXpv/qyxDNVn6gcjUhkl0UT/phUVw3eYJlU76f
	sH6hujCKke21YHCLFM8mq85u53tddQlYjhGc5PxDtG2+Nq+sMxPJXWq8i3SwxdWh
	JKPPs0voA6Ot1aXcTEuOzShLOuy8EanNe0EM7stui9Of3Jqw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8vf7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:05:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a7d3639f5so322807985a.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588346; x=1798193146; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xOuTIPzKoFyh/BnFrGUfVXixiiqM23H52yLZVT17o58=;
        b=RR1oxXBOCBaOlRrpTkDn1UCeuJ7q0qqlrHvFRgkbMOMHj3gJUorwiMKkX5s/OpFynT
         DQswAQqoGROhxNz2wuoH0wDHPWpxrbabxkYmNxhA/5eYOgxA18MYWGpYxewZLokhIwhW
         bdXxZfxZNSTXcvQYGmcSZ9iLRwpdXUlcxso4JTVfSlKek0Io3kuwN+F5Og/5rVOlg1sw
         8tnmuKZ08/QTXwdaujdO0J3KQRPxlqfu6TmIbdpn576noam13e2kjKj809LvyEcf0vo9
         AP5haHahe1TzLEGSOoJaRGBRB8zCITTXqdLzQP+fQF9L/4KkeAn3TlRBTkZmi8EA7odS
         j8TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588346; x=1798193146;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xOuTIPzKoFyh/BnFrGUfVXixiiqM23H52yLZVT17o58=;
        b=XMGgBcctVTn4qMhYUhkxy+2GdsklV6emRTGa/35FJqLzWyBoKQ8Gjw8N0PJryCf2TF
         L57Ghg0eqkP/vDTar/BmMmJ60/Xnl0Q7sp1OdJkFqkVjfvyhUmjv1fOIyd1jGlw7V4zk
         Pe1VCTMM0Lyj3j9cgOI4XnSE5TBQBlISpjL4X1Uj/hoBO4jv8t6HjdPJctkvxpFzqNrw
         H++febh5ivqhwwkyN8lFWYMRfmZlwCYr+vp+ZRtFjRzkRFSniqyOvZTpCv+egCQomC5a
         I08PEEohl5TpE4P9Hd7PiEX/bsnYyE2zQW/Ro96eSQ0LUIGowoeqI92qStIw6hP7YITD
         jQTA==
X-Gm-Message-State: AB4q+uE102YIbVyLQpfuojZl5V2KT9zDiM9gNBbbNhvxEanlrN5abV9V
	3CBkm1A0dQo/q+KbYAUTXlNkqqE88SPWDfydIzIZxjysEfbhsEbxHqPWFKKDc1/74bcz+RF1N6I
	2Ba9tt10YGCNK6D2hBEuBq4GQ2GOOyQhwPKEwyuh6meqW4g1Yw+NgerQnxnA=
X-Gm-Gg: AZFdTZe8vgPJgMTtY+TfiHHdMScs5h+R7ayynDJwV8Ahr+lkDV4WgAxdknyYHq0GaPB
	oRkZ083t2keuJ1e0cRfa3vydl0fGHHiUj3Doe1c7dSxq1PEJh4iWpjGfUMd2OoLUYDphH4W9x1I
	YGUWHzyR0bioUiE4xhkQgzfF6BuTLHbNteRWf8lzdvhfKRHNwrRewVoHbwUht23Gl7WKeRY038a
	xMiWnKeHOs7U2pma+xodwmGwuF4SD2FmrJiOw99Fu+pLlbmq1hn4sdOymLnoaVMINGARnNbNLSg
	Wc1mX84N8pPZT4b1CPRytJy+dTAeY0vrl6yQnNE53cAVqe92yDRPfJXY8qKr9Kn+ZWzgF/vjfSi
	qxGmn5/r6WEuiYluw7J6XlP+O+UdHvy62o6GgKyYiSQKFfNmpHbuUjOxOo6Zq8e+DbnVX4eUy1V
	g=
X-Received: by 2002:a05:620a:414c:b0:949:3302:1d9f with SMTP id af79cd13be357-94f12c9c8d0mr899221285a.78.1797588346262;
        Fri, 18 Dec 2026 02:05:46 -0800 (PST)
X-Received: by 2002:a05:620a:414c:b0:949:3302:1d9f with SMTP id af79cd13be357-94f12c9c8d0mr899214985a.78.1797588345697;
        Fri, 18 Dec 2026 02:05:45 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36873absm36128915e9.0.2026.12.18.02.05.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:05:44 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH net-next v16 0/5] net: stmmac: introduce XDP rx multi-buff
 support
Date: Fri, 18 Dec 2026 11:05:36 +0100
Message-Id: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XSz27bMAwG8FcxdA4LkhL1J6e+R7GDLEurgTne7
 CzIUOTdB+fQCnZ1FvAT+fH7UGtexryqc/ehlnwb13G+qHNH9tSp9B4vPzOMgzp3ipEtBvKwXqc
 pJljuMPVA1tgQ2ZHJUZ069XvJZbw/vTd1yVe45PtV/Th16n1cr/Py7/nRjZ7v35M3AgLsjZAbD
 JpYXud1ffnzN/5K8zS9pHl6ejeuDKadwUBgs2ebqRSNtmHoT4MQzc7QgCBYIjmKJeTUMExt2J1
 hACGXaFIMzmQ9NAypjbAzBBCS9iWaHCNp3zBsZRDvDAsIzCwoGEgSNQxXG/s83JbHwIPDgsKpt
 Yuvjf1t/WYU8Ql7Fm9CwwhfBh0yDUCQMIQUWFtr+oZBWCGHQAgBYdADmt5Ksn3rukS14vYKAUI
 oUZI2ubCRlsKVcigrMSDomLnoPmVypqXoWpG9svUVi+1jEp390JylKiwfSk9bY0XQumDLoENuK
 VVlmQ4bbZ2NPSUSJ14n943yeDz+Azl7Ndh+BAAA
X-Change-ID: 20260918-stmmac-rx-mb-16469a2714ea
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
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Nicolai Buchwitz <nb@tipi-net.de>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: 8ydYpMNzBHcPDg5oQcGw6bqD24byDNLv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX6uq5AMAc96GS
 5QFicwf5NOsYvGh9TKP0bUUZ3RH2C6//RTYDhGhOqjyy3oUc2J+bj4DSJisX9o0S0Irxbt7kJvY
 eKfO9Kuc9NU78oXHxX3ColsIS+0doNk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXylAg3siXixwS
 y7bnd9WPMPL43utjQJJW2IAuoHtXNnzpONy2X/WAUNgmpJWwsoe0bqzUaPAtyvlOH5ZwzHhaM8y
 2nvC5DJRJSqOozdWBiiQHT/uMWXGg9EWQau/F1eePXSjvj5Bx4I2hQUUJbKV/rfRGDAEANbpztA
 tclO2zTgJNf/AUmuTHG9QoV9YDgmRQRiwyy9H4hKZ6hlM6lYxYlmF4k2HXkwx5hOa8Lb8QSIteN
 E1RigPrrm1CXxcRxeAiqdqZW28baQICeSN6gj6AS184CrsKXWQfSMx+c8iviHWnixaViUT1+zne
 3Ua8ZdJ03r7gGvXDMg5TqxCa0P0g1dc3tAg1c27PUFObFC24NHk0C5nxPaJeYSusX8B/KoNg9C6
 4kUiZxRij/GSxaM4JpPc4JoqjZ2RpKW7UhgYaLygluuUaZadfe0cLDK37e3RwTFe8voXW6g4A17
 lzXmEVX4etDMq/RKaPQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25057b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=J1O3e523sbyDTym-VSkA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 8ydYpMNzBHcPDg5oQcGw6bqD24byDNLv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

Rework stmmac_rx() to build the xdp_buff from all the descriptors that make
up a frame, so the XDP program runs on the whole (possibly fragmented)
packet instead of the first buffer only. Fix possible rx_q state leaks
when closing/opening the interface.

---
Changes in v16:
- pass 0 as truesize to xdp_buff_add_frag()
- Link to v15: https://lore.kernel.org/r/20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com

Changes in v15:
- Fix vlan check in stmmac_phylink_setup() in patch 2/5.
- Add missing SoB to patch 1/5.
- Link to v14: https://lore.kernel.org/r/20261204-stmmac-rx-mb-v14-0-5506796fd39e@oss.qualcomm.com

Changes in v14:
- Rebase on top of net-next main branch.
- Link to v13: https://lore.kernel.org/r/20261125-stmmac-rx-mb-v13-0-0f6bac53e8d5@oss.qualcomm.com

Changes in v13:
- Drop __xdp_build_skb_from_buff() utility routine.
- Cherry-pick patch 1/5 and 2/5 to remove sw vlan stripping.
- Drop NETDEV_XDP_ACT_RX_SG XDP feature.
- Link to v12: https://lore.kernel.org/r/20261121-stmmac-rx-mb-v12-0-3ae2f3bce174@oss.qualcomm.com

Changes in v12:
- Rebase on top of net-next main branch.
- Link to v11: https://lore.kernel.org/r/20261117-stmmac-rx-mb-v11-0-9fa5c34ef245@oss.qualcomm.com

Changes in v11:
- Fix kernel-doc for __xdp_build_skb_from_buff().
- Add sanity checks for xdp_buff_shrink_tail().
- Link to v10: https://lore.kernel.org/r/20261112-stmmac-rx-mb-v10-0-d3d04b65c6bc@oss.qualcomm.com

Changes in v10:
- Introduce __xdp_return_buff(), xdp_buff_shrink_tail() and
  __xdp_build_skb_from_buff() helpers.
- Link to v9: https://lore.kernel.org/r/20261106-stmmac-rx-mb-v9-1-c099c923664b@oss.qualcomm.com

Changes in v9:
- Rebase on top of net-next main branch.
- Link to v8: https://lore.kernel.org/r/20261018-stmmac-rx-mb-v8-0-5f58c0b25849@oss.qualcomm.com

Changes in v8:
- Add patch 'net: stmmac: fix VLAN tag stripping on non-linear RX
  frames' to fix sw rx vlan parsing.
- Rebase on top of net-next main branch.
- Link to v7: https://lore.kernel.org/r/20261014-stmmac-rx-mb-v7-0-5d2d70f052cd@oss.qualcomm.com

Changes in v7:
- Take into account the case where buf2_len is not 0 for the single
  descriptor case if the interface is running in xdp mode.
- Report rx_not_ls bit if the packet is splitted over multiple
  descriptors for dwmac100 and dwmac1000 cores.
- Link to v6: https://lore.kernel.org/r/20261012-stmmac-rx-mb-v6-0-2225050915c1@oss.qualcomm.com

Changes in v6:
- Drop patch 'net: stmmac: allow non-linear xdp_buff in XDP mode' since
  it requires some XDP fixes.
- Introduce patch 'net: stmmac: drop split frames on AF_XDP zero-copy
  RX' to always drop XDP multi-buff frames for AF_XDP mode since it not
  yet supported there.
- Introduce patch 'net: stmmac: drop multi-buffer frames in XDP mode' to
  fix pending bugs due to missing XDP multi-buffer support before patch
  'net: stmmac: rework stmmac_rx to support XDP rx multi-buff'
- Link to v5: https://lore.kernel.org/r/20261009-stmmac-rx-mb-v5-0-c38fa4eaa138@oss.qualcomm.com

Changes in v5:
- Fix possible read after bound issue in patch 1/3.
- Do not allow parsing non-linear XDP buffers if the program loaded does
  not support frags.
- Add patch 3/3 to remove MTU constraint for XDP prog.
- Link to v4: https://lore.kernel.org/r/20261006-stmmac-rx-mb-v4-0-efa4ca974e3d@oss.qualcomm.com

Changes in v4:
- Reset in_progress flag when the packet is fully consumed.
- Advetise NETDEV_XDP_ACT_RX_SG capability.
- Link to v3: https://lore.kernel.org/r/20261004-stmmac-rx-mb-v3-0-50fa171af9ec@oss.qualcomm.com

Changes in v3:
- Return secondary page in case of error.
- Introduce stmmac_xdp_shrink_tail() to remove the ethernet FCS.
- Add patch 'net: stmmac: take ownership of saved RX state at poll
  entry' from James.
- Link to v2: https://lore.kernel.org/r/20260921-stmmac-rx-mb-v2-1-6e826e1ff306@oss.qualcomm.com

Changes in v2:
- Rely on xdp_buff_add_frag() to create xdp fragments
- Fix bugs in rx_q state recording
- Fix the corner case where we receive more than MAX_SKB_FRAGS fragments
- Cosmetics
- Link to v1: https://lore.kernel.org/r/20260918-stmmac-rx-mb-v1-1-0b4517d404af@oss.qualcomm.com

---
Lorenzo Bianconi (4):
      net: stmmac: remove software VLAN tag stripping
      net: xdp: add xdp_buff_shrink_tail() helper
      net: xdp: add __xdp_return_buff() helper
      net: stmmac: rework stmmac_rx to support XDP rx multi-buff

Maxime Chevallier (1):
      net: stmmac: selftests: Prevent RXC from being disabled in LPI

 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |  15 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 327 +++++++++------------
 .../net/ethernet/stmicro/stmmac/stmmac_selftests.c |   2 +
 include/net/xdp.h                                  |  10 +-
 net/core/filter.c                                  |  80 +----
 net/core/xdp.c                                     |  98 +++++-
 6 files changed, 267 insertions(+), 265 deletions(-)
---
base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
change-id: 20260918-stmmac-rx-mb-16469a2714ea

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

