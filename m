Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587779;
	b=v1x46ivUB2g4lp/N2OJD9sxJKRto3hD3PTvLhv2J+MLSijcE2xS077fLev11GkkB+L0N
	 lZfwi6U2gEN8IGKv1Ah0+XQCa172/7ehV/D33L8L3v//1O75GrcnI22iigeeLJwcXocjW
	 ZNmQ6SD70WOmmArj6eokeKp08bB+iCMb03bNjHt2OIPUUml/+ViJCAtYcrkbnaQ4Vf1dW
	 H/BNy3jmVAFGbo+WJAJeLhvFzPXOeCT6AfkWV660GvfgitL9VcoPmtQ7AZ2CXO0MRQ9YL
	 Di8BNurrEhlbAQpq4dlHIYPohQyYXfR6+1SWjC4Y2nGaqXFQZlVch5NI80JiSSe6Udw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587779;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JrOtPjzAZDr60mip3xESyySbkIIzS6jgRfQfaTli9Rk=;
	b=f370cuz/VNRgAcv6diBmEJsHHfwQFEOHpoXXxXxlugGC3qbojCyD4h7zWs+azzA9gqdt
	 R2YM2s/X7bPa4GKTHhGnv8I3gHr7lGUEQtVFMIuTEuwen1hxw9SnCOK4CLPIwVpD9gN35
	 MUXcv5mfUPom3M6EmHNIhgQVfGDIGbV3fSio+uyWZxSYmwsfPiUwyd0cCSUj+8K0Osr9A
	 K6rklvwYvMuwd4yW2aWdR9UMpgdm1oieMxLAcIsylIturEooSIxI7iT/Fo1+iRaIObv30
	 zkZ7Yk3PVZAq7DR9kxGeww967QEj/5zQUCsSMzK80qEz0fabVqdy4Ye1xaE20bdtdsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXt2vhmG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OcDa8gXW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A518D606A33D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A518D606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXt2vhmG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OcDa8gXW
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QM5U482421
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:56:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JrOtPjzAZDr60mip3xESyySbkIIzS6jgRfQfaTli9Rk=; b=TXt2vhmGp5gUeZP/
	VRWcKm8e1jUJLvjm4lZYxq6Wq0BgWnvJGCmF3RJdw9H3Kpf2GoRpM6g8TZMMDZl4
	zRBWO7BxjDjHJiH0mxHNC2fb0ZQFmRokGmRdKLGTtDfGpeQSINIL5JOB4VPdmNDk
	uml6w0SfVoimTcDOLVkOqRkMe/WriovqV994xfDQvF3caHcm4lzPkQFrcqomWieZ
	Gz6rvT6bhhBibHUC9GYvvX8B491wn8T4ud79KwoN/dNrf3T7raGVfNm+d61m1/+2
	EfjerZJZ5pQF6aotrW6DYAlVQAYH6+y0XnU5la/9x82ggwURFsgPH3+QBOnWuEMx
	Vgzh9A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb2qa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:56:17 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f531930252so24643595ad.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587777; x=1798192577; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JrOtPjzAZDr60mip3xESyySbkIIzS6jgRfQfaTli9Rk=;
        b=OcDa8gXWAoY4lQAZoI0SCaeLUjTHGLl/0MfV4NXFGjKMHq3D1OCqaj65NOwZKIzu3q
         zbRT1MoLpf+aA90GywPqMfT67YnoxHXL2H9nHVs+RfGFL36EvVg2W+wK7a7I3YEskOHa
         mrQ361F0hcNXg4vWKO2TnFb40MybmPHHiLAodavG4mKIXEe1EcCqZiX3bFV269KqUWKz
         3BSemt4gA9/itsALwMTJp59CXr2saoXi6+wnUgIus8/uoD2gb6HnbrB9zX+Jicqh6OcE
         XM+dxFGWxGtkmKbc4mhhx6DxU4smbs0prAxgM0qZQwSEqqlIJa2kX+JB4a5VZ9uns4ME
         lhUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587777; x=1798192577;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JrOtPjzAZDr60mip3xESyySbkIIzS6jgRfQfaTli9Rk=;
        b=KYM9wx7OvUFNjhmfHTBOeLLhlFz7XUzOzNVTpJgh0L7pNhMgGwFmxpD/ZdhQwzUtNS
         AztYgNxMrBTDs4hetEAscCtECiXlQGsLY19aFXaDKmI/WZZ9LSEVzxbiIQ+m5Qa/N1La
         YuJeW9ulRJbrKCrKIhxDI55qr0eFoc+djI/gfA0DsvwfESHzLRiWVAemlru8lKsJLRWm
         j9iFKQYOUvJbaHETKZCZ26Fv2Gm7dkAEFR+L3EuL4I48FcyXHH+GwiA2QiasivQz+9+l
         9yL/B3olCWtcPVTgaaLz1JyLo09QNec1BZN4ry+sLY40HFZRJleLx+phQ8VfzDRR0KHg
         mB+w==
X-Gm-Message-State: AB4q+uHS3u5qJOfOVu81Z3OLLTh5kcLu9Jo23PCbtZ/mA1Jw6Lph3gZR
	GioudgBQ6yY4aeHlPCvb2T4SKK3BmoL4F720W4TL2HiGwcIbcnPg+HnPY/ck5oxQz9SyRBPuQxZ
	xRtohTcqmCTCPiE75SiHRS0ot0eOA1y9Zb2oitgBfjN2GlrGhyzMydFV9d70=
X-Gm-Gg: AZFdTZchChxNpNe7mK4as8bIYeqgXMa5LtVQqrK6yidijp6dtDt1s8EX5sMBBlkzQiU
	74Tsj+WFrp1EnZEwZQMM7H838sgYCpXvIfX6gKSVB6VjoquJsCNl3ArFblysEmW9WLDIy+SsGk4
	2auhE84KTXFMY7OdDTS7oLQg11BkdgiDHeEH6HvbWw2eJeHu1vFa2tpBfzJRlpqFuYNQ841BGpr
	baKLtwxqucIF1jBGo2ilGYANWpjqWSmuRGNS/0ATshpAaw2U4EwpEhgKb3NcW73IJx9iX8f88+M
	dIxHCVaE+XCUtv4x9wyF0JpKJf6Fpb4sMJME5YtYlA6BB9cMrW8lk/QNNBsd4JKykAZ2Wn0W+D7
	5OJ2MNQBPuh2dR2469XJU0lFv0pT6g2W4bNAteqykxzEFRCyXkpbY+BR4Y77NZZ7Trt13sU2OXs
	6T/X6c7fIVO0/s
X-Received: by 2002:a17:903:32cc:b0:2f5:65e5:76f6 with SMTP id d9443c01a7336-2f56b66a378mr14314075ad.43.1797587776486;
        Fri, 18 Dec 2026 01:56:16 -0800 (PST)
X-Received: by 2002:a17:903:32cc:b0:2f5:65e5:76f6 with SMTP id d9443c01a7336-2f56b66a378mr14313725ad.43.1797587775983;
        Fri, 18 Dec 2026 01:56:15 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:15 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:44 +0530
Subject: [PATCH net-next v6 01/10] dt-bindings: net: ti,dp83867: add supply
 properties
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
Message-Id: <20261218-shikra_ethernet-v6-1-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
In-Reply-To: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=2038;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=+zJoU3A0vAWp9TnJxN3cVvpw1d0u6gRsDrFtVG/xAX8=;
 b=I9JAd8cPVYW5nAs5ZNAcbv8A7sUC9yR++eIEFC98+lrDt515vs3RjJNR6FXyrXGmpLdELl+vh
 fj/5Moi2HJyD8L4WBrrSGUhHkE6T7j74emIzuQ0XSIeTd3iSlJ1tDSM
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX1N6QItxVC4eU
 GqTb9pT+QP7eNB2lgaeSt03Kz6X9MKSiP4ZvpH3heyljP4gX1GD6I0tC5hrQSdIqeMbg+FHOSIS
 6oxslMv7yxjCcDeviySXeIL+bUNT7oUsHyXi87XD/XPbH7jZzrZGYBBSJ3oX3tTtWzW8zD7k7WI
 S0CtYCr4abNby9xPCcWAPLKSX1SkVsAYPI/HePmhgp1XVSXdbFGHCKYWRk9+cnr8s+ByVrSLF7H
 OqHvE/PSmaUMW3mqzjS/kJFKOsmXWb9s8lGaB/uureQpU5VXS+MWhB2m30b99ZduQtoZqFDJMQa
 dSvH5FcxPJbmdXw9WB5vrFxcAq/DZsouU5TzxP2HRye1Qilf/8nT/cC6mKHjekS4KfeiuuAeI1q
 PLMIi57wdTGuI6prWvFzESgJW42cEa8tvLiFudq3XGCQ8/DYQa/bcLiCOMezHOyhPJYvfK6DO6+
 xoDcktH5y74socDnRDA==
X-Proofpoint-ORIG-GUID: RKlpSJpt14phJarvjZcZ-3QJaAj-wXwF
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b250341 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=9lbML-Ic3bjincHAjDUA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX8r5rcH1fRgPp
 bXnTUNdw4GJvREm5IY7Bqq0Z6HqycPHnJ6SmY/8krOEkTSoSMSoAQVK2Tw0n3Zd3A2wAeSBVGYa
 3uuVl/1mm+TK/bs27RCfPkEVzR5nEhg=
X-Proofpoint-GUID: RKlpSJpt14phJarvjZcZ-3QJaAj-wXwF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

The DP83867 PHY has four distinct power supplies:

  VDDA2P5 -- 2.5V analog supply
  VDD1P0  -- 1.0V digital supply
  VDDA1P8 -- 1.8V analog supply
  VDDIO   -- I/O supply, which can be 3.3V or 2.5V or 1.8V

The DP83867E/IS/CS datasheet (section 8.3) describes two power supply
configurations - "two-supply" and "three-supply".

  1. Two-Supply Configuration: VDDA2P5 and VDD1P0 connected, and the
     VDDA1P8 pins are left unconnected.
  2. Three-Supply Configuration: VDDA2P5, VDD1P0 and VDDA1P8 are all
     connected.

VDDIO is a separate fourth supply present in both configurations. The
datasheet specifies that it can either be 1.8V or 2.5V or 3.3V.

Some embedded board design expose a GPIO-controlled regulator to control
any one or more of these supplies. Therefore, document all four of the
available supply properties.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/net/ti,dp83867.yaml | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/ti,dp83867.yaml b/Documentation/devicetree/bindings/net/ti,dp83867.yaml
index 4bc1f98fd9fe..e78f08ded3d0 100644
--- a/Documentation/devicetree/bindings/net/ti,dp83867.yaml
+++ b/Documentation/devicetree/bindings/net/ti,dp83867.yaml
@@ -118,6 +118,20 @@ properties:
       Transmitt FIFO depth- see dt-bindings/net/ti-dp83867.h for applicable
       values.
 
+  vdda-2p5-supply:
+    description: 2.5V analog supply (connected to the VDDA2P5 pins).
+
+  vdd-1p0-supply:
+    description: 1.0V digital core supply (connected to the VDD1P0 pins).
+
+  vdda-1p8-supply:
+    description: 1.8V analog supply (connected to the VDDA1P8 pins).
+
+  vddio-supply:
+    description: |
+      I/O supply (connected to the VDDIO pins). The supply can be 1.8V,
+      2.5V or 3.3V.
+
 required:
   - reg
 

-- 
2.34.1

