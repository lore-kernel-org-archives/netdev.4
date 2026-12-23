Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046548;
	b=OkkALE6Xs6Xe0LeFKZtGJBN+7plZ/txgpsw3uuFphSldz/RyiwwPPRHrIaWo37Hs0tsa
	 D5qER5800/H2+cFMtp0/RH/1FwYvTueE6MP0F7oTukbXggfjuXB20SJOelz9oSSq83oOJ
	 bHYUBA4NkO8uplY3CRQAf0c7fbg5m7VLzRL6LIzcQZR6F8qbpByZ2VqOFSIWZ868kjx/S
	 ymKEMmeHzUbA633ATTip9XVAp6xSTMHC5Gwt6nnWPfHBInRx4Eu+P8sPPGLBGeyYoRXGx
	 NVX0pEs+xnzRKZhT7MtKUg0LDxHHNPpM9HE7spCIcCWsh6gGMN/RhZemhXIXP3fmSUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046548;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lJ9/+hlAN3Le6oMPCPOhMhYHZ7Fj2+WM3ZWBavVnAIA=;
	b=fofzHHV+kKfLiqGNN+EU0hMXSmyJK7pKT5ldWJD0ctqWC+RNw3F4J2CComvrGR9xEVUO
	 smfIXwzHEIg3rPPA4dyA+HbUyPxC+Z8p+kHS3k7mYLo8vsjSTuJEtFB63eBPmWDWrk9uk
	 3aw1sJg4JR2CiWSwZxSEo72b4aARjE66fEcqydHm/Cfq2/DBhEbB0Ekl4ppA8T3xT+Svm
	 9uE+xHQvbpTyNcszToNakZWje16wp9Zy/Ghr9/d/pM6ByTvpmotkJTaTqOQp3DUHZO2gl
	 HyNnrtYluqRuGPXdJG7oWEdN2RI3sNNmKbHAmW5MqNu5i14ho+ZVKhhv+olxTJnEwkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TOcVUKkz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B5u2DCHM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C87B3606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 17:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C87B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TOcVUKkz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B5u2DCHM
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpfNJ2701374
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 17:22:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=lJ9/+hlAN3Le6oMPCPOhMhYH
	Z7Fj2+WM3ZWBavVnAIA=; b=TOcVUKkzZw9/nrDj1Wq6BpNQ0IA4CDMVwDgGY8bt
	xxe+Jja3q8xT8VHwWzLfErXPEqSxk6GV+GEhR1ckgPNKG1YpyPWQ9TJOxbYxiCfU
	YQt1976DXBQ34s5oDbm6+RBJ7BWtk3aoiKZ1av+StPYhGA8EpeJTiHUYikOCKbD2
	kzdhhyB7zG8KvHlqmZoIsUR3pBzsJkr/d6KTLuGOYL88Hj3DaVuJrl1qWBZ14VBq
	nVTyDDS6h/YQTKNd6BkU9QayTiingnXK5xB0MRfhbKHV2/UsDrl8Os+Y+zK4YXRO
	i2xE8sHHum01X0UZwAT3oScJ7g3EB01GH6Rk3vlvhwTaLw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbax9kfk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 17:22:26 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e82c0d587so303041685a.3
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 09:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798046546; x=1798651346; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lJ9/+hlAN3Le6oMPCPOhMhYHZ7Fj2+WM3ZWBavVnAIA=;
        b=B5u2DCHMoGB1rWQnS1JUTZPIQa5Ov10q3uEqeNNlTmS73hgX9ozXtGo8Qc5EY1W9rk
         sS2xzGrousKm/PYf99aL3HAs8eKl8Bo2X1bw7PgxQp5z6xXcwAmWklZ1AzeQMUs2WflR
         mxr+Ow5EGavTyHy3blIjIjjFEWHnQaxECdJhBO9gVFPw/vyKKonrOW3Wjr8UCUZ8DADT
         qW6FaDlywkMCZHPBlqLLbkSW6rmm2ynuDvMnJtmnkt4COIc/fjIqMIJv0P2ozYst83GN
         ga/Yz+LGinVThIaUI9EH0aEkAuseVKZ9voNaIQKEpsILnU7DBobru7unIdwZAjDEXwA8
         kchw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046546; x=1798651346;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lJ9/+hlAN3Le6oMPCPOhMhYHZ7Fj2+WM3ZWBavVnAIA=;
        b=XNzE+FRKPxMOMztipNWQLc+I3J5BfbaU5IAhCXo455YewbjBTYza1Pf0MWDqpTJ9rT
         BTKUl7jAl3WmQntWYoJjyNh9z4abq/HkhqA5fh3qVzrcb14YR/19KFiA0FfWC9wg4PGf
         yZ4UT93CSvid0TT+nz+qpd28JObiAeHwosukUjdvZZfUHVxg6hf9MkGxh4jsuBOK+AkL
         jw+mxm9LBnQi6kPzNELemZkOWfSnv+fh+DUxOFKIij0cEcYCNiyax0ydGYYUk1IXIRvn
         Su5Scn7/Y4ceAR4pXomS7+GtCUJU6yA1DOmvGkMZ4PuIFNKeJzv1VGb81fUBUABu1RWd
         nN9g==
X-Forwarded-Encrypted: i=1; AL+hErFhiI+gJT+t/pKlIjuysy/gIp9mR2uWCBFNLQ4wVL+kXyPEsgF/qWbQmLXxiDuwPVBjucxDnVA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6qwtdribpRWUURlHY20YzcQS5qmXkSrJyz9U6DqaiI3fpGAj0
	tExUjq0CwyJcnAhNbvUej6HEUK8L7wgJzyTRJNS3eJ2oi42yvEjk15Ph3E3SxLsPJpDoheDjtBF
	P708xPpOCIZ4t9bamVI4y7vZDnGPBsrwaT/vIIzObNo/ATEfKBUAQf8jniew=
X-Gm-Gg: AZFdTZcJksbah4yryu6fgZMlC8QiR/bHEj2xXJ2kXpZfBpZtek5FhkqB81d2x2gjRdk
	2Vp1SekZuQkLwn7GUQZSV0hpR8Jb6EXasZ5xNtOPwjz5QNF2x/2FpJpJYpVEI4ULl3/IgqhiZN7
	yQ83NL0B3rrjf9XbjJrPcHn3Zk1O2EMqb0ZI+YFPC62Bl/lmXhaiN6wJeS40YbR/sevpdKi0pav
	Ldf/TOtsJXZJ+4lqy1SLRA1sK4TNfaEXHZwIIT/mtuDQDfpfmY2VBDC3pWiKlcBi+FEU22iRUKC
	mmd1LgS16ooZ0l7pFzWecuOEgI74xW8jS6AXNda4zxgnwdwezVL5O9Bf30bjjSSTAEXwGclymAR
	gfo+S4V99gW7qyy1x6d7xFMiNReqdvKrwwJ5oByPSSCzANFZok53lOGgW/z9OhTRxE5Wi+NoAmq
	0=
X-Received: by 2002:a05:620a:2848:b0:94e:5f64:c994 with SMTP id af79cd13be357-9562c9bb853mr1077002685a.47.1798046545896;
        Wed, 23 Dec 2026 09:22:25 -0800 (PST)
X-Received: by 2002:a05:620a:2848:b0:94e:5f64:c994 with SMTP id af79cd13be357-9562c9bb853mr1076995285a.47.1798046545287;
        Wed, 23 Dec 2026 09:22:25 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm7271440f8f.43.2026.12.23.09.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:22:24 -0800 (PST)
Date: Wed, 23 Dec 2026 18:22:23 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH RFC net-next v2 09/11] net: stmmac: qcom-ethqos: Support
 external XPCS
Message-ID: <aywDTwRkzwSJcCsS@lore-desk>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-9-8c0578d96f8a@oss.qualcomm.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="NieVKY1vO2kAtWpx"
Content-Disposition: inline
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-9-8c0578d96f8a@oss.qualcomm.com>
X-Proofpoint-GUID: eR_t-ukJf9iCCfRlPJA9YJIEingz6br8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2NyBTYWx0ZWRfX8LQcAdLlwl9S
 /NcMUPVDTvd7k9gKnc5m24j7ArkVViglBhahwUxCw5RzZfGxidv0X5eRlqveLxYMNKq2YjvTSvB
 GoXYYwON7B/EWwR//2r3KCLX8P+yG8M=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2c0352 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=jV6hWrzWnG3n0aLDe54A:9 a=CjuIK1q_8ugA:10 a=w9IuGzZL_JzChWB9GSEA:9
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: eR_t-ukJf9iCCfRlPJA9YJIEingz6br8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2NyBTYWx0ZWRfX8/QraC4/D4tU
 zqpSvOSNLTXxiWQ2js5WEyoXWC82e3+O1OW7FIuS/JbJDGblklLjZ/mxV9qfrwL2Zi3vOu9p7Qy
 KTNjrWBeCx8ijZAVyT5T2mvZtze/9HZotzTr3StAsNCRuDT3dxtAzU+YLrM0kd74cr1F9eK6wpX
 5JnK/x/TnYOXOJaoTYKvMy3Wt1QuLUWPXduMXokKejYMnF1D2xhJZDO36RwWnbxd4vKnXWdhsSg
 dcb3qjUZildrQ2nEUbpNvhTpihLaW2VobUfZJHtiTRWuEXISw/8ftRtUviO0hNETFV0hgS0bFat
 36T5Ms0kSSCL14ORS6HlhMq83ZW5cCuKFfFEiY0OYlWotyf167xB4OBxbzrHZTAEQlHuF81gOIq
 FOZcF/0OrjVeELmsk1a0cokQGQPLDDKW9CiNcOr+dHh0LZSlqW8JnAbNHtTjAJj+r75ciK2D7lp
 7prf7RW7JRI8zr9AxpA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230067

--NieVKY1vO2kAtWpx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Add support for an external XPCS, following the Intel stmmac glue
> driver.
>=20
> Resolve pcs-handle in the PCS initialization callback and create the
> XPCS with xpcs_create_fwnode(). Destroy it through the matching exit
> callback and return the phylink PCS from select_pcs().
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

just a nit inline, fixing it

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

Regards,
Lorenzo

> ---
>  .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 45 ++++++++++++++++=
++++++
>  1 file changed, 45 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index d24509a4b4d7..a5f0be3dbfd1 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -5,9 +5,11 @@
>  #include <linux/of.h>
>  #include <linux/of_net.h>
>  #include <linux/platform_device.h>
> +#include <linux/pcs/pcs-xpcs.h>
>  #include <linux/pm_domain.h>
>  #include <linux/phy.h>
>  #include <linux/phy/phy.h>
> +#include <linux/property.h>
> =20
>  #include "stmmac.h"
>  #include "stmmac_platform.h"
> @@ -869,6 +871,43 @@ static int ethqos_scmi_setup(struct qcom_ethqos *eth=
qos,
>  	return 0;
>  }
> =20
> +static int qcom_ethqos_pcs_init(struct stmmac_priv *priv)
> +{
> +	struct fwnode_handle *pcsnode;
> +	struct dw_xpcs *xpcs;
> +
> +	pcsnode =3D fwnode_find_reference(dev_fwnode(priv->device),
> +					"pcs-handle", 0);
> +	if (IS_ERR(pcsnode))
> +		return PTR_ERR(pcsnode);

I do not think we need the check above, right?

> +
> +	xpcs =3D xpcs_create_fwnode(pcsnode);
> +	fwnode_handle_put(pcsnode);
> +	if (IS_ERR(xpcs))
> +		return PTR_ERR(xpcs);
> +
> +	priv->hw->xpcs =3D xpcs;
> +	return 0;
> +}
> +
> +static void qcom_ethqos_pcs_exit(struct stmmac_priv *priv)
> +{
> +	if (!priv->hw->xpcs)
> +		return;
> +
> +	xpcs_destroy(priv->hw->xpcs);
> +	priv->hw->xpcs =3D NULL;
> +}
> +
> +static struct phylink_pcs *
> +qcom_ethqos_select_pcs(struct stmmac_priv *priv, phy_interface_t interfa=
ce)
> +{
> +	if (!priv->hw->xpcs)
> +		return NULL;
> +
> +	return xpcs_to_phylink_pcs(priv->hw->xpcs);
> +}
> +
>  static int qcom_ethqos_probe(struct platform_device *pdev)
>  {
>  	struct device_node *np =3D pdev->dev.of_node;
> @@ -956,6 +995,12 @@ static int qcom_ethqos_probe(struct platform_device =
*pdev)
>  	for (i =3D 1; i < plat_dat->tx_queues_to_use; i++)
>  		plat_dat->tx_queues_cfg[i].tbs_en =3D 1;
> =20
> +	if (fwnode_property_present(dev_fwnode(dev), "pcs-handle")) {
> +		plat_dat->pcs_init =3D qcom_ethqos_pcs_init;
> +		plat_dat->pcs_exit =3D qcom_ethqos_pcs_exit;
> +		plat_dat->select_pcs =3D qcom_ethqos_select_pcs;
> +	}
> +
>  	return devm_stmmac_pltfr_probe(pdev, plat_dat, &stmmac_res);
>  }
> =20
>=20
> --=20
> 2.34.1
>=20

--NieVKY1vO2kAtWpx
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaywDTwAKCRA6cBh0uS2t
rP77AP9m5gjsd9Z1z2W0WfmUDhPqXCq5+fuH+YoIHOhS91U0VgEA5wukiZzSiYxP
9icBzmIAGwFz6ZVjD0oHhwL8bGcDuw4=
=3//p
-----END PGP SIGNATURE-----

--NieVKY1vO2kAtWpx--
