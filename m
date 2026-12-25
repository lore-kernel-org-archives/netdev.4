Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798170940;
	b=Y/QwEIqkTG2co+plW5me0MuzUxtXOZmx/KaPShBTeTlusWxSazgBZVIJS5U2N2T/PFbJ
	 DCSHBwVuN2IcpkjjpeWapka+jT+ZG+kVMqzhbCoLegtNvNlDiAQE6+QPReWKScZxrsQWG
	 TRQPrOyDiP+YC9d5Ka/3k2yms3tyAmb/1BJWK0YkcbWlAKEqtZD42EPXIV3JrvA8sHVyQ
	 PbHcMiedBIARCXoVQa/fzZ6MUcc/Z3w9uANRjUqDGJQCRj9eoTf2ITwYEd+Tf9CpB+mVz
	 w+qFC9UnIdnP/pvug+pZaH9HKl3/kJAFwKSfEGVpnnVNZGvBT/I7YIUmHZkEleETE9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798170940;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3ulmtetGYolu2XGBoSPFLj6z0g0biokas84b1J61AKw=;
	b=Ii8w7c6hQNZzthi/7m3oXSz6qhyRNtWqE5NEnO8lnIR2GBkwkRkYUXVb+/wMUWD0pdDD
	 zz2Nf7U6WuExxBe7dHnQvX9TJKRPQ0DZQMKpDfdD1M+P1CxpjyuViqQUZGJJtZC8Qi5kt
	 KVVYbWC8nlgxaKUGVkMIgf9IkhZtjBtUclS75lOHZDpmqj4UkE5rh/TC17A39o4Xmnk12
	 4X+/CpCbTapkC03dRhnqpJoJsVqvNawutsTQ5alNBwOCAS7wCQSaftDoH+twlp/L2cfRt
	 EjbB9Mw8m8xx4dtktC+49HfstWNpDsTQZ+DtG7xogvY5VV3048lVoiPk3vN5z7oy2TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VpmV2UpH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jfDYg56r;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA06606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA06606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VpmV2UpH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jfDYg56r
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0RCYG539021
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:55:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=3ulmtetGYol
	u2XGBoSPFLj6z0g0biokas84b1J61AKw=; b=VpmV2UpHnAzn7KG/hB+AkNXolIs
	wjUMAq2oHBMWqM9YqxCGtzKYjczFnKpIC5zLV1obaLuPs6AOAdEK7s6cQsomdOF8
	kVDjQrLOfP9HWFPKrYzFPsKpVwkAo1x4yw1lLsp8bmxaQqTAxLr66SAkyCQKSV0Q
	YqJxwPbppSXFCY2IazkhvjDBHR9PqJzlUJlDZwZjg8eNrglIWgTtpDCuQN28U2j4
	q/3RYUvxWR7VJuq2L/Q0u+xf2MiFRADJ4CgLPrmuqN7JLSCLb1DhG2lPnO57XVt5
	InwafbAZ6fSAxNmr3oPpeoTjsm407EMOuwwMLRQV48KZWyYxbi48mMxQgwg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw74d8d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:55:38 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87a66so3082451c88.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 19:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798170938; x=1798775738; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ulmtetGYolu2XGBoSPFLj6z0g0biokas84b1J61AKw=;
        b=jfDYg56rDVRCjzPydjpCoVCUyFaBPap3s9zVlpa9otc8csho9/qT1v+c7jp9pI2L1S
         p83UXYJVIt6IY03x9THrJJKlH6SizjPV4/k4rFS1Jf9dymhUzvjA6UWs9mhtgbdp3EWK
         y0unb7PKiVMFoA1OLMpY3xM7COPh6BwT8JYpyDgDLH0bS/p8Gke11tlbQ14NRhX+8Edy
         2K9AbYB/7wzdOvmvFN+GdIAiWwDZ1VLUwXUErBlKxKsjVLRdR21K8MbNm7RMI6IDFKek
         /ZCaigaH9g0YywA5dTt3LlYOD/zvUNQRGJC3XPSodT/fsofRL4HEcZhK3ROdRigtEzds
         DW3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798170938; x=1798775738;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ulmtetGYolu2XGBoSPFLj6z0g0biokas84b1J61AKw=;
        b=MXSYTnhsi/XvswKdqS59sjeME4TaeUMMhU8RY+/owi4jMxqbgPAC9jI/j/CXdpWEXe
         PO2tOyYxkllHPh/0RwO+/N/B901guGm8G1aC6mqElm4DbmtL4vPEvlBm71bLGV6fq74v
         4lVWBEYbkxFbeLResfUmbq/1+9Dju934+KCK73QZu49cea01jbmP25KpV3Kb4f3q/QyB
         XKY0Gll5hDbw4sGMzFpVzgL/BBClHDrWBnCH4NFSNmvr9dxre+uHHPSr7F2tBiiRUL/Q
         Hj68cLe6BM4EPTkjcBE/5Y0tTGPumFY4lluO8xszrRnwGWOIf2hHcj4krn4pipPneh3k
         57Zg==
X-Forwarded-Encrypted: i=1; AL+hErHAOOoEtc+chZHYYoNnU2hy1zD8ooVLZmyl9DQVNTQG0o3J+/0f+jz9lvC76jgX2oVcBm+RHOE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0Tm/H/79GyDHsqZToIV248byADJHiyO+E4B53pyZOPHUA/YjL
	ulFAAGFHiMUwwIi8JKtAkuKnl7BIkDOhG2AoZE53Ll8mVJF8cMElQJXEF7w0Od0HGpv3BDGxXU4
	nuWJyvj3c2jBlCY2vK8grNgXeGDWZJyBGdF5wCldZ7RiW9mRC7gzfgKWzWKs=
X-Gm-Gg: AZFdTZcAnvcH8BSfI5G8X212drsaQrjTfpK1m4IpRPTQQt++bhsptnMF5EVbt2K+AC4
	H9bfoOpC2i5OunKvFTUzYR0CmBs6s10IH3qA4WVfuwYOQqWovf/FdBTi48io5OyjTSSGSTWBc30
	mMxD6nb1OVSV81OvEXhuDSB9l+i6RX+BajsRxqEHQC5AqHbASC65W4zVTn/gDAIOs1iFoga/6bi
	4mhpaAHPWGZGfC7ANAJljmeAOpqdhiesTiWLkJjpfkd5JAf8hTsZ4ixjN7DXnUm52+BMJYBLxSG
	aCnf7eKJKq6tvNwXp1fgwRIbu9yYbE/paGVX/1aLbDlQIWQr4DrM2DHg5yxNmQsecwYrF/hdy6U
	ZfPJ6ANvdgm52zPzsZuuu5I/NiOM0b72vxIgPy2dJJNR19dOh8YYueGmYukkvlaNpC+Mtw1Y6SF
	AckI25qFGq/3mHmECZhDX/Xje8kMrXW5N3kRcj8v7Ich4=
X-Received: by 2002:a05:701a:695d:10b0:1c8:1442:3cbc with SMTP id a92af1059eb24-1c9b7db2855mr11120914c88.15.1798170938081;
        Thu, 24 Dec 2026 19:55:38 -0800 (PST)
X-Received: by 2002:a05:701a:695d:10b0:1c8:1442:3cbc with SMTP id a92af1059eb24-1c9b7db2855mr11120893c88.15.1798170937595;
        Thu, 24 Dec 2026 19:55:37 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm54277095c88.14.2026.12.24.19.55.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:55:37 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>, Jakub Kicinski <kuba@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org, Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [RFC net-next 3/4] net: phylink: check has_c45_regs for SerDes mode switching
Date: Fri, 25 Dec 2026 11:55:09 +0800
Message-ID: <20261225035510.1254120-4-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225035510.1254120-1-shengchao.guo@oss.qualcomm.com>
References: <20261225035510.1254120-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: VubEiLRVLpVpICjO_D5vUbMH8NTLRAOJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxNSBTYWx0ZWRfX6c/ABhR7HitV
 w7W7MaqyvEnNPF3prG7zLcevJHeA9DlhiQubuDqFsVGGAGkpwf/RBUYH0zS5xlijJtXrvTer2h4
 NQFw5Jmw3qNLDi/3zh5KZv6qc33H4p93fvFfG7ReaE33YQSpezLCldqrf1pUC95NmuhvkuSuuye
 SaF6zkS2e5e9vkZ/+YApem2W9KcA9+6Av8M0OhefLG7a+LcKQPtfJyqWie84XFk9FImfwoU0JdU
 zz27EbR2z/qHWPEYOzrc6rm6K+Er4CIgQSRFCAjL/cpXTr4NS47LshVSDUv2zzl6/1fViSpqRqq
 jSMRiTdqATUvgetwBihmqT4WUv57m1I93t9nlB7paqUtIRODCFDp6lPkwokSRqrDwjAs1UIzAwd
 4g8FMGo7A5zIinso58pfftXVmI8Q8aVEfy66hE/iPXBBwbWGshwuLor3wOxAXWJw5qtSwYRj3Ke
 esGjqREyPXT/cHYhO/w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxNSBTYWx0ZWRfX8Fwvo1ZOpbHQ
 zll+FtdJw3C2KLqIhGay/kGitqu5Q5a7PjnfHDEt0cRjs2oUNYzLE2Eae7IGOcpZ2EkJPqMdeZl
 XLbuKWJHg2piWH1vX9Je+hsbU71pCF8=
X-Proofpoint-ORIG-GUID: VubEiLRVLpVpICjO_D5vUbMH8NTLRAOJ
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2de93b cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=N1JcrPQqIz9SrPiSwU8A:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250015

phylink_validate_phy() assumes that a Clause 45 PHY without rate
matching may switch its SerDes interface with the link speed, and
validates the PHY against all interface modes. That depends on what the
PHY is, not on how its registers are accessed, but is_c45 is false for
a Clause 45 PHY found via Clause 22, so such a PHY is validated against
the current interface only.

Check has_c45_regs instead.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/net/phy/phylink.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 23a7479e37cc..59adb089e9d7 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -2283,7 +2283,7 @@ static int phylink_validate_phy(struct phylink *pl, struct phy_device *phy,
 	 * against all interface modes, which may lead to more ethtool link
 	 * modes being advertised than are actually supported.
 	 */
-	if (phy->is_c45 && state->rate_matching == RATE_MATCH_NONE &&
+	if (phy->has_c45_regs && state->rate_matching == RATE_MATCH_NONE &&
 	    state->interface != PHY_INTERFACE_MODE_RXAUI &&
 	    state->interface != PHY_INTERFACE_MODE_XAUI &&
 	    state->interface != PHY_INTERFACE_MODE_USXGMII)
-- 
2.43.0

