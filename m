Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715971;
	b=l/Ue80LADTp8iBpPfAkuyDlVwCmbtlhccLgr3FWaiC0CQwA77aJeX+Yo/yXdSkRA5myG
	 2esZdCl0qts9839qlQbhs781hYkRQ19lJ3N+MAO0qF0wSyboAJoXN8rOErgJSkz/6ob3d
	 lkmkhvOtm4mWR3NhHrl9LIAv7qmTbI3amLuV81KpVFAZhDDzy+2H3TzxhMNEyZHhNxi4a
	 Yhp9iGzuvy4vOu0bfz0H9uisDfPia2fjvaeRNN+2RG1vUgczlLrf5frn/UHCg3+uSpq3Z
	 HQJzrAu+qeeKoDUWgNoqB5+oRq06/VZfhCa21GrA4ZxRiEcilrHOagdzWhHZZgpgLrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715971;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dUlDkQ9WaJtAFZnhwmsJE1JA8XLAwxlKs7uICjSOXoc=;
	b=z/qrGIDewyqADpccCdhLOfQhldo4/JFbr3nTO/YQlSoxgCQbB7QgI7ZK3pp3znjO4fXt
	 qUlrwvzSj1DhDn5kEN7ok7iVn4zLavGtkO4XIOHSjB1oOAiV9vNVC1wWPpyAQmagZRkG1
	 C99/8KRAX4uA/c7sac5GdN0DDYGkewgB5aU0hgiGSmnlGx4fpcGP18wMjOB79Ljh9fWQ6
	 pxLz8+xBjUGwwzLF6A18r6SMjg0pWWvQntdYh6YUEoqIycbMhIXdjz+qvm0UwZa1wmc5+
	 Hf8PDTTi1FhuSXm1K+qUapZtg0XVcuLSE2k7oSDxTxGwUfGCSxGYq/FPaW8tyNQD1pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d289v3Op;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EdcShvN2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756E6606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 07:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 756E6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d289v3Op;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EdcShvN2
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86D1Bs1299513
	for <netdev@vger.kernel.org>; Tue, 8 Dec 2026 07:46:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dUlDkQ9WaJtAFZnhwmsJE1JA8XLAwxlKs7uICjSOXoc=; b=d289v3OpX+7Vwesb
	TDi1oY8GE3bGGKqJWSn0iukG7yRO7K3jjeJKSh0/GeoCLkS4QiDddkLBkKRZJTsV
	wdTNW6i6TwxznhFkM5fbaiVOO5docNuseAmkD0qeoVH8Zgf28hgmrF4YOpChHOwP
	YbenXhJAWeSh5m35xG2KT6HzNQq7YMSBk6loOA3TkapLZHUrRAPkxV/yQ8FKAdII
	xw1dQYEroVzp+GjRtmLc4AEVw4DuZ2SE8S3iVNoKKWMMZwRke57k38gJs6tkgwkE
	1ylsOA91dwerG8UwfsAtNRVwTKIJbxW2oM290D33AA4WjyoqwUrg2hPKoiuflNtt
	XrAxeg==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduewcqa9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 07:46:10 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67ecf333318so6202259d50.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 23:46:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796715969; cv=none;
        d=google.com; s=arc-20260327;
        b=Dx76BAjAfMw3xIyF2WjZ8YlI5CcpG3TCEckh4rtHtmajSlS2f76UqGFYeM2dyECSA5
         LqD64qVvWsWqgrQraHL2Bhg+Q8nJdTlK9sYq1nNUjoqMdoA5wr7RFZoIeoLvlzn9rwSo
         VHeV2/kz4WutzPot4kqFYT+FsL84T+Zy7tPHVXHChHzETDhRwhlQSblEB3HaIhSookdA
         xUUjlnAOgDxYzdlL4RCrAZljiqg9BittIFVfZSrxFBdidFXS4IlIoLfqRvIUIdhOLDtp
         yD1VF/K1W1g906DEih9Yl6lxnsxWuN3YbNAJwl0zQQS5OBWttJEwWAJWGhRHJLANTtc+
         iADA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dUlDkQ9WaJtAFZnhwmsJE1JA8XLAwxlKs7uICjSOXoc=;
        fh=o9pT/LGVowPxEGAsK5k6WGhsInNjUd3L8vv1czsYjns=;
        b=qDUrrYPgm9OULrWd4yUXE9+U2aVz3vGpNISvsMKZTwhQb+U0YwbLAVz37Rgik/esiu
         IHZhvTdkI2Duo3WgR/N3YTUoj+Xa0cSmcHNZpeJDwEKSHDqDuRciqqIvhP7zakPipCTe
         nvsMLjbNL1djtI8oo7PZlatQLA/CX9JQHpqN2yTIFgxjbQOpzKgxuvxSbhCpdtgCqlFh
         59YoRmxysJCc3eZ5WYrCNzFWhjBcunsmoW2kFOeGWBCAx0JYA9dz3IUg/ilDTJerpSO9
         hjKSlvGkYmPFm21Y/oYt42K9rSN/QXFukJe6gemIwnEBPkxXBNgToVWbUv7YVhEfo1ws
         qJEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796715969; x=1797320769; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dUlDkQ9WaJtAFZnhwmsJE1JA8XLAwxlKs7uICjSOXoc=;
        b=EdcShvN2ASpXEeHYlLFWza4cKvJmGIhXDzM+OJKq5a7WRF7Qc58UQh3qAS3qeFQwnz
         aY973WqH6q5vFMe/+frRjZjgQP21M70+vXApzrnKmZmSBK0pahx9IdhWF9A7bmqzOYjz
         mMzFQMljt6T4T+ESGShtCR8d2GwAmti57/dPzRkINrKV8pW57aMoCuBnOdFL49lPTI57
         2wXTD9jJQ4uh25rRvEFRnTxAjdd7otEVWZQsGVdoaStLV7OzQGR7jJvSN44ejp68nGLg
         MC3TrHNKp90OVd14LJGnXfulpHz/e2XtFvnkIFqQfMk9SL8xugFgUv3Z/f45a+R2Lfuo
         vj3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715969; x=1797320769;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dUlDkQ9WaJtAFZnhwmsJE1JA8XLAwxlKs7uICjSOXoc=;
        b=DQCn4Hm8dUrcPdycdCGkBKvwBLPwCnWSAA05201hZ4kyEecwkv4Pl+I2UfUcLr1r+L
         5ssmLUbYmKrAaWfV5eqHBkaM2kM8oepKWSDPPbYtDxKeGuRZBxJFGdJa+PykTYLb8IyI
         BA3TqkNMil3S1Q2911tUBDVSXc8JLMo0vysN+BGxLq2kKkWwcsqUVRz95ScASY+v3MxS
         wAeLVxwU9HjhUM2oyKGrCwRTGQiQhVmcbFrplReprMwynv0XX5Q1hYfxrkUCW2g82TXD
         WhuRX6ySr0GhmETyWs4TwjdOh0FKNTVwhblrdmnb2NXhR173nTDuqqrI4Zgx16ngJSMO
         0r8A==
X-Forwarded-Encrypted: i=1; AL+hErEZCn8VsMVV0h36tIWAAryKGA3h4dnGZrJtVXZ+enHfSYbFnf8dvOpnvetNkg6iuoPXXsSFVvs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHC6KknuU1jy6QSDPC3Wl1CzdW82AUCaXMAZSDLLOC8iL/EgG7R
	BkAPEwcnBB2SXdc2J5XLlHrUNmllmA2yfa19n2RJ/SdxLbAQt3esjkAXC/SXvmZ18XIWnV2rIoE
	PanlSZXqPIeZfQZRe6cfRGxinnHf9HBh4wuLB33aoHnN1/bjpnrv8BsDUb8H3Ahrl74vvMQO6hq
	QROk8GfufHW6UF8d9BL89yOGDzATZoJXD9yg==
X-Gm-Gg: AZFdTZc/RXyaU5SlIjH8cf7xv4/s8OUWkuRSpnYUL+N6vqI56wCoytCBU79E9BEQ6A4
	FrGTW8cYTeZHkCVEQBXxGyr4QqBQ8oOkOTbIhJ6UtoG6ZMrMunFAOQTvNuS9Ga7Pjkc1EJj5qaW
	16JLJ2TJz8XcjUaYqSrmp/AaxU2Vo2tNdexN5lEKVxbhoWpUtIHDvwr49mJw==
X-Received: by 2002:a05:690e:4092:b0:67d:bff8:c405 with SMTP id 956f58d0204a3-67f6a3bd171mr4530482d50.5.1796715969604;
        Mon, 07 Dec 2026 23:46:09 -0800 (PST)
X-Received: by 2002:a05:690e:4092:b0:67d:bff8:c405 with SMTP id
 956f58d0204a3-67f6a3bd171mr4530469d50.5.1796715969034; Mon, 07 Dec 2026
 23:46:09 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
 <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com> <axcb+QdZaybgs5BP@oss.qualcomm.com>
In-Reply-To: <axcb+QdZaybgs5BP@oss.qualcomm.com>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 15:45:57 +0800
X-Gm-Features: Aa3M54qsvUCmF8zCTUkPkqiTvfOIg5dn6z76rnZs8D16QVeExQaQ5koCCfUjAeg
Message-ID: <CAPTcHHStXDjXAWhd=ONMewLVN=0NAhuBKGfGD7FEwedkdXAUSQ@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfXyDvqgAv0hFpr
 yyHw63ORTZv244td+QRIFwkDJq6QQQd19q6DAisuhKoy0yu/Ul/yFxwxXf9Q7rZ87ex8EjW2BdN
 aBlWZI3obEF5DQZVyElspth9QfyGVYAZmtoYBkHn2iF9QUhshSKJWVS0bKHGyx8cVfNWheJ7AJ3
 WHqEX4QhPLYaPzDItwu1CMJUYcplccXJ8P7wMhQZhOBuJXOKt5XSxUWq5H/SBkiv1UC0C/v41Xf
 Cxky5RJa6cSRSvQaGpo1G288Otu76KmuEDBdJ5BiXmYsVH5kt3LAvAVvLNpcau852W06TWSQPEd
 qwLPDgdGp0Y6H7Md9j8IeYKk5cYcQapveK8CNHajGbBRzQfZrglKapx8AJ2AdL9HG8Wi5yYVgtZ
 Fp11MGWB/Zt2uqoDyg2cx/tyQIi2oTuaXQFpQh1rTlKrX7xbp/y74NmC+Q6zdO7knlRATQX21zo
 DQnnphYljOlnpd6zV0Q==
X-Proofpoint-ORIG-GUID: bHw2osiwgcevHAVD-Q3GAeVvv2hqLKyb
X-Proofpoint-GUID: bHw2osiwgcevHAVD-Q3GAeVvv2hqLKyb
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b17b5c2 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=ROV0GIbgJGAQjm663cEA:9
 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfX05g6zL3vnV1n
 2l+AT7TooUgm0bProeCMgsF/hJuykIfQejWAKDsPxbiqfHcAJ5wKlLvrG2Lr+HmVOg3HSgAWl4B
 5hSM6qCewtGW4kol1zilaBMOb1E9fEk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080026

On Tue, Dec 8, 2026 at 4:50=E2=80=AFAM Mohd Ayaan Anwar
<mohd.anwar@oss.qualcomm.com> wrote:
>
> On Mon, Dec 07, 2026 at 08:12:46PM +0800, Hongmei Xu wrote:
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
>
> Can this also be reproduced by a rapid administrative down/up of the
> interface, or is something specific to the safety error required?
>
Yes, extremely rapid ifconfig down/up also can trigger this issue theoretci=
ally.

> >
> > Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> > before each DMA reset, providing an internal clock reference independen=
t
> > of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
> > on subsequent link-up.
>
> ethqos_fix_mac_speed() used to disable loopback, it's now done by
> ethqos_mac_finish_serdes() which is called by phylink before
> stmmac_mac_link_up/fix_mac_speed.
>
> Was this seen on the current net or net-next tree?
>
> The netdev bot already asked, but please share the tested kernel tree,
> device and steps to reproduce.
>
It is seen on current net tree. net-next tree should also have such issue.
device: Lemans 8255, Monaco 7255.
Reproduce step:
  Mannually trigger fusa error:
     devmem2  0x23040CE4  w  0x1
     devmem2 0x23040CE0 w   0x81
  Almost 100% reproduciable.

> > <...>
> > +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGM=
II
> > + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g.=
 after
> > + * a safety error brings the link down). Without this loopback, the DM=
A
> > + * reset bit never auto-clears and the reset times out.
> > + */
> > +static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
> > +     ethqos_set_func_clk_en(ethqos);
> > +
> > +     if (priv->hw->dma->reset)
> > +             return priv->hw->dma->reset(priv->ioaddr);
> > +
> > +     return -EINVAL;
> > +}
> > +
> >  static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *p=
riv)
> >  {
> >       struct qcom_ethqos *ethqos =3D priv;
> > @@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
> >               plat_dat->serdes_powerup =3D qcom_ethqos_serdes_powerup;
> >               plat_dat->serdes_powerdown  =3D qcom_ethqos_serdes_powerd=
own;
> >       }
> > +     if (plat_dat->core_type =3D=3D DWMAC_CORE_GMAC4)
> > +             plat_dat->fix_soc_reset =3D qcom_ethqos_dma_reset;
> >
>
> Doing a DMA reset from the glue driver feels a bit hacky. I would like
> to get inputs from Maxime and other STMMAC reviewers. From what I
> understand, the fix_soc_reset hook is used by dwmac-loongson and
> dwmac-imx as they have specific delay/reprogramming requirements, which
> is not necessarily the case here.
>
> If the missing RX clock is specifically caused by a power cycle of the
> SerDes, could we just re-enable the loopback in
> qcom_ethqos_serdes_powerup()? That should remove the need to override
> DMA reset.
>
>         Ayaan
>
I think loopback enablement can not be put in
qcom_ethqos_serdes_powerup, because it is not the pre-requisite of
serdes powerup, instead, it is DMA reset pre-requisite,
so put it in DMA reset should be more proper.

Best Regards,
Hongmei Xu
