Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588351;
	b=sfks1/JBtRQfxlnGP75BK12fQHRtYFbjY2TW0QCxwjFC3aww1zHaIVEsoL0Fq92O5G5N
	 ZfAasTIbhD2GdHcqOWrkPJVCwd9ZvRGh/MG1sogw68mqgt6jeqNzxg3TEjFRx9EYu+ZzF
	 kI+CtvS+Suxg2uXvgddu68JyQgXR7ZzTs/unTSA5w1yP2hUB4bav2/9hb5DdS8o1sgVHh
	 BiqdYH5qYKrkog+IPNCRb2kVT3G3g8UwPl8LVQ6GNiWF9NbBxahqouvK/0valqT69mczc
	 2N7eSNWPqFt/kHtgjit8tDZpshvjfL/b58CDUypXjZEdtO7J/amCTMIdSYfBaCQh+xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YsTZp2ucExa3Ad1S0aSGjF7JJspShkwdNVMjdn9WUEI=;
	b=JYwAwXwt0zmFZ6tnDtyhUaSPXmgKo1D08VHVd43AUWBLhKqpVLpCxJPwG8PHYN1oTdc0
	 pqZXtVw+NFJENhTvPd/L8JP6n94IBlUvh82sqdjln5C9E9LKfxvk/+WDvaGwKl+FAavbc
	 Fbc+xW4H1YSTkGmiS8UPUk3ez/Ow6JfTAwc9gUiPpRqcrhsH4lvJ9Rsv5tKtRV2HL+BzM
	 BTx/K9u9S4rqwxVpIHNv6FgOs7Hfn0mZGKU+IpLq9+HXv0G3nEQVOYIewIV1LKIgAPT0R
	 ZtBhqoiW4uZtXC8HyjGkOpunBTHn9p4tVdBCudNQGG7R4lJBn07dIxGCUsnur/YfoXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AxFtvHq7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OGF2icOK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841A2606A339
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 841A2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AxFtvHq7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OGF2icOK
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Prlf1844128
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:05:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YsTZp2ucExa3Ad1S0aSGjF7JJspShkwdNVMjdn9WUEI=; b=AxFtvHq7I9h9KyQN
	ngCom2Wj7Pa7pPX+s2Xc0xNvSGkPaFVud8uvi2aFWGn7aeXfDav9TuvIqSdGkSv+
	PJMHAqs3rzkrRQ0wthIOnjMAtpBY0aejCc25i8ybdWYSDvGOFVvvURepEo/duYu6
	r0ut+QPJH1OlVMIEwXkE4S1ZLRaFygDljkv+KoNnOFoA8Mz1ZXj9wRW8QC4HMups
	38lhmbChYWMR6EUNPOV0ZsH+OnuCfjV7v21G2q947ZWT4dVGQbIIW6iseLNrKPVM
	G/nRh7ZEThmQgytfdFLKf0uJc8db/MbmWHAAchAbLy6/65s5Jl2uNdXNRh4MOQdf
	CUXCsg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0wv6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:05:49 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd7794a8f0so785317137.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:05:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588348; x=1798193148; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YsTZp2ucExa3Ad1S0aSGjF7JJspShkwdNVMjdn9WUEI=;
        b=OGF2icOKRAYqwXE/1IYBa66gwd5QPVa0RFeQeMQw0qDaykt72hQywA0bhhZzjajCJO
         bzFtwosuwHvzCXQ3ZFfrHlUxKGlJFnQWWFZyUy4qqdTUd/xxgnHMVwFVLX4zCg7ZjP+D
         DgQ+AmRkkqkLlTpSU4krJEdLF4xuT6GnsN/UrZ72Fu5nkip0/br7zmXUl4AeZq4+0qWR
         FswKUJSGzrbSFHZkIPLE48CVba9o8wgTt4sBASSpNzztlKfLaebCw5F0V7AWrLnLbnpU
         LFIyr0Owgt+3E+fXgJ6PAnhabC4PdWbMXkilMdnGJKDrgPTqNw5BTj9LWyDdNyScAbXz
         Cwfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588348; x=1798193148;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YsTZp2ucExa3Ad1S0aSGjF7JJspShkwdNVMjdn9WUEI=;
        b=cn9O2gMaWkeVmdc0H3qB6m5WsRJ60dhncp1INyKNImdsUCOUVkm6IcEU8QoBUM4q15
         FIEqqCMbdiEp3+tQtQkZyZICgxymNHbmrGmmbC5CAFrnwybEaj2/3OgkLQ3xw9TGNlie
         yDP2L/mHo44xpZQt97BE+pzWNNhfyy4/VFV3cfB6HvPE7YgNl9g4dml5k9NkxX/LFIXo
         bsRV4OFRBGSzjm0A8C8AB/WkXROxTSA2zkjNwuV0W9MVmvKRpEGIVN+W621YKP6BYmlp
         Ez3UBaaoEWw39l13KxiwzCnrPFTVocs0GmLdL0+QUmCRNS0N2XdgyHu5rXeqFZCkedR3
         tb6Q==
X-Gm-Message-State: AB4q+uEk0/ydi/T1ySza57Pzf2jy8BQF9zunmVGzuUwIW68XU6m6ZP5A
	6QFaZFjJJDPjsd8A90RNhjFSbXp2MmGG4wfNyK0CWMXBgoELDVxPTWzU4uf6xTJgBXulHMogg89
	HmPDSXlB4MDnJwuieSluIh7AkkWQ5tdEx2c+SN3yDCD/bltauBpPw5JUJJF4=
X-Gm-Gg: AZFdTZdtaGbo3VPLS1O82yP1d48fAK+dFWs7wYCToDpkn1mz5s4KBUmp6yTr9zBRYPb
	CVCSr4V+BG0ZMnSkbGqFjI2j9TAMhRijsIL9zmgrvop94mdlPaR2n9KAbMbTwz2s/YIaF8YLTbx
	kaFIDnLZAMfjxSR3hYa7HEGQoUkGRvPh7mNPDPWk037TSxPdhi6YP4X3J5Wfhxg39GxN6Qi4Xvf
	4L9y0tLBFOI0Y2FBIVEs01Z16JDk+W4nNXKIyIO5Cum/dRfJI9m8pDwCdmc135ae+S9e5fCKadJ
	G1IMFn5V7Z5c6hXaKq1dvrCsVMs8NrfDfriLfyOWJKZWbb6aJS8Q+whct5lJ4Ls/+1Bm5OkMD5D
	qSWiu/L8XHx1qo2cv5MtYj8XG5Mc79BO3UwgiC447F3ehsfB0pFMN9rsYpP9gfduHW0vTH9EEJL
	w=
X-Received: by 2002:a05:6102:238e:b0:7dd:7673:d2f8 with SMTP id ada2fe7eead31-7dd7673d472mr1577660137.2.1797588347686;
        Fri, 18 Dec 2026 02:05:47 -0800 (PST)
X-Received: by 2002:a05:6102:238e:b0:7dd:7673:d2f8 with SMTP id ada2fe7eead31-7dd7673d472mr1577644137.2.1797588347230;
        Fri, 18 Dec 2026 02:05:47 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm18608961f8f.30.2026.12.18.02.05.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:05:46 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:05:37 +0100
Subject: [PATCH net-next v16 1/5] net: stmmac: selftests: Prevent RXC from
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
Message-Id: <20261218-stmmac-rx-mb-v16-1-7b4c8bcc18c3@oss.qualcomm.com>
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
X-Proofpoint-GUID: jXIMZgjTNYFVUOqKAc_t2oMw3awS89sz
X-Proofpoint-ORIG-GUID: jXIMZgjTNYFVUOqKAc_t2oMw3awS89sz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX5fup1+bza3mX
 P2X8PDa3L18H88eYZUPL0TV2in0JoGmBAGhMNpOev7POLX7ZN3pEbMOoJz/IwyquPYXs6tBsZTK
 MKMapEDSpe1fxpYYYG38cJoZu+jgXXADHuGpnL1+hR8VFQ/09Y7MDdWf6XSLVx+WW4HXg1ZvuKZ
 sJogRb5o6wGBbDwIi5GIkjEDK+Y10xyiO3gKh0l4bk50abHFfZNEEMJYc6kYxBZvD1aMhcFnRjo
 OpKsxZJGKCQBcMLLm5nHj6OgbbrayYJFeYbpxRkJ0Nq0096inSY84XSsmQlTl4y+pq29FgAbfOG
 NWl41vRr4lObydlVlMs/8W09an7nCxoR/RxRJiTf9J0lhM+oNtkswgDBtR7FqVAYUX7roe54qtr
 EsCU3t+/FPUcY3uH+lLDviUohGyBQ58GobgW68WSSU7pymIz8DlOhXW6LJJB/mMjjfGZwXicfy7
 NjdtB4RVHhOM+EPX2BQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX80yzUtdHWhfq
 eE/Jh9nUe/wLRT4sGjkHoPwS1y1+qsqveHs5kADyQYtID4sOU7cCldSqhSn/bOi7pyts1LnnCdd
 hAWEeIY4mQ5ePYbjRZt3uASy+rPwSq4=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b25057d cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=P-IC7800AAAA:8 a=1RTuLK3dAAAA:8 a=EUspDBNiAAAA:8 a=n0w8uDsaLExeM0EjpvwA:9
 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

From: Maxime Chevallier <maxime.chevallier@bootlin.com>

RXC is critical to the RX path and some register banks in stmmac, so
it is blocked from being disabled in LPI when we know we're going
to need that clock.

During selftests, we're in MAC loopback so the PHY may enter LPI and
stop its RXC. This will prevent the RX path from properly receiving
the looped-back packets, hence failing the selftests.

This happens whenever the phylink config attribute
'eee_rx_clk_stop_enable' is set, e.g. on CONFIG_VLAN_8021Q=n builds
on platforms without STMMAC_FLAG_RX_CLK_RUNS_IN_LPI.

Fixes: 091810dbded9 ("net: stmmac: Introduce selftests support")
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Peilin He <he.peilin@zte.com.cn>
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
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

