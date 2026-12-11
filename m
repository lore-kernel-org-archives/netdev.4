Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978496;
	b=0nzYi2v21n/+OTiLhdfuMHj9GsOOvUqanmCGwgu8h1HAnEgVTGr3ph6/w9GgPOMPJl6g
	 Ws0z2K7/GSShWIy87geWWT8KziPnIOtARVlnWbRoXRVNjRlrAfoERqzTT87OaB6ZK0YIp
	 EP58cZhnsqSg4nvFpaqisbX3ZwB96PQpu3HTaI9sNGb952y0MFKxiFLn/j+6W7BUy3zpX
	 a4RsLUIkrgTEgfVTjO/bXjDDzdPWcFzQAbpvvyk/sKuEjhPDQ1P+EXUI0ggmJkI7IDZhi
	 RVi7QJwGfFPAV7lYxS6/ZsuPzb01a63m+bdVh+zEW8Wd5FNmZIt+BNViqPWaYzgC0Gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978496;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3/OXU8cwmdBBffIPhwPV5276zPu84UmKecat9sKIhHs=;
	b=Ke/ysOpdnGpTWqereir6buh5NlEld6XKupRChZOk45ru3GWglBwgh9c0/15vlLvK6Lvr
	 5y218CAQlKmccr+KluBF8w8kofuZkxAnfkAjM2BBE68dDkhyu6kxD4D1AVfqWVDKkCSfw
	 6b8/0OOfD0CYbiTC7bZz5cQOWDnjDzWGounXR1lxuBV1vzzthwVVN10JUqbgz1mnvD9Na
	 FrBN8ZydXEudIaQSMINxeVmvKkm7QW5n0MtbnK4JBupizidTo1DVQVgrFyRwrAHXb0J2m
	 mkNaG1eYG+oTMwZD2dfT3VBJiAkVI08ZwHWcsDUL3iL0GGAr+NMWlo1NXMVlWj8Kr5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ha1m81e0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="QbaD+d/l";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AAE7606A68B
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AAE7606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ha1m81e0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QbaD+d/l
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u5GJ2974809
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:41:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3/OXU8cwmdBBffIPhwPV5276zPu84UmKecat9sKIhHs=; b=Ha1m81e0Eaz/6piu
	CM0kyjNOJPHEhsC0KDvAMQcfAIv943sfuUbaMsznc86rh00xNDhneQdlr5dBHkDY
	dPoIkM012O86z23z9bR1OqYQmvPJ9E/8YPbu2EAMQWUirwnOqxavHmnLBW8Twz6i
	wJGuRcMVDzJfvxfoLFSK8cG8DRQCXAzA8g7UCHS8ve6JDyr0KpHxMRPgbH8O61+T
	4XDYwdFaNSyCiObTvRwi/djebmez96f6++HWOmAzAqKvTjxVnrJAp6TEfuhk/Re0
	daJZAOypqilQp8f+9uS8HBNdzQPpXoEHyr0antGfjOFMxtxI1GLbDr5i2E0eWcFB
	9FUgPA==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdafy4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:41:34 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-6803060fca0so895540d50.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 00:41:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796978494; cv=none;
        d=google.com; s=arc-20260327;
        b=BvDyjFNh2O/DE1ankzFiNa88FowySgYJULULjru9h/9iNjMGP16+NDu96eIba8kk7y
         FZP+aCN/LUBMPLodUJB7sdELL/nQMp1rwm9Ixm4siCOuzDr/Nz1XBWySe+nFetm1Gd9l
         yYRvXOxQzLL/sb4VvLUpjfCA6z19w0zNxqnuVLEdtdqQqG9je9t8YxpwGasQOoCESETe
         wEFU182P9LqL5TyjsPbxjEHnsnQRlcn5dVpZV/tK5mPJYBgNI/4+x0rkp4s89VFkg+3x
         Ue3Jqa41/KiPByaSiKfnhuy8HAZvvVwgiuiEpksPpHs2KYS8qt9GL4rhS/kYY2jXHoA8
         s2kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3/OXU8cwmdBBffIPhwPV5276zPu84UmKecat9sKIhHs=;
        fh=AKhqtudh4TY7bdzQAYaBYCOTaO6YDZS7RYAgSW0Lwzg=;
        b=YH7rWjiD45urrLu3zz/AMH1zBmo2d0FKDSO2YHZGwBx/+g7UjT4mZxDGDS+R74FkAy
         OxXJ6TJAvS+bigUMSh36FihiNcZiswm6XkhSad4uJYCjSs4Czf0b0URpWMaAwLfeV4hp
         M59X+i/HFUZWNXNtt9I4Wo+Wnkj2QZZu8BK+Tbge+ImeunNh9Ik473YtA7kOEaOCLijH
         k4NVcYNe9UvTmRtd3uK9cO+yXidCDZkmu98TALoHRvDvLQAi0DOY54JSs4zl23VhwQKM
         9nPBVO8XggSimGylU7X5szCqsS5O0ChVSXpHOSRaamojz+xgcjkOrG6yGoznKo/yoZ1n
         /Zmw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796978494; x=1797583294; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/OXU8cwmdBBffIPhwPV5276zPu84UmKecat9sKIhHs=;
        b=QbaD+d/lnkoO1gR6cD/Nf+VssaDGDoEuhAdLpcAGHrN458iZ1uiXYupkLiMIyguFuI
         3cyDS4RhpkqjdALGxFBS5+y2Y8GsgYJ1XwS5brLGWkLAR1nVs/5XDjaaNnw0I7gS2GpU
         MF77Ee3KPRYHTOgUAgEuqUNmmAeskkNzQAPKw4dizYgfl+JzsWLC4/UVexvO1kY8dSdt
         NKvToLSRDp2LT6X9uHQWV8kIET30Ih1jo/6cf+yunMHWGBPZ/tSobn9Q/ayBecEX60Xy
         HPlawCcEFkdcLBw2lzM6NJjVPNC7V/YPxq9MvZC1Ps7JAmx17uAJXYFfbLRUZkEeKQsQ
         4yKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978494; x=1797583294;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/OXU8cwmdBBffIPhwPV5276zPu84UmKecat9sKIhHs=;
        b=Ovxrgp5d5zvL8CCprMbqEj+jMS0SNND/nBTCWxrwDR0SoVv/jZYzm7/83JrOS3GwL+
         FyYl6Roo0U+WOS09awSSmrXqSETrsjR4m3hZloRexTdXPku/N0kDndSRgYHH6lbytH0H
         ASz0lR0AWZ06agBrW1TocRzrZstfZSc/Y43KGrJxF42EB1faglc6K/39W0AfsuYOTdOP
         Yt3jLGKqyzAb5XO4iK/21scyK3Jh8sjyZnyeQNNaMwvPHN+QI3+oEOXswIxCfiA82upn
         hY/2wfff5c7VyrtON/fxcGB2EruZhe/2K7RqMbHApTKZ/IDmNNpIiDiVNlZTXJEG+RFL
         T6PA==
X-Forwarded-Encrypted: i=1; AL+hErHZgFsc++/XiN+4W002/hk9D8bhgKVQ+jjtCbdUaYCvuMIeFFYmlMj87YpQkzP/mXo1ijEH5s4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Tl9vWz5r984ZcC8dl7AQqN4lf0DyZK7CFqLG7U4kU/zSeQysB
	0x8VEmDu3W9HAIfMkAJu+jnKUQ2Rs72WxHK7X9H5yfKK4N+CDVpXMDdl+Ziku+NNDTYsgdqDMHn
	jR4d1Tz31cQXAmtqT3oAZvt44N6Ve/buJjs8A6+XYslrfg57BcX5Ie9zH2BObioouegfpLnZyTP
	TFl3D5lrdKzcXY1T/9HFCeHlAELs4HRmoMwQ==
X-Gm-Gg: AZFdTZfLBvSAZVgmdXjMJi3g8JAGAnRp/P9D9yIZQEsw+ZNUYLDj1drc6N94d+rTm4A
	LWG5RLrvIJCwr9Rc47wrkZNF12JA1E6ZwfuUPLkMjbd4EnCRDCYKdCy1GvkDF1i4YJ8EWdZ1Geg
	8k3AKqSCdg7nggQkvDWlTdZfn9uap18wzd0Fzn5iXDOCB4S9TZGZSztMFm7Q==
X-Received: by 2002:a05:690e:130e:b0:66d:1877:121b with SMTP id 956f58d0204a3-680500aa1a8mr1715154d50.32.1796978493972;
        Fri, 11 Dec 2026 00:41:33 -0800 (PST)
X-Received: by 2002:a05:690e:130e:b0:66d:1877:121b with SMTP id
 956f58d0204a3-680500aa1a8mr1715130d50.32.1796978493560; Fri, 11 Dec 2026
 00:41:33 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com> <179697770123.3307.10182967903138075081@kernel.org>
In-Reply-To: <179697770123.3307.10182967903138075081@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:41:21 +0800
X-Gm-Features: Aa3M54qBWefj3LX4HJLu_NRW9a4SrATDj1SR1_DhMJOZ93yxeit_XtN8mWCXWiQ
Message-ID: <CAPTcHHSQYNhu8Jgku4_qT+8A16udvx1dQLxiw-GQs+hsETGPGQ@mail.gmail.com>
Subject: Re: [PATCH net v3 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
To: netdev-bot+sinfo@kernel.org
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
        Russell King <linux@armlinux.org.uk>,
        Bartosz Golaszewski <brgl@kernel.org>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Andrew Lunn <andrew@lunn.ch>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 4pd9hkneDdfOdBLuScynbBWiLADcZtTr
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bb73e cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=lbjSeJNqdIihyryeQPYA:9
 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-ORIG-GUID: 4pd9hkneDdfOdBLuScynbBWiLADcZtTr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNCBTYWx0ZWRfX9ARd5nqUwgw0
 hChzb/m0CH7HvuxHVzafcKIAVM8QkBp+JxIZuEnPN3RbJ96IvBF+ZCrDxgE0ySnpz7Jj5bR8a2R
 P3tsVW6AB2AQYsXHW4FngVvE2+ajxa6JAvMpak6j59d5k8IOxX2h5qP6k7Pv6gnj4SG5NTRAbiU
 swe9vSIW0mYYm+jsyNeUdx1FOsLa009iWuYJYQGQ4tXsKkOpBpfrUJL+APsCYjgE6MOu08goC6G
 nUaI5viiwMOHLzsIyJlSwMT9p5tGBfSshs4+WP4Ng47/wwgHqE/nhR31+8aX8N7jUifHhxi6+K7
 y08jZjdbzbH5/2glrdlm0aw6d3hEkNlyPXbgsv3OLFngps0zBzw5t3eVeK20x8aMRb6o5fGmNnx
 sikdNJevxuhRnfQZN5Ve2inrGsYbwYayQ4jAMU5qmqPfemDiH1cDUGJy78VclqUE5VZWhXLl7CA
 tWIP1l+wKP5hvl2eTOA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNCBTYWx0ZWRfX6FksmssrS775
 iO8AVnWXEs5VSm2+bfFVlUN9aq8eh5V0cGd16POyIoXQeyjNxS9QS1Dm6vckw/NA0rFVPCcdQ/Z
 5h3bwqh61HLh6jk1RcRlREnVb6qo6n0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110034

On Fri, Dec 11, 2026 at 4:28=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
   Hardware: Qualcomm Nord 8797
   Reproduce step: Loop reboot device 1000 times, device crash (caused
by safety irq storm) during boot randomly happened.

Best Regards,
Hongmei Xu

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
