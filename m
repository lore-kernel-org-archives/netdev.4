Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833712;
	b=Fjpbz9kvXR4nEaaN4C5yoggzerWTLJtWC7mRKURDIVhz6xDVxNhIgTDTWC9yOJZWC7y0
	 rfiooqDefVTKR2niQZ3B5uxuWpjWT4KCUJV/2elT/ufzsaxaDR1ltM27l7qxhcdSLQUG+
	 DAIjDjUoiSfwdo788AHLe5S/SUEZtIGNE77oQVKxrZcSqiXhnDhYntcaeWNsrUyY4cZf4
	 oqqnTM4/QJGbFS+HieNMzVYanqNlbBMFP6zf6OUKsXmkzUsJqCRU2tRNDmV/0DWbn6EiU
	 8SV1hgalew4gs/4CZ6IjWckkY8v4NARpXZbf5s7z/BNtcSpPryTu0BXHLmFaOtE7O5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833712;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UIQ56ppQbmujSjsVet1JFMT6BtlhbN1pztc7PVxbfSE=;
	b=B75sjPsqB9YBvnF5YKrHONmIHBwk0DXnMUQ/EMCllrFgFrmQNOUAN6Im3eANWA+T5Ac1
	 w6+Xsm08TczMLgL1XbTkVyWpKcxiRYu2O3il1T7xRvxgwqZpHb5k3n42Z7AvWx4MtyF+q
	 SbgzLCBTgOi6F7KctLcQXjOlwtpebNSxP308qzBC4g3wVn5hzDH137KKVVKPiB0GLT0kd
	 xmVVH1JoQeSwpWxZidCQobdNrJFJMt69gFViW0KF15nEEalX5f2QxKJLlTo9Km/oqJL5F
	 mufDSGqsRQnTbvrKq9zPwL0jI9AiFTk8rDXqrOJp2oJryNqIlybpiOV7/K6Hd9mJVxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VD0z+FYn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5oyU2C4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CC3606A681
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81CC3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VD0z+FYn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5oyU2C4
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4ad1U2355091
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:15:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=UIQ56ppQbmujSjsVet1JFM
	T6BtlhbN1pztc7PVxbfSE=; b=VD0z+FYn/6P4n0TI1TgEz70tJTdVP0jTyBbFPv
	5T/DsMkSqT41PwOEiqBcSYwBPWD3cWPJ/293HjRPNyT3VnshCAFBxsQ5ItZivhKE
	p7ueFuf5Ocga1SHFmujL8t8fM9VKOhGZSmwPnOf5g8wc9v1vBbebCHCswjUE6LIP
	Ne6Zi+hzoE0wiIU4R8VogSjLl9I2yJQRFIJfPnVdUx2+XmxkvlODeq+THCrHAJGV
	CDCnjUTA/TlfdwxORXnBdGjITW94c4P8X6OvJql3YpFb/lS4+eHKah0BiC731yNL
	3eXZZxETtTaiwJlecbzixaaLluMz3cm8Z+lb/6NAIlspFwyg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6n0qv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:15:10 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f533b196e9so49388745ad.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 22:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833709; x=1798438509; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UIQ56ppQbmujSjsVet1JFMT6BtlhbN1pztc7PVxbfSE=;
        b=P5oyU2C4nDpU8LcVRA5Ztqq8aOqAkvmdN2M45KEm23HlTNDJJzIEKENcq9Qa78ehTJ
         f42OvxMmFn0LKFBj70p09IV3CFNcI9PmtssoS0siydieWDH6dnkf8zlAcn7TiklOV8pn
         NETnpg+0ucKrMf+P7GS6y3/LyetY9NYQcoNg1wJAXdVTA1MXQXyIBtGSO1GDA7inNmbb
         /dQWOoq3WhshAfD6w8hNZzJy+UCsoxVIbLgKA2F/kalkt3hbZJLlNHNDNeFd1zibMeqk
         B16W07SlkTO7pK38LBmAstom10aXwhrefcrZo9OLxMvBxKy+iYHS/qlFrH7m4sitFvCe
         65dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833709; x=1798438509;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UIQ56ppQbmujSjsVet1JFMT6BtlhbN1pztc7PVxbfSE=;
        b=sdvKazD1QChJYAqs0DU4t1lLUEDdO9DnwWH7ylMYWZRbRZnXNjbRADhPAQZhVWe9x7
         9OI+2YvpV3wQczU9rFy1ufAfczcg5KzCgXNUi9Tij1wOCFYbHHikvoJRt5YZQ4r1MiMa
         cg5WzvdClOmZ585BPyXCHXHd5aeMrCmq6t1sgmR+xx9bKtaCXTHl09gma3vwdQ4ww74v
         Ri4pZMZcTcninCuLRZHSPh9sgT3TZlUqzdLkN/tTXDEQw2MlwFRKgida2q/wTux6SsgW
         groBUeHn/xkFecldvHvTYR1pFIqel6efnihPqFQjwO7izXdFwKM4EW1jGhZVYDMPr2Yx
         ofdQ==
X-Forwarded-Encrypted: i=1; AL+hErEujrYng92xsO8A54Ohc/xd1rRESMzs5ZCvJmR5EeUrKx3LfjzKpTmhd6eJYKeKV4v/Y0A9rPg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEz5g4AqJkdIQYLdTVBDBpkRK0DP+0qhHwO6elJK9T7vPfZvOuU
	767D9DTnMv8VKC9mKGIA3itJ0j8JT6tveQGgj6mjDLno778lihvPEYFGIZB1nQ0fNm+a+m8kGUI
	cen/isiunuzSXhwU8CfYpDi0WtcLe+JNeYGJGQACEAX6MU4uziX5+QwG0qpo=
X-Gm-Gg: AZFdTZeorsH0Id8P03vSrDcbULi8HY48GLaPC7xkIItptdudRPtUj+GStD5dwQ7ddPo
	GjHLDepaATeyYImi0pDM7j7rGRDNvySAUUVp+cM4Gk8eNrRAVaR3wqNH5BUOCpsO8bixryVpYFe
	DURK5Ozlp2ABVaZO+yG6D0RYCu5RPPGBWxHpjLsfa9xmrhG+oZmDL62LSxgN/I097XkXMSw9mrH
	HqTEtbQlNhzZ5wtQVZdSXbD09jFtoJ978NS9J9Z0y1hBKYmkj6maeo1eq90v5lW0PDRkhkrMDoE
	vwtSjImOVk9z/39Ri+8ru/ASTJqP++DD4YckiiKZ5kiUhKOrfnADgizHzkohxT0DU3Gawjc/Vuh
	YB/T0RJJvfyrKEzyE5usuHwSQLMSPT4L/PSbAoeWZNExY3llxSQEWxGsS0LWAfUFH8hmyMO+wtK
	C3HBfH5txF
X-Received: by 2002:a17:902:ce0b:b0:2f0:4f8d:376d with SMTP id d9443c01a7336-2f58cffb89dmr46529825ad.37.1797833708898;
        Sun, 20 Dec 2026 22:15:08 -0800 (PST)
X-Received: by 2002:a17:902:ce0b:b0:2f0:4f8d:376d with SMTP id d9443c01a7336-2f58cffb89dmr46529545ad.37.1797833708418;
        Sun, 20 Dec 2026 22:15:08 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:07 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Subject: [PATCH v4 00/14] clk: qcom: Add PDM GP_MN fractional clock divider
 driver and DT support
Date: Mon, 21 Dec 2026 11:44:58 +0530
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOLDKGsC/3XN3wqDIBQG8FcZXs8wLbNd7T3GCPNPyTKbbrIRv
 fssBrtpcDjwfXB+ZwZBeaMCOB1m4FU0wbgxheJ4AKLnY6egkSkDjDDNUU5gW8BJ2kYMt6abGjv
 KJmJY14TUVAsquADpdPJKm9fGXq4p9yY8nH9vXyJe2y+I6T6YBkGtmSpawWRJq7MLIbs/+SCct
 VlaYHUj+Vk5Lv5YJFk1ky2mnFUlQjvWsiwfK8mXuQsBAAA=
X-Change-ID: 20261013-b4-pdm_clk_gp_mnd_v2-993396fc6cac
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX/75ziPSU5qIj
 YnrD2JBIqX0RLvjlgVoU1ENtR+XYlWazcklLIdYMQBMGgXWnTnXtfYJUuo8t1IngEQeJ5IF7BLG
 idGnQl8WKXXt4rLOjs9TLmhVHpKis4jA2fxQHYykdTrv7L+93yaVP63uq0spDyWFf39wWU4pr3m
 FKh6BmlR3iprVw3w/aEsSyOsUCwnQQHEBogI2Hk7GTeop6/n7QFlFMRmpDVkLBQ4g2gyjzQ3JKj
 szmnI/M2gXQYpf0oMPAU3TYdoeJvkQkiPMJ1+jdOj+ZeKHVzIAP1JM5CWvXog/BbwHVcVspHJMh
 ozIPEqjSE+zXuzITcghEbz1/V5aJ4l/pp3YlbG9A2Poxiux+rbdAfOvLs+ntwOWnmgOlA6osyy0
 lmNcSWQhfLe3rnZJLVu9c8PgCyCoaH+lKJkwv0Sw5oPoVT+dC8t+L4vxcN4lBHNvCvtvG/Py7/1
 la8j4XV3OeW3mpLwEeg==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b28c3ee cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=kmYumeYFIKbBFPdrpAMA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: 5GenGBTOQxlZ_5uTcV0GX7R7weL195f8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX39NCXW1Bbe7k
 4kXu8woQ8YCuFm0daCx9nG32fyTzOlX5xKAioivf7xLQQOCr7BBtatiBdYzQj6Sx+k0OYSj7OJD
 Rr2zsiuU3xgmv3TO3pb7sokSChWh9c0=
X-Proofpoint-ORIG-GUID: 5GenGBTOQxlZ_5uTcV0GX7R7weL195f8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

The Peripheral Web PDM block on several Qualcomm SoCs contains a GP_MN
fractional divider that generates a clock output from the PDM XO4 clock.
The output can be routed to a dedicated GPIO pin for use as an external
reference clock.

This series adds the binding, a runtime PM-aware GP_MN divider driver,
and GCC and DT support for QCS615, QCS8300, SA8775P, SC7280, SM8750,
Shikra, Hawi, Kaanapali, Glymur, and Hamoa (X1E80100). DT assigns a
4.8 MHz PDM XO4 input through CCF. The GP_MN driver programs only the
fractional output ratio and duty cycle; it does not retune the input.
GP_MN controller nodes remain disabled until boards opt in to the output.

The required gp_mn TLMM pinmux support is already present in the
next-20261218 base, so the separate pinctrl series is no longer an
external dependency for this revision:

  https://lore.kernel.org/all/20261118-gp_mn_tlmm_support-v1-0-703f7badd194@oss.qualcomm.com/

Changes in v4:
- Remove the probe-time 19.2 MHz parent-rate override. Keep the DT
  assignment at 4.8 MHz and let GP_MN use that rate without setting
  CLK_SET_RATE_PARENT on the GP_MN clock. [#Abel Vesa, #Konrad Dybcio]
- Replace the runtime PM wrappers with PM_RUNTIME_ACQUIRE_IF_ENABLED(),
  use FIELD_PREP()/FIELD_GET(), and use the device name for the clock.
  Retain CLK_GET_RATE_NOCACHE so a later rate query retries register
  readback after a transient resume or read failure. [#Konrad Dybcio]
- Use two-bit PDM XO4 divider fields on Shikra and Talos (QCS615).
  [#Konrad Dybcio]
- Add bindings, GCC divider clocks and IDs, and GP_MN DT nodes for
  Hawi, Kaanapali, Glymur, and Hamoa (X1E80100).
- Rebase onto next-20261218, which already includes the pinmux support.
- Link to v3: https://lore.kernel.org/r/20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com

Changes in v3:
- Add configurable PDM XO4 divider clock, its public clock ID, and a
  GP_MN controller DT node for SM8750 and Shikra.
- Set the GP_MN assigned-clock-rate to 4.8 MHz (TCXO4 divided by 4) on
  all targets.
- Drop the per-SoC gp_mn pinmux patches; the gp_mn pin control function
  is now added by the separate pin control series linked above, which
  this series depends on.
- Rename the binding to qcom,sc7280-gp-mnd.yaml and its $id to match the
  fallback compatible. [#Krzysztof Kozlowski]
- Drop the redundant _clk suffix from clock-names (pdm/ahb).
  [#Krzysztof Kozlowski]
- Drop assigned-clocks/assigned-clock-rates from the binding; they
  describe the parent clock and are out of scope. Document the supported
  XO4 input rates (19.2 MHz down to 1.2 MHz) on the clocks description
  instead. [#Krzysztof Kozlowski, #Konrad Dybcio]
- Sort the fallback-compatible enum and drop the unused label from the
  binding example. [#sashiko-bot]
- Treat an unconfigured (power-on M = 0) divider as rate 0 in
  recalc_rate() so a bogus N is no longer decoded and the default 50%
  duty cycle stays valid. [#sashiko-bot]
- Use 64-bit division in set_duty_cycle() to fix the 32-bit build.
  [#kernel test robot]
- Order pinctrl-0 before pinctrl-names in the GP_MN DT nodes. [#Abel Vesa]
- Link to v2: https://lore.kernel.org/r/20261026-b4-pdm_clk_gp_mnd_v2-v2-0-ff8e4bc8d567@oss.qualcomm.com

Changes in v2:
- Add SoC-specific compatible strings with a qcom,sc7280-gp-mnd
  fallback, map the 0x1000-byte register region, and document the PDM
  source rates. [#Konrad Dybcio]
- Use runtime PM and pm_clk for AHB register-access clock management,
  rely on the pinctrl core's default-state selection, and generate the
  output-clock name. [#Dmitry Baryshkov]
- Enforce valid GP_MN duty-cycle constraints and report high-phase duty
  cycles through the common clock framework.
- Add and register configurable PDM XO4 divider clocks and their public
  IDs for all supported SoCs, allowing the source rate to be configured.
- Split the pinctrl changes by SoC, retain Reviewed-by tags, and combine
  each SoC's pin state and controller node into one DTS patch.
  [#Konrad Dybcio]
- Correct the SC7280 output to gpio60 and disable every GP_MN controller
  node by default. Add QCS615 support as well. [#Luca Weiss]
- Link[v1]: https://lore.kernel.org/lkml/20260602-pdm_clk_gp_mnd_v1-v1-0-1522662b6c53@oss.qualcomm.com/

The series is organized as follows:

  1. DT binding for the PDM GP_MN divider
  2. GCC PDM XO4 divider clock IDs
  3. PDM GP_MN divider driver
  4. GCC PDM XO4 divider clocks
  5-14. GP_MN DT support for QCS8300, SA8775P, SC7280, QCS615, SM8750,
        Shikra, Hawi, Kaanapali, Glymur, and Hamoa

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
Taniya Das (14):
      dt-bindings: clock: qcom: Add PDM GP_MN clock divider
      dt-bindings: clock: qcom: Add PDM XO4 divider clock IDs
      clk: qcom: Add a driver for PDM GP_MN fractional clock divider
      clk: qcom: gcc: Add configurable PDM XO4 div clocks across targets
      arm64: dts: qcom: qcs8300: Add GP M/N clock controller
      arm64: dts: qcom: sa8775p: Add GP M/N clock controller
      arm64: dts: qcom: sc7280: Add GP M/N clock controller
      arm64: dts: qcom: qcs615: Add GP M/N clock controller
      arm64: dts: qcom: sm8750: Add GP M/N clock controller
      arm64: dts: qcom: shikra: Add GP M/N clock controller
      arm64: dts: qcom: hawi: Add GP M/N clock controller
      arm64: dts: qcom: kaanapali: Add GP M/N clock controller
      arm64: dts: qcom: glymur: Add GP M/N clock controller
      arm64: dts: qcom: hamoa: Add GP M/N clock controller

 .../bindings/clock/qcom,sc7280-gp-mnd.yaml         |  96 +++++++
 arch/arm64/boot/dts/qcom/glymur.dtsi               |  21 ++
 arch/arm64/boot/dts/qcom/hamoa.dtsi                |  21 ++
 arch/arm64/boot/dts/qcom/hawi.dtsi                 |  21 ++
 arch/arm64/boot/dts/qcom/kaanapali.dtsi            |  21 ++
 arch/arm64/boot/dts/qcom/kodiak.dtsi               |  21 ++
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi      |  21 ++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  21 ++
 arch/arm64/boot/dts/qcom/shikra.dtsi               |  21 ++
 arch/arm64/boot/dts/qcom/sm8750.dtsi               |  21 ++
 arch/arm64/boot/dts/qcom/talos.dtsi                |  21 ++
 drivers/clk/qcom/Kconfig                           |  16 ++
 drivers/clk/qcom/Makefile                          |   1 +
 drivers/clk/qcom/clk-gp-mnd.c                      | 312 +++++++++++++++++++++
 drivers/clk/qcom/gcc-glymur.c                      |  20 ++
 drivers/clk/qcom/gcc-hawi.c                        |  20 ++
 drivers/clk/qcom/gcc-kaanapali.c                   |  20 ++
 drivers/clk/qcom/gcc-qcs615.c                      |  20 ++
 drivers/clk/qcom/gcc-qcs8300.c                     |  20 ++
 drivers/clk/qcom/gcc-sa8775p.c                     |  20 ++
 drivers/clk/qcom/gcc-sc7280.c                      |  20 ++
 drivers/clk/qcom/gcc-shikra.c                      |  20 ++
 drivers/clk/qcom/gcc-sm8750.c                      |  20 ++
 drivers/clk/qcom/gcc-x1e80100.c                    |  20 ++
 include/dt-bindings/clock/qcom,gcc-sc7280.h        |   1 +
 include/dt-bindings/clock/qcom,glymur-gcc.h        |   1 +
 include/dt-bindings/clock/qcom,hawi-gcc.h          |   1 +
 include/dt-bindings/clock/qcom,kaanapali-gcc.h     |   1 +
 include/dt-bindings/clock/qcom,qcs615-gcc.h        |   2 +
 include/dt-bindings/clock/qcom,qcs8300-gcc.h       |   1 +
 include/dt-bindings/clock/qcom,sa8775p-gcc.h       |   1 +
 include/dt-bindings/clock/qcom,shikra-gcc.h        |   1 +
 include/dt-bindings/clock/qcom,sm8750-gcc.h        |   1 +
 include/dt-bindings/clock/qcom,x1e80100-gcc.h      |   1 +
 34 files changed, 846 insertions(+)
---
base-commit: 85a2a01031e0f24a4e3254e34b22c30213a5fea5
change-id: 20261013-b4-pdm_clk_gp_mnd_v2-993396fc6cac

Best regards,
-- 
Taniya Das <taniya.das@oss.qualcomm.com>

