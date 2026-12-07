Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676616;
	b=4uqIsBKdL0wxZ9wbueRUmSkijCqd69Nu5nqG/iuKegnfbbBujbebF1IlsVQU/uwjx/8K
	 ENZ3LHeJzTgnJf247pwp1t6dwOb/p+GLaEQo6uf6rnoTaM535087HIupuVZFSj0QTcQWn
	 vUDZ8Bx3n1NeWiN0WkAZjwDUYDXqHmVCX7ddB1ojKsJVDzmz9m6aFsCBPn9pHZpd1yyjY
	 OdPhESjOCFDmpYqotCOSBeO+9sMS6wwLYlvpbbGP4hY/9npmqC/BiJxfmCpqyAk2I1pYn
	 LWX7LMVxPIUMbTZ14oR4ElTaV+23QMed8DWxiiBHvDy2OXNoHfhB8nUK2F1fRH+LR6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676616;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i5BsNHWQKd4qxCM3tuZupsRrfun+0dMyjRJSlt3ocwc=;
	b=uDi57BXK2NEgiE9aeiEzKuRSPGkpJR0VurO76K4euDY4TW0wSGm4guU3jp3OGg45YaSD
	 JHVO6sq3LM+BtXVlW+M6LcbM2qU81ZO317jAnJOaFiXFN0DgRsdnq96qfllOEvAtFHojl
	 1t3VKE3GR3uKujotUban47741V8OXkr55J+fK8XY4YwXwPKTW9CzjdfUFDg9PJJyvdFhm
	 QazaU1mO5zdwGQN6GPlOJ6NBlSN2yx/ZqaZ7NNvUIiNE4ePSdoa+3+R8L+ILAIlUAz8fs
	 8dHMxsmD3I3VE3EVaH5ZRIOBAcJOukAqDIgLrnh4CX3f1xcwfGGdwBaYCWhqBFcDzBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IOuALWqu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bj0rxm91;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9FD606A31C
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 20:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F9FD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IOuALWqu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bj0rxm91
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVIfi3616973
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 20:50:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=i5BsNHWQKd4qxCM3tuZupsRr
	fun+0dMyjRJSlt3ocwc=; b=IOuALWquEQJrQxhNCF/hmp/XaUFWojksAquPb4nH
	N1g4ztmzTzxsSlb+V+A+FDCbqk0avi+70O103KqwOxV9GF9bBG8bqo4ssTJZIxxf
	TV0WB1yR45m78fQaqa1I971+HlNMOWKiLnZAKNxPbR3am7wHOx01wnRLRGoIkVRL
	OfCDA7kjrcEg1zWFFS/ZUz8ILOkrzfUALrB8fUTKz068CJ9GQr0LVsjc2v2YxeSs
	5MbRleHDi0397+EFdgok7iF6r3p3VqZs5qISXx0Zs+8E9gZAvCjfbvc0wO259wxk
	JhL88ZwHm33yDH/loHHeWHJhUK9FTFY9EjoPx5dU0gKgWQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0uww9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 20:50:14 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93909014c85so707456585a.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 12:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796676613; x=1797281413; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i5BsNHWQKd4qxCM3tuZupsRrfun+0dMyjRJSlt3ocwc=;
        b=bj0rxm910xiC9SQDbefTeA87mHmQrfGvhtq9CHM4hz+P75RQ1GeiIl9zumIUV6WwuF
         x8wUpylUbo5feau6r9WgU4E98t0Vcy+Ba8YUfNZHd4NQXCqaiB7seWrEit/aGRhS88ba
         11pO9jG9NrJccvKSgMV69cpoekHn95q3IR4uwae3DhKRKoH5VB+O7Ltf2Ms1LJUYAEfu
         kSAbqKFhXJ93AgyfP/GOQ/SEOtmUVGN1yYxyNsDUnhLXcfoO9uGEPd+njDaX1EJ3IOCf
         TY3Hs1X9q9iO2PRd79s6T9hT7MdONJssGqa8tKctYk28r2gAgYqKR6mli8G2wCZ5Y5EI
         naNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676613; x=1797281413;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i5BsNHWQKd4qxCM3tuZupsRrfun+0dMyjRJSlt3ocwc=;
        b=dbB9QX4bP4lAbt6710WgHkKzhsuduMGP3N3bsPzS42b6DQFaSafjl5IPTYSlqNKGZj
         xxLx7BrURvRhYXzQ1+i4bxEONWcPY/BfRmU66gkhj3C+7qvFz7Ia5xfgv1Iv7ZHiFPZw
         Z3N/Nh4zXYWRJIOjZhw7KxYOVY2Aqd1TMW/SIIhZ3EO+juDUQtPYywBfKP6ulDRztKKI
         cFgTKXpT5btce8aUpZjyBy4hBZuW5IQBP6O6Iix9tn7QAR5Vm20m2ZswCozuh/BiRHDu
         uSYMzX6Akd3aSwbfoN+j/oSjRYR98m1BetoVtkD5SvyOS2rC8ucNQe3ECBQvhaSV89wO
         2Ceg==
X-Forwarded-Encrypted: i=1; AL+hErHFqdiNhNcFZItg+fBYpKwdXTa7Dn5r54AyFEF1ZXzqI1ZiBAZHKFSsBk0Subxk5unrCMsC8HI=@vger.kernel.org
X-Gm-Message-State: APuU4Z81NnvS3erz1/xKH9Gyx36HhiFNHowu9ilGJDmYqu8HuVMzpEnC
	kDBgpRKccChZGXugCss9Xbf6YPYG14Q6Rvcj+VvAK+ODXCwIDtACkykEV6G1tQ1o31ayvg8+nnI
	3lKfODMui/c0FoexxrF4YWEgmmMtwmmzHtJzi/fYkcmJZLl0xZ0QmlaV8sTA=
X-Gm-Gg: AZFdTZezTdnCmH69HHooqR5XbmYp5jztKpcqfvqSF6xXIqosLsHw8qjcL//0hpBMdDg
	gFpwsaY1Jm7/rnql3MCX7SlCMT8mKBkmbWzzXGuBTtBlEjufUTgLhtP6xco24KXPv0SiZK05DPL
	iTl+yc5AlMvlWgQ+d0+wFjxJZSnqS00MBlW4Wybds9DQTSDyfpbsdECAyw8Hb5uQDDdDWBtZyBM
	PWzKXCYn9vFAXX8wwOyvPdXKzTTXyE6A9m8ExK30HYaFwQl07+xAKDzprJvDAQfubB/cwHEFfWt
	UmGceM8jHHKjayP/GdFoi22+Rt5XwEmS3nihv55MAtR8regEbOP0hdAFpCsU5sbjoQMJ1+e0V2E
	VAmMSuCfAOm+Yq95YdLyCUCermpxhXsQDK4cJ6FinpihoYmmEhZ4CGaI9WmOu
X-Received: by 2002:a05:620a:6606:b0:93e:f0b9:505a with SMTP id af79cd13be357-94a82e044dbmr1530299285a.58.1796676613021;
        Mon, 07 Dec 2026 12:50:13 -0800 (PST)
X-Received: by 2002:a05:620a:6606:b0:93e:f0b9:505a with SMTP id af79cd13be357-94a82e044dbmr1530293585a.58.1796676612371;
        Mon, 07 Dec 2026 12:50:12 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f52187esm1009251585a.41.2026.12.07.12.50.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:50:12 -0800 (PST)
Date: Tue, 8 Dec 2026 02:20:02 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
Message-ID: <axcb+QdZaybgs5BP@oss.qualcomm.com>
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
 <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com>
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
In-Reply-To: <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3MiBTYWx0ZWRfX68MYqXElT8mw
 QY6yex379YumwYzUNb7+vlurlZKhmNekW577mNVVlhl5I479Jz8OFqhgUp2R3W3PHZhkf9caRQ4
 OXDLFIrrOAOoq9p0wTTQhl8dvRhD/bw+PhPTAvljkmZfl7Z2mavVyKNsGemkixD1hB6XSprFFUr
 aaYoX/PLDZzoeHvHbCRNpTg7Po3dMkJLVxBsckt5962C0zUd0TdsGIsJXCpCgAtx+OA3223fHqd
 6Xz8qAXHCXKHv0qN5SSybKpZRbnpr69PFQW0GgU1PPQ2oxexcaXr9pOd+fLQOq/ma6i+ALSQGqk
 wL+J2uvVTM+QWDqpaWCb1Xz2sReXAkENJ0jArQGknBiTT5lVUWzhGCdipjLSUGdg+L/ewnWq66R
 g4/5AJnB4SMm/dKSXPhIyGUItYF+nmwExd7/7N+1QHGsQGV9UTMdtH8hgrBgz2dMwuaPg+y3YK1
 Hlq+ZHtPB3tGGQaZiBQ==
X-Proofpoint-ORIG-GUID: FwK_BT-w9eLyYQaeWbyzwO-FOHnnnY9r
X-Proofpoint-GUID: FwK_BT-w9eLyYQaeWbyzwO-FOHnnnY9r
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b171c06 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=erMLwNnyjgJoOvcj8G8A:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3MiBTYWx0ZWRfX5jSt53A5GW3r
 4Mh34adC16M6msc0QGLDzYBwUseZU9l83qt0UttaQ4vjR39KF4ny2eXnIDvQJz4kBdoXvht5aUG
 BsGZzPgT9gYS2+l0OIOT63N8BM/jd0A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070072

On Mon, Dec 07, 2026 at 08:12:46PM +0800, Hongmei Xu wrote:
> After a functional safety error (TXUES), stmmac_reset_subtask() performs
> dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
> the SerDes. When dev_open() calls stmmac_reset() shortly after
> serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

Can this also be reproduced by a rapid administrative down/up of the
interface, or is something specific to the safety error required?

> 
> Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> before each DMA reset, providing an internal clock reference independent
> of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
> on subsequent link-up.

ethqos_fix_mac_speed() used to disable loopback, it's now done by
ethqos_mac_finish_serdes() which is called by phylink before
stmmac_mac_link_up/fix_mac_speed.

Was this seen on the current net or net-next tree?

The netdev bot already asked, but please share the tested kernel tree,
device and steps to reproduce.

> <...>
> +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGMII
> + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g. after
> + * a safety error brings the link down). Without this loopback, the DMA
> + * reset bit never auto-clears and the reset times out.
> + */
> +static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
> +{
> +	struct plat_stmmacenet_data *plat = priv->plat;
> +	struct qcom_ethqos *ethqos = plat->bsp_priv;
> +
> +	qcom_ethqos_set_sgmii_loopback(ethqos, true);
> +	ethqos_set_func_clk_en(ethqos);
> +
> +	if (priv->hw->dma->reset)
> +		return priv->hw->dma->reset(priv->ioaddr);
> +
> +	return -EINVAL;
> +}
> +
>  static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
>  {
>  	struct qcom_ethqos *ethqos = priv;
> @@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
>  		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
>  		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
>  	}
> +	if (plat_dat->core_type == DWMAC_CORE_GMAC4)
> +		plat_dat->fix_soc_reset = qcom_ethqos_dma_reset;
>  

Doing a DMA reset from the glue driver feels a bit hacky. I would like
to get inputs from Maxime and other STMMAC reviewers. From what I
understand, the fix_soc_reset hook is used by dwmac-loongson and
dwmac-imx as they have specific delay/reprogramming requirements, which
is not necessarily the case here.

If the missing RX clock is specifically caused by a power cycle of the
SerDes, could we just re-enable the loopback in
qcom_ethqos_serdes_powerup()? That should remove the need to override
DMA reset.

	Ayaan

