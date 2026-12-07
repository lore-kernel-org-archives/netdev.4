Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638982;
	b=NE5h1y/UnaFcDtmumthDY1MlA1OpolL9ws36l7EaT8ctvq6dlJmK2Q++wPAAF8cMXya4
	 l42HYROguX1ZHeybTaWz7MwmxeZ2qgq5dX4E6yjAUfg6qtQNdQRgzkoAImtTcLrBkX8NG
	 kkC5SVS8ydCo+d5cEdJu0YPzbTQZc/RBGmcLdwWBb6wJ95dIZBHtq6vyP4lF3Ljk0mG4J
	 mukooFcU9OwbTru0nHtVMBhuliWoAwOdNr2GwrQOns+c8s2oXHNDgfc/p9VYHiUEMF5m8
	 Lf5MtkOyIGuphjLaw9CSkazdtB1IDQX9+LSunyLpq+veXWNLdm4T+nmcdD+8CgciPxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638982;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UM0/S4YQkN4FcxX7G6tuTFlC5zHTfD4429tPY5Djmlo=;
	b=2FzqAgP39pCjfUg8HUks3sl8ZEj8gvRNv2X9mkIRppbKkk6iEkRmKrjZoX58IghcXZiT
	 SGhoSGPf7ArA+/ADLxnPHGuxiHgqdh3LbkDSfISp2qOqhXk5knZJeR/yZJV5Rc/IYccpA
	 H5cLflih0QzdXCv9gXV88WAZ0wGeOujHg8me4jrzxCPIypZV3V5RKlYA0g/kBXFmLYPo5
	 QFMzBIOne+D4WYntCTp3FXwD6gmWkb+dmR2a1ts1u0vvpJaNjVsxlo1gH1EIMx1R+7WIK
	 Yyz3e0AvRB4ZDLHcx6/kaynpDq7wwGqjQtTiFkXMgYieNQGZE5TogKBowpdiwg71mIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jj0QDuuO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIMfVBxL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 999E0606A324
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 10:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 999E0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jj0QDuuO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIMfVBxL
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76ju842321806
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 10:23:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=UM0/S4YQkN4FcxX7G6tuTFlC
	5zHTfD4429tPY5Djmlo=; b=jj0QDuuOEnqksI03+zp9ThMq+z1dqSMQOqY7Vx6m
	eOhFeto0lNbEoYFT6TKl1dbGve6QJhBdjDJxUTEBKr/q7/mDrZRFFyQzhef4Oj/3
	a0EkWxwWOfrSkX0hpHOT/QsTQftRZzkcy8rTkTksiAhMtoFPATIFtB1H66ATpESO
	FjJo0qeOkP9zFTzh5ZMqL/GdDwlx+wzVIgd2ReRElYCsQchjFfcmehefBfYppnAf
	oqTiAsp5iX0GpxPIcbVtm4gifgZ/kpyjahekCh3ZWe/JEk5z7CDtHAWzyhUGDbBZ
	baFZBusduqHWviaSa1rBEDS2Z3oJ0Kl9w55JYcFFsBwX/g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs6ygx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 10:23:00 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495a1f5e47so436154285a.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 02:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796638980; x=1797243780; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UM0/S4YQkN4FcxX7G6tuTFlC5zHTfD4429tPY5Djmlo=;
        b=bIMfVBxLwVuznmnnpDPDLDxCvUjSeHFyKABp/KjMBrBfgybk9Xz3pKvnlsEB7MVke+
         KwgXW6cWtncr1EQcIWU1pCpk/2Ntxu5jLyIDHPboiy0P/gFjSWLLsxWo/cEpSphwfBxZ
         1Qkd2gjO7C5bXe3EQkmnDERifWtfKbpIYDENsze2HmXMtiQj4DV2G1ddLBCU/HCuTL/4
         +ds3Nj3wNieX4XQW+ph2m/bN2FYETYzCoKScLuQjBm/jDhMSt32uT4o5i029a3e2Y5nV
         8Ma46kvvyRPMZC4XjUQgUmUl4w15NqzMD0YBUkGp2QgfZfB+JRVZpvoJMU0l51VGFsLK
         4Zng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638980; x=1797243780;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UM0/S4YQkN4FcxX7G6tuTFlC5zHTfD4429tPY5Djmlo=;
        b=t+BUQ1rnjDJVjhD1oWruI5n4ZZpoHaJwLhD68kFMiWdOpBKr0p7a5F4XuxtzS0bAv0
         cI0tRzVcMFaOGxQoE2ycbamHVZlnvSOCS+pypo101YDUWTxpELqQq1CW7w/he2dwkA9c
         cxPSk+j0dnZ/rGEertkgzOT0sC84nWaf3C3a3ArnbZ58Ut09IWOmmCfpLBWzIIo86Ltf
         peWm4rh8cBOprYkMaOziSDICXsp75fVT0u02gLeJKEg3Dsz2lUttECQx9ApXavs6Vg9d
         Q4j6aHy+NjvMIIN+yNFuGaPJ+RD8Cs50srLDBLRr3WvSxCKDJPt51AFn+FNgGwEoxc42
         kqRA==
X-Forwarded-Encrypted: i=1; AL+hErHpiwuEOtpYXG9O3feuM5E+mpDR/2jcpxOxOO2eTlumcRme8YBxG7eJDW8xtcA1DLhC3KjU3Fs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+G19/ZTiNlxHDySVhgZzajRuChGAWCI+yxbYhqrIFG1ORJeqes
	hmBjhfBQ5cU1hjTmqWciIOmwZStAKBDIH5rACvaPNXHKiE+EvS8FfIRxUI7SupcpmDYlu0ed6ey
	cSf6oA6a9EQjfGPrnTiCIXzcb2yO06z/VIbbr0KGVs7MH4XM9oKb3TQ3P/vU=
X-Gm-Gg: AZFdTZcyPilA2DAMDngXAf7Rv0WlsUjN/bLeWbqdT+GW8vaYysemf5ouAjffsLhU5c2
	ab8MaFo2df4H0LnNIjlR9WFGYjmyxdMnctFWJVLBbM3JNjk1FOCe60CJp7jpkFTatZFegTNJaDc
	5AbALWQ0RkBeN3cFFj4E4zWLwjPoWcW/huo1e4QbNU/zU9htcOQOq0tXPAeEldNaKhNv9MAKwcv
	NNuTI1qOCTKlH60KA0T+TW6FmWH/ETDB4J9VjSpn2nrPTwxKaBRl9RHvmHXfMF5XR/9z5fxtMs/
	c6602tZjf2y3yqzV1yoIebtcmJwQsZGvXmH/ZiV2WT17B+IY7+YXWYfyPhkgyDRhTdg8HFAbCYt
	qiK26hApvMe6U93C8I5WzB+JeyFYH8dT8ieUAm8/B53tIkNIWhHXkpzrnCz9D2A==
X-Received: by 2002:a05:620a:439f:b0:949:735c:90c4 with SMTP id af79cd13be357-94a82f1e4a4mr1213338085a.70.1796638979598;
        Mon, 07 Dec 2026 02:22:59 -0800 (PST)
X-Received: by 2002:a05:620a:439f:b0:949:735c:90c4 with SMTP id af79cd13be357-94a82f1e4a4mr1213335485a.70.1796638978980;
        Mon, 07 Dec 2026 02:22:58 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm387388695e9.8.2026.12.07.02.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:22:58 -0800 (PST)
Date: Mon, 7 Dec 2026 11:22:57 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sinfo@kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next 0/2] net: stmmac: preliminary RXC gating fixes
Message-ID: <axaJAfjiqRJKK8hC@lore-desk>
References: <20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com>
 <179663810544.3307.1480841670894854221@kernel.org>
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
	protocol="application/pgp-signature"; boundary="Ol4PZE1O+56Z0l1u"
Content-Disposition: inline
In-Reply-To: <179663810544.3307.1480841670894854221@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX2IUT81YLZIHW
 9s3Q56mmgQyvd2Rq50Xo/+pW/bC6xk/ga+bniUA8QqdLh8GLLyXdlWTOdEFOO6msQ4UL8QsPHOT
 fQDbGqpsZ0AEZvtR5tsrNFsbyazAkds/0TVGTtugkAo2gwojb5ektFUXKjsnmHAfohlIWhE8Sch
 7VDDNMwEnDZRyzVT8Dpv1axiTGzjK+fMhbqE3dsotULbBACvrKyhv+Go3uE6hxg4/fXKPTf6Ifq
 swnYNOMToRk3Gy4j/UYhdFNiBqfD02kkmpBRJ0FgtFqObEWdq90q0P84+b7vIxp0MTw32HPmsQ7
 FH0GMp1Pu7GFhdjGKVMq4g+fEmbXXCTDW8PJdMjByIy8WlnCqwls39Map9dUK5QNCRNEinHtuSF
 EiO1EZ0SxLC4uR0adW3pkSh5o4bqBYPE+MXtXcR90jreLMGSeK9Ap+tts4DO4dyJcCL5ofmndAd
 ZaJyPlB+lri7gPHpc1Q==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b168904 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=jeKYxtEjmYGD5WCmXysA:9
 a=CjuIK1q_8ugA:10 a=qrUbf62uGwr0a3GrUssA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX5fZv44ELYKBo
 OjKSsLA5ZLbIpr8331mmJWechuzS5dsKk72IVgeQt/s3NnSP6UB2jAVfHU9Ff1CpJJZGh6m17XH
 BN5OPKaKCBJJJlvgbir5j0EwSvzq3WY=
X-Proofpoint-ORIG-GUID: t6fQ67KDHx8zkYkrwKpxr3T7gLN9QO3s
X-Proofpoint-GUID: t6fQ67KDHx8zkYkrwKpxr3T7gLN9QO3s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070030

--Ol4PZE1O+56Z0l1u
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

These issues are reported by sashiko

>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

These are real issues reported by sashiko

>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested this series on a Qualcomm rb3-gen2 board.

Regards,
Lorenzo

>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --=20
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

--Ol4PZE1O+56Z0l1u
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxaJAQAKCRA6cBh0uS2t
rMukAP9dUNGb1h2aG1wxyfZm8LvKqVdNtalwjKCt1KmL9gDlQgEA7plDzpAzBEO8
LO67U97mNFaDsUlcYM82PsrZkWHK0gk=
=1sWG
-----END PGP SIGNATURE-----

--Ol4PZE1O+56Z0l1u--
