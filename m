Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796703066;
	b=5sm7bQl0C1G7lQdBCKYVb0HbZFoJDh48qgYA9kM4xojVjPqmcrmUmlDTpKN/Ssxk2Gai
	 owO7s67kX1ga1KeyIMrchGN18E8cgolVmHFuo0jfM5HLs7syb3UptYLlJIYe+Nhrpq63D
	 v8Nxm2lc7LQoC+AO2RghTZmmxuyyVisSLLhUYsUJaL3tM+F2MZwm+zxN4UbBvt/61VdF+
	 oNgL41pQcLN9dcr5jrybKySBtLQO6K5uIto1jS8Re26G+UcQnV6KTndEW6diXEQc3g0T3
	 fEn4B2TZJO2HjVugyf5P5wu8fD+WP/RaIsCP242kZZyWkzk3L85/MIHKehD9SJxBWrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8+MByiPTfsJ74Mw4wFgsAzB7yTJIL20B/MD2cXcQX0M=;
	b=SkSJXf4Sdnoz27G2oVRqs2UWRFnoHh3m2bnpyH3Ev3Be7E/d2p/3TLbNQnfEq1oSVvkR
	 wQISBJZf0/8HN70B7bV7Qmm0D8lI4EMkAB3q9HMM603yuQ2zX3tYj3iTPF0M+pMb1eLJM
	 4rxdtnqg4bmyaFkfZ9kHVLHxKv5EhT/iVroHhSKtNUR/dsSiSO+LIQob20cgwRee7Qi4n
	 4ExVMVugMprPcYKZ7GGph/W9APvEdAReNnel4dLpecC/VL+9jURgyiU7YyAa/2czoQT4a
	 1cDg1mxpDHgskYOIpw4GtCOd7U7vcB3EYmAUGAgvWPyuqFLZWi/REaKhzzLigVzptQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzW8YqOE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fd3YcPUe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7F2606A330
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 04:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B7F2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzW8YqOE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fd3YcPUe
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDkiN2548187
	for <netdev@vger.kernel.org>; Tue, 8 Dec 2026 04:11:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8+MByiPTfsJ74Mw4wFgsAzB7yTJIL20B/MD2cXcQX0M=; b=LzW8YqOEEHYASRbK
	uX3hG0hbOBXL3fPtDHw3vqVVGTRiSVEQoKWGF47b9tPK7CUmS5Kd9oSwD1hNIdl3
	FXJJlku/2FeA4Dl3h7xY7yvFcfQQw6hsxhm9WYUdfGkgVdI647cmEKXSP4Tk1leZ
	bl1/j6MSoFuFfT9faU2l6xfOypQsrvWdkFdupEjVJt0jPW2A02o4GgivzkOCw7Kf
	nsAY8WufTTg1IwUgJAju7Z+0tD6017FAI2l7GMJJgLqSRqBY1X+tvYR8c2LAXXBu
	U03hYzF0onXjclztYpf0IcADahdhnrrf/+erans6ScbZg2GreDFmz44SoTqHeG1G
	pKBbaA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j39td0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 04:11:04 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b37869f851so56928067b3.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 20:11:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796703064; cv=none;
        d=google.com; s=arc-20260327;
        b=cnSEAGoz/WDi12hqmwjLlOer4VWFQ5iYRsiiFaMgQrIjldL0MVWOq+NTgA2KSijMWz
         zdoAXDYzXgD0WKepm0HCjxow7RcSZ7dNUx5abQuJl7qcl4otv0p5l1T6+XdQw0+6RYhM
         PL5cVtOUqx2gmDbGg94Cbyt4eb4tC+8DaMMxQjOdvxYjc2oI1+gxaG0Crlwmj5lQ/ubr
         6+gFTUROcX7oCWVJtKCHf3MnLXi0JWm6Z1VGYmIdI5FG29XXdZbVo+lIKtMOVUo/SJ7Q
         aKj4Y0ckbNNuLbi4iwd593K8JafagF5nMbGqo0SOcXp5vzlxsrkkKHvx+KN/MMZgWWLk
         yabw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8+MByiPTfsJ74Mw4wFgsAzB7yTJIL20B/MD2cXcQX0M=;
        fh=IQMIgawsJSkRMLyuOyIYlm18NQHRKB55YKb56LzGX4U=;
        b=rgA2md3x1U5GvDsBjx5HkSzDl1j79HvrIF4Oc881pR4EhzF14K87WuAgzkKnmDNVQP
         kc0DXlDb6m/TA5aAIGzORZgCjD/7fjtyrqsYxsZ1OjU7A27WkGFpeNbvICQWs9qY/Oy7
         a6KZFqZd18vz8Q6W2n9Bw3AeVO2/cb7wNQLFEosUpJpRJmNx+zxAITAN1KPrdv6weFO8
         UBVpUut5jIItVnlLHVbhejZY0h+1BNTpuq9saQJEFgdyRe3+a8CTgB3pXdogOQrUKhbD
         0L8dMXv5Yjac9ZgIWg3yoxRuCsllK/FslUfbD43kFmZ0tdRRFGGM2/MXmUeZOcKQUl5Q
         qNBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796703064; x=1797307864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8+MByiPTfsJ74Mw4wFgsAzB7yTJIL20B/MD2cXcQX0M=;
        b=Fd3YcPUePv30gJC6/7sO9HVFqonhgH7ahqI0JSEJhsuyEJoRxUrI+FMhcZTpzkx6eb
         TVCsDmHDHQgHZQcy0n1uihkFB8jYpSMTAAr36ejPMOV65HV2exrqMYLchpcIMLusX8Bq
         HCmd9sC15WRI02t0aqMGeTWlsB9glQ4Eat5+5WPXHxUAaV4/drSQ5qqNmzwDONw4n84/
         2glo/UPOm1zysjdUpbL2rwh7JH94Fvpt945VmVg4md+viZ09/i/0O5QLLavvv2xfR6xj
         8LeCIap0m9aoYDuvOOMLTzHQSMg+9kMcGgkFJSBSGmLXyszWO1QskGwNK2c8AOotBnDU
         5ZbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703064; x=1797307864;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8+MByiPTfsJ74Mw4wFgsAzB7yTJIL20B/MD2cXcQX0M=;
        b=giVG9Uq8JvcONMW0QabGfckoTIVtTGJsOLRfScWIrSXkcfiR32hD/63gypNpiAhN5r
         2aFfoyHDQssqBjQD1CWGxdiGUa/TrWEG9WQLUn/j5DDtDDI2RTGcB6+B3CdzUvKe17F1
         JaqAVmtrGesOulxxA8KkJAHW9GeI3c60sof9/12JtJFGNS+IFOmob3FL/+BnA5bXQplC
         N9XzoGOtjNwgWLAyFtHApZwdwGKWyyM2bsHNi2bcixgwQwoUYzQ5ad2gObHjogD/eex2
         OEKPmxaMOHl2xio05txzgEMg+YEpTQ6QxEzy9zVHGIUYhxiLTM+kOs5JrhD3X1OIuWni
         mB9w==
X-Forwarded-Encrypted: i=1; AL+hErHNLVsxMlf3Evo071JHeclha36NIeHU/l9qscEmrznaB+cbygnb1xOWoj6M3JfBCOopHoPN2yw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7DYi//exh3DtsrbXMHJiKqxRlnOWNYOvEksp+XZtNAJD5ZHoK
	2twzd/o2Ba5XEF8NlJiUj4pvp+1QRIMIvDGqdDtGH15nrTMyBVNbjxUa1QI1Jhm+oi1mpUG0nGM
	vZzX8ChaTw65MRIyawsIRnoQObd/ADc1N5U7eRn2P8uEu+jT/nS0VFnWtjuOQnuO4opIr9k/sOd
	qe7V04xVPFA95cJQKbOns6JUvgf1nYXojpYQ==
X-Gm-Gg: AZFdTZeAIdQU8jJpyVwPQ6Ae/+wd7gyeXZMsts4MOlB5MNPfqJBPhLsmAc1WpI34wrd
	JNcTvSsrXdZgpnd2LUs5dFrTK/QZHAOBa1FEdmOVoT3KTFlCOtEPdlQD4q6CJPXzft0Mwt/Xisx
	/w/keumdR2ApIVXC0bk3fN4oAm6uBSmyUK7CRfa4RwsA1GHJaJHdu/QqYZIQ==
X-Received: by 2002:a05:690e:130e:b0:67d:a511:5e71 with SMTP id 956f58d0204a3-67f7949c843mr5140034d50.150.1796703063762;
        Mon, 07 Dec 2026 20:11:03 -0800 (PST)
X-Received: by 2002:a05:690e:130e:b0:67d:a511:5e71 with SMTP id
 956f58d0204a3-67f7949c843mr5140023d50.150.1796703063313; Mon, 07 Dec 2026
 20:11:03 -0800 (PST)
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
 <20261207-safety_fix-v1-2-ff8edc23f44c@oss.qualcomm.com> <axbD9gec_j6knHb_@lore-desk>
In-Reply-To: <axbD9gec_j6knHb_@lore-desk>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 12:10:51 +0800
X-Gm-Features: Aa3M54oyOQJDyHXbshPF9Wdmc_ud-3ipAzXqR019CAb6g7YEXxNT5xN06gA5R6w
Message-ID: <CAPTcHHTfjiNx=x-Hn5hXbXFW=zuxSO7MFWvL43EtKfds-F5Jgg@mail.gmail.com>
Subject: Re: [PATCH net 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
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
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNiBTYWx0ZWRfX7EztHPdIsh/R
 SYi2D+3BxSsMSt+DaYQinm+ckXEi9fUwICDJpKuMyUXwclVWbJxF8rwkkuPwZAn2aGJTpWEokmb
 PyzqsazshUZOvRpRrY4iMqn6sItdJMTdO7fVDyd1aak61yIJLFRB1+mBEn77i2kERK3EWNEb9cR
 gxxN6HqMMHEE0YgXd/aUbmCpxVnI4Vxx5u0ar8NbkuRDVxogtAGwUz+lbqwuqwI3FZ0dfR08rSx
 /Dm8xTuYbluWMVeHbJDv/wPu8tdJmRC4Jn6wDu2mgjoAxwJN74SUZ47EHUPUq/X1YnucHk5xOLo
 hyWl6vNYJ82YOJ4JGRq/pi/NTp6ISKSCIli74W/ZVflkFM4QStqIbSgM/cHXX7f3hs7i8vxNH1H
 vh3GslH0mGmPFSvAEDGlAQzQZpE1HDajV6+FADy2gcNau2M/NbYC4mx0vMNPB8Aq+8+4ebAN1WE
 A86r4yTNIbwvxGRVJIQ==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b178358 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8 a=YAqFtbywuRMMUFZUByIA:9
 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-ORIG-GUID: EeJb7CcWLW1Ep6vnoZufbtaDlLmixQMp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNiBTYWx0ZWRfX6Ze50RYc9VHf
 7uqD1hf6okjLYo5lLSs8bW5O/aqwNkmhOTTUCpo1QvR90lbxrZHHeDahzvgl35p49fGcMi9Vfrc
 kb67D/wN7pz/7yZBwtn3pTJC80Of+QM=
X-Proofpoint-GUID: EeJb7CcWLW1Ep6vnoZufbtaDlLmixQMp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080016

On Mon, Dec 7, 2026 at 10:34=E2=80=AFPM Lorenzo Bianconi
<lorenzo.bianconi@oss.qualcomm.com> wrote:
>
> > MAC fault HW interrupt is enabled by default at power-on. Stale status
> > accumulated during boot asserts the HW interrupt line before the handle=
r
> > is registered. When the safety IRQ is registered in stmmac_open() on
> > ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfi=
g
> > is preempted continuously, leading to RCU stalls and a watchdog crash.
> >
> > Rework dwxgmac3_safety_feat_config() to mask all FuSa interrupt
> > enables and drain stale status registers when called with a zeroed
> > safety_cfg. Add such a call at the end of stmmac_hw_setup() before
> > request_irq(). When called with NULL (existing call in
> > stmmac_safety_feat_configuration() after request_irq), skip
> > disable/drain and re-enable all features directly.
> >
> > Rework stmmac_safety_feat_configuration() to support both HW fault
> > interrupt enable and disable. Disable the fault HW interrupt before
> > registering the safety IRQ and enable it back after link UP.
> >
> > Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety=
 IRQ")
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
> >  drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  1 +
> >  .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 86 ++++++++++++++=
++++----
> >  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 56 ++++++++++----
> >  3 files changed, 115 insertions(+), 28 deletions(-)
> >
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/n=
et/ethernet/stmicro/stmmac/dwxgmac2.h
> > index f8ab347f7b5b..b9c185c3bbbf 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > @@ -278,6 +278,7 @@
> >  #define XGMAC_MEUIS                  BIT(1)
> >  #define XGMAC_MECIS                  BIT(0)
> >  #define XGMAC_MTL_ECC_INT_ENABLE     0x000010c8
> > +#define XGMAC_RXFCEIE                        BIT(16)
> >  #define XGMAC_RPCEIE                 BIT(12)
> >  #define XGMAC_ECEIE                  BIT(8)
> >  #define XGMAC_RXCEIE                 BIT(4)
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index 09194b9d8322..38de6ff94439 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > @@ -839,26 +839,80 @@ static int
> >  dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
> >                           struct stmmac_safety_feature_cfg *safety_cfg)
> >  {
> > +     /* all_safety_feats is used when safety_cfg is NULL (enable every=
thing) */
> > +     struct stmmac_safety_feature_cfg all_safety_feats =3D {
> > +             .tsoee =3D 1,
> > +             .mrxpee =3D 1,
> > +             .mestee =3D 1,
> > +             .mrxee =3D 1,
> > +             .mtxee =3D 1,
> > +             .epsi =3D 1,
> > +             .edpp =3D 1,
> > +             .prtyen =3D 1,
> > +             .tmouten =3D 1,
> > +     };
> >       u32 value;
> >
> >       if (!asp)
> >               return -EINVAL;
> >
> > -     /* 1. Enable Safety Features */
> > +     if (safety_cfg) {
> > +             /* 1. Mask all safety interrupt sources */
> > +             writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> > +
> > +             value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> > +             value &=3D ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
> > +             writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> > +
> > +             value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> > +             value |=3D XGMAC_DPP_DISABLE;
> > +             writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
> > +
> > +             /* 2. Drain stale status registers */
> > +             readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
>
> in dwxgmac3_handle_mac_err(), in order to clear XGMAC_MAC_DPP_FSM_INT_STA=
TUS,
> we do read() and then write the reg. Is it necessary even here?
>
For Nord, no need to write, MAC_DPP_FSM_INT_STATUS is Clear on Read.
But actually this is determined by MAC_CSR_SW_CTRL:RCWE(Register Clear
on Write 1 Enable)
RCWE is 0 for Nord. I think the more proper way is to check the RCWE
and do the clear accordingly rather than blindly choose one regardless
of the RCWE, how do you think?

> > +
> > +             value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +
> > +             value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> > +
> > +             value =3D readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> > +
> > +             /* All-zero cfg: disable-only path, return without re-ena=
bling */
> > +             if (!safety_cfg->tsoee && !safety_cfg->mrxpee &&
> > +                 !safety_cfg->mestee && !safety_cfg->mrxee &&
> > +                 !safety_cfg->mtxee && !safety_cfg->prtyen &&
> > +                 !safety_cfg->tmouten && !safety_cfg->edpp &&
> > +                 !safety_cfg->epsi)
> > +                     return 0;
>
> should we add this kind of check even for GMAC4/DWMAC5?
I think it is fine to add, but not mandotary, because in
GMAC4/DWMAC5(dwmac5_safety_feat_config), in case of the  input
parameter safety_feat_cfg is not NULL, it will check each config and
set the enabled ones only to the safety control related registers:
MTL_ECC_CONTROL
MAC_FSM_CONTROL
MTL_DPP_CONTROL

The benefit of adding this kind of check is you can return early if
you pass non-empty safety_feat_cfg but without set any error check
config intentially.
As this fix is just for XGMAC, I prefer not to touch GMAC4/DWMAC5 logic.

>
> > +     } else {
> > +             safety_cfg =3D &all_safety_feats;
> > +     }
> > +
> > +     /* 3. Enable ECC control */
> >       writel(0x0, ioaddr + XGMAC_MTL_ECC_CONTROL);
> >
> > -     /* 2. Enable MTL Safety Interrupts */
> > +     /* 4. Enable MTL Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > -     value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
> > -     value |=3D XGMAC_ECEIE; /* EST Memory Correctable Error */
> > -     value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error */
> > -     value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error */
> > +     value |=3D XGMAC_RXFCEIE; /* RXF Memory Correctable Error */
> > +     if (safety_cfg->mrxpee)
> > +             value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable =
Error */
> > +     if (safety_cfg->mestee)
> > +             value |=3D XGMAC_ECEIE;  /* EST Memory Correctable Error =
*/
> > +     if (safety_cfg->mrxee)
> > +             value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error *=
/
> > +     if (safety_cfg->mtxee)
> > +             value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error *=
/
> >       writel(value, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> >
> > -     /* 3. Enable DMA Safety Interrupts */
> > +     /* 5. Enable DMA Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> > -     value |=3D XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Er=
ror */
> > -     value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
> > +     value |=3D XGMAC_DCEIE;  /* Descriptor Cache Memory Correctable E=
rror */
> > +     if (safety_cfg->tsoee)
> > +             value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error *=
/
> >       writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> >
> >       /* 0x4: Only ECC Protection for External Memory feature is
> > @@ -867,16 +921,18 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr,=
 unsigned int asp,
> >       if (asp =3D=3D 0x4)
> >               return 0;
> >
> > -     /* 4. Enable Parity and Timeout for FSM */
> > +     /* 6. Enable Parity and Timeout for FSM */
> >       value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> > -     value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> > -     value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
> > +     if (safety_cfg->prtyen)
> > +             value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> > +     if (safety_cfg->tmouten)
> > +             value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
> >       writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> >
> > -     /* 5. Enable Data Path Parity Protection */
> > +     /* 7. Enable Data Path Parity Protection */
> >       value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> > -     /* already enabled by default, explicit enable it again */
> > -     value &=3D ~XGMAC_DPP_DISABLE;
> > +     if (safety_cfg->edpp)
> > +             value &=3D ~XGMAC_DPP_DISABLE;
> >       writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
> >
> >       return 0;
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index ca4c7fb11b73..86e022cdf6ec 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -1086,11 +1086,43 @@ static int stmmac_mac_finish(struct phylink_con=
fig *config, unsigned int mode,
> >       return 0;
> >  }
> >
> > +static void stmmac_safety_irq_configuration(struct stmmac_priv *priv, =
bool en)
> > +{
> > +     if (priv->sfty_irq > 0 && priv->sfty_irq !=3D priv->dev->irq) {
> > +             if (en)
> > +                     enable_irq(priv->sfty_irq);
> > +             else
> > +                     disable_irq(priv->sfty_irq);
> > +     }
> > +}
> > +
> > +static void stmmac_safety_feat_configuration(struct stmmac_priv *priv,=
 bool en)
> > +{
> > +     if (priv->dma_cap.asp) {
> > +             if (en) {
> > +                     netdev_info(priv->dev, "Enabling Safety Features\=
n");
> > +                     stmmac_safety_feat_config(priv, priv->ioaddr, pri=
v->dma_cap.asp,
> > +                                               priv->plat->safety_feat=
_cfg);
> > +             } else {
> > +                     netdev_info(priv->dev, "Disabling Safety Features=
\n");
> > +                     struct stmmac_safety_feature_cfg disable_cfg =3D =
{};
> > +
> > +                     stmmac_safety_feat_config(priv, priv->ioaddr,
> > +                                               priv->dma_cap.asp, &dis=
able_cfg);
> > +             }
> > +     } else {
> > +             netdev_info(priv->dev, "No Safety Features support found\=
n");
> > +     }
> > +}
> > +
> >  static void stmmac_mac_link_down(struct phylink_config *config,
> >                                unsigned int mode, phy_interface_t inter=
face)
> >  {
> >       struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev))=
;
> >
> > +     stmmac_safety_feat_configuration(priv, false);
> > +     stmmac_safety_irq_configuration(priv, false);
> > +
> >       stmmac_mac_set(priv, priv->ioaddr, false);
> >       if (priv->dma_cap.eee)
> >               stmmac_set_eee_pls(priv, priv->hw, false);
> > @@ -1200,6 +1232,9 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >
> >       if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
> >               stmmac_hwtstamp_correct_latency(priv, priv);
> > +
> > +     stmmac_safety_irq_configuration(priv, true);
>
> I guess this can run concurrently (without RTNL) with __stmmac_open() and=
 we can call
> enable_irq() before running request_irq(). Agree?
>
> Regards,
> Lorenzo
Actually this race also reported by patchwise, just from code point of
view, if mac_link_up is been called before stmmac_open firstly called,
enable before request will happen, but from actually ethernet boot
sequence, this is not possible, the mac_link_up can only be fired
after phylink_start, the first phylink_start is called in stmmac_open
after request_irq. So enable_irq() in mac_link_up() can't race with
request_irq().

Best Regards,
Hongmei Xu

>
> > +     stmmac_safety_feat_configuration(priv, true);
> >  }
> >
> >  static void stmmac_mac_disable_tx_lpi(struct phylink_config *config)
> > @@ -3705,17 +3740,6 @@ static void stmmac_mtl_configuration(struct stmm=
ac_priv *priv)
> >               stmmac_mac_config_rss(priv);
> >  }
> >
> > -static void stmmac_safety_feat_configuration(struct stmmac_priv *priv)
> > -{
> > -     if (priv->dma_cap.asp) {
> > -             netdev_info(priv->dev, "Enabling Safety Features\n");
> > -             stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_c=
ap.asp,
> > -                                       priv->plat->safety_feat_cfg);
> > -     } else {
> > -             netdev_info(priv->dev, "No Safety Features support found\=
n");
> > -     }
> > -}
> > -
> >  /* STM32MP25xx (dwmac v5.3) states "Do not enable time-based schedulin=
g for
> >   * channels on which the TSO feature is enabled." If we have a skb for=
 a
> >   * channel which has TBS enabled, fall back to software GSO.
> > @@ -3787,8 +3811,10 @@ static int stmmac_hw_setup(struct net_device *de=
v)
> >                       return ret;
> >       }
> >
> > -     /* Initialize Safety Features */
> > -     stmmac_safety_feat_configuration(priv);
> > +     /* Disable and drain FuSa HW before IRQ registration to prevent
> > +      * a default-enabled safety IRQ storm during request_irq().
> > +      */
> > +     stmmac_safety_feat_configuration(priv, false);
> >
> >       ret =3D stmmac_rx_ipc(priv, priv->hw);
> >       if (!ret) {
> > @@ -3993,6 +4019,8 @@ static int stmmac_request_irq_multi_msi(struct ne=
t_device *dev)
> >                       irq_err =3D REQ_IRQ_ERR_SFTY;
> >                       goto irq_error;
> >               }
> > +             /* disable the irq at bootup and only enable at link up *=
/
> > +             stmmac_safety_irq_configuration(priv, false);
> >       }
> >
> >       /* Request the Safety Feature Correctible Error line in
> > @@ -4130,6 +4158,8 @@ static int stmmac_request_irq_single(struct net_d=
evice *dev)
> >                       irq_err =3D REQ_IRQ_ERR_SFTY;
> >                       goto irq_error;
> >               }
> > +             /* disable the irq at bootup and only enable at link up *=
/
> > +             stmmac_safety_irq_configuration(priv, false);
> >       }
> >
> >       return 0;
> >
> > --
> > 2.34.1
> >
> >
