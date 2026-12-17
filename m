Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490254;
	b=dN8M5rtBk/+BxoKN2lG1aA61RysjwzxZMSMkPd4dMSvpzNCLitjuP6ahEfxI5SsMS6pK
	 7La6rAxVqbAUiUmwjK+Kk22vipiikE97TY+JwOKF+HyUZfILjPifVMOF3UhmqKzltj10w
	 xim3DTcCTsRX7Uriuw1XCjnwaqiyhMJDj/FRu0+6KuPluY8EBG+Efb5XtSuQ3PHp7e11a
	 A9HIc/UWPpQ0fLFeQQAM37iMJdhJJXsaOQdI3vOAa24aGkR7f2kBHkiz2KGWb6KCORLpg
	 KrCCy4SbKHjfGwS/JxFmyi9WwC1mucc9sGZy88ryF8GuJD2BfFdxZTRPYXyXfW4lBng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490254;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8dAJL4oh1yVugMquBVq7wQlfEhaUaCm5qHkQyY4oCQc=;
	b=JDylpnOi7c3+ZLIJcrVHogYNSYj7iMs0dBE521Dum3ygIwT98bvsjH0dgsA8f2a8PXhz
	 ENylSqcvO8DDVZnIVLdeiQ5dr1OrYhIXhtwWvaZ5bV+OhSDvY/g21whOz7GMBI6syCpaO
	 ypQ+g2wPY+Rrz88kDeERD2LkGxK+nKnTpbESqKkR6nqestPVDJcHp1DFe6w98wo0jiSU/
	 BDzAkDX/iQOXBvOoZvBvaImHBLXguGM3KvVBRvvY4RgNn7T0I7W14VWGBwWiOQtldhACo
	 CuvHyhebhU98mABi+zm5TBoQXTPcN71q1GZaNoEeBvAu+CNqVXFj7q+hraXA3z0DskA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkOFJ7xK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImcayR12;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BEB7606A320
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BEB7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkOFJ7xK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImcayR12
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bSTp2402259
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:50:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8dAJL4oh1yVugMquBVq7wQlf
	EhaUaCm5qHkQyY4oCQc=; b=XkOFJ7xKomg1zSeNRLYAvIA6op8gIUJ4Fgrqc8TG
	SthcVLMSLdN+dHNr8bKV8WH7T27lVWMZjs6N2KW7J9ZWZNdBdnd+02zcgROuIEgQ
	tfcMtIpUVaVUUYil+lKR04T0mCeQZEi5xtrCP63LqtWp5j1kCPvh4DvM/ZSWYXez
	8jZBxUQdZ3GwN57Uuw/uio/fezfQfRakBf1/V2pbmxmMoZ+4olqvonjc/TJ7puHJ
	fBqEJuoFd5GRK0RhJY08V4o8D983cf/EPTVSeUENuvPXyKgsevX/KQpVbD26sVs0
	Rx13KRZG5mbZBlnb/69yigWuHYOhPoArKK5WsvpFbGvPpw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hggt2q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:50:52 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso549863b3a.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:50:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797490252; x=1798095052; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8dAJL4oh1yVugMquBVq7wQlfEhaUaCm5qHkQyY4oCQc=;
        b=ImcayR12PowJQ2VsQGHsbnETmiKgHkKKWrg+jNmHgStHUPkhb6UYGPxHcfbnMqfRsB
         8C4ebU8PvkjpJ1qIwPLSOuFpk4Lxe/tDg+z3Ycxr3j9L+oumUrrMuD7GEjGjO8CTEbx3
         9vLDdjpG9x9Eg05ygjuVkTB6CGdUnz8q2B5N/HaeL5Ldn41Y5hWKCFn/xtildAXqez25
         LN/2CPcrA7u+ONWX4PSoEwBKuXz7gP1SEL8vmNvDXrcZBgpIr7oWsFxbF5x/vokK3Xz4
         0SLAPSdhPZR8p5Gb6GC0t3+uSEsGcB5ande8P4ifZoR/4C7wb7wLaMO7GNqj4gLBAaT5
         SjcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490252; x=1798095052;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8dAJL4oh1yVugMquBVq7wQlfEhaUaCm5qHkQyY4oCQc=;
        b=mNlv/f+lyq/VkJ8RUim4+0SDJ0zaMreInN7GaXehmYkLM2wHb1KgPjBjwuZLCBaCEn
         0Gcw4IohqVZhHNAFNZeDrZpMP9HsFszBy+6zAlSoMbG174jj5evB/htZGNs5Yge1rJar
         KOePzYeVHD1/Op+N1tArow9FSTzE1NmoJZ1o7KAb5/2BAXdr5ZHeNmhgVaPMod1fD92p
         h0v5J2hP75MMGbJ3zj3Uq4vG57qrwArFUc8kZelRvNCKO/fDd9ylgewqMpYc3EbpM6o1
         A0X8o6AeamxAHli3BDrxWddE8jl90qnOG1ndAGxlRlJS8i0bFfZgzVHCD26PHLgSciF4
         fSQQ==
X-Forwarded-Encrypted: i=1; AL+hErEsUhQ/IyJb6W8BrpxkGSOYzbQMnkVcYKCm8DCGGv7fUngg4OB8BaU+gJY9zkftLM7jaWtZRRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0sPdhDLrj8wx8u6U6J9WShw1TE91jxwXu230uVNH6A44z1sVJ
	6Cg0nC2uWgLdoNWSbjsLFgwpoGHzodLTyN5cRzd5tF6DPH3bW7/9K5iOPJAWgjMkqBZ6QM8n2aQ
	wqFBlWLAXvoIU3bN4dVVXSmeQ3s8DwvN6ELUgpFZsdj9BTB6e5jwdK3OFaqg=
X-Gm-Gg: AZFdTZdGUZ9IHgkJBhfF0wKPF1+CX1CCZXX2iQDSn7Fo6qma0coioBqeIrvqqCFycjP
	kaK7HP2ZEdwwu64sVpIa7ryc9UJQQiA2/AsIxX0KbUYU2lecSK1bSJoMeuqnkHcq0BktLxH/bh4
	/PqUuL3Um1kUMZVONiUypbaSzyhXXMv4bqIWbCEW62v3aaw05udp03/XarnVA19j42wwdUuA7A/
	iRKh5NEWlKJoD5c6MEyyr3m4DM+UZn0WCXLX9D2ZT4pmbPfKDk/5oB/AkgOPJQ/uRnL9QFpRMSH
	j+etbC6t5Hn9tDXIND9XH57Zw4lKZsXLylzn78cOM9Xq/q+GBT2nf8blRNkFjdAaxRL8+sQ1rjr
	ito4IHvuJPHPnZF10Q3XD1QoIOE80VDEnah3dNq9apJFrRNsCVRXqo2hnmALkkuwxrw8aF0kl
X-Received: by 2002:a05:6a00:1c98:b0:8e9:301c:89d9 with SMTP id d2e1a72fcca58-8f212c97208mr666589b3a.39.1797490251725;
        Wed, 16 Dec 2026 22:50:51 -0800 (PST)
X-Received: by 2002:a05:6a00:1c98:b0:8e9:301c:89d9 with SMTP id d2e1a72fcca58-8f212c97208mr666561b3a.39.1797490251234;
        Wed, 16 Dec 2026 22:50:51 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm6999263b3a.34.2026.12.16.22.50.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:50:50 -0800 (PST)
Date: Thu, 17 Dec 2026 12:20:43 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Alex Elder <elder@riscstar.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, hkallweit1@gmail.com,
        linux@armlinux.org.uk, Daniel Thompson <daniel@riscstar.com>,
        ansuelsmth@gmail.com, donggeunyoo.kernel@gmail.com,
        lorenzo.bianconi@oss.qualcomm.com, devicetree@vger.kernel.org,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: Re: [PATCH net-next v3 2/2] net: phy: qcom: qca808x: Add regulator
 management
Message-ID: <ayOGQ7+UwDTlsN6g@oss.qualcomm.com>
References: <20261217001248.2558159-1-elder@riscstar.com>
 <20261217001248.2558159-3-elder@riscstar.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217001248.2558159-3-elder@riscstar.com>
X-Proofpoint-GUID: K9JSz6EBgRi5Brp1QjUHyBBXaq9yQjga
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX+JV1dVoszjAD
 EKD8YoRM6CL3nyfVUTSe/p3Tel1LnX9zWjkROm95W6dxrZXTkdXl+oOrHlttCxu55ReDKLCWwbG
 Rj0awv+11+zJuupWY3CJNf0RJ7nYTGx+bQCI0Wv69Z+3gMX7lP5plmeGPMBMJRCJYP0882gGX0w
 1qaQHRWK5Jx79a7CAWuqE/yN3s1WIvY3NLrRSVXdHXK55tku126ofoaEDoFOdc86G3ZIzaSTqm0
 Ufek1xiSs3QYoIo5+Udpea9w2aH6wMW2+Z7oxeBuD79Kv/hQALrOJF3qaKykugZYGYczYxC/NGw
 F74EKUEL1f0J8XqPaE2rC0TxNiSAYDjsnOKC7cL0mbtT8LQbzojdOwZUP76yHQjIUiS8f7iM9B5
 okZGdgGeiUD4stcG88afHjsG+7WMdI2wrLZ+bxvUkxRSaNZ99a87O0+1YOBNCrlZgpU3VTziJY5
 xdBL+Hp+LxBX5YL4hjw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfXxoZbNSQcLHdG
 oUHcLXBfVCh08cL+k92H4fHTgE86rAp7s5Fu4+mZTcXXeNgWEAz9CCggL2yNjhIHfuFtEmpWE+V
 cL9/dtVnGR6FF1f9W9KByWnMCkyuXfU=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23864c cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=ee_2aqc6AAAA:8 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=eHPiN4gzVGcp_sCE5DwA:9
 a=CjuIK1q_8ugA:10 a=OpyuDcXvxspvyRM73sMx:22 a=VOpmJXOdbJOWo2YY3GeN:22
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: K9JSz6EBgRi5Brp1QjUHyBBXaq9yQjga
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170027

On Wed, Dec 16, 2026 at 06:12:47PM -0600, Alex Elder wrote:
> From: Daniel Thompson <daniel@riscstar.com>
> 
> QCA8081 appears in embedded board designs paired with GPIO controlled
> regulators for its power rails. Add logic to allow these regulators to
> be turned on during a probe.
> 
> In order to avoid the complexity of tracking state for suspend with and
> without WoL we take a tremendously simple "always-on" approach to
> regulator management, essentially relying on BMCR_PDOWN to conserve
> power when the phy device exists.
> 
> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Co-developed-by: Alex Elder <elder@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>
> ---
> v6: - Added Maxime's Reviewed-by tag
> 
>  drivers/net/phy/qcom/qca808x.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 
> diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808x.c
> index 59084c03e7a95..ec05b77b99542 100644
> --- a/drivers/net/phy/qcom/qca808x.c
> +++ b/drivers/net/phy/qcom/qca808x.c
> @@ -1,6 +1,7 @@
>  // SPDX-License-Identifier: GPL-2.0+
>  
>  #include <linux/phy.h>
> +#include <linux/regulator/consumer.h>
>  #include <linux/module.h>
>  
>  #include "qcom.h"
> @@ -181,15 +182,43 @@ static void qca808x_fill_possible_interfaces(struct phy_device *phydev)
>  		__set_bit(PHY_INTERFACE_MODE_2500BASEX, possible);
>  }
>  
> +static int qca808x_power_on(struct phy_device *phydev)
> +{
> +	static const char * const regulator_names[] = {
> +		"avdd18", "vdd", "vdd18", "vdd125"
> +	};
> +	struct device *dev = &phydev->mdio.dev;
> +	u32 count = 0;
> +	int ret;
> +
> +	for (u32 i = 0; i < ARRAY_SIZE(regulator_names); i++) {
> +		ret = devm_regulator_get_enable_optional(dev, regulator_names[i]);
> +		if (!ret)
> +			count++;
> +		else if (ret != -ENODEV)
> +			return ret;
> +	}
> +
> +	if (count)
> +		fsleep(phydev->mdio.reset_assert_delay);

Nit: should we just do fsleep(23000) here? Since "reset-assert-us" is
not a required property in the binding.

I am fine with both approaches, so:

Reviewed-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

	Ayaan
