Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194448;
	b=dr4bXHfBp8jp8OR+41FxBdaNnkT7w55DlQyiCxCwJ5g9MifDdktce0r3j9dtmr7GLE+y
	 y1sR7YeyJqKmHcTjG6zPUTx69a1tUQcv77WVTV1Ee7hxgbHeZV3H7Qa/ptmC1Fp+rlMiU
	 +iU3v34XnMLFnaOtQmFZzltvYSS3ucFmCrjgAkKDMY6ekRmDh0jgYn8pihePFYcrsNqQV
	 xeNqzxWXjlTQ9AA0r3i5lRDlJbZ91P33JsQXO3FU1z+xCC77lFCvUVFC9QemKJUfjfTtT
	 aZMYwB5yTiL02oeMMXQbElkbzNuiN/9KhS49iN7qt/Lw/i2SZeCh4zM05EBYcZ7HAvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194448;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=;
	b=RHoMoJ4Ar1Q13xnGfbxhJGafLSPI9St6hHGfNacW88FC0yet2UERud/iq1jIbKtfUKGL
	 6IC3C+6qWDAIY0hZR7fY/tU6/yPHCUHW0A3uxqC01SEPRMOLuesgLyAv55Gy5q0xlnfap
	 Vi/kIVxK8uZy+xSFWEHyq3T9vkXYNB2ylsUrQ7CgUY/X0o9Im7YZqTkBE65FW+ZfsPQPm
	 7jQZMymz2tBoEPfj/WqMwjpc23oNDTYl3MXnCmnmmatWQgFDhT0C0MgqNBluQ5EbbxvBh
	 jzhovTqsJFSM+WlMAScR5l/HGgjCoBw/mngUQJz47YS1QmJ4suxR60XRa2XAH+nrgiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OqTqGx2D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7N8a7sz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E9D606A320
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 10:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E9D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OqTqGx2D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7N8a7sz
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP86PPx4172438
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 10:27:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=; b=OqTqGx2DLbvyt0c1
	raqw+W9Uz2UALewGIvg996rIYrUl+Aoiuz3x3vDzSeGZiI7v0C3WIpezhOO6xYLt
	u/HKvk10/zMY6s9VvuFHwiPKua6tMoPpj8wHDqZYqIAbZ3PM63eh39NI9h9MToEl
	fRUz+ePBv9KgzPUunOME5uzXzU29HwQ04j0Y+lYlMVn/ail/asZw/DD8DE+fAEa3
	TtHqaPMWnZRJ5M0mharSKynxecj6eYfj4+dQSNbgrHmhy6rhuIZMBoqgJ6JYOAy2
	B7s5J4VmTWrr4OZQCWtHXA+WPXZaeVrVSj+KU2HchM9vCN6Iqsegsf6nuQUwenUs
	GKNc6w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js86b9whh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 10:27:27 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so2720609a91.2
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 02:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798194446; x=1798799246; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=;
        b=i7N8a7sz3eo4BhsJeo65j8r1+TLsgWOwV/YUc85PdBWz1nLagkMxTH/j8gSZqRhvxJ
         Xetalg1Uw0mN+bf/iWZgXexsoyj+Cu1dLYfPohOKoiaYLLgRkxQX/5RYeIxPzPAr9nNo
         HrzNJpvgS9510HGthtdIcaRFyVDnKzKKCNmr6sZcWvTfImnHhX5ohY+KwE6PN88Nm6aR
         QnA3TX54NOrLF09rLLjnVjA/IWYxxn7YvtwxUsj1QTnYeInwSAoKIckKIwuJW+XN6qYG
         ckqOtJTlDUk8IVPsaKccZLpoVAP3l7GuDyLOccuFojAzFG30DB5dVOuaeh5GapdVgjIz
         osJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194446; x=1798799246;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K9CUTPclAoQX3QXpDddIfIgIZfYAcV8UUQ1UXfkvz0A=;
        b=2iWEgge3H2VBH+L5fd7thA/RCjWuibNZ7lAA4HYL1nkbtQIGuftBnv92CJkK8VZIRy
         LB67YvHToccnJSCWR6J/eoRvuL4hgtFQwFOnVT2tn7YWZ+bycfhoDI0DOzAC/rj+vjrr
         bxv1VWVeBuksGYjpDqRSt5lyov+TiB/K7Iw0w5/lIuBJHGy3343Xfc7jLRddgECrBpAd
         y5k5hnAcinn0aFXL37OdeZMxRST97Gxa51qSpa7IsR7eypmnkcCw+s1fIzDW00l7Kbey
         CDIJcNHWQ/t31hvAsSSdQx485HQtpgvlMsJn/M9jJJP7iLC1D0S4MTtKa+l08+B8kfIl
         NhSA==
X-Forwarded-Encrypted: i=1; AL+hErGi0GkhyA5FJ/RlWXTGuk0l2vXwt4BeaDOG3OhXCsvViLFnLdf1d46ZUZ2GGJj/dsZHajMQHG4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOJtF00AaArZU6uNMdc+ufvv6BD8XeXueYHaIVxrhQKidkhT1h
	9vjsC1YDBap6/bx4BqR8fN66H5liNlZnGYyPvz6A10EVjoflx3lLxdGX3PKI/72mPwbL0gEy9mp
	AGwsUpFSI/Lm/9CIQTwZeVBizmHCCC7eQzK6PovCcB5TcuiLHDTxfRqwNw3M=
X-Gm-Gg: AZFdTZfUqmMrckYKdT0i7ainQso67A3ZU5/hVdIgOaANYQIRUk8ssjrE7UjeLjgn3iZ
	16FK8eTpC+urtg335ioWP5qBkh7BozU12JVT1AgFTgA2H6vCRpfbv7kUBNBqUfBpnjX2J2h1kui
	tMkPwK4ZVJ4my4wop7p9XMhtmsr4c9xjTvHvRgQdBfTCMFe0BLxP2RVk8VJXSom0KQRGjEuejPp
	+dzIPpJBueG73piu0fn0WCXfIFqgtFODzj76axhZ7xqfsJjwi2dr551wyKCdgqW4xJQdV4hsF/1
	TzLxxrGJYyNGEH0h4SuJ+++duXQaTnQ9+VtOf5j2V3GOm1B8mW0SBwiQiYe3T8YjUbkXQugzEeV
	qUoJg+eY2JRjLlKd3Io81BLLh4L43neG67+xDtwaZTfqAci15LaPxJvtncrm3tWc28LEVpP0zHQ
	nBpZ/Luh3ydqo1F3t0
X-Received: by 2002:a17:90b:1847:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3bbbb8e08bdmr9788205a91.55.1798194446377;
        Fri, 25 Dec 2026 02:27:26 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3bbbb8e08bdmr9788185a91.55.1798194445839;
        Fri, 25 Dec 2026 02:27:25 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm18888483a91.8.2026.12.25.02.27.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:27:25 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 18:27:05 +0800
Subject: [PATCH net v9 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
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
Message-Id: <20261225-stmmac-safety-fixes-v9-1-5545d6eacf21@oss.qualcomm.com>
References: <20261225-stmmac-safety-fixes-v9-0-5545d6eacf21@oss.qualcomm.com>
In-Reply-To: <20261225-stmmac-safety-fixes-v9-0-5545d6eacf21@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Serge Semin <fancer.lancer@gmail.com>
Cc: Choong Yong Liang <yong.liang.choong@linux.intel.com>,
        Wong Vee Khee <vee.khee.wong@linux.intel.com>,
        Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org, Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798194429; l=5583;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=JK94NhtHY4Gw+3qb5E3XqQLRhvdLAIZMss3EzqLoJ/I=;
 b=qCHPFDwJxAmN+qzTj8ApHcW74II8wk3hUAUQZuQ+OigPCi4L66wuhhIyo05CSNowezOzR65aL
 SMgFg8Zq9yeBsj99sfpV7qxrMMZkbBDWmqDxoMyH1sFKJyFmGznHkSa
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA0MSBTYWx0ZWRfXzIu8pHCnHTZQ
 zDrAl4QfZZntE6R0sr+J2Aqm0HtQxwmq2RqInMC/l7aYyigWudxJqLj4aSLqcIbnQqnjxHim+6q
 Qg3NWt9GvrcnLsRDuYBjwfM+eSL/9KQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA0MSBTYWx0ZWRfX2uI1s1vrLIaO
 NQyJ38tHMUjeTtgb8a082qhDArhHQ+Ka9CsriwP2/Vjqnllbtie1imx5j4Bp46iSp9oqHEGfNs5
 td5X+SI8xfsb7180HdDPT0tHOaxCZUoiRtDavSls89aTrnqjfQBfl/GD4ySVvtrZnvAmI4yBLd+
 1WlUvyQnlo/7GFkrt7rAcpyOWiY84CBhIjm5Z5wP6M12TjrBOpJ9S41v8lUU9pm5qAQ8RxPaNv9
 Kuk2BLWXIGjf61Es0pF9mxz0THn8CWZxSmLABplk2UOAn/bpxUz4jqbj8hog5cQtNClurSbO0EQ
 BJ+YVrHCD3LG4Pz6vT45tbUBlpWywe1hweHM91A6r5qdydRjtR4OsxiCl6LnjcpuwmHCO/j0xnN
 OUgrHT/+DALO8RxwkU1CTDRXOUgWbcdlQRJN9J9eI4OGFniE0D9zIPiIVPDy1F0qNUyLtGD2fLq
 wVzltrx55GPzBLt2LlQ==
X-Proofpoint-ORIG-GUID: fBBhRCc41heDVXySqwLETprElrrGkJtf
X-Authority-Analysis: v=2.4 cv=Cr8q4X4D c=1 sm=1 tr=0 ts=6b2e450f cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=eiKkAcUCDHOdLUrZml4A:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: fBBhRCc41heDVXySqwLETprElrrGkJtf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 clxscore=1015 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250041

After a functional safety error (TXUES), stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset fails.

Commit 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback
during DMA reset on sa8775p-ride-r3") fixed the DMA reset timeout seen
when the PHY gives no RX clock at reset time, by enabling the SGMII
TX-to-RX loopback before the DMA reset on needs_sgmii_loopback
platforms. However, it only enables the loopback at probe and on
runtime resume, through ethqos_clks_config(true). It does not cover a
dev_close()/dev_open() sequence with only a short gap in between, which
is what the safety error recovery does.

In the safety error recovery path, dev_close() and dev_open() run back to
back. stmmac_release() calls pm_runtime_put(), which only queues the
runtime suspend. stmmac_open() then calls pm_runtime_resume_and_get()
before that suspend has run, so the device is still active and the
resume callback is not invoked. The loopback therefore stays disabled
from the last mac_finish, and stmmac_reset() runs with neither the PHY
RX clock nor the loopback. The DMA reset bit never self-clears and the
reset times out. Any other path that reaches stmmac_reset() without a
runtime resume first while the PHY gives no RX clock is affected the same
way.

Add a new pre_reset hook to plat_stmmacenet_data. stmmac_reset() calls it
right before the DMA soft reset. The Qualcomm ETHQOS glue driver uses it
to enable the SGMII loopback and RGMII_CONFIG_FUNC_CLK_EN. The loopback
is still only enabled on needs_sgmii_loopback platforms in SGMII or
2500BASE-X mode, and ethqos_mac_finish_serdes() disables it again once
the link is configured. On the other compatibles the hook only sets
RGMII_CONFIG_FUNC_CLK_EN again. That bit is already set after probe and
nothing clears it, so this is harmless.

Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback during DMA reset on sa8775p-ride-r3")
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 18 ++++++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/hwif.c             |  3 +++
 include/linux/stmmac.h                                 |  1 +
 3 files changed, 22 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..7968b6445292 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,23 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
 	ethqos_pcs_set_inband(ethqos, interface == PHY_INTERFACE_MODE_SGMII);
 }
 
+/* The DMA soft reset needs an RX clock. When the external PHY provides
+ * none (e.g. CDR not yet locked right after serdes_powerup()),
+ * needs_sgmii_loopback platforms rely on the SGMII TX-to-RX loopback.
+ * ethqos_mac_finish_serdes() disables the loopback and only a runtime
+ * resume enables it again, which a quick close/open does not go through.
+ * Enable it, together with the functional clock, before every DMA reset.
+ * On other platforms this only sets RGMII_CONFIG_FUNC_CLK_EN again.
+ */
+static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
+{
+	struct plat_stmmacenet_data *plat = priv->plat;
+	struct qcom_ethqos *ethqos = plat->bsp_priv;
+
+	qcom_ethqos_set_sgmii_loopback(ethqos, true);
+	ethqos_set_func_clk_en(ethqos);
+}
+
 static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
 {
 	struct qcom_ethqos *ethqos = priv;
@@ -951,6 +968,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	plat_dat->pre_reset = qcom_ethqos_dma_pre_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index c0560109c90a..072358966460 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
@@ -102,6 +102,9 @@ int stmmac_reset(struct stmmac_priv *priv)
 	struct plat_stmmacenet_data *plat = priv->plat;
 	void __iomem *ioaddr = priv->ioaddr;
 
+	if (plat && plat->pre_reset)
+		plat->pre_reset(priv);
+
 	if (plat && plat->fix_soc_reset)
 		return plat->fix_soc_reset(priv);
 
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index a67f1f71eb28..d01ab35bc712 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -280,6 +280,7 @@ struct plat_stmmacenet_data {
 	void (*fix_mac_speed)(void *priv, phy_interface_t interface,
 			      int speed, unsigned int mode);
 	int (*fix_soc_reset)(struct stmmac_priv *priv);
+	void (*pre_reset)(struct stmmac_priv *priv);
 	int (*serdes_powerup)(struct net_device *ndev, void *priv);
 	void (*serdes_powerdown)(struct net_device *ndev, void *priv);
 	int (*mac_finish)(struct net_device *ndev,

-- 
2.34.1

