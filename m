Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901023;
	b=lRosW5ZNhOF2Bd4INZfbFD0t9X6DGsnxkNjFnC8NQZ2X9U0qCKQY/v96iKkTkkmegN+2
	 EBmrpqG+frD2GeYtTxAScl/dn5PmTpDMejLnvfOVOUku6et+BfwCFTsqqZYXDmmo640i7
	 nwdw5ljLny2e+0t057FGiI/OanPSq3DQ1onUJPJav0sJVdCa7TSBVBn0GU41e7n8HhINV
	 lN+hskNsciWqRJCYOb+1/UmEtxWgdfBO2Rg+uM/E4JPGxua7uAZ233uIZlOXWUZ/TYhgA
	 DCKi8SBt2bkbyywgr6PhJnazhJVmDvWe+CacKBek5hiCa5X1k+AHd4iZ4C7V3iP2ltg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901023;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=skhwC36CJQ4KiTG7XBbnHwijNPHeKsXIOGd4HZ8G4As=;
	b=OrO5bjoe3eLifisSDmj62M1/DiSpXHWFl9R6XEgRR/HVN+33tCAqThHt3Sl+CeoiMf8i
	 Zp532Ox7iD1BFXZbSeedNqonlSX8hPZNZ+QOyCudf5gHq6GTPRbTryEdV9nnSV8Q41Cho
	 5mU56mFpGUbAhzbmN9XOc4CtnORYN0gdQcnjtjqT3c/aieVuIHnssPqpdmn/SuB8Rr1Sm
	 E8bK5tevWluvZzDPkHngmgUxMfVuJJj5+YlA4COUxk6AkrK7cLoUfCDg51DzIalOGx1z2
	 y4wAv47VmuLIsK3LonBNcS9xeFLG94kNba3LHjaPJPtmZvGWB0VemQSg3Kg3R/sodig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OaJSifUf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YUPiFc26;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C84C606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C84C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OaJSifUf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YUPiFc26
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9ZAv03562597
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:10:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=skhwC36CJQ4KiTG7XBbnHw
	ijNPHeKsXIOGd4HZ8G4As=; b=OaJSifUfeSky+Qz9bvJKJWp+jFLGm2QkDbz9WO
	oEFxd7kASO8lQzeMFFw1dBPBsyz5Az3ViP5AH4ZubxZ2kgobcLkkNOQPM6mU3O1v
	o4hEKg96jZyjq+S4iV6VWYbcRpmCUXnj276bvoOnV3LTrcWP1QKorNyKi8PjXNeM
	2R7deGe4P8ujVI9GezniEMWzdF83awbROErgqfA/PVvGWrTo/VINaEirLLKquUos
	lcDVcjeEVkCYiaq89yrbdgYEA1qNc7nGAioQADscynM1YNCQ4XvuRwFQo897J93I
	Xwz0DVXNWRiCYMtgFXsWgCQUl5rM5AZ1x+yS3Jc+uffZEklQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpu2b4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:10:21 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e09f506e8so84805241.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:10:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901020; x=1797505820; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=skhwC36CJQ4KiTG7XBbnHwijNPHeKsXIOGd4HZ8G4As=;
        b=YUPiFc26wQVNfoMofQrcS8bIiwkA/N/vMWRmE0Kz5NbVVNMxOaoXYU2zC1bnzp0TLE
         a8O45FsEp+T54GeUzmzcF46uZc56pMwZ+Cc1Ke0QlbpWJMIBDGtcXa0E3ae+SOP4C+vL
         HgSGBlHqkWOpe9SIAxpk8ysc/VQqhVdKxE0vEklfqYbgYPr2hia67szyUBBBmU4JTYQX
         tC8J0fumi+BHLyvXb9zp+XyRrUAS2HyBjeQfUMfmtcNhUx10ScKgctwty3L40oi+UlWN
         56WCWzJLdEEG47br/Mm4XJdZ46sXn87GEasRkC4gctAqOA1bvp42fAQA0DdLZE/B/6j3
         uU/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901020; x=1797505820;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=skhwC36CJQ4KiTG7XBbnHwijNPHeKsXIOGd4HZ8G4As=;
        b=Ajlh9P7F0YI5aonUL+q5xMCYTO7JSGsEfXsJt/Q19Ssgll4VpFJqZv8VT405bKKyh0
         sydp3Bf7+TjKHI5CbVURf9zwJv1JA5K4nQqn4JUV4e2gOEgzEidt7s35fjBZ4TRo2LgR
         LNRy2suLUVUmhB5NQL4MsqfEnS4W9l+YxxiYdFM6R1+WuVfqN4d7WV2senOF8Xk6JJV2
         WnL9ISNBrRdHNaJbAF5CSrA/daPKqYDHP2Xrlzo6/nv+eQ7kgcqe/d3POlupyO1z2Jda
         Fn3xY+dDvLsbdAE/0+sCdDhetP66FU0Vn848I9Z/Udjy8jRxGyKwohPt8kT6PLZWi2Q0
         o8Og==
X-Gm-Message-State: AB4q+uGgURZZxn2hwRdCJcCwfhP1+S2klxafZteMtLOV4Q5dfUz+hZ3g
	3srWxAUARSne3eyXISRgPufaGZN7iO4ERVYkHsf8OkLEtHJOMK3i+uKbmMDcdd4kCImOsuigXEV
	GnOjT1qKvUG+uwoneyS7em/Ji58At/2kSI/AGt/0sUwMH4KBCr2WgdjKBHX8=
X-Gm-Gg: AZFdTZeAuEm4JNbYq3C+KcPh9E122VrGElLFoevLkyBAJJtWQKdSsw8tKYklIOHxeuZ
	swxYg/kusS2Fay4Tczy9t+7QOf4Vqwn1+PpHTtZcj+qYIUMP2acFbIleJILw7B6vnmoP0VAqB1F
	cbRR6FkFyekkuZ34j+ZVK2GAYZj7i47DHF3+O3E7qQiSB9uZinZor0w+Y36qX6k9FBdviGyjnde
	QWbrdnIMm+KgoSZFMAOjDpsvDPmJO1BnryWUZVNdUM3LqZVe8nn2NuYOfXqnYqmTtPvnYWZD24m
	XPIk3K4GB+UQrirsO8sYxM8yXX0IWHzCVNJGhRl+RS7AHw4l9nWNVJHlG56M3t1tT3U2FAumP/W
	HE2lleo96JfFHt312NHv5jlrUeusAokBh0eC3BdxTVJEhrGSZKotdd3t0DqZS92M=
X-Received: by 2002:a05:6102:688c:b0:7db:1501:fac3 with SMTP id ada2fe7eead31-7db48f21fcbmr2562999137.27.1796901020002;
        Thu, 10 Dec 2026 03:10:20 -0800 (PST)
X-Received: by 2002:a05:6102:688c:b0:7db:1501:fac3 with SMTP id ada2fe7eead31-7db48f21fcbmr2562970137.27.1796901019488;
        Thu, 10 Dec 2026 03:10:19 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671715sm11397219f8f.27.2026.12.10.03.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:10:18 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH net-next v2 0/2] net: stmmac: preliminary RXC gating fixes
Date: Thu, 10 Dec 2026 12:10:01 +0100
Message-Id: <20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4XNQQ6DIBBA0auQWTsGqaJ11Xs0LnCKlVTAAjU0x
 rs38QJd/+T9HaIORkfo2Q5BbyYa76BnomBAs3JPjeYBPQPBhawEbzEmaxVhyIS0eHrhZDKuHGm
 SDfHxIttOQsFgDXoy+ZTv4HRCp3OCoWAwm5h8+J7LrTr7X32rkONV6aauu6at+HjzMZbvj1rIW
 1uStzAcx/EDs8aws88AAAA=
X-Change-ID: 20261207-stmmac-rxc-clock-fix-p0-cf65c0b36786
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>,
        Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
        Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX/uTh08OZ4dkz
 jfkpSByg6K+AtCNhL/iGvOoNH7B0kYqkXmtFLXJ56T7edDaZhvogAaYvxEj1rXLvW9grmAdFJf/
 eendQHr16qJOUtEU/iiWlBxawfanwuo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfXzDsTOUFaP4Yt
 qT6GXj76VvHzTzPBLyUDIfEfjBsbaTi4cF86fwVnA3fYxLoULSqrRPaUD6YvTXRGvIoYfGKtCS4
 EoYt6qviqUJvF7vo3/g90VOQIpRlm+sdevdcw+x7OgTfm3kLKMKHwvRfWIpXmcPIb3weZvmbk74
 qj5UhcCQgxk4KJr56jCDqVpDNbnypn2kR2xok7u5ZcW2TiNRXoM14o0/s4N2TokvZO+UYZ3BWEe
 tgr3Rwm+P+H5+GzYIcXRZwGYWl/MOI0YPavl3gCg2VQtIZCR0Nbcib6NV7X9zzoFx09Cw4SEe/T
 pWvcaMzK2FqTtiDykzLERrGC3KkdDbCLtLHc+sfeFlh10F5AKPajocnncONZnGMnweP9+1+YePN
 tFJZwco6CuV4dYzzD/0L40vO4afCZe3TBvu850wmGHc/nEdKfTcqE0o1Ivghdp8064lWert44yW
 wL3GGtEEyckbohpYQZg==
X-Proofpoint-ORIG-GUID: UX8DCJUY8K-Evnb53ze5T0FxI4tFAEPK
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a889d cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=GSZ_aaFr9CW_KNNNJI0A:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: UX8DCJUY8K-Evnb53ze5T0FxI4tFAEPK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100044

This is a preliminary series to fix MAC/DMA registers configuration
while RXC clock is gated. Please note EST and PTP configurations
are not fixed yet.

---
Changes in v2:
- Fix rx filter selftests, including syncing rx_mode after the
  promiscuity change in the flow control test
- Drop Fixes tags: net-next preparatory work, not intended for stable
- Link to v1: https://lore.kernel.org/r/20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com

---
Lorenzo Bianconi (2):
      net: stmmac: implement ndo_set_rx_mode_async callback
      net: stmmac: keep RXC running while accessing VLAN registers

 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 15 ++--
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   | 16 +++--
 .../net/ethernet/stmicro/stmmac/dwmac100_core.c    | 10 +--
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  | 15 ++--
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 15 ++--
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 79 +++++++++++-----------
 .../net/ethernet/stmicro/stmmac/stmmac_selftests.c | 11 +++
 include/linux/netdevice.h                          |  1 +
 net/core/dev.h                                     |  1 -
 net/core/dev_addr_lists.c                          |  1 +
 11 files changed, 98 insertions(+), 70 deletions(-)
---
base-commit: 74dc3c3189899f71375c338de32aa49bcdafb264
change-id: 20261207-stmmac-rxc-clock-fix-p0-cf65c0b36786

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

